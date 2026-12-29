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
import TypeNarrowing.Constructs

/-!
# Soundness

`sound` is the induction over the runtime rules. `N_sound` and `no_ill_typed_read` are its two halves:
after any run the store agrees with the static state the rules give, and no run reads a value outside the static
type of a reference.
-/

namespace TN

open St

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {V Val : Type} [DecidableEq V] {κ : Decl V Val}

theorem agree_valueN {s : RS V Val} {A : Exit → St V Val} (b : Bool) (h : Agree κ s (A (.ofBool b))) :
    Agree κ s (valueN A) := by
  cases b
  · exact h.join_right _
  · exact h.join_left _

theorem agree_normal {s : RS V Val} {A : Exit → St V Val} {t : Exit} (ht : t.abrupt = false)
    (h : Agree κ s (A t)) : Agree κ s (normal A) := by
  cases t <;> simp [Exit.abrupt] at ht
  · exact (h.join_left _).join_left _
  · exact (h.join_right _).join_left _
  · exact h.join_right _

/-- The true outcome of a type test: the value is in the narrowed type and in the tested type. -/
theorem agree_narrowT {s : RS V Val} {S : St V Val} {x : V} {U : Ty Val} {v : Val} (h : Agree κ s S)
    (hv : s.σ x = some v) (hU : U v) : Agree κ s (narrowT x U S) := by
  refine ⟨h.1, fun y w hd hw => ?_⟩
  have h0 := h.2 y w hd hw
  by_cases hy : y = x
  · subst hy
    have hwv : w = v := by
      rcases hw with hw | hw
      · rw [hv] at hw; exact (Option.some.inj hw).symm
      · rw [hv] at hw; cases hw
    subst hwv
    rcases h0 with h0 | h0
    · exact Or.inl (by simp [narrowT]; exact ⟨h0, hU⟩)
    · exact Or.inr h0
  · rcases h0 with h0 | h0
    · exact Or.inl (by simp [narrowT, upd_other _ _ hy]; exact h0)
    · exact Or.inr h0

/-- The false outcome of a type test: the value is in the narrowed type and not in the tested type. -/
theorem agree_narrowF {s : RS V Val} {S : St V Val} {x : V} {U : Ty Val} {v : Val} (h : Agree κ s S)
    (hv : s.σ x = some v) (hU : ¬ U v) : Agree κ s (narrowF κ x U S) := by
  refine ⟨h.1, fun y w hd hw => ?_⟩
  have h0 := h.2 y w hd hw
  by_cases hy : y = x
  · subst hy
    have hwv : w = v := by
      rcases hw with hw | hw
      · rw [hv] at hw; exact (Option.some.inj hw).symm
      · rw [hv] at hw; cases hw
    subst hwv
    rcases h0 with h0 | h0
    · exact Or.inl (by simp [narrowF]; exact κ.rodiff_has _ _ _ h0 hU)
    · exact Or.inr h0
  · rcases h0 with h0 | h0
    · exact Or.inl (by simp [narrowF, upd_other _ _ hy]; exact h0)
    · exact Or.inr h0

/-- After an assignment the variable has its declared type, which has whatever was stored. -/
theorem agree_assign {s : RS V Val} {S : St V Val} (x : V) (v : Val) (h : Agree κ s S) :
    Agree κ ⟨upd s.σ x (some v), s.K⟩ (setD κ x S) := by
  refine ⟨h.1, fun y w hd hw => ?_⟩
  by_cases hy : y = x
  · subst hy
    exact Or.inl (by simp [setD]; exact hd)
  · simp only [upd_other _ _ hy] at hw
    rcases h.2 y w hd hw with h0 | h0
    · exact Or.inl (by simp [setD, upd_other _ _ hy]; exact h0)
    · exact Or.inr h0

/-- A call changes only captured variables that are not stable, and those have their declared type. -/
theorem agree_call {s : RS V Val} {S : St V Val} {σ : Store V Val} (h : Agree κ s S)
    (hk : ∀ x, (s.K x ∧ ¬ κ.stable x) ∨ σ x = s.σ x) : Agree κ ⟨σ, s.K⟩ S := by
  refine ⟨h.1, fun y w hd hw => ?_⟩
  rcases hk y with hk | hk
  · exact Or.inr ⟨h.1 y hk.1, hk.2, hd⟩
  · simp only [hk] at hw
    exact h.2 y w hd hw

theorem agree_lambda {s : RS V Val} {S : St V Val} (caps : V → Prop) (h : Agree κ s S) :
    Agree κ ⟨s.σ, fun x => s.K x ∨ caps x⟩ (addCaps caps S) := by
  refine ⟨fun x hx => hx.elim (fun hx => Or.inl (h.1 x hx)) Or.inr, fun y w hd hw => ?_⟩
  rcases h.2 y w hd hw with h0 | h0
  · exact Or.inl h0
  · exact Or.inr ⟨Or.inl h0.1, h0.2⟩

theorem inD_assign {σ : Store V Val} {x : V} {v : Val} (h : InD κ σ) (hv : κ.D x v) :
    InD κ (upd σ x (some v)) := by
  intro y w hw
  by_cases hy : y = x
  · subst hy
    simp at hw
    subst hw
    exact hv
  · rw [upd_other _ _ hy] at hw
    exact h y w hw

theorem inD_call {σ σ' : Store V Val} (h : InD κ σ) (hD : ∀ x v, σ' x = some v → σ' x = σ x ∨ κ.D x v) :
    InD κ σ' := by
  intro y w hw
  rcases hD y w hw with h0 | h0
  · exact h y w (h0 ▸ hw)
  · exact h0

theorem fr_valAt (S : St V Val) (t : Exit) : Fr S (valAt S t) := by
  cases t <;> first | exact Fr.refl S | exact Fr.bot S

theorem fr_abr {S : St V Val} {A : Exit → St V Val} (h : ∀ t, Fr S (A t)) (t : Exit) : Fr S (abr A t) := by
  unfold abr
  split
  · exact h t
  · exact Fr.bot S

theorem fr_valueN {S : St V Val} {A : Exit → St V Val} (h : ∀ t, Fr S (A t)) : Fr S (valueN A) :=
  (h .tt).join (h .ff)

theorem fr_normal {S : St V Val} {A : Exit → St V Val} (h : ∀ t, Fr S (A t)) : Fr S (normal A) :=
  ((h .tt).join (h .ff)).join (h .done)

theorem fr_ite {S R : St V Val} (p : Prop) [Decidable p] (h : Fr S R) : Fr S (if p then R else bot) := by
  split
  · exact h
  · exact Fr.bot S

/-- The rule of the specification for every construct: where a variable has not possibly been assigned, its
type is at least as narrow after the construct as before. Narrowing never widens a type on its own, and an
assignment is the only thing that ends it. -/
theorem Nx_frame (κ : Decl V Val) (c : C V Val) : ∀ (S : St V Val) (t : Exit), Fr S (Nx κ c S t) := by
  induction c with
  | skip => intro S t; simp only [Nx]; exact fr_ite _ (Fr.refl S)
  | ref x T => intro S t; exact fr_valAt S t
  | isTest x U =>
    intro S t
    have hT : Fr S (narrowT x U S) := by
      intro y v h
      refine ⟨Or.inr ?_, id⟩
      by_cases hy : y = x
      · subst hy; simp [narrowT] at h; exact h.1
      · simpa [narrowT, upd_other _ _ hy] using h
    have hF : Fr S (narrowF κ x U S) := by
      intro y v h
      refine ⟨Or.inr ?_, id⟩
      by_cases hy : y = x
      · subst hy; simp [narrowF] at h; exact κ.rodiff_sub _ _ _ h
      · simpa [narrowF, upd_other _ _ hy] using h
    cases t <;> first | exact hT | exact hF | exact Fr.bot S
  | lit b => intro S t; simp only [Nx]; exact fr_ite _ (Fr.refl S)
  | other => intro S t; exact fr_valAt S t
  | not a ih => intro S t; cases t <;> exact ih S _
  | and a b iha ihb =>
    intro S t
    cases t <;> first
      | exact (iha S _).trans (ihb _ _)
      | exact (iha S _).join ((iha S _).trans (ihb _ _))
  | or a b iha ihb =>
    intro S t
    cases t <;> first
      | exact (iha S _).trans (ihb _ _)
      | exact (iha S _).join ((iha S _).trans (ihb _ _))
  | ifElse c a b ihc iha ihb =>
    intro S t
    exact (fr_abr (ihc S) t).join (((ihc S _).trans (iha _ _)).join ((ihc S _).trans (ihb _ _)))
  | seq a b iha ihb =>
    intro S t
    exact (fr_abr (iha S) t).join ((fr_normal (iha S)).trans (ihb _ _))
  | value e ih =>
    intro S t
    exact (fr_abr (ih S) t).join (fr_ite _ (fr_valueN (ih S)))
  | known b e ih =>
    intro S t
    simp only [Nx]
    split
    · exact Fr.bot S
    · exact ih S t
  | assign x e ih =>
    intro S t
    refine (fr_abr (ih S) t).join (fr_ite _ ((fr_valueN (ih S)).trans ?_))
    intro y v h
    by_cases hy : y = x
    · exact ⟨Or.inl (Or.inr hy), Or.inl⟩
    · exact ⟨Or.inr (by simpa [setD, upd_other _ _ hy] using h), Or.inl⟩
  | whileStmt caps e b ihe ihb =>
    intro S t
    have h0 : ∀ R, Fr (clearAsg (addCaps caps S)) R → Fr S (withAsg S.asg R) := by
      intro R hR y v h
      exact ⟨(hR y v h).1.elim (fun h => Or.inl (Or.inl h)) Or.inr, Or.inr⟩
    cases t <;> first
      | exact Fr.bot S
      | exact h0 _ ((ihe _ _).join ((ihe _ _).trans (ihb _ _)))
      | exact h0 _ (((ihe _ _).join ((ihe _ _).trans (ihb _ _))).join ((ihe _ _).trans (ihb _ _)))
  | breakStmt => intro S t; simp only [Nx]; exact fr_ite _ (Fr.refl S)
  | continueStmt => intro S t; simp only [Nx]; exact fr_ite _ (Fr.refl S)
  | returnStmt e ih => intro S t; exact (fr_abr (ih S) t).join (fr_ite _ (fr_normal (ih S)))
  | panicStmt e ih => intro S t; exact (fr_abr (ih S) t).join (fr_ite _ (fr_normal (ih S)))
  | call e ih => intro S t; exact (fr_abr (ih S) t).join (fr_ite _ (fr_valueN (ih S)))
  | lambda caps L body _ =>
    intro S t
    cases t <;> first | exact Fr.bot S | exact fun _ _ h => ⟨Or.inr h, id⟩
  | check e ih =>
    intro S t
    cases t <;> first | exact ih S _ | exact (ih S _).join (fr_valueN (ih S))
  | onFail b h ihb ihh =>
    intro S t
    refine Fr.join ?_ ((ihb S _).trans (ihh _ _))
    by_cases ht : t = .fail
    · simp only [ht, if_true]; exact Fr.bot S
    · simp only [ht, if_false]; exact ihb S t

/-- A variable that has not possibly been assigned in a construct has, after it, no value it did not have
before: the rules only narrow, and only an assignment ends a narrowing. -/
theorem narrowing_lasts (κ : Decl V Val) (c : C V Val) (S : St V Val) (t : Exit) (x : V) (v : Val)
    (h : (Nx κ c S t).nar x v) (hx : ¬ (Nx κ c S t).asg x) : S.nar x v :=
  ((Nx_frame κ c S t x v h).1).resolve_left hx

/-- If the store agrees with the static state before a checked construct, then no run of it reads a value
outside the static type of a reference, and after every run the store agrees with the static state the rules
give for the exit the run took. -/
theorem sound {c : C V Val} {s s' : RS V Val} {t : Exit} (h : Run κ c s t s') :
    ∀ S, Agree κ s S → InD κ s.σ → Checked κ c S → t ≠ .wrong ∧ Agree κ s' (Nx κ c S t) ∧ InD κ s'.σ := by
  induction h with
  | skip s =>
    intro S ha hd _
    exact ⟨by decide, by simpa [Nx] using ha, hd⟩
  | refOk b hv hT =>
    intro S ha hd _
    cases b <;> exact ⟨by decide, by simpa [Nx, valAt, Exit.ofBool] using ha, hd⟩
  | refWrong hv hT =>
    intro S ha hd hc
    exact absurd (hc _ (ha.2 _ _ (hd _ _ hv) (Or.inl hv))) hT
  | isTrue hv hU =>
    intro S ha hd _
    exact ⟨by decide, by simpa [Nx] using agree_narrowT ha hv hU, hd⟩
  | isFalse hv hU =>
    intro S ha hd _
    exact ⟨by decide, by simpa [Nx] using agree_narrowF ha hv hU, hd⟩
  | lit b s =>
    intro S ha hd _
    cases b <;> exact ⟨by decide, by simpa [Nx, Exit.ofBool] using ha, hd⟩
  | other b s =>
    intro S ha hd _
    cases b <;> exact ⟨by decide, by simpa [Nx, valAt, Exit.ofBool] using ha, hd⟩
  | notVal b hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    cases b <;> exact ⟨by decide, by simpa [Nx, Exit.ofBool] using ha', hd'⟩
  | notAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    refine ⟨hw, ?_, hd'⟩
    rename_i t
    cases t <;> simp [Exit.abrupt] at ht <;> simpa [Nx] using ha'
  | andFalse hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc.1
    exact ⟨by decide, by simpa [Nx] using ha'.join_left _, hd'⟩
  | andTrue hr1 hr2 ih₁ ih₂ =>
    intro S ha hd hc
    rename_i t
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ S ha hd hc.1
    obtain ⟨hw, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2
    refine ⟨hw, ?_, hd₂⟩
    cases t <;> first | (simpa [Nx] using ha₂) | (simpa [Nx] using ha₂.join_right _)
  | andAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc.1
    refine ⟨hw, ?_, hd'⟩
    rename_i t
    cases t <;> simp [Exit.abrupt] at ht <;> simpa [Nx] using ha'.join_left _
  | orTrue hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc.1
    exact ⟨by decide, by simpa [Nx] using ha'.join_left _, hd'⟩
  | orFalse hr1 hr2 ih₁ ih₂ =>
    intro S ha hd hc
    rename_i t
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ S ha hd hc.1
    obtain ⟨hw, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2
    refine ⟨hw, ?_, hd₂⟩
    cases t <;> first | (simpa [Nx] using ha₂) | (simpa [Nx] using ha₂.join_right _)
  | orAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc.1
    refine ⟨hw, ?_, hd'⟩
    rename_i t
    cases t <;> simp [Exit.abrupt] at ht <;> simpa [Nx] using ha'.join_left _
  | ifTrue hr1 hr2 ih₁ ih₂ =>
    intro S ha hd hc
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ S ha hd hc.1
    obtain ⟨hw, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2.1
    exact ⟨hw, by simpa [Nx] using (ha₂.join_left _).join_right _, hd₂⟩
  | ifFalse hr1 hr2 ih₁ ih₂ =>
    intro S ha hd hc
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ S ha hd hc.1
    obtain ⟨hw, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2.2
    exact ⟨hw, by simpa [Nx] using (ha₂.join_right _).join_right _, hd₂⟩
  | ifAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc.1
    exact ⟨hw, by simpa [Nx, abr, ht] using ha'.join_left _, hd'⟩
  | seqNext hr1 ht hr2 ih₁ ih₂ =>
    intro S ha hd hc
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ S ha hd hc.1
    obtain ⟨hw, ha₂, hd₂⟩ := ih₂ _ (agree_normal ht ha₁) hd₁ hc.2
    exact ⟨hw, by simpa [Nx] using ha₂.join_right _, hd₂⟩
  | seqAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc.1
    exact ⟨hw, by simpa [Nx, abr, ht] using ha'.join_left _, hd'⟩
  | valueVal b₀ b hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    cases b <;> exact ⟨by decide, by simpa [Nx, Exit.ofBool] using (agree_valueN b₀ ha').join_right _, hd'⟩
  | valuePanic b₀ hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    exact ⟨by decide, by simpa [Nx] using (agree_valueN b₀ ha').join_right _, hd'⟩
  | valueAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    exact ⟨hw, by simpa [Nx, abr, ht] using ha'.join_left _, hd'⟩
  | knownVal b hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    cases b <;> exact ⟨by decide, by simpa [Nx, Exit.ofBool] using ha', hd'⟩
  | knownAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    refine ⟨hw, ?_, hd'⟩
    rename_i b t
    cases t <;> simp [Exit.abrupt] at ht <;> cases b <;> simpa [Nx, Exit.ofBool] using ha'
  | assign b hr1 hD hr2 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    exact ⟨by decide, by simpa [Nx] using (agree_assign _ _ (agree_valueN b ha')).join_right _,
      inD_assign hd' hD⟩
  | assignAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    exact ⟨hw, by simpa [Nx, abr, ht] using ha'.join_left _, hd'⟩
  | whileFalse hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih _ (ha.mono (le_addCaps κ _ S)).clearAsg hd hc.1
    exact ⟨by decide, by simpa [Nx] using ((ha'.join_left _).join_left _).withAsg _, hd'⟩
  | whileBreak hr1 hr2 ih₁ ih₂ =>
    intro S ha hd hc
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ _ (ha.mono (le_addCaps κ _ S)).clearAsg hd hc.1
    obtain ⟨_, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2.1
    exact ⟨by decide, by simpa [Nx] using ((ha₂.join_right _).join_left _).withAsg _, hd₂⟩
  | whileNext hr1 hr2 ht hr3 ih₁ ih₂ ih₃ =>
    intro S ha hd hc
    rename_i caps e b s s₁ s₂ s₃ t₁ t
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ _ (ha.mono (le_addCaps κ _ S)).clearAsg hd hc.1
    obtain ⟨_, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2.1
    have hfr : Fr (clearAsg (addCaps caps S)) (Nx κ b (Nx κ e (clearAsg (addCaps caps S)) .tt) t₁) :=
      (Nx_frame κ e _ _).trans (Nx_frame κ b _ _)
    have hback : Agree κ s₂ (clearAsg (addCaps caps S)) := by
      rcases ht with ht | ht
      · subst ht; exact ha₂.back hfr hc.2.2.1
      · subst ht; exact ha₂.back hfr hc.2.2.2
    have hc' : Checked κ (.whileStmt caps e b) (clearAsg (addCaps caps S)) := by
      simpa [Checked, loopStart_idem] using hc
    obtain ⟨hw, ha₃, hd₃⟩ := ih₃ _ hback hd₂ hc'
    refine ⟨hw, ?_, hd₃⟩
    refine ha₃.of_eq ?_ ?_ <;> cases t <;> simp [Nx, loopStart_idem, withAsg]
  | whileCondLeaves hr1 ht ih =>
    intro S ha hd hc
    rename_i t
    obtain ⟨hw, ha', hd'⟩ := ih _ (ha.mono (le_addCaps κ _ S)).clearAsg hd hc.1
    refine ⟨hw, ?_, hd'⟩
    cases t <;> simp [Exit.leaves] at ht <;>
      first | (exact absurd rfl hw) | (simpa [Nx] using (ha'.join_left _).withAsg _)
  | whileBodyLeaves hr1 hr2 ht ih₁ ih₂ =>
    intro S ha hd hc
    rename_i t
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ _ (ha.mono (le_addCaps κ _ S)).clearAsg hd hc.1
    obtain ⟨hw, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2.1
    refine ⟨hw, ?_, hd₂⟩
    cases t <;> simp [Exit.leaves] at ht <;>
      first | (exact absurd rfl hw) | (simpa [Nx] using (ha₂.join_right _).withAsg _)
  | breakStmt s =>
    intro S ha hd _
    exact ⟨by decide, by simpa [Nx] using ha, hd⟩
  | continueStmt s =>
    intro S ha hd _
    exact ⟨by decide, by simpa [Nx] using ha, hd⟩
  | returnStmt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    exact ⟨by decide, by simpa [Nx] using (agree_normal ht ha').join_right _, hd'⟩
  | returnAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    exact ⟨hw, by simpa [Nx, abr, ht] using ha'.join_left _, hd'⟩
  | panicStmt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    exact ⟨by decide, by simpa [Nx] using (agree_normal ht ha').join_right _, hd'⟩
  | panicAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    exact ⟨hw, by simpa [Nx, abr, ht] using ha'.join_left _, hd'⟩
  | call b₀ b hr1 hk hD ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    cases b <;> exact ⟨by decide, by simpa [Nx, Exit.ofBool] using
      (agree_call (agree_valueN b₀ ha') hk).join_right _, inD_call hd' hD⟩
  | callPanic b₀ hr1 hk hD ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    exact ⟨by decide, by simpa [Nx] using (agree_call (agree_valueN b₀ ha') hk).join_right _,
      inD_call hd' hD⟩
  | callAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    exact ⟨hw, by simpa [Nx, abr, ht] using ha'.join_left _, hd'⟩
  | lambda caps L body b s =>
    intro S ha hd _
    cases b <;> exact ⟨by decide, by simpa [Nx, valAt, Exit.ofBool] using agree_lambda caps ha, hd⟩
  | checkVal b hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    cases b <;> exact ⟨by decide, by simpa [Nx, Exit.ofBool] using ha', hd'⟩
  | checkFail b hr1 ih =>
    intro S ha hd hc
    obtain ⟨_, ha', hd'⟩ := ih S ha hd hc
    exact ⟨by decide, by simpa [Nx] using (agree_valueN b ha').join_right _, hd'⟩
  | checkAbrupt hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc
    refine ⟨hw, ?_, hd'⟩
    rename_i t
    cases t <;> simp [Exit.abrupt] at ht <;> first | (simpa [Nx] using ha') | (simpa [Nx] using ha'.join_left _)
  | onFailPass hr1 ht ih =>
    intro S ha hd hc
    obtain ⟨hw, ha', hd'⟩ := ih S ha hd hc.1
    exact ⟨hw, by simpa [Nx, ht] using ha'.join_left _, hd'⟩
  | onFailHandle hr1 hr2 ih₁ ih₂ =>
    intro S ha hd hc
    obtain ⟨_, ha₁, hd₁⟩ := ih₁ S ha hd hc.1
    obtain ⟨hw, ha₂, hd₂⟩ := ih₂ _ ha₁ hd₁ hc.2
    exact ⟨hw, by simpa [Nx] using ha₂.join_right _, hd₂⟩

/-- After any run of a checked construct, the store agrees with the static state the rules give for the exit the
run took: the value of every variable belongs to its narrowed type. -/
theorem N_sound {c : C V Val} {s s' : RS V Val} {t : Exit} (S : St V Val) (ha : Agree κ s S) (hd : InD κ s.σ)
    (hc : Checked κ c S) (h : Run κ c s t s') : Agree κ s' (Nx κ c S t) :=
  (sound h S ha hd hc).2.1

/-- No run of a checked construct reads a value outside the static type of a reference. -/
theorem no_ill_typed_read {c : C V Val} {s s' : RS V Val} (S : St V Val) (ha : Agree κ s S) (hd : InD κ s.σ)
    (hc : Checked κ c S) : ¬ Run κ c s .wrong s' :=
  fun h => (sound h S ha hd hc).1 rfl

/-- The static state a function body starts from: every variable has its declared type and none is captured. -/
def start (κ : Decl V Val) : St V Val := ⟨κ.D, fun _ => False, fun _ => False⟩

/-- Every store of values of the declared types agrees with the starting state, before any closure exists. -/
theorem agree_start {s : RS V Val} (hK : ∀ x, ¬ s.K x) : Agree κ s (start κ) :=
  ⟨fun x h => hK x h, fun _ _ hd _ => Or.inl hd⟩

/-- A run never changes the value of a stable variable. -/
theorem Run.keeps_stable {c : C V Val} {s s' : RS V Val} {t : Exit} (h : Run κ c s t s') :
    ∀ x v, κ.stable x → s.σ x = some v → s'.σ x = some v := by
  induction h with
  | assign b hr hD hs ih =>
    intro y w hy hw
    rename_i x v
    have h1 := ih y w hy hw
    by_cases hyx : y = x
    · subst hyx
      rw [hs hy] at h1
      cases h1
    · simp only [upd_other _ _ hyx]
      exact h1
  | call b₀ b hr hk hD ih =>
    intro y w hy hw
    have h1 := ih y w hy hw
    rcases hk y with h2 | h2
    · exact absurd hy h2.2
    · simp only [h2]
      exact h1
  | callPanic b₀ hr hk hD ih =>
    intro y w hy hw
    have h1 := ih y w hy hw
    rcases hk y with h2 | h2
    · exact absurd hy h2.2
    · simp only [h2]
      exact h1
  | whileNext hr1 hr2 ht hr3 ih₁ ih₂ ih₃ =>
    intro y w hy hw
    exact ih₃ y w hy (ih₂ y w hy (ih₁ y w hy hw))
  | _ => intro y w hy hw; first | exact hw | (rename_i ih; exact ih y w hy hw) |
      (rename_i ih₁ ih₂; exact ih₂ y w hy (ih₁ y w hy hw))

/-- A closure body is safe whenever it runs. The closure is created in the state `s₀`, which agrees with `S`,
and its body is checked from `bodyStart κ L S`. It runs later from any state `s₁` in which the stable variables
of the enclosing functions still have the values they had, and no variable the body declares is captured yet.
`Run.keeps_stable` shows that a run keeps the first condition. No such run reads a value outside the static type
of a reference. -/
theorem closure_body_safe {S : St V Val} {s₀ s₁ s' : RS V Val} {L : V → Prop} {body : C V Val}
    (ha : Agree κ s₀ S) (hd : InD κ s₁.σ)
    (hst : ∀ x v, κ.stable x → ¬ L x → s₀.σ x = some v → s₁.σ x = some v) (hK : ∀ x, s₁.K x → ¬ L x)
    (hc : Checked κ body (bodyStart κ L S)) : ¬ Run κ body s₁ .wrong s' := by
  refine no_ill_typed_read (bodyStart κ L S) ⟨hK, fun y w hdw hw => ?_⟩ hd hc
  by_cases hs : κ.stable y
  · by_cases hl : L y
    · exact Or.inl (Or.inr ⟨Or.inr hl, hdw⟩)
    · refine Or.inl (Or.inl ⟨hs, hl, ?_⟩)
      cases h0 : s₀.σ y with
      | none => exact ha.2 y w hdw (Or.inr h0)
      | some u =>
        have h1 := hst y u hs hl h0
        rcases hw with hw | hw
        · rw [h1] at hw
          have hu : u = w := Option.some.inj hw
          subst hu
          exact ha.2 y u hdw (Or.inl h0)
        · rw [h1] at hw
          cases hw
  · exact Or.inl (Or.inr ⟨Or.inl hs, hdw⟩)

end TN
