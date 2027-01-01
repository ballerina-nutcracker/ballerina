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
import DefiniteAssignment.References

/-!
# The failure set, by example

`failureSet c s` is what an `on fail` clause of `c` starts from: the variables definitely assigned at the first `check`
or `fail` in `c`, or at the end of `c` if it has none, intersected over the branches of control flow. `Sound.lean`
proves that it holds at every failure (`failureSet_sound`). This file works the rule out on small programs, over the
local variables `x` and `y`. `f` is an imported function.
-/

namespace DA

open VSet

/-- The first part of a sequence that can fail decides the failure set of the sequence. -/
theorem failureSet_sequence_first {V : Type} (a b : C V) (s : VSet V) (h : mayFail a = true) :
    failureSet (.sequence a b) s = failureSet a s := by
  simp [failureSet, firstOf, pick, h]

/-- After `trap e`, exactly what was assigned before it is assigned. -/
theorem F_trap {V : Type} (e : C V) (s : VSet V) : F (.trapExpr e) s = s := by
  simp [F, Fx, Fs.trapped]

namespace FailureExample

/-- The two variables. -/
inductive LV where
  | x
  | y
  deriving DecidableEq

/-- Both are local. -/
def κL : LV → VarKind := fun _ => .local

def empty : VSet LV := fun _ => False

/-- `1` -/
def one : C LV := .unchanged .literal

/-- `c`, a condition that can be true or false. -/
def cond : C LV := .operation .functionCallImported .none

/-- `x = 1;` and `y = 1;` -/
def setX : C LV := .localAssign .x one
def setY : C LV := .localAssign .y one

/-- `check f();` -/
def chk : C LV := .wrapper .checkingStmt (.checkExpr (.operation .functionCallImported .none))

/-- The statements in order. -/
def block : List (C LV) → C LV
  | [] => .none
  | c :: cs => .sequence c (block cs)

/-- `do { body } on fail { use(v); }` -/
def useOnFail (body : C LV) (v : LV) : C LV := .stmtWithOnFail body [] (.localRef v)

/-- `if c { a } else { b }` -/
def ite (a b : List (C LV)) : C LV := .ifElseStmt cond (block a) (block b)

theorem mem_nil (v : LV) : List.Mem v [] = False := propext ⟨(fun h => nomatch h), False.elim⟩

theorem mem_cons (v w : LV) (l : List LV) : List.Mem v (w :: l) = (v = w ∨ List.Mem v l) :=
  propext List.mem_cons

macro "calc_da" "[" ds:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| simp [useOnFail, ite, block, chk, setX, setY, cond, one, empty, Checked, failureSet, mayFail, firstOf, pick,
      leaveScope, Fx, F, Fs.bind, Fs.leave, Fs.op, Fs.read, Fs.check, Fs.meet, Fs.restore, Fs.bound, Fs.loop,
      Fs.recover, condOf, Cond.onTrue, Cond.onFalse, Operation.target, Unchanged.target, Membership.mem, Inter.inter,
      Union.union, SDiff.sdiff, ofList, univ, rdOf, κL, HasSubset.Subset, mem_nil, mem_cons, $ds,*])

/-- `if c { x = 1; check f(); } check g();`. The `else` branch has no `check`, so it counts with its end, where `x` is
not assigned. -/
def branch : C LV := block [ite [setX, chk] [], chk]

/-- **`x` is not in the failure set**, so the clause may not use it. -/
theorem branch_not_checked : ¬ Checked (rdOf κL) (useOnFail branch .x) empty := by calc_da [branch]

/-- `if c { x = 1; y = 1; check f(); } else { x = 1; check g(); y = 1; } check h();` -/
def nested : C LV := block [ite [setX, setY, chk] [setX, chk, setY], chk]

/-- `x` is assigned at the first `check` of both branches, so the clause may use it. -/
theorem nested_x_checked : Checked (rdOf κL) (useOnFail nested .x) empty := by calc_da [nested]

/-- `y` is not assigned at the first `check` of the `else` branch. -/
theorem nested_y_not_checked : ¬ Checked (rdOf κL) (useOnFail nested .y) empty := by calc_da [nested]

/-! ## What the simple definition costs -/

/-- `if c { x = 1; check f(); }`. The clause runs only after the `check`, where `x` is assigned, but the empty `else`
branch takes `x` out of the failure set. -/
def onlyBranch : C LV := block [ite [setX, chk] []]

/-- The rule rejects a use of `x` in the clause. -/
theorem onlyBranch_not_checked : ¬ Checked (rdOf κL) (useOnFail onlyBranch .x) empty := by calc_da [onlyBranch]

/-- **It is safe all the same**: no execution reads `x` with no value. So the rule is stricter than it has to be. -/
theorem onlyBranch_safe : ¬ ReadsUnassigned κL (useOnFail onlyBranch .x) empty := by
  have hc : Checked (rdOf κL) onlyBranch empty := by calc_da [onlyBranch]
  have hx : LV.x ∈ Fx onlyBranch empty .fail := by calc_da [onlyBranch]
  rintro ⟨z, hz⟩
  refine Safe.bind (checked_safe onlyBranch empty empty (sub_refl _) hc) (fun y hy => ?_) z hz
  refine Safe.bound [] y (Safe.read (Or.inl ⟨?_, fun h => nomatch h⟩))
  exact Fx_sound (κ := κL) onlyBranch empty empty (sub_refl _) .fail y hy .x hx

/-! ## A loop that ends by `break` -/

/-- `if c { break; } y = 1; check f();` -/
def loopBody : C LV := block [ite [.breakStmt] [], setY, chk]

/-- `while true { if c { break; } y = 1; check f(); }` -/
def loop : C LV := .whileStmt (.unchanged .trueLiteral) loopBody

/-- `y` is assigned at the first `check` of the body, but the loop can end before it. -/
theorem loop_body_has_y : LV.y ∈ failureSet loopBody empty := by calc_da [loopBody]

/-- So the failure set of the loop is intersected with what is assigned after it, and `y` is not in it. -/
theorem loop_lacks_y : ¬ LV.y ∈ failureSet loop empty := by calc_da [loop, loopBody]

/-- **Without that intersection the rule would be unsound**: `loop` followed by `check g();` can fail while `y` has no
value. -/
theorem loop_then_check_fails_without_y : Gx κL (block [loop, chk]) empty .fail empty := by
  refine Or.inr ⟨empty, ?_, ?_⟩
  · refine Gs.loop.brk (by decide) ⟨rfl, rfl⟩ ?_
    refine Or.inl ⟨by decide, Or.inr ⟨empty, ?_, Or.inl ⟨by decide, ?_⟩⟩⟩
    · exact Or.inl (Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl rfl, rfl⟩)
    · exact Or.inl ⟨by decide, rfl, rfl⟩
  · exact Or.inl ⟨by decide, Or.inr ⟨rfl, Or.inl (Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl rfl, rfl⟩)⟩⟩

/-! ## Panics -/

/-- `checkpanic f();` does not reach an `on fail` clause, so it is not where the failure set is taken: here that is
after `x = 1;`, at the `check`. -/
theorem checkpanic_not_counted :
    Checked (rdOf κL) (useOnFail (block [.operation .checkpanicExpr one, setX, chk]) .x) empty := by calc_da []

end FailureExample

end DA
