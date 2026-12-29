# Benchmark

A tool that compares interpreter performance or memory usage between two Git revisions. It checks out each revision in a temporary worktree, builds `./cli/cmd`, runs the same Ballerina target with both binaries, and writes an HTML report.

## Nightly comparisons

The [Nightly Performance workflow](../../.github/workflows/nightly-performance.yml)
compares frozen default-branch revisions daily at 23:00 Asia/Colombo.
[Statistical coordination and recovery](../benchmark-stats/README.md) use a
separate pilot and final experiment. Local HTML/Markdown reports retain their
descriptive heuristics; nightly issues use the paired statistical results.

## Prerequisites

- **Git** — worktrees are created from the current repository
- **Go** — used to build the interpreter in each worktree
- **hyperfine** — must be on `PATH` for time mode
- **time** — memory mode uses `/usr/bin/time -v` on Linux and `/usr/bin/time -l` on macOS

Run this command from the **root of this repository** (where `.git` lives), so `git worktree` and paths resolve correctly.

## Building

```bash
cd compiler-tools/benchmark && go build -o ../../bal-bench
```

## Usage

```text
bal-bench [options] <base-ref> <head-ref> <target>
```

**Positional arguments**

- `base-ref` — first Git revision (commit, branch, tag, etc.)
- `head-ref` — second Git revision to compare against `base-ref`
- `target` — path to a `.bal` file, a directory containing `.bal` files, or a Ballerina package directory (must contain `Ballerina.toml`)

**Flags**

- `-mode` — benchmark mode: `time` or `memory` (default: `time`)
- `-warmup` — warmup iterations per command (default: `4`)
- `-runs` — measured runs per command (default: `10`)
- `-export-html` — path for the generated HTML report (optional)
- `-export-summary` — path for the generated Markdown summary (optional). Independent of `-export-html`: either, both, or neither may be given

**Target modes**

1. **Single file** — `target` is a `.bal` file; one benchmark row for that file.
2. **Package** — `target` is a directory with `Ballerina.toml`; one row for the package.
3. **Directory of sources** — `target` is a directory without `Ballerina.toml` but with `.bal` files; one row per `.bal` file (recursive).

Targets named `*-e` or `*-p` hold compile errors or panic, so they must exit with
status 0 or 1. Their output is not shown in time mode. Measuring them needs
hyperfine 1.20 or later.

## Summary report

`-export-summary` writes a Markdown digest of the same measurements the HTML report shows, intended to be read before the full table. It lists:

- **Regressions** and **Improvements** — cases whose head-vs-base mean difference is at least 1 combined standard deviation *and* at least 1% in relative terms. Both bars must be cleared, so a near-zero standard deviation alone cannot promote a negligible difference.
- **Unreliable measurements** — cases whose own run-to-run coefficient of variation reaches the mode's noise threshold: 5% in time mode, 3% in memory mode. A case that is both noisy and significant is listed once, under Regressions or Improvements, with the noise noted inline.
- **Not measured** — cases with no usable base and head pair.

Each section lists at most 10 entries and says how many more were left for the table.

## Example

```bash
./bal-bench \
  --warmup 4 \
  --runs 10 \
  --export-html bench-report.html \
  main \
  my-branch \
  compiler-tools/benchmark/testdata/single-file/1-v.bal
```

After a successful time-mode run, open `bench-report.html` in a browser to view means, standard deviations, and relative deltas between the two revisions.

For memory usage, run:

```bash
./bal-bench \
  --mode memory \
  --export-html memory-report.html \
  main \
  my-branch \
  compiler-tools/benchmark/testdata/single-file/1-v.bal
```

Memory mode runs each command with `/usr/bin/time` and reports peak RSS in MiB. It uses `-v` on Linux and `-l` on macOS. Warmup runs are discarded, and measured runs are summarized with mean, standard deviation, and median.

## Paired raw samples

Measurements use serial balanced pairs: base/head, head/base, base/head,
head/base. Warmup pairs restart that ordering separately and are discarded.
Time mode invokes hyperfine once per role with one measured run; memory mode
invokes the platform `time` command once per role. Reports retain their local
mean, sample standard deviation, median, and heuristic classifications.

`--samples-jsonl PATH` writes version-1 metadata, individually flushed role
samples, per-case completion records, and a final stream completion record.
`--phase fixed|pilot|final` labels the stream (default `fixed`). A failed run
leaves its earlier samples available for diagnosis.

`--runs-file PATH` accepts a versioned plan, for example
`{"version":1,"counts":{"1-v.bal":12}}`. Counts must exactly match the
resolved case IDs and must be positive integers. It cannot accompany an
explicit `--runs`. IDs are paths relative to a directory target, `.` for a
package target, and the basename for a single file.
