# Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
#
# WSO2 LLC. licenses this file to you under the Apache License,
# Version 2.0 (the "License"); you may not use this file except
# in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

import re
import tempfile
import unittest
from pathlib import Path

import update_fixture

STAGES = list(update_fixture.STAGE_DRIVERS)


class SelectTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)

    def select(self, fixture):
        path = self.root / fixture
        if path.suffix:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.touch()
        else:
            path.mkdir(parents=True, exist_ok=True)
        drivers, name = update_fixture.select(str(path), self.root)
        return list(drivers), name

    def test_supported_fixtures(self):
        for fixture, drivers, name in (
            ("corpus/bal/subset1/01-a/b-v.bal", STAGES + ["TestIntegration"], "subset1/01-a/b-v.bal"),
            ("corpus/bal/subset1/01-a/b-p.bal", STAGES + ["TestIntegration"], "subset1/01-a/b-p.bal"),
            ("corpus/bal/subset1/01-a/b-e.bal", ["TestIntegration"], "subset1/01-a/b-e.bal"),
            ("corpus/bal/subset1/01-a/b-fv.bal", ["TestIntegration"], "subset1/01-a/b-fv.bal"),
            ("corpus/lib/subset1/io-v.bal", ["TestLibIntegration"], "lib/subset1/io-v.bal"),
            ("corpus/project/a-e", ["TestProjectIntegration"], "a-e"),
            ("corpus/workspace/a-v", ["TestWorkspaceIntegration"], "a-v"),
            ("corpus/recovery/ast/a-e.txtar", ["TestRecovery"], "ast/a-e"),
        ):
            with self.subTest(fixture=fixture):
                self.assertEqual(self.select(fixture), (drivers, name))

    def test_rejected_fixtures(self):
        for fixture, message in (
            ("corpus/ast/subset1/a-v.txt", "not a supported fixture"),
            ("corpus/bal/subset1", "not a supported fixture"),
            ("corpus/project/b-v/main.bal", "not a supported fixture"),
            ("bal/subset1/a-v.bal", "not a supported fixture"),
            ("corpus/bal/subset1/a.bal", "name must end in"),
            ("corpus/project/a", "name must end in"),
        ):
            with self.subTest(fixture=fixture), self.assertRaisesRegex(update_fixture.FixtureError, message):
                self.select(fixture)

    def test_missing_fixture_is_rejected(self):
        with self.assertRaisesRegex(update_fixture.FixtureError, "no such file"):
            update_fixture.select(str(self.root / "corpus/bal/subset1/a-v.bal"), self.root)
        with self.assertRaisesRegex(update_fixture.FixtureError, "no fixture given"):
            update_fixture.select("")


class RunPatternTest(unittest.TestCase):
    def test_elements_are_anchored_and_escaped(self):
        pattern = update_fixture.run_pattern(["TestA", "TestB"], "sub/a+b-v.bal").split("/")
        self.assertEqual(pattern[:2], ["^(TestA|TestB)$", "^sub$"])
        self.assertRegex("a+b-v.bal", pattern[2])
        for other in ("aab-v.bal", "a+b-vxbal", "xa+b-v.bal", "a+b-v.balx"):
            self.assertNotRegex(other, pattern[2])


class ProblemsTest(unittest.TestCase):
    def problems(self, status, **actions):
        return update_fixture.problems(["A", "B"], "x", status, {f"{k}/x": v for k, v in actions.items()})

    def test_passing_run(self):
        self.assertEqual(self.problems(0, A="pass", B="pass"), [])
        self.assertEqual(self.problems(0, A="pass", B="skip"), [])

    def test_unmatched_subtest(self):
        self.assertEqual(self.problems(0, A="pass"), ["B did not run x"])

    def test_failed_run(self):
        self.assertEqual(self.problems(1, A="pass", B="fail"), ["B failed for x"])
        self.assertEqual(self.problems(1, A="pass", B="pass"), ["go test exited with status 1"])

    def test_fixture_skipped_everywhere(self):
        self.assertEqual(self.problems(0, A="skip", B="skip"), ["every driver skips x; no golden was updated"])


class DriversTest(unittest.TestCase):
    def test_drivers_exist(self):
        corpus = ["TestIntegration", "TestLibIntegration", "TestRecovery", *update_fixture.PROJECT_DRIVERS.values()]
        drivers = update_fixture.STAGE_DRIVERS | dict.fromkeys(corpus, update_fixture.CORPUS)
        for driver, package in drivers.items():
            with self.subTest(driver=driver):
                sources = (update_fixture.ROOT / package).glob("*_test.go")
                declaration = re.compile(rf"^func {driver}\(", re.MULTILINE)
                self.assertTrue(any(declaration.search(s.read_text(encoding="utf-8")) for s in sources))


if __name__ == "__main__":
    unittest.main()
