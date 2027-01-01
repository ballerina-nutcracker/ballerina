# Corpus tests

New language fixtures go in the highest `bal/subset<N>/`, even for features of earlier subsets. Use `<N>-<feature>/` for features and `<N>-bug/` for bug regressions. Existing fixtures may be renamed within their original subset, including promotions from `-fv` to `-v`. `make lint-corpus-names` checks newly added fixtures against the merge base with `origin/main`; set `CORPUS_BASE=<ref>` to compare against another base.

Prefer a corpus test for any behaviour reachable from Ballerina source, and a focused Go test only for what a corpus test cannot exercise.

CI rejects a test that runs exactly the same code as another one. Put variations that only change values or names in one fixture. See [Duplicate corpus tests](../doc/guides/DEVELOPING.md#duplicate-corpus-tests) for how to check.

## Directories

- `bal/`: single-file language tests.
- `project/<name>/`, `workspace/<name>/`: tests that need several files or modules, or several packages.
- `recovery/`: recovery from syntax errors. Each `.txtar` holds the source and its goldens, which list only error diagnostics. Tests in `recovery/ast/` stop after AST construction.
- `lib/subset<N>/`: standard-library tests. Their subsets are numbered separately; confirm which one to use with the maintainers.

## Names and markers

Names end in the expected outcome. Numbers in them have no leading zeros (`call2-v.bal`).

- `-v`: runs successfully. `// @output <text>` gives each line of stdout, in printed order.
- `-e`: fails to compile, with `// @error` on a line of each error.
- `-p`: panics, with `// @panic` on the line of the top stack frame. `@output` gives any earlier stdout.
- `-fv`, `-fe`, `-fp`: not supported yet, so must report a `fatal[...]` diagnostic. Mark its line with `@error`, although markers are not checked here.

Mark each expected warning with `// @warn` on the line where it starts, in the fixture's own file. This works in `-v`, `-p`, `-e` and recovery tests. Tests in `bal/` need a marker for every warning; recovery tests only check that marked lines have warnings.

A line can have several markers if each starts with `//`, as in `// @output 3 // @warn`. An `@output` value ends at the next marker.

Text after `@error`, `@panic` and `@warn` is not checked; only the goldens check error and panic messages.

## Goldens

Take expectations from the [Ballerina specification](https://ballerina.io/spec/lang/master/), not from regenerated output or jBallerina, and report where jBallerina disagrees with it. Then, from the repository root, run:

```sh
make update-fixture F=<path to fixture>
```

Review the diff, including new files. `-v` and `-p` tests in `bal/` have goldens in `ast/`, `cfg/`, `desugared/`, `bir/` and `integration/`; other tests outside `recovery/` have only an `integration/` golden. When renaming or deleting a test, delete its old goldens.
