import tempfile
import unittest
from pathlib import Path

import check_langlib_deps

PREFIXES = check_langlib_deps.KNOWN_LANGLIB_PREFIXES


def deps(module, source):
    return check_langlib_deps.find_dependencies(module, source, PREFIXES)


class FindDependenciesTest(unittest.TestCase):
    def test_qualified_type_reference_is_rejected(self):
        self.assertEqual(
            deps("lang.__internal", "class C {\n    *object:Iterable;\n}\n"),
            [(2, "lang.object", "object:Iterable")],
        )

    def test_quoted_prefix_is_rejected(self):
        self.assertEqual(
            deps("lang.int", "public type T 'object:Iterable;\n"),
            [(1, "lang.object", "'object:Iterable")],
        )

    def test_qualified_function_call_is_rejected(self):
        self.assertEqual(
            deps("lang.float", "function f() returns int => value:count(1);\n"),
            [(1, "lang.value", "value:count")],
        )

    def test_import_of_lang_library_is_rejected(self):
        self.assertEqual(
            deps("lang.int", "import ballerina/lang.'object as o;\n"),
            [(1, "lang.object", "import ballerina/lang.'object as o;")],
        )

    def test_multiline_import_of_lang_library_is_rejected(self):
        source = "import\n    ballerina/lang.\n    'int as numeric;\n"
        self.assertEqual(
            deps("lang.float", source),
            [(1, "lang.int", source.strip())],
        )

    def test_import_with_quoted_lang_component_is_rejected(self):
        self.assertEqual(
            deps("lang.float", "import ballerina/'lang.'int as numeric;\n"),
            [(1, "lang.int", "import ballerina/'lang.'int as numeric;")],
        )

    def test_import_with_default_organization_is_rejected(self):
        self.assertEqual(
            deps("lang.float", "import lang.'int as numeric;\n"),
            [(1, "lang.int", "import lang.'int as numeric;")],
        )

    def test_second_import_on_the_same_line_is_rejected(self):
        source = "import ballerina/lang.__internal as internal; import ballerina/lang.'int as numeric;\n"
        self.assertEqual(
            deps("lang.float", source),
            [(1, "lang.int", "import ballerina/lang.'int as numeric;")],
        )

    def test_import_of_lang_internal_is_allowed(self):
        source = "import ballerina/lang.__internal as internal;\npublic type I internal:Iterable;\n"
        self.assertEqual(deps("lang.object", source), [])

    def test_lang_internal_prefix_is_allowed_when_imported(self):
        source = "import ballerina/lang.'__internal;\npublic type I __internal:Iterable;\n"
        self.assertEqual(deps("lang.object", source), [])

    def test_lang_internal_prefix_without_import_is_rejected(self):
        self.assertEqual(
            deps("lang.int", "public type I __internal:Iterable;\n"),
            [(1, "lang.__internal", "__internal:Iterable")],
        )

    def test_lang_internal_must_not_import_lang_libraries(self):
        self.assertEqual(
            deps("lang.__internal", "import ballerina/lang.value;\n"),
            [(1, "lang.value", "import ballerina/lang.value;")],
        )

    def test_alias_of_rejected_import_is_reported_once(self):
        source = "import ballerina/lang.'object as o;\npublic type I o:Iterable;\n"
        self.assertEqual(deps("lang.int", source), [(1, "lang.object", "import ballerina/lang.'object as o;")])

    def test_non_langlib_import_is_allowed(self):
        self.assertEqual(deps("lang.int", "import ballerina/jballerina.java;\n"), [])

    def test_own_prefix_is_allowed(self):
        self.assertEqual(deps("lang.xml", "public type E xml:Element;\n"), [])

    def test_non_langlib_prefix_is_allowed(self):
        self.assertEqual(deps("lang.int", "@java:Method {}\nfunction f() = external;\n"), [])

    def test_comments_are_ignored(self):
        source = (
            "// Uses object:Iterable.\n"
            "# Returns an `object:Iterable`.\n"
            "    # + return - a value:Cloneable\n"
            "int x = 1; // object:Iterable\n"
        )
        self.assertEqual(deps("lang.int", source), [])

    def test_string_and_template_literals_are_ignored(self):
        source = (
            'string s = "object:Iterable \\" value:x // ";\n'
            "string t = string `value:x`;\n"
            "object:Iterable? i = ();\n"
        )
        self.assertEqual(deps("lang.int", source), [(3, "lang.object", "object:Iterable")])

    def test_template_interpolations_are_scanned(self):
        source = (
            "string s = string `value:ignored ${\n"
            '    string `object:ignored ${int:toHexString(42)}` + ("}" + {x: "v"}.x)\n'
            "    + int:toHexString(43)\n"
            "}`;\n"
        )
        self.assertEqual(
            deps("lang.float", source),
            [(2, "lang.int", "int:toHexString"), (3, "lang.int", "int:toHexString")],
        )

    def test_regex_character_class_is_literal_text(self):
        source = "regexp:RegExp pattern = re `[${object:ignored}]${int:toHexString(42)}`;\n"
        self.assertEqual(deps("lang.regexp", source), [(1, "lang.int", "int:toHexString")])

    def test_escaped_backslash_ends_regex_character_class(self):
        source = "regexp:RegExp p = re `[\\\\]${int:toHexString(1)}`;\n"
        self.assertEqual(deps("lang.regexp", source), [(1, "lang.int", "int:toHexString")])

    def test_escaped_backslash_opens_regex_character_class(self):
        source = "regexp:RegExp p = re `\\\\[${object:ignored}]`;\n"
        self.assertEqual(deps("lang.regexp", source), [])

    def test_escaped_regex_bracket_is_literal_text(self):
        source = "regexp:RegExp p = re `\\[${int:toHexString(1)}\\]`;\n"
        self.assertEqual(deps("lang.regexp", source), [(1, "lang.int", "int:toHexString")])

    def test_alias_of_non_langlib_import_is_allowed(self):
        source = (
            "import ballerina/jballerina.java as value;\n"
            "@value:Method {}\n"
            "public isolated function f() = external;\n"
        )
        self.assertEqual(deps("lang.float", source), [])

    def test_mapping_field_is_not_a_prefix(self):
        source = (
            "function f(float x) returns map<float> {\n"
            "    map<float> m = {value:x, 'int:x};\n"
            "    return {readonly value:x, other: {value:x}};\n"
            "}\n"
        )
        self.assertEqual(deps("lang.float", source), [])

    def test_qualified_reference_in_mapping_field_value_is_rejected(self):
        source = "map<int> m = {count: value:count(1), n: f(1, value:count(2))};\n"
        self.assertEqual(
            deps("lang.float", source),
            [(1, "lang.value", "value:count"), (1, "lang.value", "value:count")],
        )

    def test_qualified_reference_at_block_start_is_rejected(self):
        source = "function f() returns int? {value:count(1); return ();}\n"
        self.assertEqual(deps("lang.float", source), [(1, "lang.value", "value:count")])

    def test_qualified_reference_after_spread_is_rejected(self):
        source = "map<int> m = {...value:clone({n: 1}), ... value:clone({n: 2})};\n"
        self.assertEqual(
            deps("lang.float", source),
            [(1, "lang.value", "value:clone"), (1, "lang.value", "value:clone")],
        )

    def test_member_access_is_not_a_prefix(self):
        self.assertEqual(deps("lang.float", "int x = r.value:y;\n"), [])

    def test_mapping_after_expression_body_arrow_is_not_a_prefix(self):
        source = "function f(float x) returns map<float> => {value:x};\n"
        self.assertEqual(deps("lang.float", source), [])

    def test_qualified_reference_at_match_clause_block_start_is_rejected(self):
        source = "function f(int v) {\n    match v {\n        1 => {value:count(1);}\n    }\n}\n"
        self.assertEqual(deps("lang.float", source), [(3, "lang.value", "value:count")])

    def test_qualified_reference_right_after_mapping_field_name_is_rejected(self):
        source = "map<int> m = {n:value:count(1)};\n"
        self.assertEqual(deps("lang.float", source), [(1, "lang.value", "value:count")])

    def test_qualified_reference_after_let_clause_comma_in_mapping_is_rejected(self):
        source = (
            "map<int[]> m = {xs: from int x in [1]\n"
            "    let int y = x, int:Signed8 z = 1\n"
            "    select y + z, n: 1};\n"
        )
        self.assertEqual(deps("lang.float", source), [(2, "lang.int", "int:Signed8")])

    def test_qualified_reference_after_let_expression_comma_in_mapping_is_rejected(self):
        source = "map<int> m = {n: let int y = 1, int:Signed8 z = 1 in y + z, value:2};\n"
        self.assertEqual(deps("lang.float", source), [(1, "lang.int", "int:Signed8")])

    def test_qualified_reference_after_nested_query_in_let_clause_is_rejected(self):
        source = (
            "map<int[]> m = {xs: from int x in [1]\n"
            "    let int[] ys = from int a in [x] select a, int:Signed8 z = 1\n"
            "    select z, n: [1]};\n"
        )
        self.assertEqual(deps("lang.float", source), [(2, "lang.int", "int:Signed8")])

    def test_qualified_reference_after_nested_let_expression_in_let_is_rejected(self):
        source = (
            "map<int[]> m = {xs: from int x in [1]\n"
            "    let int y = let int a = 1 in a, int:Signed8 z = 1\n"
            "    select y + z, n: [1]};\n"
            "map<int> n = {n: let int y = let int a = 1 in a, int:Signed8 z = 1 in y + z, value:2};\n"
        )
        self.assertEqual(
            deps("lang.float", source),
            [(2, "lang.int", "int:Signed8"), (4, "lang.int", "int:Signed8")],
        )

    def test_mapping_field_after_query_with_clauses_is_not_a_prefix(self):
        source = (
            "map<int[]> m = {xs: from int x in [1] let int y = x where y > 0\n"
            "    let int z = y order by z select z, value:[1]};\n"
        )
        self.assertEqual(deps("lang.float", source), [])

    def test_mapping_field_after_query_with_construct_type_is_not_a_prefix(self):
        # A `let` clause in a query after `check`, `stream` or `table key(k)`
        # belongs to that query, so the later `value:` is still a field name.
        for query in (
            "check from var x in xs let int y = x select y",
            "checkpanic from var x in xs let int y = x select y",
            "trap from var x in xs let int y = x select y",
            "stream from var x in xs let int y = x select y",
            "map from var x in xs let string y = x.toString() select [y, x]",
            "table key(k) from var r in rs let int y = r.k select r",
            "table key(k, j) from var r in rs let int y = r.k select r",
        ):
            with self.subTest(query=query):
                source = f"map<any> m = {{a: {query}, value:xs}};\n"
                self.assertEqual(deps("lang.float", source), [])

    def test_qualified_reference_after_construct_type_query_let_is_rejected(self):
        # The `let` list of such a query still suspends field-name masking.
        source = (
            "map<any> m = {a: check from var x in xs\n"
            "    let int y = x, int:Signed8 z = 1 select y + z, n: 1};\n"
        )
        self.assertEqual(deps("lang.float", source), [(2, "lang.int", "int:Signed8")])

    def test_call_before_from_is_not_an_expression_start(self):
        # Only `table key(...)` before `from` starts a nested query; a call's
        # `)` does not, so its let clause still belongs to the enclosing query.
        source = (
            "map<any> m = {a: from var x in f(xs) let int y = x select y, value:xs};\n"
        )
        self.assertEqual(deps("lang.float", source), [])

    def test_spaced_ternary_is_allowed(self):
        self.assertEqual(deps("lang.int", "int x = b ? value : int;\n"), [])

    def test_quoted_identifier_is_not_a_prefix(self):
        self.assertEqual(deps("lang.int", "function f(int 'start) {}\n"), [])


class CheckTest(unittest.TestCase):
    def test_reports_file_and_line(self):
        # The dependency lang.__internal had on lang.object before Iterable
        # moved into it.
        with tempfile.TemporaryDirectory() as tmp:
            src = Path(tmp) / "lang.__internal" / "0.0.1" / "any"
            src.mkdir(parents=True)
            path = src / "lang.__internal.bal"
            path.write_text("int x = 1;\nobject:Iterable? i = ();\n", encoding="utf-8")
            ok = Path(tmp) / "lang.object" / "0.0.1" / "any"
            ok.mkdir(parents=True)
            (ok / "lang.object.bal").write_text("public type I distinct object {};\n", encoding="utf-8")
            self.assertEqual(
                check_langlib_deps.check(tmp),
                [f"{path}:2: lang.__internal depends on lang library lang.object (object:Iterable)"],
            )

    def test_repository_lang_libraries_have_no_dependencies(self):
        root = Path(__file__).resolve().parents[2] / check_langlib_deps.ROOT
        self.assertEqual(check_langlib_deps.check(root), [])


if __name__ == "__main__":
    unittest.main()
