#!/usr/bin/env python3
"""Check the lint tiers and their restrictions using golangci-lint."""

from __future__ import annotations

import argparse
from itertools import chain
import json
import os
from pathlib import Path, PurePosixPath
import subprocess
import sys
import tempfile


BASELINE = frozenset(
    (
        "depguard",
        "dupl",
        "errcheck",
        "exhaustive",
        "gochecksumtype",
        "govet",
        "iface",
        "ineffassign",
        "iotamixing",
        "modernize",
        "reassign",
        "staticcheck",
        "unparam",
        "usetesting",
        "wastedassign",
    )
)
FRONTEND = (
    "birgen", "desugar", "nodebuilder", "parser", "context",
)
DATA = ("ast", "bir", "model")
SEMANTICS = ("semantics",)
FRONTEND_MODULES = (*FRONTEND, *SEMANTICS)
# The flat syntax tree: the frontend tier plus no globals and integer-overflow conversions (gosec
# G115). It is not a strict module: its generated accessors are a uniform API, kept even where
# nothing uses them yet.
CST = ("cst",)
CST_EXTRA = frozenset(("gochecknoglobals", "gosec"))
STRICT = ("semtypes", "common", "decimal", "prettyprint", "runtime", "values")
# Strict modules that keep their existing panic ban on top of the Strict baseline.
STRICT_NO_PANIC = ("decimal",)
NO_PANIC = (*FRONTEND_MODULES, *CST, *STRICT_NO_PANIC)
STRICT_AND_ABOVE = (*STRICT, *DATA, *FRONTEND_MODULES)
TIERS = {
    "strict": STRICT, "data": DATA, "frontend": FRONTEND, "semantics": SEMANTICS, "cst": CST,
}


def required_linters(module: str) -> frozenset[str]:
    required = BASELINE
    if module in SEMANTICS:
        required |= {"gochecknoglobals"}
    if module in CST:
        required |= CST_EXTRA
    if module in NO_PANIC:
        required |= {"forbidigo"}
    return required


def workspace_modules(root: Path) -> list[str]:
    result = subprocess.run(
        ["go", "work", "edit", "-json", str(root / "go.work")],
        text=True, capture_output=True, check=True,
    )
    return [str(PurePosixPath(use["DiskPath"])) for use in json.loads(result.stdout)["Use"]]


def describe_tiers(root: Path) -> str:
    """List each tier's required linters and modules, then the modules in no tier."""
    lines = []
    for tier, modules in TIERS.items():
        common = frozenset.intersection(*map(required_linters, modules))
        if tier == "strict":
            linters = ", ".join(sorted(common))
        else:
            linters = " + ".join(("strict", *sorted(common - BASELINE)))
        labels = []
        for module in modules:
            extra = sorted(required_linters(module) - common)
            labels.append(f"{module} (+ {' + '.join(extra)})" if extra else module)
        lines += [tier, f"  linters: {linters}", f"  modules: {', '.join(labels)}"]
    assigned = set(chain.from_iterable(TIERS.values()))
    root_config = []
    own_config = []
    for module in workspace_modules(root):
        if module in assigned:
            continue
        has_own = module != "." and (root / module / ".golangci.yml").exists()
        (own_config if has_own else root_config).append(module)
    lines += ["no tier, root config", "  linters: see .golangci.yml",
              f"  modules: {', '.join(root_config)}"]
    if own_config:
        lines += ["no tier, own config", "  linters: see each module's .golangci.yml",
                  f"  modules: {', '.join(own_config)}"]
    return "\n".join(lines)


def run_json(arguments: list[str], cwd: Path, **kwargs) -> dict:
    result = subprocess.run(
        ["golangci-lint", *arguments], cwd=cwd, text=True, capture_output=True,
        check=False, **kwargs,
    )
    if result.returncode != 0:
        raise RuntimeError(result.stderr.strip() or result.stdout.strip())
    return json.loads(result.stdout)


def restriction_probe(config: Path, semantics: bool) -> list[str]:
    """Exercise the panic ban, and the semantics globals rule, including exclusions."""
    with tempfile.TemporaryDirectory(prefix="lint-config-") as directory:
        root = Path(directory)
        (root / ".golangci.yml").write_text(config.read_text(encoding="utf-8"), encoding="utf-8")
        (root / "go.mod").write_text("module lintpolicy\n\ngo 1.27\n", encoding="utf-8")
        package = root / "internal" / "analysis" / "scope"
        package.mkdir(parents=True)
        (package / "probe.go").write_text(
            'package scope\nvar lintPolicyGlobal = 1\n'
            'func lintPolicyPanic() { panic("lint policy probe") }\n',
            encoding="utf-8",
        )
        (package / "probe_test.go").write_text(
            'package scope\nimport "testing"\n'
            'var lintPolicyTestGlobal = 1\n'
            'func TestLintPolicy(t *testing.T) { panic("lint policy test probe") }\n',
            encoding="utf-8",
        )
        report = run_json(
            [
                "run", "--config", str(root / ".golangci.yml"),
                "--enable-only", "forbidigo,gochecknoglobals" if semantics else "forbidigo",
                "--allow-parallel-runners", "--concurrency", "1",
                "--issues-exit-code", "0", "--output.json.path", "stdout",
                "--output.text.path", os.devnull, "--show-stats=false", "./...",
            ],
            root, env={**os.environ, "GOWORK": "off"},
        )
        issues = report.get("Issues") or []
        errors = []
        expected = [("probe.go", 3, "forbidigo"), ("probe_test.go", 4, "forbidigo")]
        if semantics:
            expected.append(("probe.go", 2, "gochecknoglobals"))
        for filename, line, linter in expected:
            if not any(
                issue["FromLinter"] == linter
                and Path(issue["Pos"]["Filename"]).name == filename
                and issue["Pos"]["Line"] == line
                for issue in issues
            ):
                errors.append(f"{linter} did not reject {filename}:{line} in the policy probe")
        for issue in issues:
            if issue["FromLinter"] not in {"forbidigo", "gochecknoglobals"}:
                errors.append(f"policy probe failed: {issue['Text']}")
            elif (
                semantics
                and issue["FromLinter"] == "gochecknoglobals"
                and Path(issue["Pos"]["Filename"]).name == "probe_test.go"
            ):
                errors.append("gochecknoglobals rejected probe_test.go:3 in the policy probe")
        return errors


def check_configs(root: Path) -> list[str]:
    errors = []
    enabled_cache = {}
    probe_cache = {}
    for module in chain.from_iterable(TIERS.values()):
        directory = root / module
        config = directory / ".golangci.yml"
        if config.is_symlink() and not config.exists():
            errors.append(f"{module}: broken lint config symlink")
            continue
        if not config.exists():
            config = root / ".golangci.yml"
        try:
            config = config.resolve(strict=True)
            if config not in enabled_cache:
                report = run_json(["linters", "--json", "--config", str(config)], root)
                enabled_cache[config] = {item["name"] for item in report["Enabled"]}
            expected = required_linters(module)
            enabled = enabled_cache[config]
            missing = expected - enabled
            if missing:
                errors.append(f"{module}: missing linters: {', '.join(sorted(missing))}")
            # Panic-allowed tiers are minimums: an extra panic ban there is accepted, not probed.
            if module in NO_PANIC and expected <= enabled:
                globals_banned = module in SEMANTICS or module in CST
                key = (config, globals_banned)
                if key not in probe_cache:
                    probe_cache[key] = restriction_probe(config, semantics=globals_banned)
                errors.extend(f"{module}: {error}" for error in probe_cache[key])
        except (OSError, ValueError, KeyError, RuntimeError) as error:
            errors.append(f"{module}: cannot check lint config: {error}")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--data-modules", action="store_true",
                        help="print modules requiring the node-base visibility check")
    parser.add_argument("--strict-modules", action="store_true",
                        help="print modules requiring the function usage and shallow declaration checks")
    parser.add_argument("--tiers", action="store_true",
                        help="print each tier's required linters and workspace modules")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[2]
    if args.data_modules:
        print(" ".join(DATA))
        return 0
    if args.strict_modules:
        print(" ".join(STRICT_AND_ABOVE))
        return 0
    if args.tiers:
        print(describe_tiers(root))
        return 0
    errors = check_configs(root)
    if errors:
        print("Lint config policy failed:", file=sys.stderr)
        for error in errors:
            print(f"  {error}", file=sys.stderr)
        return 1
    print(f"Lint configs meet the minimums of every tier: {', '.join(TIERS)}.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
