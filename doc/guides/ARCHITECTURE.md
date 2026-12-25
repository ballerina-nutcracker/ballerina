# Architecture

Ballerina Nutcracker compiles a `.bal` program to **Ballerina Intermediate Representation (BIR)** and then interprets that BIR (`bal run`), or embeds the BIR with the runtime into a standalone binary (`bal build`). Most of what follows is a Go package that ships in the `bal` binary; the central cache, the local repository, the host OS, and the browser sit outside it.

![Ballerina Nutcracker architecture: the bal CLI (new, add, run, test, build, pack, push, clean, version, start-language-server) is the entry point. parser/ produces cst/; nodebuilder/ produces ast/. semantics/ resolves symbols and types and analyzes the program; semtypes/, the type system, is shared by the compiler and the runtime; compiler plugins run next; desugar/ and birgen/ lower to BIR. The runtime interprets BIR. Native library functions use extern calls; pure-Ballerina modules run as BIR. PAL is platform/pal, with IO, FS, OS, Time, HTTP, Net, Signals and Config; palnative implements it on the host OS and pal_wasm.go in the browser. Dependencies resolve from the on-disk central cache or the local repository, which bal push writes.](../img/architecture.svg)

## Compilation pipeline

Stages 1–12 compile source to BIR; stage 13 interprets it.

| Stage | Directory |
| --- | --- |
| 1. Generate the concrete syntax tree, with error recovery (see [Parser design](PARSER_DESIGN.md)) | [`parser/`](../../parser/), [`cst/`](../../cst/) |
| 2. Generate the abstract syntax tree (AST) | [`nodebuilder/`](../../nodebuilder/), [`ast/`](../../ast/) |
| 3. Resolve symbols | [`semantics/`](../../semantics/) |
| 4. Resolve types of top-level nodes | `semantics/` |
| 5. Resolve types of inner nodes (function bodies, type narrowing) | `semantics/` |
| 6. Semantic analysis | `semantics/` |
| 7. Check definite assignment (see [Definite assignment](../lang/definite-assignment.md)) | `semantics/` |
| 8. Generate the control flow graph (CFG) | `semantics/` |
| 9. Analyze the CFG (reachability, explicit return, repeated assignment to `final` variables) | `semantics/` |
| 10. Run compiler plugins | [`compilerplugin/`](../../compilerplugin/), [`compilerpluginregistry/`](../../compilerpluginregistry/) |
| 11. Desugar the AST to core constructs | [`desugar/`](../../desugar/) |
| 12. Generate BIR | [`birgen/`](../../birgen/), [`bir/`](../../bir/) (model and codec) |
| 13. Interpret BIR | [`runtime/`](../../runtime/) |

### Ordering and error barriers

A compilation covers every module of the package and of its dependencies, including the language library. A stage reports an error through an `*Error` method on the compiler context, such as `SyntaxError` or `SemanticError`, and errors stop the pipeline as follows:

- **Stages 1–2** have no cross-module dependency, so modules run concurrently. Within a module, files parse in parallel, then their compilation units are built in sequence.
- **Stages 3–4** run one module at a time in dependency order, because a module needs the published symbols and types of its dependencies. Dependents of a failed module are skipped; unrelated modules still run, so their errors are reported together. If any module has an error from stages 1–4, no module may proceed to stage 5: later stages assume that top-level types are resolved everywhere.
- **Stages 5–9** run concurrently across modules. A module checks for errors after each stage and must not continue past a failed one.
- **Stage 10** starts only when every module has finished stage 9 without errors, and stage 11 starts only when stage 10 has finished everywhere without errors. A module runs the plugins declared in the `CompilerPlugin.toml` of each package it explicitly imports; plugins are linked statically into `bal`.
- **Stages 11–12** run concurrently across modules, with no barrier between them: each module that desugars without errors goes straight on to BIR generation. If any module fails stage 11, the BIR generation diagnostics of the others are dropped.
- **Stage 13** must not run if compilation has errors.

A caller that needs only diagnostics or symbols can turn off stage 12 during compilation (`WithGenerateCode(false)`); `projects/ballerina_backend.go` then generates the BIR on demand.

`projects/package_compilation.go` drives this pipeline, and `projects/module_context.go` holds the per-module steps. Two other drivers run parts of it, without plugins: `test_util/testphases/phases.go` runs up to stage 12 on a single file for corpus tests, and `ls/core/compile` runs up to stage 9 for the language server, with its own rules for continuing after errors.

## Runtime

[`runtime/`](../../runtime/) holds the BIR interpreter — the dispatch loop, strands and call frames, and module lifecycle. The extern bridge in `runtime/extern` is how BIR calls reach native Go implementations.

### Concurrency

The runtime maps Ballerina concurrency onto Go as follows:

- Each started strand executes in its own goroutine and has its own runtime context.
- Each strand belongs to a Ballerina thread. A Ballerina thread is a logical scheduling group, not an operating-system thread or a Go thread. See the Ballerina specification on [threads and strands](https://ballerina.io/spec/lang/master/#section_7.2).
- An isolated `start` action creates a strand on a separate Ballerina thread, allowing it to execute in parallel with the current strand. A non-isolated `start` action creates a strand on the current strand's Ballerina thread; these strands can make progress concurrently, but never execute in parallel. See the specification for the [`start` action](https://ballerina.io/spec/lang/master/#section_7.6).
- Scheduling within a Ballerina thread is cooperative. A strand runs until it yields, for example at a `wait` action, and the next queued strand on the same thread then continues. The same happens when a strand created by a non-isolated `start` completes. An `extern` function can yield explicitly with `<-ctx.Yield()`.
- The runtime does not guarantee how different Ballerina threads are scheduled relative to one another; their goroutines are scheduled by Go.

## Values and the Type System

[`values/`](../../values/) is the representation of Ballerina values (lists, maps, XML, objects, errors, streams). It is not only a runtime package: the compiler also uses it for compile-time constants and annotation values.

[`semtypes/`](../../semtypes/) is the structural type system. `semantics/` uses it to **resolve** types and stores the results on AST nodes and symbols; later stages and the runtime query it, for example for subtype checks. `parser/` and `cst/` are syntax only.

## Library

[`lib/langlibs/`](../../lib/langlibs/) is the **language library** (`lang.array`, `lang.map`, `lang.string`, …) — built-in operations on core types, compiled with every program. It includes `lang.__internal`, a module that exists for compiler-generated calls. [`lib/stdlibs/`](../../lib/stdlibs/) is the **standard library** (`http`, `io`, `os`, `crypto`, …) — optional capability modules, versioned like regular packages.

Both libraries are Ballerina source embedded in the binary. The compiler resolves against them during symbol and type resolution, not only at runtime.

Where a module needs native code, [`lib/rt`](../../lib/rt/) links in its Go implementation, which registers itself with the runtime. Some modules (`lang.object`, `math.vector`) are pure Ballerina with no `external` functions at all.

## Platform Abstraction Layer

[`platform/pal/`](../../platform/pal/) defines the interface, `pal.Platform`: standard output and error, the filesystem, the OS, time, HTTP, raw sockets, shutdown signals, and the values of `configurable` variables. PAL exists so that a non-native host can be swapped in. [`platform/palnative/`](../../platform/palnative/) implements it for the host OS, and `pal_wasm.go` in the [Playground](https://github.com/ballerina-nutcracker/playground) implements it for the browser.

Everything the **runtime and the library** do to the outside world must go through this layer rather than calling the OS or the Go standard library directly. The rule does not cover the toolchain: `projects/` reads package sources through an `fs.FS` that the caller provides, but `cli/` and the code in `projects/` that writes `.bala` files and debug dumps use `os` directly.

CI runs most tests under `GOOS=js GOARCH=wasm`; see [DEVELOPING.md](DEVELOPING.md#wasm).

## Supporting packages

| Path | Role |
| --- | --- |
| [`cli/`](../../cli/) | The `bal` command-line entry point |
| [`projects/`](../../projects/) | Manifest parsing, package and dependency resolution, the compilation driver, `.bala` archives |
| [`context/`](../../context/) | Compiler context and environment shared across stages |
| [`model/`](../../model/) | Symbols, package and flag metadata |
| [`tools/diagnostics/`](../../tools/diagnostics/) | Errors and warnings surfaced by every stage |
| [`decimal/`](../../decimal/) | Ballerina `decimal` (IEEE 754 decimal128) |
| [`common/`](../../common/) | TOML parser, virtual filesystem, and shared helpers |
| [`testplan/`](../../testplan/), [`testrunner/`](../../testrunner/) | Test plan and runner behind `bal test` |
| [`ls/`](../../ls/) | Language server, a separate binary that `bal start-language-server` launches |
| [`corpus/`](../../corpus/) | Ballerina test sources and per-stage golden files |
| [`compiler-tools/`](../../compiler-tools/) | Development tools: code generators, custom linters, `cfgviz`, and benchmark harnesses |

## Native dependency builds

The native code of the bundled libraries is already linked into `bal`. If any other dependency includes native Go, the CLI uses the local Go toolchain to build a custom binary that contains it: `cli/cmd` for `bal run`, which then re-executes itself through that binary, or the runtime-only stub `cli/internal/balrt` for `bal build`. Each native `.bala` payload becomes a temporary Go module, blank-imported through a build overlay. [`cli/internal/nativerunner/`](../../cli/internal/nativerunner/) implements this.

Of the compiler and runtime modules, `bal` embeds only the source of `cli`, and unpacks it for these builds. The other modules, such as `projects` and `runtime`, stay normal `cli/go.mod` requirements that resolve through the Go module cache and proxy. To build against a local checkout and its `go.work` instead, set `BALLERINA_SRC` to the repository root.

## Boundaries

These sit outside the `bal` binary. Both repositories are under `~/.ballerina`, or under `BAL_ENV` if it is set.

- **The central cache** — `repositories/central.ballerina.io/bala`, searched after the libraries bundled in the binary. Nothing is downloaded from Ballerina Central yet, so a package missing from the cache does not resolve.
- **Local repository** — `repositories/local/bala`, written by `bal push --repository=local`. Only dependencies declared with `repository = "local"` use it. If one is missing there, the resolver warns and falls back to the default chain, including the central cache.
- **The host OS** — filesystem, network, environment and signals, reached by the runtime through `platform/palnative`.
- **The browser** — the [Ballerina Playground](https://github.com/ballerina-nutcracker/playground) implements the same `pal.Platform` for WebAssembly (`pal_wasm.go`), so the same program can run in a tab without changing Ballerina source.
