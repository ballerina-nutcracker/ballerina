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
# The proof rejects a wrong rule

A check that the theorems are not empty: relax one rule and soundness must fail.

The rule for `if-else` takes the variables assigned on both branches. The relaxed rule takes the variables
assigned on either branch. This file proves the relaxed rule unsound, and exhibits a program that the relaxed
rule accepts and that reads a variable that has no value.

The program is

```ballerina
int v;
if cond { v = 1; } else { }
use(v);
```
-/

namespace DA

open VSet

variable {V : Type} {rd : Defined → VSet Unit} {κ : Unit → VarKind}

/-- The relaxed rule for `if-else`: a variable counts as assigned if either branch assigns it. -/
def relaxedIfElse (e thenBlock elseBlock : C V) (s : VSet V) : VSet V :=
  F thenBlock (F e s) ∪ F elseBlock (F e s)

namespace Example

/-- The only variable, `v`. -/
abbrev v : Unit := ()

/-- No variable. -/
def empty : VSet Unit := fun _ => False

/-- `cond`. -/
def cond : C Unit := .unchanged .literal

/-- `v = 1;` -/
def assign : C Unit := .localAssign v (.unchanged .literal)

/-- `if cond { v = 1; } else { }` -/
def ifElse : C Unit := .ifElseStmt cond assign .none

/-- `int v; if cond { v = 1; } else { } use(v);` -/
def program : C Unit := .localNoInitVarDeclStmt v (.sequence ifElse (.localRef v))

/-- At runtime the `if-else` can end with `v` still having no value: the else branch. -/
theorem ifElse_can_leave_v_unassigned : G κ ifElse empty empty :=
  (G_ifElse _ _ _ _ _ rfl).mpr ⟨empty, ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩

/-- The relaxed rule says `v` is assigned after the `if-else`. -/
theorem relaxed_says_v_assigned : v ∈ relaxedIfElse cond assign .none empty := by
  refine Or.inl ?_
  show v ∈ F assign (F cond empty)
  rw [show assign = C.localAssign v (.unchanged .literal) from rfl, F_assignment]
  exact Or.inr (List.mem_singleton.mpr rfl)

/-- The real rule does not. -/
theorem F_says_v_not_assigned : ¬ v ∈ F ifElse empty := by
  intro h
  exact F_sound (κ := fun _ => .local) ifElse empty empty (sub_refl _) empty ifElse_can_leave_v_unassigned v h

/-- The program reads `v` when it has no value. -/
theorem program_reads_unassigned : ReadsUnassigned κ program empty := by
  have hx : (empty \ ofList [v]) = empty := by
    funext u
    exact propext ⟨fun h => h.1, fun h => absurd h id⟩
  refine ⟨_, empty, ?_, rfl⟩
  try (show Gx κ (.sequence ifElse (.localRef v)) (empty \ ofList [v]) .unassignedRead empty; rw [hx])
  exact Or.inr ⟨empty, ifElse_can_leave_v_unassigned, Or.inr ⟨rfl, id⟩, rfl⟩

/-- The real check rejects the program. -/
theorem program_not_checked : ¬ Checked (rdOf κ) program empty :=
  fun h => no_unassigned_read program empty empty (sub_refl _) h program_reads_unassigned

/-- `int v; v = 1; use(v);` -/
def fixedProgram : C Unit := .localNoInitVarDeclStmt v (.sequence assign (.localRef v))

/-- The real check accepts the program once `v` is assigned on every path. -/
theorem fixedProgram_checked : Checked rd fixedProgram empty := by
  refine ⟨by intro _ h; simp [Unchanged.target] at h, ?_⟩
  show v ∈ F assign (empty \ ofList [v])
  rw [show assign = C.localAssign v (.unchanged .literal) from rfl, F_assignment]
  exact Or.inr (List.mem_singleton.mpr rfl)

end Example

/-- **The relaxed `if-else` rule is unsound.** There is an `if-else`, and an execution of it, where the relaxed
rule gives a variable that has no value at the end. -/
theorem relaxedIfElse_unsound :
    ∃ (e thenBlock elseBlock : C Unit) (s x y : VSet Unit),
      s ⊆ x ∧ G κ (.ifElseStmt e thenBlock elseBlock) x y ∧ ¬ relaxedIfElse e thenBlock elseBlock s ⊆ y :=
  ⟨Example.cond, Example.assign, .none, Example.empty, Example.empty, Example.empty, sub_refl _,
    Example.ifElse_can_leave_v_unassigned, fun h => h Example.v Example.relaxed_says_v_assigned⟩

end DA
