#!/usr/bin/env python3
"""Report corpus tests that exercise exactly the same code as another corpus test.

Every corpus case runs in its own process of a coverage-instrumented build of the
corpus test binary. Its trace is the set of basic blocks it executes in the
workspace packages that binary links, excluding test support. Cases with the same
trace are duplicates: all but one can be removed without losing block coverage.

The packages to trace come from the build graph and the cases from the corpus
drivers, so changes to the compiler or runtime need no change here.
"""

from __future__ import annotations

import argparse
import os
import re
import subprocess
import sys
import tempfile
from collections import defaultdict
from collections.abc import Iterable, Mapping
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
CORPUS_DIR = REPO_ROOT / "corpus"
MODULE = "github.com/ballerina-nutcracker/ballerina"
# Prefixes, so that the generated corpus.test package is left out too.
TEST_SUPPORT = (f"{MODULE}/corpus", f"{MODULE}/test_util")
# Lang library functions such as float:floor and float:ceiling share one wrapper and
# differ only in the math function they pass to it, so math has to be traced too.
TRACED_STANDARD_PACKAGES = ("math",)
# Top-level tests whose subtests are the corpus cases, with the directory that
# each subtest name is relative to.
DRIVERS = {
    "TestIntegration": "corpus/bal",
    "TestLibIntegration": "corpus",
    "TestProjectIntegration": "corpus/project",
    "TestWorkspaceIntegration": "corpus/workspace",
    "TestRecovery": "corpus/recovery",
}
RESULT = re.compile(r"^\s*--- (PASS|FAIL|SKIP): (\S+)", re.MULTILINE)
CASE_TIMEOUT_SECONDS = 300

# Some blocks run or not depending on map iteration order and goroutine
# scheduling. They are found by re-tracing a spread of cases, ignored when
# looking for candidates, and then checked by re-tracing the candidates.
CALIBRATION_CASES = 64
CALIBRATION_RUNS = 8
CONFIRMATION_RUNS = 16

Trace = int  # Bit set of executed blocks, indexed by position in the coverage profile.


def run_go(*args: str) -> str:
    return subprocess.run(
        ["go", *args], cwd=REPO_ROOT, check=True, stdout=subprocess.PIPE, text=True
    ).stdout


def is_traced_package(package: str) -> bool:
    if package in TRACED_STANDARD_PACKAGES:
        return True
    return package.startswith(f"{MODULE}/") and not package.startswith(TEST_SUPPORT)


def build_test_binary(output: Path) -> None:
    dependencies = run_go("list", "-deps", "-test", "./corpus").splitlines()
    # Test variants are listed as "path [root.test]"; only plain import paths are instrumented.
    traced = sorted(package for package in dependencies if is_traced_package(package) and " " not in package)
    run_go("test", "-c", "-covermode=set", f"-coverpkg={','.join(traced)}", "-o", str(output), "./corpus")


def test_pattern(name: str) -> str:
    """Return the -test.run pattern that selects exactly this subtest."""
    return "/".join(f"^{re.escape(part)}$" for part in name.split("/"))


def parse_results(output: str) -> dict[str, str]:
    """Map each corpus case in `-test.v` output to PASS, FAIL or SKIP."""
    return {name: status for status, name in RESULT.findall(output) if "/" in name}


def discover_cases(binary: Path) -> list[str]:
    drivers = "|".join(DRIVERS)
    result = subprocess.run(
        [str(binary), "-test.v", "-test.run", f"^({drivers})$"],
        cwd=CORPUS_DIR, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace",
    )
    results = parse_results(result.stdout)
    failed = sorted(name for name, status in results.items() if status == "FAIL")
    if failed or result.returncode != 0:
        raise RuntimeError(
            "corpus tests must pass before they can be compared; failed: " + (", ".join(failed) or "test binary")
        )
    missing = [driver for driver in DRIVERS if not any(name.startswith(f"{driver}/") for name in results)]
    if missing:
        raise RuntimeError(f"no corpus cases found for {', '.join(missing)}; update DRIVERS in {__file__}")
    return sorted(name for name, status in results.items() if status == "PASS")


def parse_profile(profile: bytes) -> Trace:
    """Return the blocks a `-covermode=set` text profile marks as executed.

    One binary always writes its blocks in the same order, so positions are
    comparable between profiles.
    """
    blocks = profile.splitlines()[1:]
    if not blocks:
        raise RuntimeError("empty coverage profile")
    return int(b"".join(block[-1:] for block in blocks), 2)


def trace_case(binary: Path, name: str) -> Trace:
    # A process per case keeps package-level caches filled by one case from hiding code run by another.
    with tempfile.TemporaryDirectory() as directory:
        profile = Path(directory) / "profile.out"
        result = subprocess.run(
            [str(binary), "-test.run", test_pattern(name), f"-test.coverprofile={profile}"],
            cwd=CORPUS_DIR, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace",
            env={**os.environ, "GOMAXPROCS": "1"}, timeout=CASE_TIMEOUT_SECONDS,
        )
        if result.returncode != 0 or "no tests to run" in result.stdout:
            raise RuntimeError(f"{name} failed when run on its own:\n{result.stdout}")
        return parse_profile(profile.read_bytes())


def trace_cases(pool: ThreadPoolExecutor, binary: Path, names: Iterable[str], runs: int) -> dict[str, list[Trace]]:
    futures = {name: [pool.submit(trace_case, binary, name) for _ in range(runs)] for name in names}
    return {name: [future.result() for future in pending] for name, pending in futures.items()}


def always_hit(traces: Iterable[Trace]) -> Trace:
    common = -1
    for trace in traces:
        common &= trace
    return common


def ever_hit(traces: Iterable[Trace]) -> Trace:
    union = 0
    for trace in traces:
        union |= trace
    return union


def varying_blocks(traces: Iterable[Trace]) -> Trace:
    traces = list(traces)
    return ever_hit(traces) & ~always_hit(traces)


def candidate_groups(traces: Mapping[str, Trace], ignored: Trace) -> list[list[str]]:
    groups: dict[Trace, list[str]] = defaultdict(list)
    for name, trace in sorted(traces.items()):
        groups[trace & ~ignored].append(name)
    return [names for names in groups.values() if len(names) > 1]


def same_coverage(left: list[Trace], right: list[Trace]) -> bool:
    """Report whether no block runs every time in one case and never in the other.

    A block that only runs sometimes is not coverage a case can be kept for, and
    treating it as such would make the verdict change between runs.
    """
    return not (always_hit(left) & ~ever_hit(right) or always_hit(right) & ~ever_hit(left))


def split_group(names: Iterable[str], traces: Mapping[str, list[Trace]]) -> list[list[str]]:
    """Split a candidate group into the groups whose repeated traces agree."""
    groups: list[list[str]] = []
    for name in names:
        for group in groups:
            if all(same_coverage(traces[name], traces[member]) for member in group):
                group.append(name)
                break
        else:
            groups.append([name])
    return [group for group in groups if len(group) > 1]


def find_duplicates(binary: Path, jobs: int) -> tuple[int, list[list[str]]]:
    """Return the number of cases compared and the groups that cover the same code."""
    names = discover_cases(binary)
    print(f"Tracing {len(names)} corpus cases", flush=True)
    with ThreadPoolExecutor(jobs) as pool:
        traces = {name: runs[0] for name, runs in trace_cases(pool, binary, names, 1).items()}
        sample = names[:: max(1, len(names) // CALIBRATION_CASES)]
        calibration = trace_cases(pool, binary, sample, CALIBRATION_RUNS)
        ignored = ever_hit(varying_blocks(runs) for runs in calibration.values())
        candidates = candidate_groups(traces, ignored)
        members = [name for group in candidates for name in group]
        print(f"Confirming {len(members)} candidates", flush=True)
        confirmation = trace_cases(pool, binary, members, CONFIRMATION_RUNS)
    return len(names), [group for names in candidates for group in split_group(names, confirmation)]


def fixture_path(name: str) -> str:
    driver, _, case = name.partition("/")
    suffix = ".txtar" if driver == "TestRecovery" else ""
    return f"{DRIVERS[driver]}/{case}{suffix}"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--jobs", type=int, default=os.cpu_count() or 4, help="cases to trace at once (default: CPU count)")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as directory:
        binary = Path(directory) / "corpus.test"
        try:
            build_test_binary(binary)
            count, duplicates = find_duplicates(binary, args.jobs)
        except (RuntimeError, subprocess.SubprocessError) as error:
            print(f"Cannot compare corpus tests: {error}", file=sys.stderr)
            return 2
    for group in duplicates:
        print("\nThese tests run exactly the same code; keep one and remove the rest with their goldens:", file=sys.stderr)
        for name in group:
            print(f"  {fixture_path(name)}", file=sys.stderr)
    redundant = sum(len(group) - 1 for group in duplicates)
    print(f"\nCorpus duplicates: {redundant} redundant of {count} cases")
    return 1 if duplicates else 0


if __name__ == "__main__":
    raise SystemExit(main())
