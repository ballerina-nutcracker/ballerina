import email.message
import ssl
import tempfile
import unittest
import urllib.error
from pathlib import Path
from unittest import mock

import check_doc_links


class CheckDocLinksTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)

    def write(self, name, content):
        path = Path(self.tmp.name) / name
        path.write_text(content, encoding="utf-8")
        return path

    def targets(self, content):
        return [link.target for link in check_doc_links.extract_links(self.write("doc.md", content))]

    def test_link_destination_with_balanced_parentheses(self):
        self.assertEqual(self.targets("[doc](guide(v2).md)\n"), ["guide(v2).md"])

    def test_angle_bracket_link_destination(self):
        self.assertEqual(self.targets("[doc](<my guide.md>)\n"), ["my guide.md"])

    def test_autolink_is_extracted(self):
        self.assertEqual(self.targets("See <https://example.com/a>.\n"), ["https://example.com/a"])

    def test_image_nested_in_link_is_extracted(self):
        self.assertEqual(
            self.targets("[![Build](https://example.com/badge.svg)](https://example.com/ci)\n"),
            ["https://example.com/badge.svg", "https://example.com/ci"],
        )

    def code_paths(self, content):
        tracked = ["README.md", "runtime/runtime.go", "doc/lang/subset1.md", ".github/scripts/check.py"]
        return check_doc_links.extract_code_paths([self.write("doc.md", content)], tracked)

    def test_code_paths_are_extracted(self):
        cases = {
            "`runtime/gone.go`": "runtime/gone.go",
            "`runtime/internal/`": "runtime/internal/",
            "`.github/scripts/gone.py`": ".github/scripts/gone.py",
            "`runtime/gone.go:12`": "runtime/gone.go",
            "`runtime/gone.go:12-20`": "runtime/gone.go",
            "[`runtime/gone.go`](x.md)": "runtime/gone.go",
        }
        for content, expected in cases.items():
            with self.subTest(content=content):
                self.assertEqual([link.target for link in self.code_paths(content)], [expected])

    def test_code_spans_are_paired_per_block(self):
        cases = {
            "wrapped span": ("Run `make\nF=x` and read `runtime/gone.go`.\n", 2),
            "wrapped span in a list item": ("- Run `make\n  F=x` and read `runtime/gone.go`.\n", 2),
            "escaped backtick": ("Type \\` to quote; see `runtime/gone.go`.\n", 1),
            "padded span": ("See ` runtime/gone.go ` here.\n", 1),
            "padded double-backtick span": ("See `` runtime/gone.go `` here.\n", 1),
            "unpaired backticks": ("A `` run; see `runtime/gone.go`.\n", 1),
            "unpaired backtick in the previous item": ("- a ` b\n- `runtime/gone.go`\n", 2),
            "unpaired backtick in the previous table row": ("| a ` b |\n| `runtime/gone.go` |\n", 2),
            "indented continuation line": ("Read\n    `runtime/gone.go`.\n", 2),
            "paragraph in a list item": ("- item\n\n  - nested\n\n    `runtime/gone.go`\n", 5),
            "paragraph after a list item": ("1. item\n\n   `runtime/gone.go`\n", 3),
            "setext underline of equals signs": ("Title ` a\n===\n`runtime/gone.go`\n", 3),
            "setext underline of hyphens": ("Title ` a\n---\n`runtime/gone.go`\n", 3),
            "thematic break": ("Text ` a\n***\n`runtime/gone.go`\n", 3),
            "spaced thematic break": ("Text ` a\n* * *\n`runtime/gone.go`\n", 3),
            "heading": ("Text ` a\n# `runtime/gone.go`\n", 2),
            "fenced code": ("Text ` a\n```\n```\n`runtime/gone.go`\n", 4),
            "block quote": ("Text ` a\n> `runtime/gone.go`\n", 2),
            "nested block quote": ("> Text ` a\n> > `runtime/gone.go`\n", 2),
            "empty line in a block quote": ("> Text ` a\n>\n> `runtime/gone.go`\n", 3),
            "list item in a block quote": ("> Text ` a\n> - `runtime/gone.go`\n", 2),
            "wrapped span in a block quote": ("> Run `make\n> F=x` and read `runtime/gone.go`.\n", 2),
            "wrapped span in a block quote in a list item": ("- > Run `make\n  > F=x` and read `runtime/gone.go`.\n", 2),
            "lazy continuation of a block quote": ("> Run `make\nF=x` and read `runtime/gone.go`.\n", 2),
            "html block": ("Text ` a\n<div>\n`runtime/gone.go`\n", 3),
            "html closing tag": ("Text ` a\n</details>\n`runtime/gone.go`\n", 3),
            "html comment": ("Text ` a\n<!-- note -->\n`runtime/gone.go`\n", 3),
            "inline html": ("Run `make\n<b>F=x</b>` and read `runtime/gone.go`.\n", 2),
            "table row without outer pipes": ("a | b\n--- | ---\nc ` d | e\nf | `runtime/gone.go`\n", 4),
            "table row without outer pipes below a header with them": ("| a | b |\n|---|---|\nc ` d | e\nf | `runtime/gone.go`\n", 4),
            "table header after a paragraph": ("Text ` a\n`runtime/gone.go` | b\n--- | ---\n", 2),
        }
        for name, (content, line) in cases.items():
            with self.subTest(name):
                self.assertEqual(
                    [(link.line, link.target) for link in self.code_paths(content)], [(line, "runtime/gone.go")]
                )

    def test_ambiguous_code_is_not_a_path(self):
        cases = [
            "runtime/gone.go",
            "`doc/lang/subset<N>.md`",
            "`doc/lang/subset*.md`",
            "`doc/lang/subset{1,2}.md`",
            "`doc/lang/subset1..9/`",
            "`runtime/...`",
            "`./runtime/...`",
            "`go run runtime/gone.go`",
            "`runtime/debug`",
            "`runtime/debug.Stack`",
            "`github.com/org/repo/runtime/gone.go`",
            "`native/gone.go`",
            "`../runtime/gone.go`",
            "```\n`runtime/gone.go`\n```",
            "Text\n\n    `runtime/gone.go`\n",
            "- item\n\n      `runtime/gone.go`\n",
        ]
        for content in cases:
            with self.subTest(content=content):
                self.assertEqual(self.code_paths(content), [])

    def check_code_path(self, target):
        link = check_doc_links.Link(self.write("doc.md", ""), 1, target)
        return check_doc_links.check_code_paths([link])

    def test_missing_code_path_is_an_error(self):
        errors = self.check_code_path(".github/scripts/gone.py")
        self.assertEqual(len(errors), 1)
        self.assertIn("doc.md:1: .github/scripts/gone.py: no such file", errors[0])

    def test_code_path_resolves_from_root_or_document(self):
        (Path(self.tmp.name) / "lib").mkdir()
        self.write("lib/local.bal", "")
        for target in [".github/scripts/check_doc_links.py", ".github/scripts/", "lib/local.bal"]:
            with self.subTest(target=target):
                self.assertEqual(self.check_code_path(target), [])

    def test_git_ignored_code_path_is_not_an_error(self):
        self.assertEqual(self.check_code_path("corpus/gone/target/"), [])

    def test_links_in_code_are_ignored(self):
        self.assertEqual(self.targets("`[a](x.md)` and `<https://example.com>`\n"), [])

    def test_shorter_fence_does_not_close_longer_fence(self):
        content = "````\n```\n[example](missing.md)\n```\n````\n[real](real.md)\n"
        self.assertEqual(self.targets(content), ["real.md"])

    def test_fence_with_trailing_text_does_not_close_fence(self):
        content = "```\n``` not a close\n[example](missing.md)\n```\n[real](real.md)\n"
        self.assertEqual(self.targets(content), ["real.md"])

    def test_setext_headings_are_anchors(self):
        path = self.write("doc.md", "Overview\n========\n\nDetails here\n---\n")
        self.assertTrue({"overview", "details-here"} <= check_doc_links.markdown_anchors(path))

    def test_thematic_break_after_blank_line_is_not_a_heading(self):
        path = self.write("doc.md", "Text\n\n---\n")
        self.assertEqual(check_doc_links.markdown_anchors(path), set())

    def test_cloudflare_challenge_is_treated_as_reachable(self):
        headers = email.message.Message()
        headers["cf-mitigated"] = "challenge"
        challenge = urllib.error.HTTPError("https://example.com", 403, "Forbidden", headers, None)
        with mock.patch("urllib.request.urlopen", side_effect=challenge):
            self.assertIsNone(check_doc_links.fetch_page("https://example.com").error)

    def test_plain_forbidden_is_an_error(self):
        forbidden = urllib.error.HTTPError("https://example.com", 403, "Forbidden", email.message.Message(), None)
        with mock.patch("urllib.request.urlopen", side_effect=forbidden):
            self.assertEqual(check_doc_links.fetch_page("https://example.com").error, "HTTP 403")

    def test_request_errors_are_reported(self):
        failures = [UnicodeEncodeError("ascii", "é", 0, 1, "ordinal not in range"), ssl.SSLError("bad record")]
        for failure in failures:
            with (
                self.subTest(failure=type(failure).__name__),
                mock.patch("urllib.request.urlopen", side_effect=failure),
                mock.patch("time.sleep"),
            ):
                error = check_doc_links.fetch_page("https://example.com/café").error
                self.assertTrue(error.startswith("request failed"))


if __name__ == "__main__":
    unittest.main()
