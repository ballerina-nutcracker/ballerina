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
import TypeNarrowing.Example

/-!
# `on fail`, and conditions the type checker knows

An `on fail` clause starts from the static state at the failed `check`, not from the state before the statement.
A condition whose static type is the singleton `true` has no false outcome, so the code that would run on it is
checked from the unreachable state.
-/

namespace TN.Ex

open St

/-- `if x is int { do { x = foo(); check f(); } on fail { int y = x; } }`. -/
def progFail : C Var Val :=
  .ifElse (.isTest .x isInt)
    (.onFail (.seq (.assign .x .other) (.value (.check .other))) (.value (.ref .x isInt)))
    .skip

/-- The clause reads a string as an `int`. -/
theorem onFail_reads_wrong : ∃ s', Run κ progFail (st .int) .wrong s' := by
  refine ⟨⟨upd (st .int).σ .x (some .str), fun _ => False⟩, ?_⟩
  refine Run.ifTrue (Run.isTrue (v := .int) rfl int_isInt) ?_
  refine Run.onFailHandle (s₁ := ⟨upd (st .int).σ .x (some .str), fun _ => False⟩) ?_ ?_
  · refine Run.seqNext (t₁ := .done) (Run.assign (v := .str) true (Run.other true _) trivial
      (fun h => h.elim)) rfl ?_
    exact Run.valueAbrupt (Run.checkFail true (Run.other true _)) rfl
  · exact Run.valueAbrupt (Run.refWrong (v := .str) rfl str_not_isInt) rfl

/-- The check rejects it: where the `check` fails, `x` has its declared type. -/
theorem onFail_not_checked : ¬ Checked κ progFail (start κ) := by
  intro hc
  have h : ∀ v, eff κ (Nx κ (.seq (.assign .x .other) (.value (.check .other)))
      (Nx κ (.isTest .x isInt) (start κ) .tt) .fail) .x v → isInt v := hc.2.1.2
  have h' := h .str (by simp [κ]; rules)
  exact str_not_isInt h'

/-- `if x is int { do { check f(); x = foo(); } on fail { int y = x; } }`: the `check` is before the
assignment. -/
def progFailFirst : C Var Val :=
  .ifElse (.isTest .x isInt)
    (.onFail (.seq (.value (.check .other)) (.assign .x .other)) (.value (.ref .x isInt)))
    .skip

/-- The check accepts it: at the only failure, `x` is still an `int`. -/
theorem onFail_first_checked : Checked κ progFailFirst (start κ) := by
  simp [progFailFirst, κ]
  rules

/-- The type `never`. -/
def never : Ty Val := fun _ => False

/-- `if true { } else { never y = x; }`, with the condition known to be true. -/
def progKnown : C Var Val :=
  .ifElse (.known true .other) .skip (.value (.ref .x never))

/-- The check accepts it: the else branch is checked from the unreachable state. -/
theorem known_checked : Checked κ progKnown (start κ) := by
  simp [progKnown, κ]
  rules

/-- So no run reaches the reference. -/
theorem known_safe (v : Val) (s' : RS Var Val) : ¬ Run κ progKnown (st v) .wrong s' :=
  no_ill_typed_read (start κ) (agree_start (fun _ h => h)) (fun _ _ _ => trivial) known_checked

/-- The same program with a condition that is not known. -/
def progUnknown : C Var Val :=
  .ifElse .other .skip (.value (.ref .x never))

/-- It reaches the reference, so classifying a condition as known when it is not is unsound. -/
theorem unknown_reads_wrong : ∃ s', Run κ progUnknown (st .int) .wrong s' :=
  ⟨_, Run.ifFalse (Run.other false _) (Run.valueAbrupt (Run.refWrong (v := .int) rfl (fun h => h)) rfl)⟩

/-- And the check rejects it. -/
theorem unknown_not_checked : ¬ Checked κ progUnknown (start κ) := by
  intro hc
  have h : ∀ v, eff κ (Nx κ .other (start κ) .ff) .x v → never v := hc.2.2
  exact h .int (by simp [κ]; rules)

end TN.Ex
