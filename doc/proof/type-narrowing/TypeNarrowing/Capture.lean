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
# Closures

Creating a closure that refers to a variable ends the narrowing of that variable: a call can run the closure,
which can assign it. A stable variable is the exception. Inside the body, a variable of the enclosing function
that is not stable has its declared type.
-/

namespace TN.Ex

open St

/-- `if x is int { var f = function () { x = foo(); }; f(); int y = x; }`. -/
def progCap : C Var Val :=
  .ifElse (.isTest .x isInt)
    (.seq (.value (.lambda capX noCaps (.assign .x .other)))
      (.seq (.value (.call .other)) (.value (.ref .x isInt))))
    .skip

/-- The call runs the closure, which stores a string in `x`, and the reference then reads it as an `int`. -/
theorem capture_reads_wrong : ∃ s', Run κ progCap (st .int) .wrong s' := by
  refine ⟨⟨upd (st .int).σ .x (some .str), fun z => False ∨ capX z⟩, ?_⟩
  refine Run.ifTrue (Run.isTrue (v := .int) rfl int_isInt) ?_
  refine Run.seqNext (Run.valueVal true true (Run.lambda capX noCaps _ true _)) rfl ?_
  refine Run.seqNext (t₁ := .tt) (s₁ := ⟨upd (st .int).σ .x (some .str), fun z => False ∨ capX z⟩) ?_ rfl ?_
  · refine Run.valueVal true true (Run.call (σ := upd (st .int).σ .x (some .str)) true true (Run.other true _)
      (fun z => ?_) (fun _ _ _ => Or.inr trivial))
    cases z
    · exact Or.inl ⟨Or.inr rfl, fun h => h⟩
    · exact Or.inr rfl
  · exact Run.valueAbrupt (Run.refWrong (v := .str) rfl str_not_isInt) rfl

/-- The check rejects it: after the closure is created, `x` has its declared type. -/
theorem capture_not_checked : ¬ Checked κ progCap (start κ) := by
  intro hc
  have h : ∀ v, eff κ (normal (Nx κ (.value (.call .other)) (normal (Nx κ (.value (.lambda capX noCaps
      (.assign .x .other))) (Nx κ (.isTest .x isInt) (start κ) .tt))))) .x v → isInt v := hc.2.1.2.2
  have h' := h .str (by simp [κ]; rules)
  exact str_not_isInt h'

/-- `if x is int { int y = x; var f = function () { x = foo(); }; }`: the reference comes before the closure. -/
def progBefore : C Var Val :=
  .ifElse (.isTest .x isInt)
    (.seq (.value (.ref .x isInt)) (.value (.lambda capX noCaps (.assign .x .other))))
    .skip

/-- The check accepts it: a variable is narrowed until a closure that refers to it is created. -/
theorem before_capture_checked : Checked κ progBefore (start κ) := by
  simp [progBefore, κ]
  rules

/-- The declarations where `x` is `final`. -/
def κfinal : Decl Var Val := { κ with stable := fun v => v = .x }

/-- `if x is int { var f = function () returns int => x; f(); int y = x; }`. -/
def progFinal : C Var Val :=
  .ifElse (.isTest .x isInt)
    (.seq (.value (.lambda capX noCaps (.value (.ref .x isInt))))
      (.seq (.value (.call .other)) (.value (.ref .x isInt))))
    .skip

/-- With `x` final the check accepts it, in the body and after the call: nothing can assign `x`. -/
theorem final_capture_checked : Checked κfinal progFinal (start κfinal) := by
  simp [progFinal, κfinal]
  rules

/-- With `x` not final the check rejects it: the body reads `x` at its declared type. This is the closure of the
upstream report on expression-bodied anonymous functions. -/
theorem mutable_capture_not_checked : ¬ Checked κ progFinal (start κ) := by
  intro hc
  have h : ∀ v, eff κ (bodyStart κ noCaps (Nx κ (.isTest .x isInt) (start κ) .tt)) .x v → isInt v := hc.2.1.1
  have h' := h .str (by simp [κ]; rules)
  exact str_not_isInt h'

/-- The body does read a string as an `int`, when it runs after `x` was assigned one. -/
theorem body_reads_wrong : ∃ s', Run κ (.value (.ref .x isInt)) (st .str) .wrong s' :=
  ⟨_, Run.valueAbrupt (Run.refWrong (v := .str) rfl str_not_isInt) rfl⟩

end TN.Ex
