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

"""Restricts building syntax trees to the parser.

cst.Builder writes the flat syntax tree, and cst.NewBuilder is the only way to get one. Every
other package reads a finished cst.Unit. This scans every .go file outside cst/ and parser/ and
reports each call of NewBuilder through an import of the cst package, under its default name, an
alias or a dot import. Text in comments and string literals is ignored.

Usage (from the repo root):
  python3 .github/scripts/check_cst_builder.py [ROOT]

ROOT defaults to the current directory. Exits with status 1 if any call is found.
"""

import re
import sys
from pathlib import Path

CST_PACKAGE = "github.com/ballerina-nutcracker/ballerina/cst"
# Top-level directories whose files may call cst.NewBuilder.
ALLOWED = ("cst", "parser")
SKIPPED_DIRS = frozenset((".git", "testdata", "node_modules"))

# Comments, string literals and rune literals, in the order Go's lexer would meet them.
_NON_CODE = re.compile(
    r"//[^\n]*|/\*.*?\*/|`[^`]*`|\"(?:\\.|[^\"\\\n])*\"|'(?:\\.|[^'\\\n])*'",
    re.DOTALL,
)
_IMPORT_SPEC = re.compile(r"(?:^|[\s(])(?:(\.|_|[A-Za-z_]\w*)\s+)?\"" + re.escape(CST_PACKAGE) + r"\"")
_IMPORT_DECL = re.compile(r"\bimport\s*(\([^)]*\)|[^\n]*)")


def _blank(match: re.Match) -> str:
    """Keeps a comment or literal's newlines, so line numbers stay true, and blanks the rest."""
    text = match.group(0)
    if text.startswith('"') and text.endswith('"') and CST_PACKAGE in text:
        return text  # an import path; the import scan needs it
    return re.sub(r"[^\n]", " ", text)


def cst_names(code: str) -> list[str]:
    """Returns the names the file imports the cst package under; "." for a dot import."""
    names = []
    for decl in _IMPORT_DECL.finditer(code):
        for spec in _IMPORT_SPEC.finditer(decl.group(1)):
            name = spec.group(1) or "cst"
            if name != "_":
                names.append(name)
    return names


def calls(source: str) -> list[tuple[int, str]]:
    """Returns (line, text) for each call of cst.NewBuilder in a Go source file."""
    code = _NON_CODE.sub(_blank, source)
    found = []
    for name in cst_names(code):
        if name == ".":
            pattern = re.compile(r"(?<![\w.])NewBuilder\s*\(")
        else:
            pattern = re.compile(r"(?<![\w.])" + re.escape(name) + r"\s*\.\s*NewBuilder\b")
        for match in pattern.finditer(code):
            line = code.count("\n", 0, match.start()) + 1
            found.append((line, match.group(0)))
    return sorted(found)


def go_files(root: Path):
    for path in sorted(root.rglob("*.go")):
        parts = path.relative_to(root).parts
        if parts[0] in ALLOWED or SKIPPED_DIRS.intersection(parts[:-1]):
            continue
        yield path


def main(argv: list[str]) -> int:
    root = Path(argv[1]) if len(argv) > 1 else Path(".")
    errors = []
    for path in go_files(root):
        for line, text in calls(path.read_text(encoding="utf-8")):
            errors.append(f"{path.relative_to(root)}:{line}: {text}: only cst and parser may build a syntax tree")
    for error in errors:
        print(error, file=sys.stderr)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
