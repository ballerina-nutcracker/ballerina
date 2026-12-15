# Review guidelines

Follow these guidelines when reviewing changes in this repository. When leaving review comments, follow the given format.

## How to review

1. **Determine the scope.** Take the goals and non-goals from the PR description, the linked issue, and the documentation the change edits under `doc/` (e.g. `doc/lang/subset<N>.md`). The scope decides whether a bug is `unhandled` or `out-of-scope`, and which tests are missing.
2. **Read the code before the author's account of it.** Take only the goals from the PR description at first. Read the diff and the code it touches and form your own view, then read the rest of the description and treat every claim in it as a claim to verify.
3. **Review both the change and the code around it.** Look for bugs in the surrounding code as well as in the changed lines, and in how the two work together. Read each changed function in full, its callers, the sibling implementations of the same construct, and the [pipeline stages](doc/guides/ARCHITECTURE.md#compilation-pipeline) before and after it.
4. **Find everything.** Do not stop at the first finding, or after a serious one. Work through every changed path and every rule under [What to review](#what-to-review), try to break each path with programs of your own, and continue until you have listed every qualifying finding. Do not pad the list: an empty list is better than an unverified finding.
5. **Verify by running.** Run the reproducer of every `bug` and `perf` finding on the head, and on the base to establish its subcategory. Drop a suspicion you cannot confirm.
6. **Derive expected behaviour from the Ballerina specification**, independently of the implementation's output. jBallerina ([run-jballerina](.agents/skills/run-jballerina/SKILL.md)) is only a cross-check: report a disagreement between it and the specification instead of copying its behaviour.
7. **Apply the repository's other rules too**: [AGENTS.md](AGENTS.md) and the [coding-style guide](doc/guides/CODING_STYLE.md). This document does not repeat them.
8. **Report one finding per root cause.** When the same problem recurs, report it once and list every site.

## Presenting findings

Order findings from P0 to P3.

### Header

Start every finding with this header, as its title or as the first line of the comment:

```text
[<category>][<priority>][<subcategory>] <one-line claim>
```

Only `bug` and `perf` have a subcategory. For example:

```text
[bug][P0][unhandled] Calling another module's function-typed variable is an internal error
[nit][P3] Field comment restates the field name
```

After the header, give the location (`path:line`) and the [evidence](#evidence). For `bug` and `perf`, also say why the subcategory and priority apply.

### Priorities

- `[P0]`: Must be fixed in this change.
- `[P1]`: Must be fixed as soon as possible; the author may choose to defer.
- `[P2]`: To be fixed eventually; not necessarily in this change.
- `[P3]`: Nice to have; whether to fix it is left to the author.

### Categories

**`nit`**: the change violates a coding convention or style rule. A convention that no document on the base branch states is not a finding.

- `[P2]` for design and invariant rules, such as a guard that hides a broken invariant, a comment the code contradicts, an undocumented restriction or a code-shape rule.
- `[P3]` for wording and formatting conventions.

**`bug`**: the behaviour is wrong. Crashes and internal errors are graded like any other bug.

| Subcategory | Meaning | Priority |
|---|---|---|
| `regression` | Works on the base and fails on the head. | `[P0]`. `[P2]` with an issue if the PR description or the specification explicitly accepts the change in behaviour. |
| `pre-existing` | Outside the scope of the change and already fails on the base, not necessarily with the same error: an older bug that was missed and that you came across during the review. | `[P2]` with an issue. |
| `unhandled` | Within the scope of the change, but not handled correctly. | By likelihood. |
| `out-of-scope` | Outside the scope of the change and not reproducible on the base, but reachable now through a feature the change adds. | By likelihood. |

A bug within the scope of the change that does not work on the base is always `unhandled`, never `pre-existing`. For example, whatever a new feature gets wrong also fails on the base, because the feature does not exist there.

Judge likelihood by how likely user code is to contain the case:

- Common pattern: `[P0]`
- Uncommon, but not contrived: `[P1]`
- Contrived: `[P2]`

**`perf`**: a performance problem. The subcategories and priorities are those of `bug`, except that a `regression` is graded by likelihood.

**`missing-test`**: an important scenario within the scope of the change works, but no end-to-end test covers it. Always `[P1]`.

### Evidence

- **`nit`**: quote the rule, name the file that states it on the base branch (`README.md`, `AGENTS.md`, `REVIEW.md`, a guide they link, or a repository skill), and quote the violating code.
- **`bug`**: an end-to-end test that demonstrates the bug and that you ran. Give its full source, the command, the actual result, and the expected result with the specification clause or documented contract it follows from. For `regression` and `pre-existing`, also give the result on the base. Use the form that matches the affected area:
  - front end and interpreter: a corpus test ([corpus README](corpus/README.md));
  - multiple files or modules: a `corpus/project/` fixture;
  - standard library: a `corpus/lib/` fixture;
  - language server: an `ls/corpus/` fixture ([manage-ls-fixtures](.agents/skills/manage-ls-fixtures/SKILL.md));
  - CLI, scripts and tooling: a test that runs the command as a user would.
- **`perf`**: an end-to-end benchmark or profile that you ran, with its source, the command and the numbers. For `regression`, give the base and head numbers side by side.
- **`missing-test`**: the full source of the end-to-end test to add, which you ran and which passes.

When a finding needs an issue, search the open and closed issues first, including those that other reviewers of the same PR opened. If none matches, create one with the reproducer. Link the issue in the finding.

## What to review

### Compiler invariants

- Symbols and types are resolved after their resolvers, and malformed ASTs do not survive semantic analysis. Apply the rule against [checks that hide a broken invariant](doc/guides/CODING_STYLE.md#initialization-and-state) to both in every later stage.
- Never make a gate pass by hiding the failure: no internal error conditional on other diagnostics (`if !cx.HasErrors() { internalError(...) }`), and no guard in every node visit, loop or call for one rare case. Fix the stage that produces the case.
- Keep stage-specific temporal state in the stage context, not in shared AST or symbol structs.
- Handle a construct where the stage's dispatch puts it. A visitor or tree walk used to find a nested construct (e.g. walking every statement for a query action) runs on every node, analyses modelled subtrees twice and hides the supported positions. Ask for an explicit branch and a dedicated handler shaped like similar constructs (e.g. `foreach` in the CFG). A visitor is right only when the construct can appear at arbitrary depth.
- When a change normalises a name differently at some sites (e.g. keeps or strips a quote), list every lookup that matches names from two differently normalised sources (parameters vs included-record fields, named arguments, mapping keys, error details), run a reproducer for each and flag each lookup that fails.
- Analyses use the structure the design assigns them (the CFG, resolved symbols), not a proxy (source offsets, statement order, names). If the structure is missing for a case, ask for it to be built, or ask the PR author in the finding.
- When a change routes some calls of a helper through an ordering gate or deferral queue (work that must wait until the declarations it depends on are resolved), list every other call of that helper the change adds or relies on, write a reproducer that reaches each one before the gate opens (e.g. inside an anonymous-function body in a module-level record field default or type definition), and flag each call that bypasses the gate.

### API and types

These add to [Visibility and APIs](doc/guides/CODING_STYLE.md#visibility-and-apis) and [Initialization and state](doc/guides/CODING_STYLE.md#initialization-and-state) in the coding-style guide.

- Illegal states should be unrepresentable. A value with a fixed set of forms is a sum type: in Go, a sealed interface with a private marker method, plus a linter.
- A value known at construction is required at construction, not set later. Setters make state changes hard to reason about.
- Flag a field built with a placeholder because the real value does not exist yet at construction, then overwritten before first use. Signals: a no-op or default value that callers reassign; a new exported sentinel used only by that construction site and tests; a nil check or validation that only that field of its family gets. Ask for construction to move to where the value exists, and flag every path that keeps the placeholder (e.g. `palnative.NewPlatform` set `pal.NoConfig`, `bal run` overwrote `Config.Get`, and `bal test` silently ignored `Config.toml`).
- When a change adds or changes a parameter of a shared constructor or function, check every caller, including native Go code under `lib/` that builds Ballerina values, against the Ballerina declaration it implements. Flag each caller that passes a placeholder nil or zero where that declaration needs a real value.

### Code shape

These add to [Shared behavior and helpers](doc/guides/CODING_STYLE.md#shared-behavior-and-helpers) and [Control flow and results](doc/guides/CODING_STYLE.md#control-flow-and-results) in the coding-style guide.

- Flag callbacks and hooks that decide behaviour mid-flow. If the decision can be made ahead of time, pass the decision, not a function.
- Flag a patch at the crash site when the root cause is known or findable.
- Flag speculative abstraction: wrappers or extension points for needs the change does not have.
- Flag a single mutex that protects multiple unrelated structs or data structures; give each independent protected state its own mutex.
- Cache repeated stable method calls within a function, and avoid repeated shared-map lookups in one computation by holding stable handles or indexes. Consider struct-of-arrays where a hot loop reads one field from an array of structs.

### Go

These add to the [coding-style guide](doc/guides/CODING_STYLE.md).

- Tests call `t.Parallel()` unless they share mutable state (globals, files, environment variables). A test that cannot run in parallel says why in a comment.
- To find [failure signals that always indicate success](doc/guides/CODING_STYLE.md#control-flow-and-results), read every return of the callee for each `if !ok` or `if err != nil` on a diff line.
- An invariant that the stated guardrails of a change require (in its PR description or linked issue) becomes a lint when it can be checked mechanically: a `golangci-lint` rule where one exists, otherwise a custom `go/analysis` analyzer kept with the project's tools, documented with the invariant it enforces and run in CI. Then check that the lint exists and runs, not the invariant by hand.

### Documentation

These add to [Comments](doc/guides/CODING_STYLE.md#comments) in the coding-style guide.

- Check every claim a changed comment makes about what the code does (e.g. which items fail, what is always or never true) against each test fixture the change adds, by tracing or instrumenting the code on that fixture. Flag any claim a fixture contradicts.
- Prefer enforcing a contract in code to documenting it.

### Diagnostics and restrictions

- List every diagnostic the change adds, and every existing diagnostic that gains a new caller or new arguments. Trace each value interpolated into its message (names, types, positions) back through every caller: a compiler-generated symbol, desugared function or other synthetic name must never reach user-facing text. Read the `stderr` of each added or changed `-e` golden and flag any identifier its source does not contain.
- For each new way a program is rejected, decide from the specification whether a conforming implementation must reject it. For rejections that come from the compiler's own evaluation strategy (dependency or ordering checks, eager evaluation, folding), write a program where the rejected construct is never used, or every use avoids it, and check whether the specification accepts it. A rejection the specification does not require is a restriction: it is [documented in the subset doc](AGENTS.md#language-support-documentation) under its construct and covered by an `-e` test. Flag each undocumented restriction separately; documenting one does not cover another.
- A sub-bullet in `doc/lang/subset<N>.md` states only a restriction or implementation-specific behaviour. Flag an added sub-bullet that restates specified behaviour or enumerates supported cases (e.g. "Supports X in Y").
- Run a program for every restriction the latest subset doc lists for the constructs the change touches. Flag each restriction that no longer holds but is still listed ([when to update the subset doc](AGENTS.md#language-support-documentation)).
- For each restriction a change documents, check the code that decides it for every exception it already makes (special-cased functions, types or contexts), and flag a restriction text that omits one.

### Tests and corpus

- Flag new corpus tests that break the [layout and naming rules](corpus/README.md), such as additions to a historical subset.
- A Go unit test in a package that Ballerina programs exercise (compiler stages, runtime, libraries) needs a comment saying why a corpus test cannot reach the scenario.
- Compare coverage between the base and the head. Every error other than an unimplemented or internal error is covered by an `-e` test if it is reported at compile time, or a `-p` test if it is a runtime panic; other behaviour is covered by `-v` tests.
- Internal illegal states that remain representable are detected and fail meaningfully. When an internal error or panic checks an invariant that an earlier stage guarantees, corpus tests run the programs closest to breaking that invariant and show that it does not fire. [Impossible states](AGENTS.md#tests) themselves need no test.
- Each new test either fails without the change or covers a scenario that no existing test covers. For a test of the first kind, check that its behaviour assertion is what fails, not merely its setup or an unrelated dependency. Flag a new test that does neither, and flag disabled tests.
- Existing tests count as coverage of a scenario when they exercise and assert the required behaviour; they need not fail without the change. Do not ask for a test of a case outside the scope of the change that already passes without it.
- Each test fails if the behaviour it targets is broken. When the property is invisible in printed output (mutability, readonly-ness, a value's type, identity), the test checks it at runtime in a way the compiler cannot constant-fold (e.g. through an `any` parameter before the `is` check).
- No two tests added by the change exercise the same scenario, and new tests do not duplicate existing coverage. A test differing from another new one only in comments, identifiers or literals is removed with its goldens or changed to a distinct case.
- Corpus tests reach behaviour only through code a user program can write. Flag imports or calls that exist for compiler-generated code (e.g. `lang.'__internal`). If no user program can reach a check, it is an internal invariant: remove the direct test.
- Run every whole `-v` corpus file the change adds or edits through jBallerina. For each statement jBallerina rejects or whose output differs, decide from the specification which side is right, and flag any golden that records output for a program the specification rejects.
- No test, CI check or script enforces code shape by reading the repository's own source (`go/parser`, grep over `.go` files, identifier allowlists or snapshots), unless it is a lint that `make lint` runs to enforce a stated invariant, such as the analyzers under `compiler-tools/`. Standard linters and `go/analysis` analyzers that enforce a stated invariant are fine.
- A test that drives an external tool (git, a shell, a compiler toolchain) passes under every supported configuration of that tool, not only your defaults. For each fixture value the test hard-codes (IDs, hashes, paths, branch names, formats), name the tool default or environment variable its validity depends on, re-run the test with that default changed, and flag any failure.
- A script that classifies changes from Git output identifies each allowed case by its defining property, not by a Git heuristic (rename or copy similarity thresholds). Build a scratch repository where the heuristic flips (e.g. a rename that also rewrites most of the file) and flag a misclassification.
