import unittest

import find_duplicate_corpus_tests as duplicates


def profile(*hits: int) -> bytes:
    lines = [f"pkg/file.go:{index}.1,{index}.9 1 {hit}" for index, hit in enumerate(hits)]
    return ("\n".join(["mode: set", *lines]) + "\n").encode()


class ParsingTest(unittest.TestCase):
    def test_profile_keeps_only_executed_blocks(self):
        self.assertEqual(duplicates.parse_profile(profile(1, 0, 1)), 0b101)

    def test_empty_profile_is_an_error(self):
        with self.assertRaises(RuntimeError):
            duplicates.parse_profile(b"mode: set\n")

    def test_results_hold_cases_but_not_drivers(self):
        output = (
            "--- PASS: TestIntegration (0.01s)\n"
            "    --- PASS: TestIntegration/subset1/01-int/add1-v.bal (0.00s)\n"
            "    --- SKIP: TestIntegration/subset8/08-const/7-e.bal (0.00s)\n"
        )
        self.assertEqual(
            duplicates.parse_results(output),
            {
                "TestIntegration/subset1/01-int/add1-v.bal": "PASS",
                "TestIntegration/subset8/08-const/7-e.bal": "SKIP",
            },
        )


class SelectionTest(unittest.TestCase):
    def test_pattern_anchors_every_level(self):
        self.assertEqual(
            duplicates.test_pattern("TestIntegration/subset1/add.bal"),
            r"^TestIntegration$/^subset1$/^add\.bal$",
        )

    def test_test_support_is_not_traced(self):
        module = duplicates.MODULE
        self.assertTrue(duplicates.is_traced_package(f"{module}/semtypes"))
        self.assertTrue(duplicates.is_traced_package(f"{module}/a/new/package"))
        self.assertTrue(duplicates.is_traced_package("math"))
        self.assertFalse(duplicates.is_traced_package(f"{module}/corpus"))
        self.assertFalse(duplicates.is_traced_package(f"{module}/test_util/testharness"))
        self.assertFalse(duplicates.is_traced_package("golang.org/x/tools/txtar"))

    def test_fixture_paths(self):
        for name, path in {
            "TestIntegration/subset1/a-v.bal": "corpus/bal/subset1/a-v.bal",
            "TestLibIntegration/lib/subset2/a-v.bal": "corpus/lib/subset2/a-v.bal",
            "TestProjectIntegration/a-v": "corpus/project/a-v",
            "TestWorkspaceIntegration/a-v": "corpus/workspace/a-v",
            "TestRecovery/ast/a-e": "corpus/recovery/ast/a-e.txtar",
        }.items():
            self.assertEqual(duplicates.fixture_path(name), path)


class ComparisonTest(unittest.TestCase):
    def test_cases_with_different_blocks_are_not_candidates(self):
        traces = {"a": 0b011, "b": 0b011, "c": 0b111}
        self.assertEqual(duplicates.candidate_groups(traces, 0), [["a", "b"]])

    def test_varying_blocks_do_not_hide_candidates(self):
        varying = duplicates.varying_blocks([0b011, 0b111])
        self.assertEqual(varying, 0b100)
        self.assertEqual(duplicates.candidate_groups({"a": 0b011, "b": 0b111}, varying), [["a", "b"]])

    def test_block_varying_in_both_cases_is_ignored(self):
        traces = {"a": [0b01, 0b11, 0b01, 0b11], "b": [0b11, 0b11, 0b01, 0b11]}
        self.assertEqual(duplicates.split_group(["a", "b"], traces), [["a", "b"]])

    def test_block_only_one_case_runs_separates_them(self):
        traces = {"a": [0b01] * 4, "b": [0b11] * 4, "c": [0b01] * 4}
        self.assertEqual(duplicates.split_group(["a", "b", "c"], traces), [["a", "c"]])

    def test_block_only_one_case_runs_sometimes_is_ignored(self):
        traces = {"a": [0b01] * 4, "b": [0b01, 0b11, 0b01, 0b11]}
        self.assertEqual(duplicates.split_group(["a", "b"], traces), [["a", "b"]])


if __name__ == "__main__":
    unittest.main()
