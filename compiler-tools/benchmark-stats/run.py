"""Acquire an independent pilot/final suite from frozen revisions on one host."""

from __future__ import annotations

import argparse
from dataclasses import asdict
import hashlib
import json
import os
from pathlib import Path
import platform
import shlex
import signal
import shutil
import subprocess
import sys
import tempfile
import time

import numpy
import scipy

from manifest import validate_manifest

from stats import (
    CasePlan,
    SuiteResult,
    analyze,
    cap_plans,
    decode,
    plan_counts,
    plan_document,
    read_samples,
    render_report,
    same_derived_statistics,
    write_json,
)


# Planning keeps this much of the deadline in reserve for the estimate's error.
BUDGET_MARGIN_SECONDS = 600
# How long the benchmark tool may take to exit after SIGTERM at the deadline.
STOP_GRACE_SECONDS = 30


class DeadlineExceeded(TimeoutError):
    pass


class MissingFinalMetadata(ValueError):
    """The final stream exists but lacks its newline-terminated metadata line."""


def _environment():
    env = os.environ.copy()
    env.pop("GITHUB_TOKEN", None)
    env.pop("GH_TOKEN", None)
    return env


def _signal_child(child, *, force=False):
    try:
        if os.name == "posix":
            os.killpg(child.pid, signal.SIGKILL if force else signal.SIGTERM)
        elif force:
            child.kill()
        else:
            child.terminate()
    except ProcessLookupError:
        pass


def _command(argv, *, cwd=None, capture=False, timeout=None):
    print("+ " + shlex.join(map(str, argv)), flush=True)
    env = _environment()
    with subprocess.Popen(
        list(map(str, argv)),
        cwd=cwd,
        env=env,
        text=True,
        stdout=subprocess.PIPE if capture else None,
        start_new_session=os.name == "posix",
    ) as child:
        try:
            stdout, _ = child.communicate(timeout=timeout)
        except subprocess.TimeoutExpired:
            _signal_child(child)
            try:
                child.communicate(timeout=STOP_GRACE_SECONDS)
            except subprocess.TimeoutExpired:
                _signal_child(child, force=True)
                child.wait()
            except BaseException:
                _signal_child(child, force=True)
                child.wait()
                raise
            raise DeadlineExceeded("final phase stopped at deadline") from None
        except (Exception, KeyboardInterrupt):
            _signal_child(child)
            try:
                child.communicate(timeout=5)
            except subprocess.TimeoutExpired:
                _signal_child(child, force=True)
                child.wait()
            raise
        if child.returncode:
            raise subprocess.CalledProcessError(child.returncode, argv, stdout)
        return stdout


def _has_metadata(path):
    try:
        with path.open("rb") as stream:
            return stream.readline().endswith(b"\n")
    except FileNotFoundError:
        return False


def validate_identity(samples, suite, manifest, phase):
    meta = samples.metadata
    if (
        meta["suite"] != suite
        or meta["phase"] != phase
        or any(meta[key] != manifest[key] for key in ("base_sha", "head_sha"))
    ):
        raise ValueError("sample/manifest identity mismatch")


def reconstruct(suite: str, manifest: dict, output: Path) -> SuiteResult:
    validate_manifest(manifest)
    pilot = read_samples(output / "pilot.jsonl")
    validate_identity(pilot, suite, manifest, "pilot")
    expected = plan_counts(pilot, 0.05 / 3)
    document = decode((output / "plan.json").read_text())
    if (
        type(document.get("version")) is not int
        or document.get("version") != 1
        or document.get("manifest") != manifest
        or set(document)
        != {"version", "manifest", "counts", "plans", "runtime_estimate"}
    ):
        raise ValueError("plan manifest/schema mismatch")
    plans = {case: CasePlan(**value) for case, value in document["plans"].items()}
    estimate = document["runtime_estimate"]
    if not isinstance(estimate, dict) or set(estimate) != {
        "pilot_wall_seconds",
        "final_seconds",
        "method",
        "deadline_seconds",
        "planning_elapsed_seconds",
        "budget_seconds",
        "cap",
    }:
        raise ValueError("invalid runtime estimate schema")
    elapsed = estimate["pilot_wall_seconds"]
    if type(elapsed) not in (int, float) or not 0 < elapsed < float("inf"):
        raise ValueError("invalid pilot wall duration")
    deadline = estimate["deadline_seconds"]
    planning = estimate["planning_elapsed_seconds"]
    budget = estimate["budget_seconds"]
    cap = None
    if deadline is None:
        if planning is not None or budget is not None:
            raise ValueError("runtime budget without a deadline")
    else:
        if any(
            type(value) not in (int, float) or not 0 <= value < float("inf")
            for value in (deadline, planning)
        ) or not deadline > 0:
            raise ValueError("invalid deadline or planning duration")
        if budget != max(deadline - planning - BUDGET_MARGIN_SECONDS, 0):
            raise ValueError("budget differs from recorded deadline and planning time")
        cap = cap_plans(expected, elapsed / (8 * len(expected)), budget)
    if estimate["cap"] != cap or type(estimate["cap"]) not in (int, type(None)):
        raise ValueError("budget cap differs from independent reconstruction")
    counts = document["counts"]
    if (
        not isinstance(counts, dict)
        or any(type(count) is not int for count in counts.values())
        or set(plans) != set(expected)
        or counts != {case: p.planned_n for case, p in expected.items()}
    ):
        raise ValueError("tampered plan counts")
    if estimate["final_seconds"] != sum(p.estimated_seconds for p in plans.values()):
        raise ValueError("runtime total mismatch")
    for case, expected_plan in expected.items():
        actual = asdict(plans[case])
        seconds = actual.pop("estimated_seconds")
        reference = asdict(expected_plan)
        reference.pop("estimated_seconds")
        fields = ("pilot_variance", "sigma", "estimated_power")
        actual_stats = {key: actual.pop(key) for key in fields}
        reference_stats = {key: reference.pop(key) for key in fields}
        if (
            actual != reference
            or not same_derived_statistics(actual_stats, reference_stats)
            or type(seconds) not in (int, float)
            or not 0 <= seconds < float("inf")
            or seconds != elapsed / (8 * len(plans)) * plans[case].planned_n
        ):
            raise ValueError("plan differs from independent pilot reconstruction")
    path = output / "final.jsonl"
    if path.exists() and not _has_metadata(path):
        raise MissingFinalMetadata("missing or unterminated final stream metadata")
    final = read_samples(path, allow_partial=True)
    validate_identity(final, suite, manifest, "final")
    result = analyze(final, plans)
    result.manifest = manifest
    return result


def _versions():
    versions = {
        "os": platform.platform(),
        "cpu": platform.processor(),
        "machine": platform.machine(),
        "cpu_count": os.cpu_count(),
        "python": platform.python_version(),
        "numpy": numpy.__version__,
        "scipy": scipy.__version__,
    }
    if Path("/proc/cpuinfo").exists():
        versions["cpuinfo"] = Path("/proc/cpuinfo").read_text()
    for name, flags in (
        ("go", ["version"]),
        ("hyperfine", ["--version"]),
        ("wrk", ["--version"]),
    ):
        try:
            proc = subprocess.run(
                [name, *flags],
                capture_output=True,
                text=True,
                check=False,
                env=_environment(),
            )
            versions[name] = (proc.stdout + proc.stderr).strip()
        except OSError as exc:
            versions[name] = str(exc)
    return versions


def run_suite(
    suite: str, manifest: dict, output: Path, tool: Path, deadline: float | None = None
) -> int:
    """Run one suite; the final phase is sized to end `deadline` seconds from now and stopped there."""
    run_started = time.monotonic()
    output = output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    for name in ("pilot.jsonl", "final.jsonl", "plan.json"):
        if (output / name).exists():
            print(
                "nightly suite error: refusing to reuse pilot/final acquisition output",
                file=sys.stderr,
                flush=True,
            )
            return 1
    claim = output / ".coordinator-lock"
    try:
        claim.mkdir()
    except FileExistsError:
        print("nightly suite error: output directory already claimed", file=sys.stderr)
        return 1
    try:
        if os.path.lexists(output / "manifest.json"):
            print("nightly suite error: output manifest already exists", file=sys.stderr)
            return 1
        return _run_claimed_suite(suite, manifest, output, tool, deadline, run_started)
    finally:
        claim.rmdir()


def _run_claimed_suite(
    suite: str,
    manifest: dict,
    output: Path,
    tool: Path,
    deadline: float | None,
    run_started: float,
) -> int:
    result = SuiteResult(1, manifest, suite, "error", [], "suite did not complete")
    worktree = None
    root = None
    operational_error = None
    try:
        validate_manifest(manifest)
        if suite not in ("time", "memory", "http"):
            raise ValueError("unknown suite")
        if manifest.get("skipped"):
            result.completion, result.message = (
                "complete",
                "comparison skipped: " + manifest["skipped"],
            )
            return 0
        control = _command(["git", "rev-parse", "HEAD"], capture=True).strip()
        if control != manifest["control_sha"]:
            raise ValueError("control checkout SHA differs from manifest")
        write_json(output / "manifest.json", manifest, exclusive=True)
        write_json(output / "environment.json", _versions(), exclusive=True)
        write_json(
            output / "policy.json",
            {
                "version": 1,
                "pilot_pairs": 8,
                "warmup_pairs": 4,
                "suite_alpha": 0.05 / 3,
                "case_alpha": "suite_alpha / frozen declared case count",
                "target_power": 0.8,
                "alternative": "2*q",
                "http_warmup": "30s",
                "http_duration": "330s",
                "http_connections": 50,
                "final_budget": "deadline minus elapsed minus "
                f"{BUDGET_MARGIN_SECONDS}s; every case capped at one shared even count",
            },
            exclusive=True,
        )
        tool = tool.resolve(strict=True)
        if suite == "http":
            source = (
                Path(__file__).resolve().parent.parent
                / "benchmark-http/testdata/hello.bal"
            )
            write_json(
                output / "workload.json",
                {
                    "case_id": "hello",
                    "sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
                },
                exclusive=True,
            )
            target = None
        else:
            root = Path(tempfile.mkdtemp(prefix="nightly-perf-workload-"))
            worktree = root / "head"
            _command(
                ["git", "worktree", "add", "--detach", worktree, manifest["head_sha"]]
            )
            target = worktree / "corpus/bench"
            if not target.is_dir():
                raise ValueError("head corpus/bench workload directory missing")
        refs = [manifest["base_sha"], manifest["head_sha"]]

        def acquire(phase, runs=None):
            argv = [
                tool,
                "--phase",
                phase,
                "--samples-jsonl",
                output / f"{phase}.jsonl",
            ]
            if suite == "http":
                argv += [
                    "--repeats",
                    str(runs),
                    "--warmup",
                    "30s",
                    "--duration",
                    "330s",
                    "--conns",
                    "50",
                ]
            else:
                argv += ["--mode", suite, "--warmup", "4"]
                argv += (
                    ["--runs", "8"]
                    if phase == "pilot"
                    else ["--runs-file", output / "plan.json"]
                )
            timeout = None
            if phase == "final" and deadline is not None:
                timeout = max(run_started + deadline - time.monotonic(), 0)
            _command(
                argv + refs + ([] if target is None else [target]), timeout=timeout
            )

        started = time.monotonic()
        acquire("pilot", 8)
        elapsed = time.monotonic() - started
        pilot = read_samples(output / "pilot.jsonl")
        validate_identity(pilot, suite, manifest, "pilot")
        plans = plan_counts(pilot, 0.05 / 3)
        per_pair = elapsed / (8 * len(plans))
        planning = budget = cap = None
        if deadline is not None:
            planning = time.monotonic() - run_started
            budget = max(deadline - planning - BUDGET_MARGIN_SECONDS, 0)
            cap = cap_plans(plans, per_pair, budget)
        for plan in plans.values():
            plan.estimated_seconds = per_pair * plan.planned_n
        document = plan_document(plans, manifest)
        document["runtime_estimate"] = {
            "pilot_wall_seconds": elapsed,
            "final_seconds": sum(p.estimated_seconds for p in plans.values()),
            "method": "pilot wall time per case/pair, including builds, warmups and repeated hyperfine calibration; rough extrapolation",
            "deadline_seconds": deadline,
            "planning_elapsed_seconds": planning,
            "budget_seconds": budget,
            "cap": cap,
        }
        write_json(output / "plan.json", document, exclusive=True)
        stopped = None
        try:
            acquire("final", plans["hello"].planned_n if suite == "http" else None)
        except DeadlineExceeded as exc:
            stopped = exc
            print(f"nightly suite: {exc}", file=sys.stderr, flush=True)
        if stopped is not None and not _has_metadata(output / "final.jsonl"):
            # The tool was stopped before it wrote the final stream's metadata.
            result = SuiteResult(1, manifest, suite, "incomplete", [], str(stopped))
        else:
            final = read_samples(
                output / "final.jsonl", allow_partial=stopped is not None
            )
            validate_identity(final, suite, manifest, "final")
            result = analyze(final, plans)
            result.manifest = manifest
        if stopped is not None:
            # A stop after the stream completed still keeps the case verdicts.
            if result.completion == "complete":
                result.completion = "incomplete"
            result.message = str(stopped)
    except (Exception, KeyboardInterrupt) as exc:
        operational_error = exc
        print(f"nightly suite error: {exc}", file=sys.stderr, flush=True)
        try:
            result = reconstruct(suite, manifest, output)
        except Exception:
            result = SuiteResult(1, manifest, suite, "error", [])
        result.completion, result.message = "error", str(exc)
    finally:
        if worktree is not None:
            try:
                _command(["git", "worktree", "remove", "--force", "--force", worktree])
            except Exception as exc:
                operational_error = exc
                result.completion, result.message = (
                    "error",
                    f"worktree cleanup failed: {exc}",
                )
        if root is not None:
            shutil.rmtree(root, ignore_errors=True)
        write_json(output / "result.json", asdict(result))
        (output / "report.md").write_text(render_report(result), encoding="utf-8")
    return 1 if operational_error or result.completion != "complete" else 0


def _terminated(signum, frame):
    raise InterruptedError("suite terminated")


def main():
    signal.signal(signal.SIGTERM, _terminated)
    parser = argparse.ArgumentParser()
    parser.add_argument("--suite", required=True, choices=("time", "memory", "http"))
    parser.add_argument("--manifest", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--tool", required=True, type=Path)
    parser.add_argument(
        "--deadline-seconds",
        type=float,
        help="wall-time budget for this run; the final phase is sized to fit and stopped at it",
    )
    args = parser.parse_args()
    if args.deadline_seconds is not None and not 0 < args.deadline_seconds < float("inf"):
        parser.error("--deadline-seconds must be a positive finite number")
    try:
        manifest = validate_manifest(decode(args.manifest.read_text()))
    except Exception as exc:
        args.output.mkdir(parents=True, exist_ok=True)
        result = SuiteResult(1, {}, args.suite, "error", [], str(exc))
        write_json(args.output / "coordinator-error.json", asdict(result))
        if not (args.output / "result.json").exists():
            write_json(args.output / "result.json", asdict(result))
        if not (args.output / "report.md").exists():
            (args.output / "report.md").write_text(
                render_report(result), encoding="utf-8"
            )
        return 1
    return run_suite(
        args.suite, manifest, args.output, args.tool, args.deadline_seconds
    )


if __name__ == "__main__":
    raise SystemExit(main())
