#!/usr/bin/env python3
# Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
#
# WSO2 LLC. licenses this file to you under the Apache License,
# Version 2.0 (the "License"); you may not use this file except
# in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

"""Regenerates the goldens of one corpus fixture, then verifies them.

Usage (from the repo root):
  make update-fixture F=<fixture>

<fixture> is a .bal file under corpus/bal or corpus/lib, a project directory
directly under corpus/project or corpus/workspace, or a .txtar file under
corpus/recovery.

Some drivers fail every test whose golden they write, so the result of the
-update run is ignored and the same tests are rerun without -update. Exits with
status 1 if that second run fails or does not run the fixture.
"""

import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

# Drivers that write one golden per compiler stage. They discover only the -v
# and -p fixtures of corpus/bal.
STAGE_DRIVERS = {
    "TestASTGeneration": "./nodebuilder",
    "TestCFGGeneration": "./semantics/internal/cfg",
    "TestDesugar": "./desugar",
    "TestBIRGeneration": "./birgen",
}
CORPUS = "./corpus"
PROJECT_DRIVERS = {
    "project": "TestProjectIntegration",
    "workspace": "TestWorkspaceIntegration",
}
OUTCOME_RE = re.compile(r"-(v|e|p|fv|fe|fp)$")


class FixtureError(Exception):
    pass


def select(fixture, root=ROOT):
    """Returns the drivers of a fixture ({test function: package}) and its subtest name."""
    if not fixture:
        raise FixtureError("no fixture given; usage: make update-fixture F=<path to fixture>")
    path = Path(fixture).resolve()
    if not path.exists():
        raise FixtureError(f"{fixture}: no such file or directory")
    corpus = root.resolve() / "corpus"
    parts = path.relative_to(corpus).parts if path.is_relative_to(corpus) else ()
    kind, name = (parts[0], "/".join(parts[1:])) if len(parts) > 1 else ("", "")

    if kind == "recovery" and path.is_file() and path.suffix == ".txtar":
        return {"TestRecovery": CORPUS}, name.removesuffix(".txtar")

    if kind in ("bal", "lib") and path.is_file() and path.suffix == ".bal":
        outcome = OUTCOME_RE.search(path.stem)
        drivers = {"TestIntegration": CORPUS}
        if kind == "lib":
            drivers, name = {"TestLibIntegration": CORPUS}, "lib/" + name
        elif outcome and outcome[1] in ("v", "p"):
            drivers = STAGE_DRIVERS | drivers
    elif kind in PROJECT_DRIVERS and path.is_dir() and len(parts) == 2:
        outcome = OUTCOME_RE.search(path.name)
        drivers = {PROJECT_DRIVERS[kind]: CORPUS}
    else:
        raise FixtureError(
            f"{fixture}: not a supported fixture; expected corpus/{{bal,lib}}/**/*.bal, "
            "corpus/{project,workspace}/<directory> or corpus/recovery/**/*.txtar"
        )
    if not outcome:
        raise FixtureError(f"{fixture}: name must end in -v, -e, -p, -fv, -fe or -fp")
    return drivers, name


def run_pattern(drivers, name):
    """Returns the -run pattern for one subtest; go test matches it per slash-separated element."""
    elements = [f"^{re.escape(element)}$" for element in name.split("/")]
    return "/".join([f"^({'|'.join(drivers)})$", *elements])


def go_test(drivers, name, *flags):
    """Runs the selection; returns the exit status, {test: final action} and the output."""
    command = ["go", "test", "-json", "-count=1", "-run", run_pattern(drivers, name), *drivers.values(), *flags]
    process = subprocess.run(command, cwd=ROOT, stdout=subprocess.PIPE, text=True, encoding="utf-8")
    actions, output = {}, []
    for line in process.stdout.splitlines():
        try:
            event = json.loads(line)
        except json.JSONDecodeError:
            output.append(line + "\n")
            continue
        output.append(event.get("Output", ""))
        if event["Action"] in ("pass", "fail", "skip") and "Test" in event:
            actions[event["Test"]] = event["Action"]
    return process.returncode, actions, "".join(output)


def problems(drivers, name, status, actions):
    """Returns why a verification run does not show that the fixture's goldens are up to date."""
    results = {driver: actions.get(f"{driver}/{name}") for driver in drivers}
    found = [f"{driver} did not run {name}" for driver, action in results.items() if action is None]
    found += [f"{driver} failed for {name}" for driver, action in results.items() if action == "fail"]
    if all(action == "skip" for action in results.values()):
        found.append(f"every driver skips {name}; no golden was updated")
    if status != 0 and not found:
        found.append(f"go test exited with status {status}")
    return found


def main(argv):
    try:
        drivers, name = select(argv[1] if len(argv) == 2 else "")
    except FixtureError as error:
        print(f"update-fixture: {error}", file=sys.stderr)
        return 1
    _, _, update_output = go_test(drivers, name, "-update")
    status, actions, output = go_test(drivers, name)
    found = problems(drivers, name, status, actions)
    if found:
        print(f"--- go test -update\n{update_output}--- go test\n{output}", file=sys.stderr)
        for problem in found:
            print(f"update-fixture: {problem}", file=sys.stderr)
        return 1
    for driver, package in drivers.items():
        print(f"{actions[f'{driver}/{name}']}\t{package}\t{driver}/{name}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
