"""Version-1 paired samples and independent fixed-size nightly inference."""

from __future__ import annotations

from dataclasses import asdict, dataclass
import json
import math
from pathlib import Path
import re
import sys
import tempfile

import numpy as np
from scipy.stats import chi2, nct, t
from formatting import display
from jsonio import decode

UNITS = {"time": "s", "memory": "MiB", "http": "req/s"}
MODEL = (
    "Nominal inference under approximately independent normal paired log differences; "
    "runner stationarity and unconditional false-alert/power guarantees are not established."
)
HTTP_METRICS = {
    "avg_ms",
    "stdev_ms",
    "max_ms",
    "p99_ms",
    "error_pct",
    "startup_s",
    "rss_mib",
}


def same_derived_statistics(saved, rebuilt):
    """Compare derived floats across hosts without relaxing types or structure."""
    if type(saved) is not type(rebuilt):
        return False
    if isinstance(rebuilt, dict):
        return saved.keys() == rebuilt.keys() and all(
            same_derived_statistics(saved[key], value) for key, value in rebuilt.items()
        )
    if isinstance(rebuilt, float):
        return math.isfinite(saved) and math.isclose(
            saved, rebuilt, rel_tol=1e-12, abs_tol=1e-12
        )
    return saved == rebuilt


def write_json(path: Path, value, *, exclusive: bool = False):
    """Create a new file exclusively, or atomically publish a replaceable file."""
    text = json.dumps(value, indent=2, sort_keys=True, allow_nan=False) + "\n"
    if exclusive:
        with path.open("x", encoding="utf-8") as stream:
            stream.write(text)
        return
    stream = tempfile.NamedTemporaryFile(
        mode="w",
        encoding="utf-8",
        dir=path.parent,
        prefix=f".{path.name}.",
        delete=False,
    )
    temporary = Path(stream.name)
    try:
        with stream:
            stream.write(text)
        temporary.replace(path)
    finally:
        temporary.unlink(missing_ok=True)


def _integer(value, minimum=0):
    return type(value) is int and minimum <= value <= sys.maxsize


def _positive(value):
    return type(value) in (int, float) and math.isfinite(value) and value > 0


def _keys(value, required, optional=()):
    if (
        not isinstance(value, dict)
        or not set(required) <= value.keys()
        or value.keys() - set(required) - set(optional)
    ):
        raise ValueError("invalid event schema")


def _metadata(value):
    _keys(
        value,
        {
            "type",
            "version",
            "base_sha",
            "head_sha",
            "suite",
            "phase",
            "cases",
            "counts",
            "unit",
        },
    )
    if (
        value["type"] != "metadata"
        or type(value["version"]) is not int
        or value["version"] != 1
    ):
        raise ValueError("unsupported sample metadata")
    for key in ("base_sha", "head_sha"):
        if not isinstance(value[key], str) or not re.fullmatch(
            r"[0-9a-f]{40}", value[key]
        ):
            raise ValueError(f"invalid {key}")
    suite = value["suite"]
    if (
        not isinstance(suite, str)
        or suite not in UNITS
        or value["unit"] != UNITS[suite]
        or value["phase"] not in ("fixed", "pilot", "final")
    ):
        raise ValueError("invalid suite, phase or unit")
    ids = value["cases"]
    if (
        not isinstance(ids, list)
        or not ids
        or any(
            not isinstance(x, str)
            or not x
            or x.startswith("/")
            or "\\" in x
            or ".." in x.split("/")
            for x in ids
        )
    ):
        raise ValueError("invalid case IDs")
    if ids != sorted(set(ids)) or (suite == "http" and ids != ["hello"]):
        raise ValueError("duplicate/unsorted case IDs")
    counts = value["counts"]
    if (
        not isinstance(counts, dict)
        or set(counts) != set(ids)
        or any(not _integer(n, 1) for n in counts.values())
    ):
        raise ValueError("invalid declared counts")


@dataclass
class SampleSet:
    metadata: dict
    pairs: dict[str, list[tuple[float, float]]]
    completed: set[str]
    complete: bool


def read_samples(path: Path, *, allow_partial: bool = False) -> SampleSet:
    lines = path.read_bytes().splitlines(keepends=True)
    if not lines:
        raise ValueError("missing sample metadata")
    if not lines[0].endswith(b"\n"):
        raise ValueError("unterminated metadata")
    metadata = decode(lines[0].decode("utf-8"))
    _metadata(metadata)
    events = {case: [] for case in metadata["cases"]}
    completed = set()
    complete = False
    active = None
    for index, encoded in enumerate(lines[1:], 1):
        if complete:
            raise ValueError("data after stream completion")
        try:
            line = encoded.decode("utf-8")
        except UnicodeDecodeError as exc:
            if (
                allow_partial
                and index == len(lines) - 1
                and not encoded.endswith(b"\n")
            ):
                break
            raise ValueError("invalid UTF-8 event") from exc
        try:
            event = decode(line)
        except json.JSONDecodeError:
            if allow_partial and index == len(lines) - 1 and not line.endswith("\n"):
                break
            raise
        if not isinstance(event, dict):
            raise ValueError("event must be an object")
        unterminated = not line.endswith("\n")
        if unterminated and not allow_partial:
            raise ValueError("unterminated sample event")
        kind = event.get("type")
        if kind == "complete":
            _keys(event, {"type"})
            if completed != set(events):
                raise ValueError("premature stream completion")
            if unterminated:
                break
            complete = True
            continue
        case = event.get("case_id")
        if not isinstance(case, str) or case not in events or case in completed:
            raise ValueError("unknown or already completed case")
        if active is not None and active != case:
            raise ValueError("case changed without completion")
        active = case
        values = events[case]
        if kind == "case_complete":
            _keys(event, {"type", "case_id"})
            if len(values) != 2 * metadata["counts"][case]:
                raise ValueError("case completed with wrong count")
            if unterminated:
                break
            completed.add(case)
            active = None
        elif kind == "sample":
            _keys(
                event,
                {"type", "case_id", "pair", "role", "position", "value", "unit"},
                {"metrics"},
            )
            pair, position = divmod(len(values), 2)
            role = ("base", "head")[(pair + position) % 2]
            if (
                not _integer(event["pair"])
                or not _integer(event["position"])
                or event["pair"] != pair
                or event["position"] != position
                or event["role"] != role
                or pair >= metadata["counts"][case]
                or event["unit"] != metadata["unit"]
                or not _positive(event["value"])
            ):
                raise ValueError("invalid pair role/order/value/unit")
            metrics = event.get("metrics", {})
            if not isinstance(metrics, dict) or any(
                type(x) not in (int, float) or not math.isfinite(x) or x < 0
                for x in metrics.values()
            ):
                raise ValueError("invalid descriptive metrics")
            if metadata["suite"] == "http" and set(metrics) != HTTP_METRICS:
                raise ValueError("missing/unknown HTTP metrics")
            if metadata["suite"] != "http" and metrics:
                raise ValueError("unexpected descriptive metrics")
            if unterminated:
                break
            values.append(float(event["value"]))
        else:
            raise ValueError("unknown event type")
    if not complete and not allow_partial:
        raise ValueError("incomplete sample stream")
    pairs = {}
    for case, values in events.items():
        pairs[case] = []
        for pair in range(len(values) // 2):
            first, second = values[2 * pair : 2 * pair + 2]
            pairs[case].append((first, second) if pair % 2 == 0 else (second, first))
    return SampleSet(metadata, pairs, completed, complete)


def _moments(values):
    values = np.asarray(values, dtype=float)
    centered = values - values[0]
    return float(values[0] + np.mean(centered)), float(np.std(centered, ddof=1))


def _logs(pairs, suite):
    values = np.asarray(pairs, dtype=float)
    if (
        values.ndim != 2
        or values.shape[1] != 2
        or not np.all(np.isfinite(values))
        or np.any(values <= 0)
    ):
        raise ValueError("invalid primary pairs")
    ratios = np.log(values[:, 1]) - np.log(values[:, 0])
    return -ratios if suite == "http" else ratios


def threshold(suite):
    return -math.log(0.90) if suite == "http" else math.log(1.05)


@dataclass
class CasePlan:
    case_id: str
    suite: str
    base_sha: str
    head_sha: str
    pilot_n: int
    pilot_variance: float
    sigma: float
    q: float
    alpha: float
    target_power: float
    design_alternative: float
    planned_n: int
    estimated_power: float
    estimated_seconds: float


def planning_power(n, alpha, q, sigma):
    value = float(nct.sf(t.isf(alpha, n - 1), n - 1, math.sqrt(n) * q / sigma))
    if not math.isfinite(value) or not 0 <= value <= 1:
        raise ValueError("nonfinite/invalid planning power")
    return value


def plan_counts(pilot: SampleSet, suite_alpha: float) -> dict[str, CasePlan]:
    meta = pilot.metadata
    _metadata(meta)
    if pilot.completed != set(meta["cases"]) or any(
        len(pilot.pairs.get(case, [])) != 8 for case in meta["cases"]
    ):
        raise ValueError("invalid pilot pair count/completion")
    if (
        not pilot.complete
        or meta["phase"] != "pilot"
        or any(n != 8 for n in meta["counts"].values())
    ):
        raise ValueError("planning requires a complete eight-pair pilot")
    if not _positive(suite_alpha) or not math.isclose(
        suite_alpha, 0.05 / 3, rel_tol=0, abs_tol=1e-15
    ):
        raise ValueError("invalid frozen suite alpha")
    alpha = suite_alpha / len(meta["cases"])
    q = threshold(meta["suite"])
    plans = {}
    for case in meta["cases"]:
        _, sd = _moments(_logs(pilot.pairs[case], meta["suite"]))
        sigma = max(q / 10, sd * math.sqrt(7 / chi2.ppf(0.05, 7)))
        if not _positive(sigma):
            raise ValueError("invalid pilot noise scale")
        upper = 12
        while planning_power(upper, alpha, q, sigma) < 0.8:
            if upper > sys.maxsize // 2:
                raise ValueError("unrepresentable planned sample count")
            upper *= 2
        low = 12
        while low < upper:
            mid = (low + upper) // 2
            if planning_power(mid, alpha, q, sigma) >= 0.8:
                upper = mid
            else:
                low = mid + 1
        # Keep equal numbers of base-first and head-first pairs.
        planned_n = low + low % 2
        plans[case] = CasePlan(
            case,
            meta["suite"],
            meta["base_sha"],
            meta["head_sha"],
            8,
            sd * sd,
            sigma,
            q,
            alpha,
            0.8,
            2 * q,
            planned_n,
            planning_power(planned_n, alpha, q, sigma),
            0.0,
        )
    return plans


MIN_FINAL_PAIRS = 12


def cap_plans(plans: dict[str, CasePlan], per_pair_seconds: float, budget_seconds: float):
    """Cap every case at one shared even count so the final phase fits the budget.

    Returns the cap, or None when the uncapped plan already fits. When even the
    minimum count does not fit, the minimum is used and the deadline backstop
    decides how much is acquired.
    """
    if not _positive(per_pair_seconds) or not (
        type(budget_seconds) in (int, float)
        and math.isfinite(budget_seconds)
        and budget_seconds >= 0
    ):
        raise ValueError("invalid runtime budget")
    counts = [p.planned_n for p in plans.values()]

    def fits(cap):
        return sum(min(n, cap) for n in counts) * per_pair_seconds <= budget_seconds

    if fits(max(counts)):
        return None
    low, high = MIN_FINAL_PAIRS // 2, max(counts) // 2
    while low < high:
        mid = (low + high + 1) // 2
        if fits(2 * mid):
            low = mid
        else:
            high = mid - 1
    cap = 2 * low
    for plan in plans.values():
        if plan.planned_n > cap:
            plan.planned_n = cap
            plan.estimated_power = planning_power(cap, plan.alpha, plan.q, plan.sigma)
    return cap


@dataclass
class CaseResult:
    case_id: str
    status: str
    pilot_n: int
    planned_n: int
    observed_n: int
    alpha: float
    q: float
    target_power: float
    design_alternative: float
    model: str
    statistics: dict | None = None
    message: str | None = None


@dataclass
class SuiteResult:
    version: int
    manifest: dict
    suite: str
    completion: str
    cases: list[CaseResult]
    message: str | None = None


def _descriptive(values):
    mean, sd = _moments(values)
    return {"mean": mean, "stddev": sd, "median": float(np.median(values))}


def _infer(result, pairs, plan, suite):
    mean, sd = _moments(_logs(pairs, suite))
    critical = float(t.isf(plan.alpha, len(pairs) - 1))
    lower, upper = mean - critical * sd / math.sqrt(
        len(pairs)
    ), mean + critical * sd / math.sqrt(len(pairs))
    if not all(math.isfinite(x) for x in (mean, sd, lower, upper)):
        raise ValueError("nonfinite inference")
    result.status = (
        "regression"
        if lower - plan.q > 1e-12
        else "no_regression" if plan.q - upper > 1e-12 else "inconclusive"
    )
    try:
        effect = 100 * math.expm1(-mean if suite == "http" else mean)
        bound = (
            -100 * math.expm1(-lower)
            if suite == "http"
            else 100 * math.expm1(lower)
        )
        values = np.asarray(pairs)
        result.statistics = {
            "mean_log_ratio": mean,
            "log_stddev": sd,
            "lower": lower,
            "upper": upper,
            "head_vs_base_pct": effect,
            "regression_lower_bound_pct": bound,
            "threshold_pct": 10 if suite == "http" else 5,
            "inference_n": len(pairs),
            "base": _descriptive(values[:, 0]),
            "head": _descriptive(values[:, 1]),
            "bounds": "separately one-sided; not a simultaneous two-sided interval",
        }
        json.dumps(result.statistics, allow_nan=False)
    except (OverflowError, ValueError) as exc:
        result.status, result.statistics, result.message = (
            "error",
            None,
            str(exc),
        )


def analyze(final: SampleSet, plans: dict[str, CasePlan]) -> SuiteResult:
    meta = final.metadata
    _metadata(meta)
    if not final.completed <= set(meta["cases"]) or set(final.pairs) != set(
        meta["cases"]
    ):
        raise ValueError("invalid final case set")
    if meta["phase"] != "final" or set(plans) != set(meta["cases"]):
        raise ValueError("final/plan case or phase mismatch")
    cases = []
    for case in meta["cases"]:
        plan = plans[case]
        if (
            plan.case_id != case
            or plan.suite != meta["suite"]
            or plan.base_sha != meta["base_sha"]
            or plan.head_sha != meta["head_sha"]
            or not _integer(plan.planned_n, 12)
            or meta["counts"][case] != plan.planned_n
            or plan.pilot_n != 8
            or not math.isclose(
                plan.alpha, 0.05 / 3 / len(plans), rel_tol=0, abs_tol=1e-15
            )
            or plan.q != threshold(meta["suite"])
            or plan.target_power != 0.8
            or plan.design_alternative != 2 * plan.q
        ):
            raise ValueError("final/plan identity or policy mismatch")
        pairs = final.pairs[case]
        if len(pairs) > plan.planned_n:
            raise ValueError("too many final pairs")
        if pairs:
            _logs(pairs, meta["suite"])
        result = CaseResult(
            case,
            "incomplete",
            8,
            plan.planned_n,
            len(pairs),
            plan.alpha,
            plan.q,
            plan.target_power,
            plan.design_alternative,
            MODEL,
        )
        usable = len(pairs) - len(pairs) % 2
        if case in final.completed:
            if len(pairs) != plan.planned_n:
                raise ValueError("completed case count mismatch")
            _infer(result, pairs, plan, meta["suite"])
        elif usable >= MIN_FINAL_PAIRS:
            # Acquisition stopped on time or failure, so the balanced AB/BA
            # prefix's size can depend on measured durations and the stated
            # alpha is not established for it. A regression still holds as
            # evidence, but a partial case never claims no_regression.
            _infer(result, pairs[:usable], plan, meta["suite"])
            if result.status == "no_regression":
                result.status = "inconclusive"
            partial = f"partial: inference on {usable} of {plan.planned_n} planned pairs"
            result.message = (
                partial if result.message is None else f"{partial}; {result.message}"
            )
        cases.append(result)
    completion = (
        "error"
        if any(c.status == "error" for c in cases)
        else "complete" if final.complete else "incomplete"
    )
    return SuiteResult(1, {}, meta["suite"], completion, cases)


def render_report(result: SuiteResult):
    lines = [
        f"# Nightly {result.suite}: {result.completion}",
        "",
        MODEL,
        "",
        "Effects are geometric head-versus-base changes. Bounds are separately one-sided.",
        "",
        "| Case | Status | Final pairs | Head vs base | Regression lower bound | Alpha |",
        "|---|---|---:|---:|---:|---:|",
    ]
    for case in result.cases:
        stats = case.statistics
        effect = f"{stats['head_vs_base_pct']:+.4f}%" if stats else "—"
        bound = f"{stats['regression_lower_bound_pct']:.4f}%" if stats else "—"
        status = case.status
        if (case.message or "").startswith("partial:"):
            # The message carries the inference count, which differs from the
            # acquired count in the next column.
            status = f"{status} ({display(case.message)})"
        lines.append(
            f"| {display(case.case_id)} | {status} | {case.observed_n}/{case.planned_n} | {effect} | {bound} | {case.alpha:.8g} |"
        )
    if result.message:
        lines.extend(["", display(result.message)])
    lines.extend(
        [
            "",
            "Pilot samples are excluded from final inference. Inconclusive and incomplete cases are not clean passes.",
            "",
        ]
    )
    return "\n".join(lines)


def plan_document(plans, manifest):
    return {
        "version": 1,
        "manifest": manifest,
        "counts": {case: p.planned_n for case, p in plans.items()},
        "plans": {case: asdict(p) for case, p in plans.items()},
    }
