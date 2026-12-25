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
# Exhaustive and non-exhaustive match

The two rules on one program:

```ballerina
int x;
match e {
    P₁ => { x = 1; }
    P₂ => { x = 1; }
}
use(x);
```

Where the clauses cover every value of `e`, one of them runs and `x` always has a value. The rule for a
non-exhaustive match gives the set before the clauses, so it rejects this safe program. Where a value of `e` can
match no clause, the program reads `x` with no value, and the rule for an exhaustive match accepts it.
-/

namespace DA

open VSet

variable {rd : Defined → VSet Unit} {κ : Unit → VarKind}

namespace MatchExample

/-- The only variable, `x`. -/
abbrev x : Unit := ()

/-- No variable. -/
def empty : VSet Unit := fun _ => False

/-- The matched expression. -/
def e : C Unit := .unchanged .literal

/-- `{ x = 1; }` -/
def assign : C Unit := .localAssign x (.unchanged .literal)

/-- `P₁ => { x = 1; } P₂ => { x = 1; }` -/
def clauses : C Unit := clausesOf [assign, assign]

/-- `int x; m use(x);` -/
def program (m : C Unit) : C Unit := .localNoInitVarDeclStmt x (.sequence m (.localRef x))

theorem empty_diff : (empty \ ofList [x]) = empty :=
  funext fun _ => propext ⟨fun h => h.1, fun h => h.elim⟩

theorem assign_x (s : VSet Unit) : x ∈ F assign s := Or.inr (List.mem_singleton.mpr rfl)

theorem clauses_checked (s : VSet Unit) : Checked rd clauses s := by
  refine ⟨trivial, ?_, trivial, ?_, trivial⟩ <;> · intro t ht; simp [Unchanged.target] at ht

/-- **The rule for an exhaustive match has `x` after it.** Both bodies assign it. -/
theorem exhaustive_x (s : VSet Unit) : x ∈ F (.matchExhaustive e clauses) s := by
  refine (F_exhaustive_bodies e [assign, assign] s x).mpr fun b hb => ?_
  have : b = assign := by simpa using hb
  exact this ▸ assign_x _

/-- **The rule for a non-exhaustive match does not.** It ignores the bodies. On an exhaustive match it would reject
the safe program below: this is what the one rule for every `match` did before there were two constructs. -/
theorem nonExhaustive_x : ¬ x ∈ F (.matchNonExhaustive e clauses) empty := by
  rw [F_matchNonExhaustive]; exact id

/-- The check accepts the program with an exhaustive match. -/
theorem exhaustive_checked : Checked rd (program (.matchExhaustive e clauses)) empty :=
  ⟨⟨fun t ht => by simp [Unchanged.target] at ht, clauses_checked _⟩, exhaustive_x _⟩

/-- So no execution of it reads `x` with no value. -/
theorem exhaustive_safe : ¬ ReadsUnassigned κ (program (.matchExhaustive e clauses)) empty :=
  no_unassigned_read _ empty empty (sub_refl _) exhaustive_checked

/-- A non-exhaustive match can end with no clause run, and `x` still has no value. -/
theorem nonExhaustive_can_leave_x_unassigned : G κ (.matchNonExhaustive e clauses) empty empty :=
  (G_nonExhaustive_bodies e [assign, assign] empty empty).mpr ⟨empty, ⟨rfl, rfl⟩, Or.inr rfl⟩

/-- The program with a non-exhaustive match reads `x` when it has no value. -/
theorem nonExhaustive_reads_unassigned :
    ReadsUnassigned κ (program (.matchNonExhaustive e clauses)) empty := by
  refine ⟨_, empty, ?_, rfl⟩
  show Gx κ (.sequence (.matchNonExhaustive e clauses) (.localRef x)) (empty \ ofList [x]) .unassignedRead empty
  rw [empty_diff]
  exact Or.inr ⟨empty, nonExhaustive_can_leave_x_unassigned, Or.inr ⟨rfl, id⟩, rfl⟩

/-- The check rejects it. -/
theorem nonExhaustive_not_checked : ¬ Checked (rdOf κ) (program (.matchNonExhaustive e clauses)) empty :=
  fun h => no_unassigned_read _ empty empty (sub_refl _) h nonExhaustive_reads_unassigned

/-- `P₁ if g => { } P₁ => { x = 1; } P₂ => { x = 1; }`: the clauses without the guard cover every value. -/
def guarded : C Unit := .matchClause [] e .none clauses

/-- When the guard is true, the empty body runs and `x` has no value after the match. -/
theorem guarded_reads_unassigned :
    ReadsUnassigned κ (program (.matchExhaustive e guarded)) empty := by
  refine ⟨_, empty, ?_, rfl⟩
  show Gx κ (.sequence (.matchExhaustive e guarded) (.localRef x)) (empty \ ofList [x]) .unassignedRead empty
  rw [empty_diff]
  refine Or.inr ⟨empty, ?_, Or.inr ⟨rfl, id⟩, rfl⟩
  refine Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl ⟨empty, ?_, ?_⟩⟩
  · rw [bound_nil]; exact Or.inr ⟨empty, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · exact funext fun _ => propext ⟨fun h => h.elim, fun h => h.elim (·.1) (·.1)⟩

/-- So the check rejects it, though every clause without a guard assigns `x`. -/
theorem guarded_not_checked : ¬ Checked (rdOf κ) (program (.matchExhaustive e guarded)) empty :=
  fun h => no_unassigned_read _ empty empty (sub_refl _) h guarded_reads_unassigned

end MatchExample

/-- **The exhaustive rule is unsound for a non-exhaustive match.** There is a match, and an execution of it where no
clause runs, where the exhaustive rule gives a variable that has no value at the end. -/
theorem exhaustiveRule_unsound :
    ∃ (e clauses : C Unit) (s x y : VSet Unit),
      s ⊆ x ∧ G κ (.matchNonExhaustive e clauses) x y ∧ ¬ F (.matchExhaustive e clauses) s ⊆ y :=
  ⟨MatchExample.e, MatchExample.clauses, MatchExample.empty, MatchExample.empty, MatchExample.empty, sub_refl _,
    MatchExample.nonExhaustive_can_leave_x_unassigned, fun h => h MatchExample.x (MatchExample.exhaustive_x _)⟩

end DA
