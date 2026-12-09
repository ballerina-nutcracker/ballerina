# Developing Ballerina Nutcracker

This guide covers debugging, profiling, testing, and linting the interpreter itself. For build/run basics, see the [README](../../README.md#getting-started). For how the code is organized, see [ARCHITECTURE.md](ARCHITECTURE.md).

## Debug build

Debugging and profiling both require a debug build. The `debug` build tag enables the profiling flags, runtime assertions, the lexer/parser dump and trace machinery, and more detailed type-error diagnostics:

```bash
go build -tags debug -o bal-debug ./cli/cmd
```

## Debugging

`bal run` and `bal pack` accept flags to inspect any stage of the compilation pipeline. Flags marked **debug only** are silently ignored in a release build:

| Flag | Purpose | Debug only |
| --- | --- | --- |
| `--dump-ast` | Dump the abstract syntax tree | |
| `--dump-recovered-ast` | Dump the AST after error recovery | |
| `--dump-cfg` | Dump the control flow graph | |
| `--dump-desugared-ast` | Dump the AST after desugaring | |
| `--dump-bir` | Dump the generated BIR | |
| `--format dot` | Render `--dump-cfg` output as Graphviz `.dot` | |
| `--dump-st` | Dump the syntax tree | yes |
| `--trace-recovery` | Trace parser error recovery | yes |
| `--log-file <path>` | Write debug output to a file instead of stdout | yes |

A debug build's `bal run` also accepts `--trace[=<path>]`, which writes frontend compilation traces, and `--nested`, which adds the child spans within each traced phase. Release builds reject both flags. The output is Chrome Trace Event JSON, written to `traces.json` in the current directory by default:

```bash
./bal-debug run --trace --nested corpus/bal/subset1/01-boolean/equal1-v.bal
```

E.g., visualize a CFG:

```bash
./bal run --dump-cfg --format dot corpus/bal/subset1/01-boolean/equal1-v.bal 2>&1 >/dev/null | sed -n '/^digraph/,/^}/p' | dot -Tpng -o cfg.png
```

## Profiling

Profiling flags are only compiled into debug builds.

### Enable profiling

```bash
# Default profiling port (:6060)
./bal-debug run --prof corpus/bal/subset1/01-boolean/equal1-v.bal

# Custom port
./bal-debug run --prof --prof-addr=:8080 corpus/bal/subset1/01-boolean/equal1-v.bal

# Write profiles directly to a file instead of serving them
./bal-debug run --cpuprofile=cpu.prof --memprofile=mem.prof corpus/bal/subset1/01-boolean/equal1-v.bal
```

### Access profiling data

- Web UI: http://localhost:6060/debug/pprof/
- CPU Profile: http://localhost:6060/debug/pprof/profile?seconds=30
- Heap Profile: http://localhost:6060/debug/pprof/heap
- Goroutines: http://localhost:6060/debug/pprof/goroutine

### Analyze with pprof tool

```bash
# CPU profiling (30 second sample)
go tool pprof http://localhost:6060/debug/pprof/profile?seconds=30

# Heap profiling
go tool pprof http://localhost:6060/debug/pprof/heap

# Interactive web UI
go tool pprof -http=:8081 http://localhost:6060/debug/pprof/profile?seconds=30
```

## Testing

Run the root module's tests:

```bash
go test ./...
```

The repository has four Go modules (root, `compiler-tools/tree-gen`, `compiler-tools/benchmark`, `compiler-tools/benchmark-http`). To test all of them the way CI does — including coverage and the race detector:

```bash
python3 .github/scripts/run_native_tests.py --with-coverage
python3 .github/scripts/run_native_tests.py --race
```

### Corpus tests

Most interpreter behavior is validated with **corpus tests**: Ballerina fixtures compiled and run end to end and checked against golden output. See the [corpus README](../../corpus/README.md) for where fixtures go, how to name and mark them, and how to update the goldens of one fixture with `make update-fixture`.

After an intentional change that affects many fixtures, refresh all of their goldens:

```bash
go test ./nodebuilder ./semantics/internal/cfg ./desugar ./birgen ./corpus -update
```

Some of these tests fail whenever they write a golden, so rerun the command without `-update` to check the result. Then review `git diff` and `git status --short`, and revert any change you did not intend.

`make update-testdata` also refreshes the goldens outside these packages, such as those of `corpus/extern` and `ls/corpus`. It ignores all failures, including those of packages that have no `-update` flag.

### Benchmarks

```bash
go test -run='^$' -bench=. -benchtime=1x -timeout 2h ./corpus
```

Time, memory, and HTTP revision comparisons run nightly on the default branch in
the [Nightly Performance workflow](../../.github/workflows/nightly-performance.yml).
See [statistical coordination and recovery](../../compiler-tools/benchmark-stats/README.md)
for the comparison policy and manual recovery instructions.

### WASM

The interpreter also builds and runs under `js/wasm`:

```bash
GOOS=js GOARCH=wasm go test -p=1 -timeout 30m \
  -exec="$(go env GOROOT)/lib/wasm/go_js_wasm_exec" ./parser/...
```

WASM runs are slow. CI excludes `./corpus` from the main pass, skips `TestJBalUnitBIRTests`, and shards the corpus integration tests per `corpus/bal` subset — see [`.github/workflows/wasm-ci.yml`](../../.github/workflows/wasm-ci.yml).

### Coverage

Code coverage is tracked via [Codecov](https://codecov.io/gh/ballerina-nutcracker/ballerina); PRs are expected to keep patch coverage at or above the target configured in [`codecov.yml`](../../codecov.yml).

## Linting and formatting

```bash
gofmt -l -s .
make -j4 lint
```

The `build`, `vet`, and `lint` targets run per-module commands and support Make parallelism:

```bash
make -j4 build
make -j4 vet
make -j4 lint
```

Linting uses a module's `.golangci.yml` when present and otherwise falls back to the shared [root configuration](../../.golangci.yml). Individual module configurations opt into stricter checks as appropriate.

CI runs `golangci-lint` v2.13, and the Native CI workflow fails on any file not formatted with `gofmt -s`.

## Git hooks

Install the repository's commit hook after cloning:

```bash
make install-hooks
```

The hook requires Python 3 and validates commit subjects, license headers on new Go and Ballerina files, and Go formatting, then runs `make -j4 build lint`. Only merge commit subjects are exempt from message validation, matching CI. `fixup!` and `squash!` subjects are rejected. Set `SKIP_COMMIT_HOOKS` to bypass all checks for a single commit:

```bash
SKIP_COMMIT_HOOKS=1 git commit
```

The hook requires `golangci-lint`. Install the version used by CI if it is not already available:

```bash
go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.15.0
```

## Code generation

The syntax tree's node types and accessors (`cst/accessors_gen.go`) and the builder's constructors and getters (`cst/build/accessors_gen.go`) are generated by `tree-gen` from `cst/nodes.json`. Build `tree-gen` into the repository root, refresh the golden files and regenerate after changing `nodes.json` or a template:

```bash
./init.sh
go generate ./cst ./cst/build
```

`./init.sh` builds `tree-gen` into the repository root and runs `go test ./... -update` (failures are ignored — see [Corpus tests](#corpus-tests)).

## Cross-compiling

```bash
CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -o dist/bal ./cli/cmd
```

Releases are produced for `linux/amd64`, `linux/arm64`, `darwin/amd64`, `darwin/arm64`, `windows/amd64`, and `windows/arm64`. Set the version string reported by `bal version` with:

```bash
go build -ldflags="-s -w -X main.Version=0.7.0" -o bal ./cli/cmd
```
