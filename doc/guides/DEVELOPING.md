# Developing Ballerina Nutcracker

This guide covers debugging, profiling, testing, and linting the interpreter itself. For build/run basics, see the [README](../../README.md#getting-started). For how the code is organized, see [ARCHITECTURE.md](ARCHITECTURE.md).

## Debug build

The `debug` build tag enables runtime assertions, syntax tree dumps, parser recovery and compilation traces, and the profiling flags:

```bash
go build -tags debug -o bal-debug ./cli/cmd
```

## Debugging

`bal run`, `bal pack`, `bal build` and `bal test` accept `--dump-*` flags that print the result of a compilation stage; `--help` on each command lists the ones it has. What the help does not say:

- Dumps go to stderr, so they stay separate from the program's stdout.
- `--dump-bir` prints only under `bal run`. The other commands accept it and ignore it.
- `--dump-st` and `--trace-recovery` print only in a debug build. A release build accepts them and prints nothing.
- `--log-file` redirects only the output of `--dump-st` and `--trace-recovery`.
- `--format dot` affects only `--dump-cfg`.

To render a CFG as an image, use [`cfgviz`](../../compiler-tools/cfgviz/README.md):

```bash
python3 compiler-tools/cfgviz/cfgviz.py corpus/bal/subset1/01-boolean/equal1-v.bal -o cfg.png
```

To see where the frontend spends its time, trace a run with a debug build. This writes Chrome Trace Event JSON to `traces.json`; `--trace=<path>` changes the path, and `--nested` adds the child spans within each phase:

```bash
./bal-debug run --trace --nested corpus/bal/subset1/01-boolean/equal1-v.bal
```

## Profiling

The profiling flags exist only in debug builds, on `bal run`, `bal pack` and `bal build`. For a short program, write the profiles to files:

```bash
./bal-debug run --cpuprofile=cpu.prof --memprofile=mem.prof corpus/bal/subset1/01-boolean/equal1-v.bal
go tool pprof -http=:8081 cpu.prof
```

For a long-running program, `--prof` serves the standard [`net/http/pprof`](https://pkg.go.dev/net/http/pprof) endpoints until the program exits, on port 6060 unless `--prof-addr` says otherwise:

```bash
./bal-debug run --prof <path to bal file>

# In another terminal: a 30-second CPU sample, or the heap
go tool pprof -http=:8081 'http://localhost:6060/debug/pprof/profile?seconds=30'
go tool pprof -http=:8081 http://localhost:6060/debug/pprof/heap
```

## Testing

The repository is a Go workspace of many modules, listed in [`go.work`](../../go.work). `go test ./...` covers only the module it runs in, and in the repository root that leaves out most of the compiler and the runtime. While working on a package, name it from the root:

```bash
go test ./semantics/...
```

To test every module:

```bash
make test           # what CI runs on Windows
make test-coverage  # what CI runs on Linux
make test-race      # what CI runs nightly
```

These also run the benchmark tools' tests, for which CI installs `hyperfine` and, on Linux, `wrk`.

### Corpus tests

Most interpreter behavior is validated with **corpus tests**: Ballerina fixtures compiled and run end to end and checked against golden output. See the [corpus README](../../corpus/README.md) for where fixtures go, how to name and mark them, and how to update the goldens of one fixture with `make update-fixture`.

After an intentional change that affects many fixtures, refresh all of their goldens:

```bash
go test ./nodebuilder ./semantics/internal/cfg ./desugar ./birgen ./corpus -update
```

Some of these tests fail whenever they write a golden, so rerun the command without `-update` to check the result. Then review `git diff` and `git status --short`, and revert any change you did not intend.

`make update-testdata` also refreshes the goldens outside these packages, such as those of `corpus/extern` and `ls/corpus`. It ignores all failures, including those of packages that have no `-update` flag.

#### Duplicate corpus tests

CI fails a pull request when two corpus tests run exactly the same code, including older tests that a refactor made redundant. To check locally:

```bash
python3 .github/scripts/find_duplicate_corpus_tests.py
```

The script runs every case on its own against a coverage-instrumented build and compares the basic blocks each one executes in the compiler, runtime and libraries. For each group it prints, keep one test and delete the others with their goldens. Comparison is by basic block, so tests that differ only in which operand of a condition such as `a || b` decided it count as duplicates; combine such cases in one test. Skipped tests are not compared.

### Benchmarks

```bash
make benchmark-corpus
```

This runs each corpus benchmark once, as CI does on every PR. Time, memory, and HTTP revision comparisons run nightly on the default branch in the [Nightly Performance workflow](../../.github/workflows/nightly-performance.yml). See [statistical coordination and recovery](../../compiler-tools/benchmark-stats/README.md) for the comparison policy and manual recovery instructions.

### WASM

The interpreter also builds and runs under `js/wasm`. Running the tests needs Node.js; the [WASM CI workflow](../../.github/workflows/wasm-ci.yml) pins a version because Node 24 can hang after the tests pass. To test one package:

```bash
GOOS=js GOARCH=wasm go test -p=1 -timeout 30m \
  -exec="$(go env GOROOT)/lib/wasm/go_js_wasm_exec" ./parser/...
```

WASM runs are slow, so CI splits them into the `test-wasm*` targets of the [`Makefile`](../../Makefile). To run those locally, set `GOOS` and `GOARCH` as above.

### Coverage

Code coverage is tracked via [Codecov](https://codecov.io/gh/ballerina-nutcracker/ballerina); PRs are expected to keep patch coverage at or above the target configured in [`codecov.yml`](../../codecov.yml).

## Linting and formatting

Linting needs `golangci-lint`. Install the version CI uses:

```bash
go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.15.0
```

CI runs both of these, and fails if `gofmt` lists any file:

```bash
gofmt -l -s .
make -j4 lint
```

`make lint` runs `golangci-lint` on every module and then the repository's own checkers. To lint one module, use `make lint-module/<module>`, for example `make lint-module/parser`. Some modules have stricter rules than the [root configuration](../../.golangci.yml); to see which rules apply to which module, run:

```bash
python3 .github/scripts/check_lint_configs.py --tiers
```

## Git hooks

Install the repository's hooks after cloning:

```bash
make install-hooks
```

- [`commit-msg`](../../.githooks/commit-msg) checks the commit subject, the license headers of new Go and Ballerina files and Go formatting, then runs `make -j4 build lint`. It needs Python 3 and [`golangci-lint`](#linting-and-formatting). It accepts `fixup!`, `squash!` and `amend!` commits if the subject after the prefix is valid, but CI rejects them, so autosquash them before opening a PR.
- [`pre-push`](../../.githooks/pre-push) checks that the generated language and standard library docs are up to date when the pushed commits touch their inputs.

Set `SKIP_COMMIT_HOOKS` to bypass either hook once:

```bash
SKIP_COMMIT_HOOKS=1 git commit
```

## Code generation

The syntax tree's node types, accessors and builder are generated from `cst/nodes.json` by [`tree-gen`](../../compiler-tools/tree-gen/README.md). After changing `nodes.json` or a template, build `tree-gen` into the repository root and regenerate:

```bash
(cd compiler-tools/tree-gen && go build -o ../../tree-gen)
go generate ./cst ./cst/build
```

`./init.sh` also builds `tree-gen`, but then refreshes the golden files of every module, which takes much longer and ignores test failures.

## Cross-compiling

```bash
CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -ldflags="-X main.Version=0.7.0" -o dist/bal ./cli/cmd
```

`main.Version` is the version that `bal version` reports; without it, that is `dev`. The [distribution workflow](../../.github/workflows/build-dist.yml) lists the platforms released and builds the other binaries a release contains.
