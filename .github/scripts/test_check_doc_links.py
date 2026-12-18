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

    def test_repeated_heading_ids_skip_ids_already_used(self):
        anchors = check_doc_links.markdown_text_anchors("# Foo\n# Foo\n# Foo-1\n# Foo\n")
        self.assertEqual(anchors, {"foo", "foo-1", "foo-1-1", "foo-2"})

    def test_html_anchors_accept_either_quote_style(self):
        anchors = check_doc_links.markdown_text_anchors("<a name='api'></a>\n<a id=\"Usage\"></a>\n")
        self.assertEqual(anchors, {"api", "usage"})

    def test_html_anchor_attributes_are_parsed_like_html(self):
        content = "<a id = \"spaced\"></a>\n<a title=\" id='fake'\"></a>\n<a name=\"api\" id=\"usage\"></a>\n"
        self.assertEqual(check_doc_links.markdown_text_anchors(content), {"spaced", "api", "usage"})

    def test_html_ids_on_any_element_are_anchors(self):
        self.write("guide.md", '<h2 id="x">Title</h2>\n')
        base = "https://github.com/ballerina-nutcracker/ballerina/blob/main"
        doc = self.write("doc.md", f"[a](guide.md#x)\n[b]({base}/guide.md#x)\n")
        with mock.patch.object(check_doc_links, "REPO_ROOT", Path(self.tmp.name)):
            self.assertEqual(check_doc_links.check_local_links(check_doc_links.extract_links(doc)), [])

    def test_html_anchors_ignore_attributes_ending_in_id(self):
        anchors = check_doc_links.markdown_text_anchors(
            "<a name='api' data-id='tracking'></a>\n<a data-name=\"x\" id=\"Usage\"></a>\n"
        )
        self.assertEqual(anchors, {"api", "usage"})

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


    def test_own_repo_links_are_checked_against_the_checkout(self):
        self.write("guide.md", "# Getting started\n")
        Path(self.tmp.name, "docs").mkdir()
        base = "https://github.com/ballerina-nutcracker/ballerina"
        doc = self.write(
            "doc.md",
            f"[a]({base}/blob/main/guide.md#getting-started)\n"
            f"[b]({base}/tree/main/docs)\n"
            f"[c]({base}/blob/main/guide.md?plain=1#L3)\n"
            f"[d]({base}/blob/main/missing.md)\n"
            f"[e]({base}/blob/main/guide.md#no-such-heading)\n"
            f"[f]({base}/blob/main/guide.md#user-content-getting-started)\n",
        )
        links = check_doc_links.extract_links(doc)
        with (
            mock.patch.object(check_doc_links, "REPO_ROOT", Path(self.tmp.name)),
            mock.patch("urllib.request.urlopen") as urlopen,
        ):
            errors = check_doc_links.check_local_links(links) + check_doc_links.check_external_links(links)
        urlopen.assert_not_called()
        self.assertEqual(len(errors), 2)
        self.assertIn("missing.md: file not found", errors[0])
        self.assertIn("no heading or anchor 'no-such-heading'", errors[1])

    def test_own_repo_markdown_extension_fragments_are_checked(self):
        self.write("guide.markdown", "# Getting started\n")
        base = "https://github.com/ballerina-nutcracker/ballerina/blob/main"
        doc = self.write("doc.md", f"[a]({base}/guide.markdown#getting-started)\n[b]({base}/guide.markdown#missing)\n")
        with mock.patch.object(check_doc_links, "REPO_ROOT", Path(self.tmp.name)):
            errors = check_doc_links.check_local_links(check_doc_links.extract_links(doc))
        self.assertEqual(len(errors), 1)
        self.assertIn("no heading or anchor 'missing'", errors[0])

    def test_own_repo_encoded_line_fragment_is_accepted(self):
        url = "https://github.com/ballerina-nutcracker/ballerina/blob/main/guide.md#L1%2DL2"
        self.assertEqual(check_doc_links.local_target(url), "/guide.md")

    def test_own_repo_encoded_user_content_prefix_is_dropped(self):
        self.write("guide.md", '# Overview\n<a name="a%41"></a>\n')
        base = "https://github.com/ballerina-nutcracker/ballerina/blob/main"
        doc = self.write("doc.md", f"[a]({base}/guide.md#%75ser-content-overview)\n[b]({base}/guide.md#user-content-a%2541)\n")
        with mock.patch.object(check_doc_links, "REPO_ROOT", Path(self.tmp.name)):
            self.assertEqual(check_doc_links.check_local_links(check_doc_links.extract_links(doc)), [])

    def test_other_branches_of_own_repo_are_external(self):
        url = "https://github.com/ballerina-nutcracker/ballerina/blob/v0.7.0/README.md"
        self.assertIsNone(check_doc_links.local_target(url))

    def test_github_blob_urls_map_to_raw(self):
        cases = {
            "https://github.com/o/r/blob/master/docs/spec/spec.md": "https://raw.githubusercontent.com/o/r/master/docs/spec/spec.md",
            "https://github.com/o/r/blob/main/a.bal?plain=1": "https://raw.githubusercontent.com/o/r/main/a.bal",
            "https://github.com/o/r/tree/main/docs": None,
            "https://github.com/o/r/issues/1": None,
            "https://example.com/o/r/blob/main/a.md": None,
        }
        for url, raw in cases.items():
            with self.subTest(url=url):
                self.assertEqual(check_doc_links.github_raw_url(url), raw)

    def test_github_markdown_fragment_is_checked_against_raw_headings(self):
        response = fake_response("text/plain; charset=utf-8", b"# Spec\n## 2. Console IO\n")
        with mock.patch("urllib.request.urlopen", return_value=response) as urlopen:
            page = check_doc_links.fetch_page("https://github.com/o/r/blob/master/spec.md")
        self.assertEqual(urlopen.call_args.args[0].full_url, "https://raw.githubusercontent.com/o/r/master/spec.md")
        url = "https://github.com/o/r/blob/master/spec.md"
        self.assertTrue(check_doc_links.fragment_exists(url, "2-console-io", page))
        self.assertTrue(check_doc_links.fragment_exists(url, "L10", page))
        self.assertTrue(check_doc_links.fragment_exists(url, "user-content-2-console-io", page))
        self.assertFalse(check_doc_links.fragment_exists(url, "3-files", page))

    def test_github_raw_markdown_heading_ignores_underscore_emphasis(self):
        url = "https://github.com/o/r/blob/main/guide.md"
        doc = self.write(
            "doc.md",
            f"[overview]({url}#overview)\n"
            f"[details]({url}#details)\n"
            f"[emphasized identifier]({url}#some_name-1)\n"
            f"[identifier]({url}#some_name)\n"
            f"[code]({url}#_literal_)\n"
            f"[escaped]({url}#_escaped_)\n",
        )
        response = fake_response(
            "text/plain; charset=utf-8",
            b"# _Overview_\n## __Details__\n## some_name\n## _some_name_\n## `_literal_`\n## \\_escaped_\n",
        )
        with mock.patch("urllib.request.urlopen", return_value=response):
            self.assertEqual(check_doc_links.check_external_links(check_doc_links.extract_links(doc)), [])

    def test_heading_with_long_underscore_run_is_slugged(self):
        heading = "_private" + "_" * 40 + "x"
        self.assertEqual(check_doc_links.markdown_text_anchors(f"## {heading}\n"), {heading})

    def test_raw_non_markdown_body_is_not_read(self):
        response = fake_response("application/octet-stream", b"\0" * 16)
        with mock.patch("urllib.request.urlopen", return_value=response):
            page = check_doc_links.fetch_page("https://github.com/o/r/blob/main/big.bin")
        response.read.assert_not_called()
        self.assertIsNone(page.error)
        self.assertTrue(check_doc_links.fragment_exists("https://github.com/o/r/blob/main/big.bin", "L3", page))

    def test_raw_not_found_falls_back_to_github(self):
        missing = urllib.error.HTTPError("https://raw.githubusercontent.com", 404, "Not Found", email.message.Message(), None)
        tree = fake_response("text/html", b'<div id="readme"></div>')
        with mock.patch("urllib.request.urlopen", side_effect=[missing, tree]) as urlopen:
            page = check_doc_links.fetch_page("https://github.com/o/r/blob/main/Doc")
        self.assertEqual(
            [call.args[0].full_url for call in urlopen.call_args_list],
            ["https://raw.githubusercontent.com/o/r/main/Doc", "https://github.com/o/r/blob/main/Doc"],
        )
        self.assertIsNone(page.error)
        self.assertIn("readme", page.anchors)

    def test_missing_github_file_is_reported(self):
        missing = urllib.error.HTTPError("https://example.com", 404, "Not Found", email.message.Message(), None)
        with mock.patch("urllib.request.urlopen", side_effect=missing):
            self.assertEqual(check_doc_links.fetch_page("https://github.com/o/r/blob/main/gone.md").error, "HTTP 404")

    def test_server_errors_are_retried_with_backoff(self):
        unavailable = urllib.error.HTTPError("https://example.com", 503, "Unavailable", email.message.Message(), None)
        response = fake_response("text/plain", b"")
        with (
            mock.patch("urllib.request.urlopen", side_effect=[unavailable, unavailable, response]),
            mock.patch("time.sleep") as sleep,
        ):
            self.assertIsNone(check_doc_links.fetch_page("https://example.com").error)
        delays = [call.args[0] for call in sleep.call_args_list]
        self.assertEqual(len(delays), 2)
        self.assertTrue(2 <= delays[0] <= 4 and 4 <= delays[1] <= 8, delays)

    def test_invalid_non_ascii_retry_after_is_ignored(self):
        self.assertIsNone(check_doc_links.retry_after_seconds("²"))

    def test_retry_after_is_honoured(self):
        headers = email.message.Message()
        headers["Retry-After"] = "7"
        limited = urllib.error.HTTPError("https://example.com", 429, "Too Many Requests", headers, None)
        with (
            mock.patch("urllib.request.urlopen", side_effect=[limited, fake_response("text/plain", b"")]),
            mock.patch("time.sleep") as sleep,
        ):
            self.assertIsNone(check_doc_links.fetch_page("https://example.com").error)
        sleep.assert_called_once_with(7.0)

    def test_persistent_server_error_is_reported_after_all_attempts(self):
        unavailable = urllib.error.HTTPError("https://example.com", 503, "Unavailable", email.message.Message(), None)
        with (
            mock.patch("urllib.request.urlopen", side_effect=unavailable) as urlopen,
            mock.patch("time.sleep"),
        ):
            self.assertEqual(check_doc_links.fetch_page("https://example.com").error, "HTTP 503")
        self.assertEqual(urlopen.call_count, check_doc_links.FETCH_ATTEMPTS)

    def test_not_found_is_not_retried(self):
        missing = urllib.error.HTTPError("https://example.com", 404, "Not Found", email.message.Message(), None)
        with mock.patch("urllib.request.urlopen", side_effect=missing) as urlopen, mock.patch("time.sleep"):
            self.assertEqual(check_doc_links.fetch_page("https://example.com").error, "HTTP 404")
        urlopen.assert_called_once()


def fake_response(content_type, body):
    response = mock.MagicMock()
    response.__enter__.return_value = response
    response.headers = {"Content-Type": content_type}
    response.read.return_value = body
    return response


if __name__ == "__main__":
    unittest.main()
