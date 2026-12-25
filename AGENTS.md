## Coding style

Follow [the coding-style guide](doc/guides/CODING_STYLE.md). When writing code, also check:

- Dispatch on one discriminator: either the concrete type or the semantic kind/tag. Neither may be a fallback for the other. A type assertion inside a tag case, to reach that case's data, is fine.
- Reading the syntax tree (package `cst`) must not allocate. `Unit.SourceText` is the only exception. Cover new read APIs in `cst/read_alloc_test.go`.

Prefer Python for scripts, unless a script will run only on Unix.

## Reviewing

When reviewing a change, follow [REVIEW.md](REVIEW.md).

## PAL

The runtime and the library must reach the outside world (io, http, fs, ...) through the [Platform Abstraction Layer](doc/guides/ARCHITECTURE.md#platform-abstraction-layer), not `os` or `net` directly. PAL implementations and developer tooling are exempt.

## Symbols

Call symbol operations through the compiler context, not on the symbol.

## Types

- In the type resolver, read and write every resolver-owned value (node types, type data, literal values, symbols, signatures, constructor results) through the `typeResolver` methods, never through the AST or symbol directly. A candidate trial keeps its writes and must leave the AST unchanged.
- `semtypes.SingleShape` gives the value of a singleton type (nil, boolean, numeric or string).

## Interpreter stages

Read [the compilation pipeline](doc/guides/ARCHITECTURE.md#compilation-pipeline) before changing a stage. Most stages run concurrently across modules, and the [error barriers](doc/guides/ARCHITECTURE.md#ordering-and-error-barriers) see only errors reported through the compiler context.

## Tests

- Follow the [corpus README](corpus/README.md). Do not add tests or guards for states that the compiler or runtime guarantees are impossible.
- Name the packages to test, such as `go test ./semantics/...`: in the root, `go test ./...` skips most modules. See [DEVELOPING.md](doc/guides/DEVELOPING.md) for more on testing, debugging and [profiling](doc/guides/DEVELOPING.md#profiling).

## Language support documentation

When a compiler change adds or removes support for a grammar rule, or adds, changes or removes a restriction on or deviation from the specification, update the subset doc (`doc/lang/subset*.md`) in the same change, using the [filling-subset-doc skill](.agents/skills/filling-subset-doc/SKILL.md). Other bug fixes and interpreter-only changes need no update.

## Commits and PR titles

- Keep commits atomic: one coherent change with its tests and documentation, which builds and passes its relevant tests on its own.
- To correct a commit you authored on the current branch or PR stack, use `git commit --fixup=<target-sha>`, with one fixup per target. If the faulty commit is already on `main`, make an ordinary fix commit.
- Autosquash your fixups before opening a PR. They must not land on `main`.
- Commit subjects and PR titles follow Conventional Commits. Check one with `python3 .github/scripts/validate_commits.py "<subject>"`.
