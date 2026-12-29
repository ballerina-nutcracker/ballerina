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

"""Makes each rule wrong in turn, in a temporary copy of the project, and expects the build to fail."""

import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
BASIC = "TypeNarrowing/Basic.lean"
CONSTRUCTS = "TypeNarrowing/Constructs.lean"

LOOP_DONE = (
    "      withAsg S.asg (Nx κ e (clearAsg (addCaps caps S)) .ff ⊔\n"
    "        Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) .brk ⊔\n"
    "        Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) .done)"
)
LOOP_LEAVES = (
    "      withAsg S.asg (Nx κ e (clearAsg (addCaps caps S)) t ⊔\n"
    "        Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) t)"
)
JOIN = "⟨fun x v => S.nar x v ∨ T.nar x v, fun x => S.cap x ∨ T.cap x, fun x => S.asg x ∨ T.asg x⟩"

# (name, file, text to replace, replacement). Every occurrence is replaced, so a state that the static rules
# and the check both compute stays the same in both.
MUTATIONS = [
    ("true outcome of a type test narrows to the complement", CONSTRUCTS,
     "| .tt => narrowT x U S", "| .tt => narrowF κ x U S"),
    ("false outcome of a type test narrows to the tested type", CONSTRUCTS,
     "| .ff => narrowF κ x U S", "| .ff => narrowT x U S"),
    ("false outcome of a type test takes the difference the wrong way round", BASIC,
     "upd S.nar x (κ.rodiff (S.nar x) U)", "upd S.nar x (κ.rodiff U (S.nar x))"),
    ("negation does not swap the outcomes", CONSTRUCTS,
     "    | .tt => Nx κ a S .ff\n    | .ff => Nx κ a S .tt\n", "    | .tt => Nx κ a S .tt\n    | .ff => Nx κ a S .ff\n"),
    ("false outcome of && ignores a false left operand", CONSTRUCTS,
     "    | t => Nx κ a S t ⊔ Nx κ b (Nx κ a S .tt) t", "    | t => Nx κ b (Nx κ a S .tt) t"),
    ("false outcome of && ignores a false right operand", CONSTRUCTS,
     "    | t => Nx κ a S t ⊔ Nx κ b (Nx κ a S .tt) t", "    | t => Nx κ a S t"),
    ("right operand of && starts from the false outcome of the left", CONSTRUCTS,
     "Nx κ b (Nx κ a S .tt)", "Nx κ b (Nx κ a S .ff)"),
    ("true outcome of || ignores a true left operand", CONSTRUCTS,
     "    | t => Nx κ a S t ⊔ Nx κ b (Nx κ a S .ff) t", "    | t => Nx κ b (Nx κ a S .ff) t"),
    ("right operand of || starts from the true outcome of the left", CONSTRUCTS,
     "Nx κ b (Nx κ a S .ff)", "Nx κ b (Nx κ a S .tt)"),
    ("if-else takes only the then branch", CONSTRUCTS,
     "(Nx κ a (Nx κ c S .tt) t ⊔ Nx κ b (Nx κ c S .ff) t)", "(Nx κ a (Nx κ c S .tt) t ⊔ bot)"),
    ("if-else takes only the else branch", CONSTRUCTS,
     "(Nx κ a (Nx κ c S .tt) t ⊔ Nx κ b (Nx κ c S .ff) t)", "(bot ⊔ Nx κ b (Nx κ c S .ff) t)"),
    ("else branch starts from the true outcome", CONSTRUCTS,
     "Nx κ b (Nx κ c S .ff)", "Nx κ b (Nx κ c S .tt)"),
    ("if-else drops the exits of its condition", CONSTRUCTS,
     "abr (Nx κ c S) t ⊔ (Nx κ a", "(Nx κ a"),
    ("second part of a sequence starts from the true outcome only", CONSTRUCTS,
     "normal (Nx κ a S)", "Nx κ a S .tt"),
    ("a value keeps only the true outcome of its operand", CONSTRUCTS,
     "def valueN (A : Exit → St V Val) : St V Val := A .tt ⊔ A .ff",
     "def valueN (A : Exit → St V Val) : St V Val := A .tt"),
    ("a known condition drops the outcome it has", CONSTRUCTS,
     "if t = .ofBool (!b) then bot", "if t = .ofBool b then bot"),
    ("an assignment keeps the narrowed type", CONSTRUCTS,
     "setD κ x (valueN (Nx κ e S))", "valueN (Nx κ e S)"),
    ("an assignment resets another variable", BASIC,
     "{ S with nar := upd S.nar x (κ.D x), asg",
     "{ S with nar := fun y => if y = x then S.nar x else κ.D y, asg"),
    ("an assignment is not recorded as a possible assignment", BASIC,
     "asg := fun y => S.asg y ∨ y = x }", "asg := S.asg }"),
    ("after a loop only the false condition counts, not break", CONSTRUCTS,
     LOOP_DONE, "      withAsg S.asg (Nx κ e (clearAsg (addCaps caps S)) .ff ⊔\n"
     "        Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) .done)"),
    ("after a loop only break counts, not the false condition", CONSTRUCTS,
     LOOP_DONE, "      withAsg S.asg (Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) .brk ⊔\n"
     "        Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) .done)"),
    ("a loop drops the exits of its body", CONSTRUCTS,
     LOOP_LEAVES, "      withAsg S.asg (Nx κ e (clearAsg (addCaps caps S)) t)"),
    ("no loop rule at the end of a loop body", CONSTRUCTS,
     "loopOk κ (clearAsg (addCaps caps S)) (Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) .done)", "True"),
    ("no loop rule at continue", CONSTRUCTS,
     "loopOk κ (clearAsg (addCaps caps S)) (Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) .cont)", "True"),
    ("the loop rule allows an assignment to a variable narrowed outside the loop", BASIC,
     "(∀ x, E.cap x → S.cap x) ∧ ∀ x, E.asg x → ∀ v, κ.D x v → S.eff κ x v", "(∀ x, E.cap x → S.cap x) ∧ True"),
    ("the loop rule allows a closure created in the loop that is not known at its top", BASIC,
     "(∀ x, E.cap x → S.cap x) ∧ ∀ x, E.asg x", "True ∧ ∀ x, E.asg x"),
    ("return drops the state", CONSTRUCTS,
     "(if t = .ret then normal (Nx κ e S) else bot)", "bot"),
    ("creating a closure captures nothing", CONSTRUCTS,
     "valAt (addCaps caps S) t", "valAt S t"),
    ("a captured variable keeps its narrowed type", BASIC,
     "fun v => S.nar x v ∨ (S.cap x ∧ ¬ κ.stable x ∧ κ.D x v)", "fun v => S.nar x v"),
    ("a closure body starts from the state where the closure is created", CONSTRUCTS,
     "Checked κ body (bodyStart κ L S)", "Checked κ body S"),
    ("a closure body keeps the narrowed type of a variable that is not stable", BASIC,
     "(κ.stable x ∧ ¬ L x ∧ S.eff κ x v)", "(¬ L x ∧ S.eff κ x v)"),
    ("a closure body keeps the narrowed type of a variable it declares", BASIC,
     "(κ.stable x ∧ ¬ L x ∧ S.eff κ x v)", "(κ.stable x ∧ S.eff κ x v)"),
    ("a failed check drops the state", CONSTRUCTS,
     "| .fail => Nx κ e S .fail ⊔ valueN (Nx κ e S)", "| .fail => Nx κ e S .fail"),
    ("an on fail clause starts from the state before the statement", CONSTRUCTS,
     "(Nx κ b S .fail)", "S"),
    ("on fail drops the exits of its clause", CONSTRUCTS,
     "(if t = .fail then bot else Nx κ b S t) ⊔ Nx κ h (Nx κ b S .fail) t", "(if t = .fail then bot else Nx κ b S t)"),
    ("a reference is not checked", CONSTRUCTS,
     "| .ref x T, S => ∀ v, S.eff κ x v → T v", "| .ref _ _, _ => True"),
    ("where paths merge only the first counts", BASIC,
     JOIN, JOIN.replace("S.nar x v ∨ T.nar x v", "S.nar x v")),
    ("where paths merge the captures of the second are lost", BASIC,
     JOIN, JOIN.replace("S.cap x ∨ T.cap x", "S.cap x")),
    ("where paths merge the assignments of the second are lost", BASIC,
     JOIN, JOIN.replace("S.asg x ∨ T.asg x", "S.asg x")),
]


def build(directory: Path) -> bool:
    result = subprocess.run(["lake", "build"], cwd=directory, capture_output=True, text=True)
    return result.returncode == 0


def main() -> int:
    survivors = []
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / "proof"
        shutil.copytree(ROOT, work, ignore=shutil.ignore_patterns(".lake"))
        if not build(work):
            print("the unchanged project does not build")
            return 1
        for name, file, old, new in MUTATIONS:
            path = work / file
            original = path.read_text(encoding="utf-8")
            if old not in original:
                print(f"NOT FOUND  {name}")
                survivors.append(name)
                continue
            path.write_text(original.replace(old, new), encoding="utf-8")
            rejected = not build(work)
            path.write_text(original, encoding="utf-8")
            print(f"{'rejected ' if rejected else 'ACCEPTED '}  {name}")
            if not rejected:
                survivors.append(name)
    print(f"{len(MUTATIONS) - len(survivors)} of {len(MUTATIONS)} wrong rules rejected")
    return 1 if survivors else 0


if __name__ == "__main__":
    sys.exit(main())
