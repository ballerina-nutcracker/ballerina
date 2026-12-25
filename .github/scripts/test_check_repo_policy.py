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

from pathlib import Path
import unittest
from unittest import mock
import tempfile

import check_repo_policy

HEADER = """\
// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.
"""


class HasLicenseHeaderTest(unittest.TestCase):
    def assert_accepted(self, text):
        self.assertTrue(check_repo_policy.has_license_header(text))

    def assert_rejected(self, text):
        self.assertFalse(check_repo_policy.has_license_header(text))

    def test_header_with_any_year_is_accepted(self):
        self.assert_accepted(HEADER + "\npackage p\n")
        self.assert_accepted(HEADER.replace("2026", "2024") + "\npackage p\n")

    def test_block_comment_is_accepted(self):
        self.assert_accepted("/*\n" + HEADER.replace("// ", " * ").replace("//\n", " *\n") + " */\n")
        self.assert_accepted("/*\n" + HEADER.replace("// ", "").replace("//\n", "\n") + "*/\n")

    def test_leading_blank_line_is_accepted(self):
        self.assert_accepted("\n" + HEADER)

    def test_missing_header_is_rejected(self):
        self.assert_rejected("")
        self.assert_rejected("// Package p does things.\npackage p\n")

    def test_header_after_code_is_rejected(self):
        self.assert_rejected("package p\n\n" + HEADER)

    def test_altered_header_is_rejected(self):
        self.assert_rejected(HEADER.replace("distributed under the License is ", ""))


class CheckTest(unittest.TestCase):
    def check(self, files):
        """Returns the files reported when the given ones, by name and text, are tracked."""
        with tempfile.TemporaryDirectory() as tmp:
            for name, text in files.items():
                path = Path(tmp) / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(text, encoding="utf-8")
            with mock.patch.object(check_repo_policy, "tracked_files", return_value=[*files, "deleted.go"]):
                return [error.partition(":")[0] for error in check_repo_policy.check(Path(tmp))]

    def test_missing_headers_are_reported(self):
        files = {"a.go": "package a\n", "b.bal": "int b = 1;\n", "c.go": HEADER, "d.txt": ""}
        self.assertEqual(self.check(files), ["a.go", "b.bal"])

    def test_exemptions_are_narrow(self):
        exempt = {
            "cli/internal/splice/codesign_macho.go": "",
            "cli/templates/main.bal": "",
            "ls/core/testdata/a/main.bal": "",
        }
        checked = {
            "cli/internal/splice/other.go": "",
            "cli/templates/templates.go": "",
            "corpus/bal/a-v.bal": "",
            "ls/core/testdata/a/main.go": "",
        }
        self.assertEqual(self.check({**exempt, **checked}), list(checked))

    def test_needs_header_filter_shares_the_exemptions(self):
        paths = ["a.go", "projects/testdata/a/main.bal", "cli/templates/main.bal", "corpus/bal/a-v.bal"]
        self.assertEqual(check_repo_policy.filter_needs_header(paths), ["a.go", "corpus/bal/a-v.bal"])

    def test_javascript_files_are_reported(self):
        files = {"tools/a.js": "", "b.mjs": "", "testdata/c.cjs": "", "d.json": "", "e.py": ""}
        self.assertEqual(self.check(files), ["tools/a.js", "b.mjs", "testdata/c.cjs"])

    def test_repository_follows_the_policies(self):
        self.assertEqual(check_repo_policy.check(check_repo_policy.ROOT), [])


if __name__ == "__main__":
    unittest.main()
