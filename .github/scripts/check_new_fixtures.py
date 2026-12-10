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

"""Checks the directory and name of language fixtures added since a base ref.

A fixture added under corpus/bal/subset<N>/ must go in the highest numbered
subset, even when it covers a feature of an earlier one, and numbers in its
filename must not have leading zeros. Only files added between the merge base
and HEAD are checked, so edited and renamed fixtures are not reported.

The highest subset is the one in HEAD, so a change that creates a new subset
must put all of its added fixtures there. corpus/lib has its own numbering and
is not checked.

Usage (from the repo root):
  python3 .github/scripts/check_new_fixtures.py BASE

Exits with status 1 if a fixture is misplaced or misnamed.
"""

from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path

ROOT = "corpus/bal"
SUBSET = re.compile(rf"{ROOT}/subset(\d+)")
FIXTURE = re.compile(rf"{ROOT}/subset(\d+)/(?:.*/)?([^/]+)\.bal")
LEADING_ZERO = re.compile(r"(?<!\d)0\d")


def git_paths(repo: Path, *arguments: str) -> list[str]:
    result = subprocess.run(
        ["git", *arguments], cwd=repo, stdout=subprocess.PIPE, encoding="utf-8", check=True
    )
    return [path for path in result.stdout.split("\0") if path]


def added_paths(repo: Path, base: str) -> list[str]:
    # -l0 lifts the rename limit, past which the renames of a large move are listed as additions.
    return git_paths(
        repo, "diff", "-z", "--name-only", "--diff-filter=A", "-M", "-l0",
        f"{base}...HEAD", "--", ROOT,
    )


def highest_subset(repo: Path) -> int:
    directories = git_paths(repo, "ls-tree", "-z", "-d", "--name-only", "HEAD", f"{ROOT}/")
    return max(int(match[1]) for path in directories if (match := SUBSET.fullmatch(path)))


def violations(paths: list[str], highest: int) -> list[str]:
    errors = []
    for path in paths:
        match = FIXTURE.fullmatch(path)
        if not match:
            continue
        if int(match[1]) < highest:
            errors.append(
                f"{path}: add new fixtures under {ROOT}/subset{highest}/, "
                "including tests for features of earlier subsets"
            )
        if LEADING_ZERO.search(match[2]):
            errors.append(f"{path}: remove the leading zeros from the numbers in the filename")
    return errors


def check(repo: Path, base: str) -> list[str]:
    paths = added_paths(repo, base)
    return violations(paths, highest_subset(repo)) if paths else []


def main(arguments: list[str]) -> int:
    if len(arguments) != 1:
        print("Usage: check_new_fixtures.py BASE", file=sys.stderr)
        return 2
    try:
        errors = check(Path.cwd(), arguments[0])
    except subprocess.CalledProcessError:
        # git has already printed the reason.
        return 2
    for error in errors:
        print(error, file=sys.stderr)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
