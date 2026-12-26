---
name: manage-corpus-tests
description: Add or update this repository's Ballerina corpus fixtures, markers, and stage/integration goldens.
---

## Test selection and layout

Prefer corpus tests for behaviour reachable from Ballerina source, including malformed but well-typed values. Use focused Go tests only when a corpus test cannot exercise the scenario, and explain why when it is not obvious.

Remove native implementation branches or helpers only when they are unreachable from all supported callers and are not required by an external interface contract. Focused Go tests remain appropriate for infrastructure and external interface contracts that corpus tests cannot exercise. Do not add tests or guards for states the compiler/runtime guarantees are impossible.

Corpus execution contributes to native Go coverage when the coverage harness instruments the workspace packages. Add corpus cases to cover native behaviour; separate Go unit tests are not needed solely to meet a coverage target.

- `corpus/bal/`: compiler pipeline fixtures, with goldens in `corpus/ast/`, `corpus/cfg/`, `corpus/desugared/`, `corpus/bir/`, and `corpus/integration/`.
- `corpus/project/`: project fixtures for behaviour requiring multiple files or modules; use the same outcome suffixes as `.bal` fixtures.
- `corpus/recovery/`: `.txtar` fixtures with embedded Ballerina source, a recovered AST golden (`ast`) and a golden of every reported error diagnostic in the CLI's format (`stderr`), run by `TestRecovery`. `corpus/recovery/ast/` exercises parsing and recovered AST construction only; other recovery fixtures continue through semantic analysis past syntax errors and stop after the first phase that reports any other error. All fixtures validate `@error` markers and reject panics and `INTERNAL_ERROR` diagnostics.
- `corpus/lib/subset<N>/`: standard-library fixtures. These are outside `corpus/bal/`, so per-stage drivers do not discover them. Their only goldens are `corpus/integration/lib/**.txtar`, updated through `TestLibIntegration`, which runs the full pipeline and validates the source markers.
- `corpus/*_test.go`: end-to-end integration drivers for CLI, extern, package resolution, BIR roundtrip, and other areas. Area-specific drivers use fixtures under `corpus/<area>/testdata/`; shared integration drivers use `corpus/bal/`, `corpus/lib/`, `corpus/project/`, and `corpus/workspace/` directly, with project and workspace fixtures in immediate subdirectories of their roots. No Go files belong in fixture directories except embedded native modules under test balas.

## Fixture naming

Add new language fixtures under the highest numbered `corpus/bal/subset<N>/`, including regressions for features introduced in earlier subsets. Use `<id>-<feature>/` for feature tests and `<id>-bug/` for bug regressions, where `<id>` is the subset number padded to two digits (for example `subset10/10-bug/`). Existing fixtures may be renamed within their original subset, including promotions from `-fv` to `-v`. `make lint-corpus-names` checks newly added fixtures against the merge base with `origin/main`; set `CORPUS_BASE=<ref>` to compare against another base. Keep matching goldens and embedded source paths aligned. Library fixtures use a separate release numbering track under `corpus/lib/subset<N>/`; do not infer their subset from the latest language subset. Choosing a library subset is a release-scoping decision: confirm it with the developer, as described in the [add-stdlib-support skill](../add-stdlib-support/SKILL.md).

- `*-v.bal`: valid, runs end to end; expected stdout uses `@output` markers.
- `*-e.bal`: compilation errors at `@error` markers.
- `*-p.bal`: runtime panic at the first stack frame marked `@panic`.
- `*-f{v|e|p}.bal`: deferred support, with unimplemented diagnostics at error markers.

Use no leading zeros in numeric filename parts: `1-e.bal`, `call2-v.bal`, or `div1-p.bal`. When adding or renaming a fixture, update its corresponding goldens and embedded source references where applicable, following the fixture type’s layout above.

## Test markers

- `@output <expected output>`: expected stdout, collected in source order. Place it next to the corresponding print call where practical.
- `@error`: an expected frontend diagnostic must cover the marked line. One marker within a multi-line diagnostic's range is sufficient. Marker text does not validate diagnostic wording.
- `@panic`: the expected first runtime stack frame's file and line. Marker text does not validate panic wording.
- `@warn`: an expected warning after the front-end pass; place the marker on the warning’s start line in the fixture’s own file. Supported in `-v`, `-p`, and `-e` tests and in recovery fixtures. `TestSemanticAnalysis` and `TestSemanticAnalysisErrors` require an exact match of warning lines, while `TestRecovery` only requires that marked lines have warnings. Marker text does not validate warning wording.
- Multiple markers can share a line if each starts with `//` (for example, `// @output 3 // @warn`). An `@output` value ends at the next marker.

## Updating corpus tests

Record the initial working-tree changes before regenerating goldens. Run the relevant driver with `-update`, scoped with `-run` to the affected fixtures where possible:

| Golden | Driver package |
|---|---|
| `corpus/ast/` | `./nodebuilder` |
| `corpus/cfg/` | `./semantics/internal/cfg` |
| `corpus/desugared/` | `./desugar` |
| `corpus/bir/` | `./birgen` |
| `corpus/integration/` | `./corpus` |

For example, `go test ./corpus -run 'TestIntegration/<fixture>' -update`. Use the actual subtest path reported by the driver. Run the relevant semantic tests under `./semantics/...` as well when changing compiler behaviour.

For recovery fixtures, use `go test ./corpus -run 'TestRecovery/<fixture>' -update`.

Review the diff against the intended behaviour, then rerun the same selection without `-update` to verify it passes. If regeneration introduces unrelated drift, undo only the changes introduced by that run. Preserve pre-existing staged, unstaged, and untracked work; do not restore whole files that already contained user edits.

## Validating behaviour

Derive expected language behaviour from the Ballerina specification. Use `run-jballerina` as a cross-check, and report disagreements between the specification and jBallerina rather than copying the Java implementation's behaviour into expectations. A regenerated golden records actual output; it does not establish that the output is correct.
