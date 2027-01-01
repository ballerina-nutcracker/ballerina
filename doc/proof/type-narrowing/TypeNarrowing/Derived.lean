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
# Constructs built from the others

`foreach` and `match` need no rule of their own. Every theorem about `C` covers them.
-/

namespace TN

open St

variable {V Val : Type} [DecidableEq V]

/-- `foreach v in coll { body }`: the collection is evaluated once, then the body runs any number of times.
Whether there is a next member is not known, so the condition is `other`. -/
def foreachStmt (caps : V → Prop) (coll body : C V Val) : C V Val :=
  .seq coll (.whileStmt caps .other body)

/-- The clauses of a `match`, each a pattern, a guard and a body, tried in order, then `rest`. A clause with no
guard has the guard `true`.

The pattern is a condition. When the matched expression is a variable `x` and a value matches the pattern
exactly when it belongs to the pattern's type `P`, the pattern is `isTest x P`: this holds for a constant of a
simple type, where matching is `==`, and for the wildcard, whose type is `any`. Otherwise whether the pattern
matches is not known and it narrows nothing, so it is `other`: this is the case when the matched expression is
not a variable, and for a constant of a structured type, which a mutable value can match without belonging to
the type of the constant. -/
def matchClauses : List (C V Val × C V Val × C V Val) → C V Val → C V Val
  | [], rest => rest
  | (p, g, b) :: cs, rest => .ifElse (.and p g) b (matchClauses cs rest)

/-- A `match` whose clauses may all fail to match: then nothing runs. -/
def matchNonExhaustive (e : C V Val) (cs : List (C V Val × C V Val × C V Val)) : C V Val :=
  .seq e (matchClauses cs .skip)

/-- A `match` that the type checker knows is exhaustive: when no earlier clause matched, the body of the last
one runs. -/
def matchExhaustive (e : C V Val) (cs : List (C V Val × C V Val × C V Val)) (last : C V Val) : C V Val :=
  .seq e (matchClauses cs last)

omit [DecidableEq V] in
theorem join_bot (S : St V Val) : S ⊔ bot = S := by
  cases S
  simp [join, bot]

/-- The body of a clause with no guard is checked with the matched variable narrowed to the type of the
pattern. -/
theorem match_body_narrowed {κ : Decl V Val} {x : V} {P : Ty Val} {b rest : C V Val}
    {cs : List (C V Val × C V Val × C V Val)} {S : St V Val}
    (h : Checked κ (matchClauses ((.isTest x P, .lit true, b) :: cs) rest) S) :
    Checked κ b (narrowT x P S) := by
  have h' := h.2.1
  simpa [Nx, Exit.ofBool] using h'

/-- The clauses after a clause with no guard are checked with the type of its pattern taken out of the type of
the matched variable. -/
theorem match_rest_narrowed {κ : Decl V Val} {x : V} {P : Ty Val} {b rest : C V Val}
    {cs : List (C V Val × C V Val × C V Val)} {S : St V Val}
    (h : Checked κ (matchClauses ((.isTest x P, .lit true, b) :: cs) rest) S) :
    Checked κ (matchClauses cs rest) (narrowF κ x P S) := by
  have h' := h.2.2
  simpa [Nx, Exit.ofBool, join_bot] using h'

/-- The guard of a clause is checked with the matched variable narrowed to the type of the pattern, and the body
from the true outcome of the guard. -/
theorem match_guard_narrowed {κ : Decl V Val} {x : V} {P : Ty Val} {g b rest : C V Val}
    {cs : List (C V Val × C V Val × C V Val)} {S : St V Val}
    (h : Checked κ (matchClauses ((.isTest x P, g, b) :: cs) rest) S) :
    Checked κ g (narrowT x P S) ∧ Checked κ b (Nx κ g (narrowT x P S) .tt) := by
  have h₁ := h.1.2
  have h₂ := h.2.1
  exact ⟨by simpa [Nx] using h₁, by simpa [Nx] using h₂⟩

/-- A pattern that is not known to match exactly the values of its type narrows nothing: the body of a clause
with no guard is checked from the static state before the clauses. -/
theorem match_body_not_narrowed {κ : Decl V Val} {b rest : C V Val} {cs : List (C V Val × C V Val × C V Val)}
    {S : St V Val} (h : Checked κ (matchClauses ((.other, .lit true, b) :: cs) rest) S) : Checked κ b S := by
  have h' := h.2.1
  simpa [Nx, valAt, Exit.ofBool] using h'

/-- The false outcome of a test is at least as narrow as the state before it. After a clause with a guard, and
after a match that is not exhaustive, the compiler uses the state before the clause in place of the false outcome
of its pattern, and joins it with the false outcome of the guard as the rules do. By this theorem that state is
wider than what the rules give for the pattern, so the join is wider too. -/
theorem narrowF_le (κ : Decl V Val) (x : V) (P : Ty Val) (S : St V Val) : le κ (narrowF κ x P S) S := by
  refine ⟨fun _ h => h, fun y v h => ?_⟩
  rcases h with h | h
  · by_cases hy : y = x
    · subst hy
      exact Or.inl (κ.rodiff_sub _ _ _ (by simpa [narrowF] using h))
    · exact Or.inl (by simpa [narrowF, upd_other _ _ hy] using h)
  · exact Or.inr h

/-- After a `foreach` that completes, the static state has the state before the loop, for the run with no
iteration. -/
theorem foreach_keeps_entry {κ : Decl V Val} {caps : V → Prop} {coll body : C V Val} {S : St V Val} :
    le κ (addCaps caps (normal (Nx κ coll S))) (Nx κ (foreachStmt caps coll body) S .done) := by
  simp only [foreachStmt, Nx, valAt]
  exact le_trans (le_trans (le_join_left κ _ _) (le_join_left κ _ _)) (le_join_right κ _ _)

end TN
