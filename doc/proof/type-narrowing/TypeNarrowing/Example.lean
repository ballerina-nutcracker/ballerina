/-
Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).

WSO2 LLC. licenses this file to you under the Apache License,
Version 2.0 (the "License"); you may not use this file except
in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-/
import TypeNarrowing.Sound

/-!
# Shared definitions of the examples
-/

namespace TN.Ex

open St

/-- The variables of the examples. -/
inductive Var where
  | x
  | y
  deriving DecidableEq

/-- The values of the examples: one value of each of three basic types. -/
inductive Val where
  | int
  | str
  | bool
  deriving DecidableEq

/-- The type `int`. -/
def isInt : Ty Val := fun v => v = .int

theorem int_isInt : isInt .int := rfl

theorem str_not_isInt : ¬ isInt .str := by simp [isInt]

/-- Every variable is declared `int|string|boolean`, and none is stable. -/
def κ : Decl Var Val :=
  ⟨fun _ _ => True, fun _ => False, fun T U v => T v ∧ ¬ U v, fun _ _ _ h₁ h₂ => ⟨h₁, h₂⟩, fun _ _ _ h => h.1⟩

/-- No captured variable. -/
def noCaps : Var → Prop := fun _ => False

/-- The store where every variable has the value `v`, before any closure exists. -/
def st (v : Val) : RS Var Val := ⟨fun _ => some v, fun _ => False⟩

/-- Only `x` is captured. -/
def capX : Var → Prop := fun v => v = .x

/-- Unfolds the rules on a concrete program. -/
macro "rules" : tactic =>
  `(tactic| simp [Checked, Nx, abr, normal, valueN, valAt, join, eff, le, setD, narrowT, narrowF, addCaps, clearAsg, withAsg, loopOk,
      bodyStart, start, upd, bot, Exit.abrupt, Exit.ofBool, isInt, noCaps, capX])

end TN.Ex
