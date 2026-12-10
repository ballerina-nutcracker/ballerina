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

"""Restricts the dependencies between lang libraries to lang.__internal.

A lang library (lib/langlibs/ballerina/lang.<x>) may depend on lang.__internal,
which is compiled first, and on no other lang library; lang.__internal itself
depends on none. Lang libraries are compiled in a fixed order rather than in
dependency order, so any other dependency between them would make that order
matter. This scans every .bal file of every lang library and reports each
import of another lang library other than lang.__internal, and each qualified
reference (`<prefix>:<name>`, the prefix optionally quoted, as in
`'object:Iterable`) whose prefix is such a library's module prefix and is not
bound by an import of lang.__internal or of a module that is not a lang
library. Comments, documentation lines, the field names of mapping
constructors and the literal text in strings and templates are ignored.
Template interpolation expressions are scanned as code.

Usage (from the repo root):
  python3 .github/scripts/check_langlib_deps.py [ROOT]

ROOT defaults to lib/langlibs/ballerina. Exits with status 1 if any disallowed dependency
is found.
"""

import re
import sys
from pathlib import Path

ROOT = "lib/langlibs/ballerina"
INTERNAL = "lang.__internal"

# The module prefixes of lang libraries that are predeclared by the language
# (spec section "Predeclared module prefixes") or are internal lang libraries.
# Lang libraries found under ROOT are added to these.
KNOWN_LANGLIB_PREFIXES = {
    "boolean", "decimal", "error", "float", "function", "future", "int", "map",
    "object", "regexp", "stream", "string", "table", "transaction", "typedesc",
    "xml", "value", "array", "runtime", "query", "__internal",
}

IMPORT_RE = re.compile(
    r"(?<![\w'.])import\s+(?:('?\w+)\s*/\s*)?"
    r"('?\w+(?:\s*\.\s*'?\w+)*)(?:\s+as\s+('?\w+))?\s*;"
)
# A prefix may follow the `...` of a spread, but no other `.`.
QUALIFIED_RE = re.compile(r"(?:(?<=\.\.\.)|(?<![\w'.$]))'?([A-Za-z_]\w*):'?[A-Za-z_]\w*")


def module_prefix(module_name):
    """Returns the default prefix of a module, the last component of its name."""
    return module_name.rsplit(".", 1)[-1].lstrip("'")


def follows_regex_keyword(chunks):
    """Checks the preceding token in masked source for the re keyword."""
    suffix = ""
    for chunk in reversed(chunks):
        if not suffix:
            chunk = chunk.rstrip()
        suffix = chunk[-3:] + suffix
        if len(suffix) >= 3:
            break
    return re.search(r"(?<![\w'])re$", suffix) is not None


def strip_comments_and_strings(text):
    """Returns text with comments, documentation lines and the contents of string
    literals and template text replaced by spaces, preserving interpolation
    expressions and newlines."""
    out = []
    i = 0
    n = len(text)
    line_start = True
    # Strings denote template text. Integers track nested braces in an interpolation.
    template_stack = []
    while i < n:
        c = text[i]
        in_template = bool(template_stack) and isinstance(template_stack[-1], str)
        if line_start and not in_template:
            j = i
            while j < n and text[j] in " \t":
                j += 1
            if j < n and text[j] == "#":
                # A documentation line.
                end = text.find("\n", j)
                end = n if end < 0 else end
                out.append(text[i:j] + " " * (end - j))
                i = end
                line_start = False
                continue
        line_start = False
        if c == "\n":
            out.append(c)
            i += 1
            line_start = True
        elif in_template:
            if c == "`":
                template_stack.pop()
                out.append(c)
            elif (template_stack[-1] != "template" and c == "\\" and i + 1 < n
                  and text[i + 1] not in "\n`" and not text.startswith("${", i + 1)):
                # A regex escape: the escaped character is literal text.
                out.append("  ")
                i += 2
                continue
            elif template_stack[-1] == "regex" and c == "[":
                template_stack[-1] = "regex class"
                out.append(" ")
            elif template_stack[-1] == "regex class" and c == "]":
                template_stack[-1] = "regex"
                out.append(" ")
            elif template_stack[-1] != "regex class" and text.startswith("${", i):
                template_stack.append(0)
                out.append("${")
                i += 2
                continue
            else:
                out.append(" ")
            i += 1
        elif text.startswith("//", i):
            end = text.find("\n", i)
            end = n if end < 0 else end
            out.append(" " * (end - i))
            i = end
        elif c == "`":
            template_stack.append("regex" if follows_regex_keyword(out) else "template")
            out.append(c)
            i += 1
        elif c == '"':
            out.append(c)
            i += 1
            while i < n and text[i] != c:
                if text[i] == "\\" and i + 1 < n:
                    out.append("  " if text[i + 1] != "\n" else " \n")
                    i += 2
                    continue
                out.append("\n" if text[i] == "\n" else " ")
                i += 1
            if i < n:
                out.append(c)
                i += 1
        else:
            if template_stack:
                if c == "{":
                    template_stack[-1] += 1
                elif c == "}":
                    if template_stack[-1] == 0:
                        template_stack.pop()
                    else:
                        template_stack[-1] -= 1
            out.append(c)
            i += 1
    return "".join(out)


# The tokens after which `{` opens a mapping constructor rather than a block.
MAPPING_OPENER_RE = re.compile(r"(?:[=(\[,:]|(?<![\w'])return)\s*$")
# After `=>`, `{` opens either an expression body's mapping constructor or a
# match clause's block; see is_mapping_after_arrow.
ARROW_RE = re.compile(r"=>\s*$")
FIELD_NAME_RE = re.compile(r"\s*(?:readonly\s+)?('?[A-Za-z_]\w*\s*):")
# A `let` query clause or let expression declares variables separated by
# commas, which are not mapping field separators; see LetTracker.
WORD_RE = re.compile(r"(?<![\w'])[A-Za-z_]\w*")
# A word after one of these characters or words starts an expression, so a
# `from` or `let` there opens a nested query or let expression rather than
# continuing the enclosing query.
EXPR_START_CHARS = frozenset("=([{,:?!+-*/%<>&|^~")
# A query construct type (`stream`, `map`, `table key(...)`) or an expression
# prefix such as `check` also comes right before a nested query's `from`.
EXPR_START_WORDS = frozenset([
    "in", "select", "return", "where", "collect", "do",
    "check", "checkpanic", "trap", "stream", "map", "table",
])
# The `table key` before a key specifier's `(`; see starts_expression.
TABLE_KEY_RE = re.compile(r"(?<![\w'])table\s+key\s*$")
CLAUSE_WORDS = frozenset(["where", "order", "limit", "group", "on", "outer"])
QUERY_END_WORDS = frozenset(["select", "collect", "do"])


def is_mapping_after_arrow(code, i):
    """Checks whether the `{` at offset i of masked source, which follows `=>`,
    opens a mapping constructor: a block has a `;` at its own nesting level
    unless it holds only compound statements, which have no `name:` at their
    start, whereas a mapping constructor never has one."""
    depth = 0
    for c in code[i + 1:]:
        if c in "([{":
            depth += 1
        elif c in ")]}":
            if depth == 0:
                return True
            depth -= 1
        elif c == ";" and depth == 0:
            return False
    return True


class LetTracker:
    """Tracks, for one bracket level, the queries and `let` declaration lists
    open at that level. Each frame is [kind, flag]: ["query", whether its next
    `in` belongs to a `from` or `join`] or ["let", whether it is a let
    expression rather than a let clause]."""

    def __init__(self):
        self.frames = []

    def in_let(self):
        return any(kind == "let" for kind, _ in self.frames)

    def _close_let_clauses(self):
        while self.frames and self.frames[-1] == ["let", False]:
            self.frames.pop()

    def word(self, word, expr_start):
        frames = self.frames
        if word in ("from", "join"):
            if word == "from" and expr_start:
                frames.append(["query", True])
                return
            self._close_let_clauses()
            if frames and frames[-1][0] == "query":
                frames[-1][1] = True
        elif word == "let":
            if expr_start or not frames:
                frames.append(["let", True])
                return
            self._close_let_clauses()
            frames.append(["let", False])
        elif word == "in":
            if frames and frames[-1][0] == "query" and frames[-1][1]:
                frames[-1][1] = False
            elif frames and frames[-1] == ["let", True]:
                frames.pop()
        elif word in QUERY_END_WORDS:
            self._close_let_clauses()
            if frames and frames[-1][0] == "query":
                frames.pop()
        elif word in CLAUSE_WORDS and not expr_start:
            self._close_let_clauses()


def starts_expression(code, i):
    """Checks whether the word at offset i of masked source starts an
    expression."""
    j = i - 1
    while j >= 0 and code[j].isspace():
        j -= 1
    if j < 0:
        return True
    if code[j] in EXPR_START_CHARS:
        return True
    if code[j] == ")":
        # A query after `table key(k)`: find the key specifier's `(`.
        depth = 0
        while j >= 0:
            if code[j] == ")":
                depth += 1
            elif code[j] == "(":
                depth -= 1
                if depth == 0:
                    break
            j -= 1
        return TABLE_KEY_RE.search(code, max(0, j - 32), max(0, j)) is not None
    prev = re.search(r"(?<![\w'])[A-Za-z_]\w*$", code[max(0, j - 15):j + 1])
    return prev is not None and prev.group() in EXPR_START_WORDS


def mapping_field_names(code):
    """Returns the spans in masked source of the field names of the specific
    fields of mapping constructors, each with its `:`, so that the `name:` of a
    field such as `{value:x}` is not taken for a module prefix."""
    spans = []
    # One entry per open bracket: (whether it is a mapping constructor's brace,
    # the queries and `let` lists open at its level).
    stack = []
    word_end = 0
    for i, c in enumerate(code):
        if i >= word_end and stack:
            word = WORD_RE.match(code, i)
            if word:
                word_end = word.end()
                stack[-1][1].word(word.group(), starts_expression(code, i))
                continue
        if c in "([":
            stack.append((False, LetTracker()))
        elif c == "{":
            if ARROW_RE.search(code, max(0, i - 64), i):
                mapping = is_mapping_after_arrow(code, i)
            else:
                mapping = MAPPING_OPENER_RE.search(code, max(0, i - 64), i) is not None
            stack.append((mapping, LetTracker()))
        elif c in ")]}":
            if stack:
                stack.pop()
            continue
        elif c != "," or not stack:
            continue
        if stack[-1][0] and not stack[-1][1].in_let():
            field = FIELD_NAME_RE.match(code, i + 1)
            if field:
                spans.append((field.start(1), field.end()))
    return spans


def langlib_name(org, name):
    """Returns the lang library an import refers to, or None if it refers to
    another module."""
    name = re.sub(r"[\s']", "", name)
    if org.lstrip("'") != "ballerina" or not name.startswith("lang."):
        return None
    return "lang." + module_prefix(name)


def find_dependencies(module_name, text, langlib_prefixes):
    """Returns (line, referenced module, source text) for each disallowed use
    of another lang library in the source text of module_name."""
    module_name = "lang." + module_prefix(module_name)
    own_prefix = module_prefix(module_name)
    code = strip_comments_and_strings(text)
    # Prefixes bound by an allowed import: of lang.__internal, or of a module
    # that is not a lang library.
    allowed_prefixes = set()
    found = []
    for imp in IMPORT_RE.finditer(code):
        org = imp.group(1) or "ballerina"
        name = re.sub(r"\s+", "", imp.group(2))
        imported = langlib_name(org, name)
        if imported == module_name:
            continue
        if imported is None or (imported == INTERNAL and module_name != INTERNAL):
            alias = imp.group(3) or module_prefix(name)
            allowed_prefixes.add(alias.lstrip("'"))
            continue
        lineno = code.count("\n", 0, imp.start()) + 1
        found.append((lineno, imported, imp.group().strip()))
    others = {p for p in langlib_prefixes if p != own_prefix} - allowed_prefixes
    references = IMPORT_RE.sub(lambda imp: re.sub(r"[^\n]", " ", imp.group()), code)
    # Mask field names before matching, so that `n:` in `{n:value:count(1)}`
    # cannot consume the start of `value:count`.
    masked = list(references)
    for start, end in mapping_field_names(references):
        masked[start:end] = re.sub(r"[^\n]", " ", references[start:end])
    references = "".join(masked)
    for match in QUALIFIED_RE.finditer(references):
        prefix = match.group(1)
        if prefix in others:
            lineno = references.count("\n", 0, match.start()) + 1
            found.append((lineno, "lang." + prefix, match.group(0)))
    return sorted(found)


def check(root):
    """Returns the error messages for every lang library under root."""
    root = Path(root)
    modules = sorted(p for p in root.glob("lang.*") if p.is_dir())
    prefixes = KNOWN_LANGLIB_PREFIXES | {module_prefix(m.name) for m in modules}
    errors = []
    for module in modules:
        for path in sorted(module.rglob("*.bal")):
            text = path.read_text(encoding="utf-8")
            for lineno, ref_module, ref in find_dependencies(module.name, text, prefixes):
                errors.append(f"{path}:{lineno}: {module.name} depends on lang library {ref_module} ({ref})")
    return errors


def main(argv):
    root = argv[1] if len(argv) > 1 else ROOT
    errors = check(root)
    for error in errors:
        print(error, file=sys.stderr)
    if errors:
        print("a lang library may depend only on lang.__internal, and lang.__internal on "
              "no lang library", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
