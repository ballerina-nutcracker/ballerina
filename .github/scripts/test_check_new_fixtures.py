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

import os
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import check_new_fixtures

GIT_ENV = {
    "GIT_CONFIG_GLOBAL": os.devnull,
    "GIT_CONFIG_NOSYSTEM": "1",
    "GIT_AUTHOR_NAME": "test",
    "GIT_AUTHOR_EMAIL": "test@example.com",
    "GIT_COMMITTER_NAME": "test",
    "GIT_COMMITTER_EMAIL": "test@example.com",
}


class CheckNewFixturesTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.repo = Path(directory.name)
        environment = patch.dict(os.environ, GIT_ENV)
        environment.start()
        self.addCleanup(environment.stop)

        self.git("init", "-q", "-b", "main")
        self.write("corpus/bal/subset9/9-bug/old-v.bal")
        self.write("corpus/bal/subset10/10-bug/old-v.bal")
        self.commit()
        self.git("checkout", "-q", "-b", "change")

    def git(self, *arguments):
        subprocess.run(["git", *arguments], cwd=self.repo, check=True, capture_output=True)

    def write(self, path, content=None):
        file = self.repo / path
        file.parent.mkdir(parents=True, exist_ok=True)
        # The default content differs per path, so that no two files look like a rename.
        file.write_text(content or f"{path}\n" * 20, encoding="utf-8")

    def commit(self):
        self.git("add", "-A")
        self.git("commit", "-q", "-m", "test")

    def check(self):
        return check_new_fixtures.check(self.repo, "main")

    def assert_misplaced(self, path, highest):
        errors = self.check()
        self.assertEqual(len(errors), 1, errors)
        self.assertTrue(errors[0].startswith(f"{path}: "), errors[0])
        self.assertIn(f"under corpus/bal/subset{highest}/,", errors[0])

    def test_compares_subsets_numerically(self):
        self.write("corpus/bal/subset10/10-bug/new-v.bal")
        self.write("corpus/bal/subset9/9-bug/new-v.bal")
        self.commit()
        self.assert_misplaced("corpus/bal/subset9/9-bug/new-v.bal", 10)

    def test_ignores_edits_and_renames(self):
        self.write("corpus/bal/subset10/10-bug/second-v.bal")
        self.commit()
        self.git("branch", "-f", "main")
        self.write("corpus/bal/subset9/9-bug/old-v.bal", "edited\n")
        self.git("mv", "corpus/bal/subset10/10-bug/old-v.bal", "corpus/bal/subset9/9-bug/moved-v.bal")
        self.commit()
        self.assertEqual(self.check(), [])

    def test_ignores_other_files(self):
        self.write("corpus/lib/subset1/01-io/new-v.bal")
        self.write("corpus/bal/subset9/9-bug/new-v.cfg.png")
        self.commit()
        self.assertEqual(self.check(), [])

    def test_change_that_creates_a_subset(self):
        self.write("corpus/bal/subset11/11-bug/new-v.bal")
        self.commit()
        self.assertEqual(self.check(), [])

        self.write("corpus/bal/subset10/10-bug/new-v.bal")
        self.commit()
        self.assert_misplaced("corpus/bal/subset10/10-bug/new-v.bal", 11)

    def test_base_that_moved_on(self):
        self.write("corpus/bal/subset10/10-bug/new-v.bal")
        self.commit()
        self.git("checkout", "-q", "main")
        self.git("rm", "-q", "corpus/bal/subset9/9-bug/old-v.bal")
        self.write("corpus/bal/subset11/11-bug/new-v.bal")
        self.commit()
        self.git("checkout", "-q", "change")
        # The fixture that main deleted is not an addition of this branch.
        self.assertEqual(self.check(), [])

        # CI checks out a pull request merged into its base, which has the new subset.
        self.git("merge", "-q", "--no-edit", "main")
        self.assert_misplaced("corpus/bal/subset10/10-bug/new-v.bal", 11)

    def test_leading_zeros(self):
        bad = ["01-e", "call02-v", "a-007-p"]
        good = ["0-v", "10-v", "call100-v", "a1-0-v"]
        paths = [f"corpus/bal/subset10/10-bug/{name}.bal" for name in bad + good]
        errors = check_new_fixtures.violations(paths, 10)
        self.assertEqual([error.split(":")[0] for error in errors], paths[: len(bad)])
        self.assertTrue(all("leading zeros" in error for error in errors))


if __name__ == "__main__":
    unittest.main()
