#!/usr/bin/env python3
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

"""Checks repository-wide policies on tracked files.

- Every Go and Ballerina file starts with the repository's Apache 2.0 license
  header, in a line or block comment, with any year and line wrapping. See
  needs_license_header for the exemptions.
- No JavaScript files: scripts are Python, shell or a Windows script format.

Usage:
  python3 .github/scripts/check_repo_policy.py
  python3 .github/scripts/check_repo_policy.py --needs-header < paths

Exits with status 1 if any tracked file breaks a policy. With --needs-header, reads
NUL-separated paths from stdin and writes, NUL-separated, those that need a license
header, so other checks such as the commit-msg hook share the exemptions.
"""

from __future__ import annotations

from pathlib import Path, PurePosixPath
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
JAVASCRIPT_SUFFIXES = frozenset((".js", ".mjs", ".cjs", ".jsx"))

# Ported from the Go project, so they keep its copyright and BSD license notice.
GO_AUTHORS_FILES = frozenset(
    (
        "cli/internal/splice/codesign_macho.go",
        "lib/stdlibs/ballerina/crypto/0.0.1/go1.27/native/rc2.go",
    )
)

LICENSE_TEXT = """
licenses this file to you under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at
http://www.apache.org/licenses/LICENSE-2.0
Unless required by applicable law or agreed to in writing, software distributed
under the License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
CONDITIONS OF ANY KIND, either express or implied. See the License for the
specific language governing permissions and limitations under the License.
"""
# Matched with all whitespace removed, so that line wrapping does not matter.
HEADER_RE = re.compile(
    r"Copyright\(c\)\d{4},WSO2LLC\.\(http://www\.wso2\.com\)\.WSO2LLC\.?"
    + re.escape("".join(LICENSE_TEXT.split()))
)
COMMENT_MARKER_RE = re.compile(r"^\s*(?://|/\*|\*(?!/))", re.MULTILINE)


def has_license_header(text: str) -> bool:
    if not text.lstrip().startswith(("//", "/*")):
        return False
    # The header is about 800 characters; the rest of the file is irrelevant.
    body = COMMENT_MARKER_RE.sub("", text[:2000])
    return HEADER_RE.match("".join(body.split())) is not None


def needs_license_header(path: PurePosixPath) -> bool:
    if path.suffix == ".go":
        return str(path) not in GO_AUTHORS_FILES
    if path.suffix != ".bal":
        return False
    # Test inputs: many are minimal sources whose exact text and positions the tests rely on.
    if "testdata" in path.parts:
        return False
    # `bal new` and `bal add` copy these into the user's package, which is not WSO2's work.
    return path.parent != PurePosixPath("cli/templates")


def tracked_files(root: Path) -> list[str]:
    result = subprocess.run(
        ["git", "ls-files", "-z"], cwd=root, capture_output=True, check=True,
    )
    return [name for name in result.stdout.decode("utf-8").split("\0") if name]


def check(root: Path) -> list[str]:
    errors = []
    for name in tracked_files(root):
        path = PurePosixPath(name)
        file = root / path
        if path.suffix.lower() in JAVASCRIPT_SUFFIXES:
            if file.exists():  # a deletion may not be staged yet
                errors.append(f"{name}: JavaScript is not allowed; prefer Python for scripts")
        elif needs_license_header(path) and file.exists():
            if not has_license_header(file.read_text(encoding="utf-8", errors="replace")):
                errors.append(
                    f"{name}: missing or altered Apache 2.0 license header; "
                    "copy the one in platform/pal/platform.go"
                )
    return errors


def filter_needs_header(paths: list[str]) -> list[str]:
    return [name for name in paths if needs_license_header(PurePosixPath(name))]


def main() -> int:
    if sys.argv[1:] == ["--needs-header"]:
        paths = [name for name in sys.stdin.read().split("\0") if name]
        sys.stdout.write("".join(name + "\0" for name in filter_needs_header(paths)))
        return 0
    errors = check(ROOT)
    for error in errors:
        print(error, file=sys.stderr)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
