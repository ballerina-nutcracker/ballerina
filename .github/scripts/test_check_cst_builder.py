#!/usr/bin/env python3
# Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
#
# WSO2 LLC. licenses this file to you under the Apache License,
# Version 2.0 (the "License"); you may not use this file except
# in compliance with the License.
#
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

import contextlib
import io
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import check_cst_builder as policy  # noqa: E402

IMPORT = '"github.com/ballerina-nutcracker/ballerina/cst"'


class CallsTest(unittest.TestCase):
    def test_call_under_default_name_is_found(self):
        source = f"package p\n\nimport {IMPORT}\n\nvar b = cst.NewBuilder(\"a.bal\", \"\")\n"
        self.assertEqual(policy.calls(source), [(5, "cst.NewBuilder")])

    def test_call_under_alias_in_grouped_import_is_found(self):
        source = f"package p\n\nimport (\n\t\"fmt\"\n\tsyntax {IMPORT}\n)\n\nvar b = syntax.NewBuilder(\"\", \"\")\n"
        self.assertEqual(policy.calls(source), [(8, "syntax.NewBuilder")])

    def test_call_through_dot_import_is_found(self):
        source = f"package p\n\nimport . {IMPORT}\n\nvar b = NewBuilder(\"\", \"\")\n"
        self.assertEqual(policy.calls(source), [(5, "NewBuilder(")])

    def test_reference_as_value_is_found(self):
        source = f"package p\n\nimport {IMPORT}\n\nvar f = cst.NewBuilder\n"
        self.assertEqual(policy.calls(source), [(5, "cst.NewBuilder")])

    def test_file_without_the_import_is_allowed(self):
        source = "package p\n\nimport \"strings\"\n\nvar b = strings.NewBuilder\nvar c = cst.NewBuilder\n"
        self.assertEqual(policy.calls(source), [])

    def test_other_package_named_cst_is_allowed(self):
        source = "package p\n\nimport cst \"example.com/other/cst\"\n\nvar b = cst.NewBuilder(\"\", \"\")\n"
        self.assertEqual(policy.calls(source), [])

    def test_blank_import_is_allowed(self):
        source = f"package p\n\nimport _ {IMPORT}\n"
        self.assertEqual(policy.calls(source), [])

    def test_comments_and_strings_are_ignored(self):
        source = (
            f"package p\n\nimport {IMPORT}\n\n"
            "// cst.NewBuilder(\"\", \"\")\n"
            "/* cst.NewBuilder */\n"
            "var s = \"cst.NewBuilder\"\n"
            "var r = `cst.NewBuilder`\n"
            "var n = cst.Node{}\n"
        )
        self.assertEqual(policy.calls(source), [])

    def test_line_numbers_count_lines_inside_comments(self):
        source = f"package p\n\nimport {IMPORT}\n\n/*\n\n*/\nvar b = cst.NewBuilder\n"
        self.assertEqual(policy.calls(source), [(8, "cst.NewBuilder")])


class MainTest(unittest.TestCase):
    def run_main(self, files: dict[str, str]) -> tuple[int, str]:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for name, source in files.items():
                path = root / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(source, encoding="utf-8")
            stderr = io.StringIO()
            with contextlib.redirect_stderr(stderr):
                status = policy.main(["check_cst_builder.py", directory])
            return status, stderr.getvalue()

    def test_cst_and_parser_may_call_it(self):
        call = f"package p\n\nimport {IMPORT}\n\nvar b = cst.NewBuilder\n"
        status, output = self.run_main({"parser/parser.go": call, "cst/edge_test.go": call})
        self.assertEqual((status, output), (0, ""))

    def test_other_module_is_reported(self):
        call = f"package p\n\nimport {IMPORT}\n\nvar b = cst.NewBuilder\n"
        status, output = self.run_main({"nodebuilder/mod.go": call, "parser/parser.go": call})
        self.assertEqual(status, 1)
        self.assertEqual(
            output.splitlines(),
            ["nodebuilder/mod.go:5: cst.NewBuilder: only cst and parser may build a syntax tree"],
        )

    def test_nested_parser_directory_is_not_allowed(self):
        call = f"package p\n\nimport {IMPORT}\n\nvar b = cst.NewBuilder\n"
        status, _ = self.run_main({"ls/parser/p.go": call})
        self.assertEqual(status, 1)

    def test_testdata_is_skipped(self):
        call = f"package p\n\nimport {IMPORT}\n\nvar b = cst.NewBuilder\n"
        status, _ = self.run_main({"nodebuilder/testdata/p.go": call})
        self.assertEqual(status, 0)


if __name__ == "__main__":
    unittest.main()
