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
# Loops

A variable narrowed outside a loop keeps its narrowed type at the top of the loop. That is sound only if every
path back to the top leaves the variable at least as narrow. These examples show a program that breaks this, that
the check rejects it, and what a check without the back-edge condition would accept.
-/

namespace TN.Ex

open St

/-- `int y = x; x = foo(); if x is int { return; }`. -/
def bodyBad : C Var Val :=
  .seq (.value (.ref .x isInt))
    (.seq (.assign .x .other) (.ifElse (.isTest .x isInt) (.returnStmt .skip) .skip))

/-- `if x is int { while c { int y = x; x = foo(); if x is int { return; } } }`. -/
def progBad : C Var Val :=
  .ifElse (.isTest .x isInt) (.whileStmt noCaps .other bodyBad) .skip

/-- The program reads `x` as an `int` on the second iteration while it holds a string. -/
theorem loop_reads_wrong : ∃ s', Run κ progBad (st .int) .wrong s' := by
  refine ⟨⟨upd (st .int).σ .x (some .str), fun _ => False⟩, ?_⟩
  refine Run.ifTrue (Run.isTrue (v := .int) rfl int_isInt) ?_
  refine Run.whileNext (t₁ := .done) (s₂ := ⟨upd (st .int).σ .x (some .str), fun _ => False⟩)
    (Run.other true _) ?_ (Or.inl rfl) ?_
  · refine Run.seqNext (Run.valueVal true true (Run.refOk true (v := .int) rfl int_isInt)) rfl ?_
    refine Run.seqNext (Run.assign (v := .str) true (Run.other true _) trivial (fun h => h.elim)) rfl ?_
    exact Run.ifFalse (Run.isFalse (v := .str) rfl str_not_isInt) (Run.skip _)
  · refine Run.whileBodyLeaves (Run.other true _) ?_ rfl
    exact Run.seqAbrupt (Run.valueAbrupt (Run.refWrong (v := .str) rfl str_not_isInt) rfl) rfl

/-- The state the loop of `progBad` is checked from: `x` is `int`. -/
def atLoop : St Var Val := clearAsg (addCaps noCaps (Nx κ (.isTest .x isInt) (start κ) .tt))

/-- The check rejects the program: `x` is narrowed outside the loop, and the assignment to it reaches the end of
the body. -/
theorem loop_not_checked : ¬ Checked κ progBad (start κ) := by
  intro hc
  have hok : loopOk κ atLoop (Nx κ bodyBad (Nx κ .other atLoop .tt) .done) := hc.2.1.2.2.1
  have h := hok.2 .x (by
    simp [bodyBad, Nx, abr, normal, valueN, valAt, join, setD, narrowT, narrowF, addCaps, clearAsg, start, upd,
      bot, Exit.abrupt, isInt, κ, atLoop]) .str trivial
  simp [eff, narrowT, addCaps, clearAsg, start, upd, isInt, κ, atLoop, Nx, noCaps] at h

/-- Every reference in the program has a static type that contains the narrowed type of its variable. So a check
without the loop rule accepts the program. -/
theorem loop_passes_without_loop_rule :
    Checked κ (.isTest .x isInt) (start κ) ∧ Checked κ .other atLoop ∧
      Checked κ bodyBad (Nx κ .other atLoop .tt) := by
  simp [bodyBad, atLoop, κ]
  rules

/-- `int y = x; x = foo(); if x !is int { return; }`. -/
def bodyRenarrow : C Var Val :=
  .seq (.value (.ref .x isInt))
    (.seq (.assign .x .other) (.ifElse (.isTest .x isInt) .skip (.returnStmt .skip)))

/-- The same loop with the test the other way round: `x` is an `int` again where the body ends. -/
def progRenarrow : C Var Val :=
  .ifElse (.isTest .x isInt) (.whileStmt noCaps .other bodyRenarrow) .skip

/-- The rule of the specification is about assignments and not about types, so the check rejects this program
too, though no run of it reads `x` outside `int`. -/
theorem loop_renarrow_not_checked : ¬ Checked κ progRenarrow (start κ) := by
  intro hc
  have hok : loopOk κ atLoop (Nx κ bodyRenarrow (Nx κ .other atLoop .tt) .done) := hc.2.1.2.2.1
  have h := hok.2 .x (by
    simp [bodyRenarrow, Nx, abr, normal, valueN, valAt, join, setD, narrowT, narrowF, addCaps, clearAsg, start,
      upd, bot, Exit.abrupt, isInt, κ, atLoop]) .str trivial
  simp [eff, narrowT, addCaps, clearAsg, start, upd, isInt, κ, atLoop, Nx, noCaps] at h

/-- `int y = x; if c { x = foo(); break; }`. -/
def bodyBreak : C Var Val :=
  .seq (.value (.ref .x isInt)) (.ifElse .other (.seq (.assign .x .other) .breakStmt) .skip)

/-- `if x is int { while c { int y = x; if c { x = foo(); break; } } }`. -/
def progBreak : C Var Val :=
  .ifElse (.isTest .x isInt) (.whileStmt noCaps .other bodyBreak) .skip

/-- The check accepts it, though the body assigns `x`: the assignment leaves the loop and does not reach the end
of the body. -/
theorem loop_break_checked : Checked κ progBreak (start κ) := by
  simp [progBreak, bodyBreak, κ]
  rules

/-- So no run of it reads `x` outside `int`. -/
theorem loop_break_safe (v : Val) (s' : RS Var Val) : ¬ Run κ progBreak (st v) .wrong s' :=
  no_ill_typed_read (start κ) (agree_start (fun _ h => h)) (fun _ _ _ => trivial) loop_break_checked

/-- After the loop `x` has its declared type again, because the `break` path assigned it: a reference to it as
an `int` there is rejected. -/
theorem loop_break_then_ref_not_checked :
    ¬ Checked κ (.seq (.whileStmt noCaps .other bodyBreak) (.value (.ref .x isInt)))
      (Nx κ (.isTest .x isInt) (start κ) .tt) := by
  intro hc
  have h := hc.2 .str
  revert h
  simp [bodyBreak, κ]
  rules

end TN.Ex
