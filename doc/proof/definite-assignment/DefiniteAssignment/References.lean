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
import DefiniteAssignment.Sound

/-!
# References: a checked program never reads a variable that has no value

`G` records a read of a variable that has no value as a way of leaving a construct. `Checked c s` is the rule
the compiler enforces: every variable reference in `c` is at a point where the variable is in the set `F` gives
for that point. `no_unassigned_read` proves that a checked construct never reads a variable that has no value.
-/

namespace DA

open VSet

variable {V : Type} {rd : Defined → VSet V} {κ : V → VarKind}

/-- **The check.** Every read of a variable in `c` is at a point where the variable is in the set that `F`
gives for that point, when `s` is the set before `c`. -/
def Checked (rd : Defined → VSet V) : C V → VSet V → Prop
  | .none, _ => True
  | .sequence first rest, s => Checked rd first s ∧ Checked rd rest (F first s)
  | .unchanged p, s => ∀ t, p.target = some t → rd t ⊆ s
  | .localRef v, s => v ∈ s
  | .moduleRef v, s => v ∈ s
  | .fieldRef v, s => v ∈ s
  | .selfRef, s => rd .holder ⊆ s
  | .externalRef v, s => v ∈ s
  | .configurableRef v, s => v ∈ s
  | .deferred _ vs body, s => Checked rd body ((s \ ofList vs) ∪ ofList vs)
  | .wrapper _ part, s => Checked rd part s
  | .operation p parts, s => Checked rd parts s ∧ ∀ t, p.target = some t → rd t ⊆ F parts s
  | .letExpr vs value body, s =>
      Checked rd value (s \ ofList vs) ∧ Checked rd body (F value (s \ ofList vs) ∪ ofList vs)
  | .logicalExpr a b, s => Checked rd a s ∧ Checked rd b (F a s)
  | .nilConditionalExpr a b, s => Checked rd a s ∧ Checked rd b (F a s)
  | .ternaryConditionalExpr c a b, s => Checked rd c s ∧ Checked rd a (F c s) ∧ Checked rd b (F c s)
  | .checkExpr e, s => Checked rd e s
  | .trapExpr e, s => Checked rd e s
  | .neverExpr e, s => Checked rd e s
  | .fromClause vs e rest, s => Checked rd e s ∧ Checked rd rest ((F e s \ ofList vs) ∪ ofList vs)
  | .whereClause e rest, s => Checked rd e s ∧ Checked rd rest (F e s)
  | .letClause vs e rest, s =>
      Checked rd e (s \ ofList vs) ∧ Checked rd rest (F e (s \ ofList vs) ∪ ofList vs)
  | .joinClause vs e l r rest, s =>
      Checked rd e s ∧ Checked rd l ((F e s \ ofList vs) ∪ ofList vs) ∧
        Checked rd r (F l ((F e s \ ofList vs) ∪ ofList vs)) ∧
        Checked rd rest (F r (F l ((F e s \ ofList vs) ∪ ofList vs)))
  | .fromObjectHere vs e rest, s =>
      Checked rd e s ∧ rd .here ⊆ F e s ∧ Checked rd rest ((F e s \ ofList vs) ∪ ofList vs)
  | .joinObjectHere vs e l r rest, s =>
      Checked rd e s ∧ rd .here ⊆ F e s ∧ Checked rd l ((F e s \ ofList vs) ∪ ofList vs) ∧
        Checked rd r (F l ((F e s \ ofList vs) ∪ ofList vs)) ∧
        Checked rd rest (F r (F l ((F e s \ ofList vs) ∪ ofList vs)))
  | .fromObjectImported vs e rest, s =>
      Checked rd e s ∧ rd .imported ⊆ F e s ∧ Checked rd rest ((F e s \ ofList vs) ∪ ofList vs)
  | .joinObjectImported vs e l r rest, s =>
      Checked rd e s ∧ rd .imported ⊆ F e s ∧ Checked rd l ((F e s \ ofList vs) ∪ ofList vs) ∧
        Checked rd r (F l ((F e s \ ofList vs) ∪ ofList vs)) ∧
        Checked rd rest (F r (F l ((F e s \ ofList vs) ∪ ofList vs)))
  | .groupByClause vs keys rest, s =>
      Checked rd keys s ∧ Checked rd rest ((F keys s \ ofList vs) ∪ ofList vs)
  | .localInitVarDeclStmt vs e rest, s =>
      Checked rd e (s \ ofList vs) ∧ Checked rd rest (F e (s \ ofList vs) ∪ ofList vs)
  | .localNoInitVarDeclStmt v rest, s => Checked rd rest (s \ ofList [v])
  | .localAssign _ e, s => Checked rd e s
  | .moduleAssign _ e, s => Checked rd e s
  | .fieldAssign _ e, s => Checked rd e s
  | .localCompound v e, s => v ∈ s ∧ Checked rd e s
  | .moduleCompound v e, s => v ∈ s ∧ Checked rd e s
  | .fieldCompound v e, s => v ∈ s ∧ Checked rd e s
  | .destructuringAssignmentStmt _ e, s => Checked rd e s
  | .ifElseStmt e thenBlock elseBlock, s =>
      Checked rd e s ∧ Checked rd thenBlock ((condOf e).onTrue (F e s)) ∧
        Checked rd elseBlock ((condOf e).onFalse (F e s))
  | .matchExhaustive e clauses, s => Checked rd e s ∧ Checked rd clauses (F e s)
  | .matchNonExhaustive e clauses, s => Checked rd e s ∧ Checked rd clauses (F e s)
  | .matchClause vs guard body rest, s =>
      Checked rd guard ((s \ ofList vs) ∪ ofList vs) ∧
        Checked rd body (F guard ((s \ ofList vs) ∪ ofList vs)) ∧
        Checked rd rest (((F guard ((s \ ofList vs) ∪ ofList vs) \ ofList vs) ∪ (s ∩ ofList vs)) ∩ s)
  | .noClause, _ => True
  | .foreachStmt vs e body, s => Checked rd e s ∧ Checked rd body ((F e s \ ofList vs) ∪ ofList vs)
  | .foreachObjectHere vs e body, s =>
      Checked rd e s ∧ rd .here ⊆ F e s ∧ Checked rd body ((F e s \ ofList vs) ∪ ofList vs)
  | .foreachObjectImported vs e body, s =>
      Checked rd e s ∧ rd .imported ⊆ F e s ∧ Checked rd body ((F e s \ ofList vs) ∪ ofList vs)
  | .whileStmt e body, s => Checked rd e s ∧ Checked rd body ((condOf e).onTrue (F e s))
  | .breakStmt, _ => True
  | .continueStmt, _ => True
  | .panicStmt e, s => Checked rd e s
  | .returnStmt e, s => Checked rd e s
  | .returnErrorStmt e, s => Checked rd e s
  | .failStmt e, s => Checked rd e s
  | .retryStmt m q body, s => Checked rd m s ∧ Checked rd body (F m s) ∧ Checked rd q (attemptSet body (F m s))
  | .retryTransactionStmt m q body, s =>
      Checked rd m s ∧ Checked rd body (F m s) ∧ Checked rd q (attemptSet body (F m s))
  | .stmtWithOnFail stmt vs handler, s =>
      Checked rd stmt s ∧ Checked rd handler ((failureSet stmt s \ ofList vs) ∪ ofList vs)

/-- **An unassigned read.** Some execution of `c` reads a variable that has no value, when exactly the
variables in `x` have a value before `c`. -/
def ReadsUnassigned (κ : V → VarKind) (c : C V) (x : VSet V) : Prop :=
  ∃ y, Gx κ c x .unassignedRead y

/-! ## No unassigned read, for each operation -/

/-- No execution described by `R` reads a variable that has no value. -/
def Safe (R : Gs V) : Prop :=
  ∀ y, ¬ R .unassignedRead y

theorem Safe.leave {t : Exit} (x : VSet V) (ht : t ≠ .unassignedRead) : Safe (Gs.leave t x) :=
  fun _ h => ht h.1.symm

theorem Safe.bind {R : Gs V} {k : VSet V → Gs V} {t : Exit}
    (hR : Safe R) (hk : ∀ y, R t y → Safe (k y)) : Safe (R.bind t k) := by
  intro z h
  cases h with
  | inl h => exact hR z h.2
  | inr h =>
    obtain ⟨y, hy, hz⟩ := h
    exact hk y hy z hz

theorem Safe.join {R S : Gs V} (hR : Safe R) (hS : Safe S) : Safe (R.join S) :=
  fun y h => h.elim (hR y) (hS y)

theorem Safe.guard {R : Gs V} {p : Prop} (h : p → Safe R) : Safe (R.guard p) :=
  fun y hout => h hout.1 y hout.2

theorem Safe.optional {R : Gs V} (x : VSet V) (hR : Safe R) : Safe (R.optional x) :=
  fun y h => h.elim (hR y) fun h => absurd h.1 (by decide)

theorem Safe.op {R : Gs V} (hR : Safe R) : Safe R.op :=
  fun y h => h.elim (hR y) fun h => absurd h.1 (by decide)

theorem Safe.check {R : Gs V} (hR : Safe R) : Safe R.check :=
  fun y h => h.elim (hR y) fun h => absurd h.1 (by decide)

theorem Safe.never {R : Gs V} (hR : Safe R) : Safe R.never :=
  fun y h => hR y h.2

theorem Safe.restore {R : Gs V} (vs : List V) (x : VSet V) (hR : Safe R) : Safe (R.restore vs x) := by
  rintro z ⟨y, hy, _⟩
  exact hR y hy

theorem Safe.bound {k : VSet V → Gs V} (vs : List V) (x : VSet V)
    (hk : Safe (k ((x \ ofList vs) ∪ ofList vs))) : Safe (Gs.bound vs x k) :=
  Safe.restore vs x hk

theorem Safe.readsAny {r x : VSet V} (h : r ⊆ x) : Safe (Gs.readsAny r x) := by
  rintro y ⟨he, _⟩
  rcases he with he | ⟨_, v, hv, hn⟩
  · exact absurd he (by decide)
  · exact hn (h v hv)

theorem Safe.returns (x : VSet V) : Safe (Gs.returns x) := by
  rintro y ⟨he, _⟩
  rcases he with he | he <;> exact absurd he (by decide)

theorem Safe.read {v : V} {x : VSet V} (h : v ∈ x) : Safe (Gs.read v x) := by
  rintro y ⟨he, _⟩
  rcases he with he | ⟨_, hv⟩
  · exact absurd he (by decide)
  · exact hv h

theorem Safe.later {x : VSet V} {k : VSet V → Gs V} (hk : ∀ x', x ⊆ x' → Safe (k x')) :
    Safe (Gs.later x k) := by
  intro y h
  cases h with
  | inl h => exact absurd h.1 (by decide)
  | inr h =>
    obtain ⟨_, x', hx', hy⟩ := h
    exact hk x' hx' y hy

theorem Safe.step (x : VSet V) : Safe (Gs.step x) := by
  rintro y ⟨he, _⟩
  rcases he with he | he | he <;> exact absurd he (by decide)

/-- A loop is safe if its condition and body are safe from every set that an iteration can start with. The
first four hypotheses are those of `Sound.loop`: they show that every iteration starts with at least `s`. -/
theorem Safe.loop {k : Cond} {s : VSet V} {A B : Fs V} {Ge Gc : VSet V → Gs V}
    (hsA : s ⊆ A .normal)
    (hB : Ext (k.onTrue (A .normal)) B)
    (hE : ∀ x, s ⊆ x → Sound A (Ge x))
    (hC : ∀ x, k.onTrue (A .normal) ⊆ x → Sound B (Gc x))
    (sE : ∀ x, s ⊆ x → Safe (Ge x))
    (sC : ∀ x, k.onTrue (A .normal) ⊆ x → Safe (Gc x))
    (x : VSet V) (hx : s ⊆ x) :
    Safe (Gs.loop k Ge Gc x) := by
  have hstart : ∀ {x x₁ : VSet V}, s ⊆ x → k ≠ .ff → Ge x .normal x₁ → k.onTrue (A .normal) ⊆ x₁ := by
    intro x x₁ hx hk he
    rw [Cond.onTrue_of_ne hk]
    exact hE x hx .normal x₁ he
  have hnext : ∀ {x x₁ x₂ : VSet V}, s ⊆ x → k ≠ .ff → Ge x .normal x₁ →
      (Gc x₁ .normal x₂ ∨ Gc x₁ .cont x₂) → s ⊆ x₂ := by
    intro x x₁ x₂ hx hk he hc
    have hs : s ⊆ k.onTrue (A .normal) := sub_trans hsA (k.sub_onTrue _)
    have hbody := hC x₁ (hstart hx hk he)
    cases hc with
    | inl hc => exact sub_trans hs (sub_trans (hB .normal) (hbody .normal x₂ hc))
    | inr hc => exact sub_trans hs (sub_trans (hB .cont) (hbody .cont x₂ hc))
  have key : ∀ x e y, Gs.loop k Ge Gc x e y → e = .unassignedRead → s ⊆ x → False := by
    intro x e y h
    induction h with
    | condJump _ ho => intro he hx; subst he; exact sE _ hx _ ho
    | done _ _ => intro he; exact absurd he (by decide)
    | brk _ _ _ => intro he; exact absurd he (by decide)
    | bodyJump hk hc _ _ _ ho => intro he hx; subst he; exact sC _ (hstart hx hk hc) _ ho
    | next hk hc hn _ ih => intro he hx; exact ih he (hnext hx hk hc hn)
  intro y h
  exact key x _ y h rfl hx

theorem Safe.retry {s : VSet V} {A : Fs V} {Gc : VSet V → Gs V}
    (hsA : s ⊆ A .fail)
    (hC : ∀ x, s ⊆ x → Sound A (Gc x))
    (sC : ∀ x, s ⊆ x → Safe (Gc x))
    (x : VSet V) (hx : s ⊆ x) :
    Safe (Gs.retry Gc x) := by
  have key : ∀ x e y, Gs.retry Gc x e y → e = .unassignedRead → s ⊆ x → False := by
    intro x e y h
    induction h with
    | last ho => intro he hx; subst he; exact sC _ hx _ ho
    | again hf _ ih => intro he hx; exact ih he (sub_trans hsA (hC _ hx _ _ hf))
  intro y h
  exact key x _ y h rfl hx

theorem Safe.each {n x : VSet V} {kF : VSet V → Fs V} {kG : VSet V → Gs V} (vs : List V)
    (hke : ∀ m, Ext m (kF m))
    (hk : ∀ s' x', s' ⊆ x' → Sound (kF s') (kG x'))
    (sk : ∀ x', (n \ ofList vs) ∪ ofList vs ⊆ x' → Safe (kG x'))
    (hnx : n ⊆ x) :
    Safe (Gs.each vs x kG) :=
  Safe.loop (k := .any) (A := Fs.step n) (B := Fs.bound vs n kF) (sub_refl n) (Ext.bound vs (hke _))
    (fun _ h => Sound.step h) (fun _ h => Sound.bound vs h hk) (fun x _ => Safe.step x)
    (fun x' h => Safe.bound vs x' (sk _ (union_sub_union _ (diff_sub_diff _ h)))) x hnx

/-! ## No unassigned read, for every construct -/

theorem Safe.overObject {r : VSet V} {E : Fs V} {R : Gs V} {kF : VSet V → Fs V} {kG : VSet V → Gs V}
    (vs : List V) (hE : Sound E R) (sE : Safe R) (hr : r ⊆ E .normal) (hke : ∀ m, Ext m (kF m))
    (hk : ∀ s' x', s' ⊆ x' → Sound (kF s') (kG x'))
    (sk : ∀ x', (E .normal \ ofList vs) ∪ ofList vs ⊆ x' → Safe (kG x')) :
    Safe (Gs.overObject r R vs kG) := by
  have hA := Sound.op (Sound.bind .normal hE fun _ hy => Sound.readsAny r hy)
  refine Safe.bind (Safe.op (Safe.bind sE fun y hy => Safe.readsAny (sub_trans hr (hE _ _ hy)))) fun y hy => ?_
  refine Safe.each (n := E .normal) vs (fun m => Ext.bind .normal (Ext.op (Ext.read m)) (hke _))
    (fun _ _ h' => Sound.bind .normal (Sound.op (Sound.readsAny r h')) fun _ hz => hk _ _ hz)
    (fun x' hx' => ?_) (hA .normal y hy)
  have hrx : r ⊆ x' := fun v hv => by
    by_cases hm : v ∈ ofList vs
    · exact hx' v (Or.inr hm)
    · exact hx' v (Or.inl ⟨hr v hv, hm⟩)
  refine Safe.bind (Safe.op (Safe.readsAny hrx)) fun z hz => sk z ?_
  rcases hz with ⟨_, rfl⟩ | ⟨h, _⟩
  · exact hx'
  · cases h

/-- **A value keeps being safe to call.** Whichever way a construct is left, every variable that had a value before it
still has one. So a call that happens later finds every variable that had a value where the function was referred to,
and a check at the reference covers every later call, however the value got there. -/
theorem Gx_keeps (c : C V) (x : VSet V) (e : Exit) (y : VSet V) (h : Gx κ c x e y) : x ⊆ y :=
  sub_trans (Fx_ext c x e) (Fx_sound c x x (sub_refl x) e y h)

/-- Code that may run at any later time has an unassigned read exactly when it would have one if it ran now. This is
why a reference to a method, or a `start`, which `G` runs where it appears, is modelled as strictly as a reference
to a function, which `G` runs later. -/
theorem later_reads_iff (r x : VSet V) :
    (∃ y, Gs.later x (Gs.readsAny r) .unassignedRead y) ↔ ∃ y, Gs.readsAny r x .unassignedRead y := by
  constructor
  · rintro ⟨y, h | ⟨_, x', hx', ⟨h | ⟨_, v, hv, hn⟩, _⟩⟩⟩
    · cases h.1
    · cases h
    · exact ⟨x, Or.inr ⟨rfl, v, hv, fun h => hn (hx' v h)⟩, rfl⟩
  · rintro ⟨y, h⟩
    exact ⟨y, Or.inr ⟨rfl, x, sub_refl x, h⟩⟩

/-- A checked construct is safe from every runtime set that has the variables of the static set. -/
theorem checked_safe (c : C V) : ∀ s x, s ⊆ x → Checked (rdOf κ) c s → Safe (Gx κ c x) := by
  induction c with
  | none => intro s x _ _; exact Safe.leave x (by decide)
  | sequence first rest ih₁ ih₂ =>
    intro s x h hc
    exact Safe.bind (ih₁ s x h hc.1) fun y hy =>
      ih₂ _ y (Fx_sound first s x h .normal y hy) hc.2
  | unchanged p =>
    intro s x h hc
    show Safe (match p.target with | some t => Gs.later x (Gs.readsAny (rdOf κ t)) | none => Gs.leave .normal x)
    split
    · next t ht => exact Safe.later fun x' hx' => Safe.readsAny (sub_trans (hc t ht) (sub_trans h hx'))
    · exact Safe.leave x (by decide)
  | localRef v => intro s x h hc; exact Safe.read (h v hc)
  | moduleRef v => intro s x h hc; exact Safe.read (h v hc)
  | fieldRef v => intro s x h hc; exact Safe.read (h v hc)
  | selfRef => intro s x h hc; exact Safe.readsAny (sub_trans hc h)
  | externalRef v => intro s x h hc; exact Safe.read (h v hc)
  | configurableRef v => intro s x h hc; exact Safe.read (h v hc)
  | deferred p vs body ih =>
    intro s x h hc
    exact Safe.later fun x' hx' =>
      Safe.bound vs x' (ih _ _ (union_sub_union _ (diff_sub_diff _ (sub_trans h hx'))) hc)
  | wrapper p part ih => intro s x h hc; exact ih s x h hc
  | operation p parts ih =>
    intro s x h hc
    show Safe (match p.target with
      | some t => ((Gx κ parts x).bind .normal (Gs.readsAny (rdOf κ t))).op | none => (Gx κ parts x).op)
    split
    · next t ht =>
      exact Safe.op (Safe.bind (ih s x h hc.1) fun y hy =>
        Safe.readsAny (sub_trans (hc.2 t ht) (Fx_sound parts s x h .normal y hy)))
    · exact Safe.op (ih s x h hc.1)
  | letExpr vs value body ihv ihb =>
    intro s x h hc
    have hd := diff_sub_diff (ofList vs) h
    exact Safe.restore vs x (Safe.bind (ihv _ _ hd hc.1) fun y hy =>
      ihb _ _ (union_sub_union _ (Fx_sound value _ _ hd .normal y hy)) hc.2)
  | logicalExpr a b iha ihb =>
    intro s x h hc
    exact Safe.bind (iha s x h hc.1) fun y hy =>
      Safe.optional y (ihb _ y (Fx_sound a s x h .normal y hy) hc.2)
  | nilConditionalExpr a b iha ihb =>
    intro s x h hc
    exact Safe.bind (iha s x h hc.1) fun y hy =>
      Safe.optional y (ihb _ y (Fx_sound a s x h .normal y hy) hc.2)
  | ternaryConditionalExpr c a b ihc iha ihb =>
    intro s x h hc
    exact Safe.bind (ihc s x h hc.1) fun y hy =>
      have hsy := Fx_sound c s x h .normal y hy
      Safe.join (iha _ y hsy hc.2.1) (ihb _ y hsy hc.2.2)
  | checkExpr e ih => intro s x h hc; exact Safe.check (ih s x h hc)
  | trapExpr e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave y (by decide)
  | neverExpr e ih => intro s x h hc; exact Safe.never (ih s x h hc)
  | fromClause vs e rest ihe ihr =>
    intro s x h hc
    exact Safe.bind (ihe s x h hc.1) fun y hy =>
      Safe.each vs (Fx_ext rest) (Fx_sound rest) (fun x' hx' => ihr _ x' hx' hc.2)
        (Fx_sound e s x h .normal y hy)
  | whereClause e rest ihe ihr =>
    intro s x h hc
    exact Safe.bind (ihe s x h hc.1) fun y hy =>
      Safe.optional y (ihr _ y (Fx_sound e s x h .normal y hy) hc.2)
  | letClause vs e rest ihe ihr =>
    intro s x h hc
    have hd := diff_sub_diff (ofList vs) h
    exact Safe.restore vs x (Safe.bind (ihe _ _ hd hc.1) fun y hy =>
      ihr _ _ (union_sub_union _ (Fx_sound e _ _ hd .normal y hy)) hc.2)
  | joinClause vs e l r rest ihe ihl ihr ihrest =>
    intro s x h hc
    refine Safe.bind (ihe s x h hc.1) fun y hy =>
      Safe.each vs
        (kF := fun m => ((Fx l m).bind .normal (Fx r)).op.bind .normal fun p => (Fx rest p).optional p)
        ?_ ?_ ?_ (Fx_sound e s x h .normal y hy)
    · intro m
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _)))
        (Ext.optional (sub_refl _) (Fx_ext rest _))
    · intro s' x' h'
      exact Sound.bind .normal
        (Sound.op (Sound.bind .normal (Fx_sound (κ := κ) l s' x' h') fun y₂ hy₂ => Fx_sound r _ y₂ hy₂))
        fun p hp => Sound.optional hp (Fx_sound rest _ p hp)
    · intro x' hx'
      have hlr := Sound.op (Sound.bind .normal (Fx_sound (κ := κ) l _ x' hx') fun y₂ hy₂ => Fx_sound (κ := κ) r _ y₂ hy₂)
      refine Safe.bind
        (Safe.op (Safe.bind (ihl _ x' hx' hc.2.1) fun y₂ hy₂ =>
          ihr _ y₂ (Fx_sound (κ := κ) l _ x' hx' .normal y₂ hy₂) hc.2.2.1))
        fun p hp => Safe.optional p (ihrest _ p ?_ hc.2.2.2)
      have := hlr .normal p hp
      simpa [F, Fs.op, Fs.bind] using this
  | fromObjectHere vs e rest ihe ihr =>
    intro s x h hc
    exact Safe.overObject vs (Fx_sound e s x h) (ihe s x h hc.1) hc.2.1 (Fx_ext rest) (Fx_sound rest)
      (fun x' hx' => ihr _ x' hx' hc.2.2)
  | joinObjectHere vs e l r rest ihe ihl ihr ihrest =>
    intro s x h hc
    refine Safe.overObject vs
        (kF := fun m => ((Fx l m).bind .normal (Fx r)).op.bind .normal fun p => (Fx rest p).optional p)
        (Fx_sound e s x h) (ihe s x h hc.1) hc.2.1 ?_ ?_ ?_
    · intro m
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _)))
        (Ext.optional (sub_refl _) (Fx_ext rest _))
    · intro s' x' h'
      exact Sound.bind .normal
        (Sound.op (Sound.bind .normal (Fx_sound (κ := κ) l s' x' h') fun y₂ hy₂ => Fx_sound r _ y₂ hy₂))
        fun p hp => Sound.optional hp (Fx_sound rest _ p hp)
    · intro x' hx'
      have hlr := Sound.op (Sound.bind .normal (Fx_sound (κ := κ) l _ x' hx') fun y₂ hy₂ => Fx_sound (κ := κ) r _ y₂ hy₂)
      refine Safe.bind
        (Safe.op (Safe.bind (ihl _ x' hx' hc.2.2.1) fun y₂ hy₂ =>
          ihr _ y₂ (Fx_sound (κ := κ) l _ x' hx' .normal y₂ hy₂) hc.2.2.2.1))
        fun p hp => Safe.optional p (ihrest _ p ?_ hc.2.2.2.2)
      have := hlr .normal p hp
      simpa [F, Fs.op, Fs.bind] using this
  | fromObjectImported vs e rest ihe ihr =>
    intro s x h hc
    exact Safe.overObject vs (Fx_sound e s x h) (ihe s x h hc.1) hc.2.1 (Fx_ext rest) (Fx_sound rest)
      (fun x' hx' => ihr _ x' hx' hc.2.2)
  | joinObjectImported vs e l r rest ihe ihl ihr ihrest =>
    intro s x h hc
    refine Safe.overObject vs
        (kF := fun m => ((Fx l m).bind .normal (Fx r)).op.bind .normal fun p => (Fx rest p).optional p)
        (Fx_sound e s x h) (ihe s x h hc.1) hc.2.1 ?_ ?_ ?_
    · intro m
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _)))
        (Ext.optional (sub_refl _) (Fx_ext rest _))
    · intro s' x' h'
      exact Sound.bind .normal
        (Sound.op (Sound.bind .normal (Fx_sound (κ := κ) l s' x' h') fun y₂ hy₂ => Fx_sound r _ y₂ hy₂))
        fun p hp => Sound.optional hp (Fx_sound rest _ p hp)
    · intro x' hx'
      have hlr := Sound.op (Sound.bind .normal (Fx_sound (κ := κ) l _ x' hx') fun y₂ hy₂ => Fx_sound (κ := κ) r _ y₂ hy₂)
      refine Safe.bind
        (Safe.op (Safe.bind (ihl _ x' hx' hc.2.2.1) fun y₂ hy₂ =>
          ihr _ y₂ (Fx_sound (κ := κ) l _ x' hx' .normal y₂ hy₂) hc.2.2.2.1))
        fun p hp => Safe.optional p (ihrest _ p ?_ hc.2.2.2.2)
      have := hlr .normal p hp
      simpa [F, Fs.op, Fs.bind] using this
  | groupByClause vs keys rest ihk ihr =>
    intro s x h hc
    exact Safe.bind (Safe.op (ihk s x h hc.1)) fun y hy =>
      Safe.bound vs y (ihr _ _
        (union_sub_union _ (diff_sub_diff _ (Sound.op (Fx_sound keys s x h) .normal y hy))) hc.2)
  | localInitVarDeclStmt vs e rest ihe ihr =>
    intro s x h hc
    have hd := diff_sub_diff (ofList vs) h
    exact Safe.restore vs x (Safe.bind (ihe _ _ hd hc.1) fun y hy =>
      ihr _ _ (union_sub_union _ (Fx_sound e _ _ hd .normal y hy)) hc.2)
  | localNoInitVarDeclStmt v rest ih =>
    intro s x h hc
    exact Safe.restore [v] x (ih _ _ (by first | exact diff_sub_diff _ h | exact fun u hu => h u hu.1) hc)
  | localAssign v e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave _ (by decide)
  | moduleAssign v e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave _ (by decide)
  | fieldAssign v e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave _ (by decide)
  | localCompound v e ih =>
    intro s x h hc
    exact Safe.bind
      (Safe.op (Safe.bind (Safe.read (h v hc.1)) fun y hy =>
        ih s y (Sound.read v h .normal y hy) hc.2))
      fun y _ => Safe.leave _ (by decide)
  | moduleCompound v e ih =>
    intro s x h hc
    exact Safe.bind
      (Safe.op (Safe.bind (Safe.read (h v hc.1)) fun y hy =>
        ih s y (Sound.read v h .normal y hy) hc.2))
      fun y _ => Safe.leave _ (by decide)
  | fieldCompound v e ih =>
    intro s x h hc
    exact Safe.bind
      (Safe.op (Safe.bind (Safe.read (h v hc.1)) fun y hy =>
        ih s y (Sound.read v h .normal y hy) hc.2))
      fun y _ => Safe.leave _ (by decide)
  | destructuringAssignmentStmt vs e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave _ (by decide)
  | ifElseStmt e thenBlock elseBlock ihe iht ihf =>
    intro s x h hc
    refine Safe.bind (ihe s x h hc.1) fun y hy => Safe.join ?_ ?_
    · refine Safe.guard fun hk => iht _ y ?_ hc.2.1
      rw [condOf_eq_runCond, Cond.onTrue_of_ne hk]
      exact Fx_sound e s x h .normal y hy
    · refine Safe.guard fun hk => ihf _ y ?_ hc.2.2
      rw [condOf_eq_runCond, Cond.onFalse_of_ne hk]
      exact Fx_sound e s x h .normal y hy
  | matchExhaustive e clauses ihe ihc =>
    intro s x h hc
    exact Safe.bind (ihe s x h hc.1) fun y hy =>
      ihc _ y (Fx_sound e s x h .normal y hy) hc.2
  | matchNonExhaustive e clauses ihe ihc =>
    intro s x h hc
    exact Safe.bind (ihe s x h hc.1) fun y hy =>
      Safe.optional y (ihc _ y (Fx_sound e s x h .normal y hy) hc.2)
  | matchClause vs guard body rest ihg ihb ihr =>
    intro s x h hc
    have hb := union_sub_union (ofList vs) (diff_sub_diff (ofList vs) h)
    refine Safe.join ?_ ?_
    · exact Safe.bound vs x (Safe.bind (ihg _ _ hb hc.1) fun y hy =>
        ihb _ y (Fx_sound guard _ _ hb .normal y hy) hc.2.1)
    · exact Safe.bind (Safe.optional x (Safe.bound vs x (ihg _ _ hb hc.1))) fun y hy =>
        ihr _ y (Sound.optional h (Sound.bound vs h (Fx_sound guard)) .normal y hy) hc.2.2
  | noClause => intro s x _ _ y h; exact h.elim
  | foreachStmt vs e body ihe ihb =>
    intro s x h hc
    exact Safe.bind (ihe s x h hc.1) fun y hy =>
      Safe.each vs (Fx_ext body) (Fx_sound body) (fun x' hx' => ihb _ x' hx' hc.2)
        (Fx_sound e s x h .normal y hy)
  | foreachObjectHere vs e body ihe ihb =>
    intro s x h hc
    exact Safe.overObject vs (Fx_sound e s x h) (ihe s x h hc.1) hc.2.1 (Fx_ext body) (Fx_sound body)
      (fun x' hx' => ihb _ x' hx' hc.2.2)
  | foreachObjectImported vs e body ihe ihb =>
    intro s x h hc
    exact Safe.overObject vs (Fx_sound e s x h) (ihe s x h hc.1) hc.2.1 (Fx_ext body) (Fx_sound body)
      (fun x' hx' => ihb _ x' hx' hc.2.2)
  | whileStmt e body ihe ihb =>
    intro s x h hc
    exact Safe.loop (Fx_ext e s .normal) (Fx_ext body _) (Fx_sound e s) (Fx_sound body _)
      (fun x' hx' => ihe s x' hx' hc.1) (fun x' hx' => ihb _ x' hx' hc.2) x h
  | breakStmt => intro s x _ _; exact Safe.leave x (by decide)
  | continueStmt => intro s x _ _; exact Safe.leave x (by decide)
  | panicStmt e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave y (by decide)
  | returnStmt e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.returns y
  | returnErrorStmt e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave y (by decide)
  | failStmt e ih =>
    intro s x h hc
    exact Safe.bind (ih s x h hc) fun y _ => Safe.leave y (by decide)
  | retryStmt m q body ihm ihq ihb =>
    intro s x h hc
    exact Safe.bind (ihm s x h hc.1) fun y hy =>
      Safe.retry (attempt_ext body q _) (attempt_sound body q _)
        (fun x' hx' => Safe.bind (ihb _ x' hx' hc.2.1) fun f hf =>
          Safe.bind (ihq _ f (sub_trans (attemptSet_sub body _)
              (Fx_sound body _ x' hx' .fail f hf)) hc.2.2) fun z _ => Safe.leave z (by decide))
        y (Fx_sound m s x h .normal y hy)
  | retryTransactionStmt m q body ihm ihq ihb =>
    intro s x h hc
    exact Safe.bind (ihm s x h hc.1) fun y hy =>
      Safe.retry (attempt_ext body q _) (attempt_sound body q _)
        (fun x' hx' => Safe.bind (ihb _ x' hx' hc.2.1) fun f hf =>
          Safe.bind (ihq _ f (sub_trans (attemptSet_sub body _)
              (Fx_sound body _ x' hx' .fail f hf)) hc.2.2) fun z _ => Safe.leave z (by decide))
        y (Fx_sound m s x h .normal y hy)
  | stmtWithOnFail stmt vs handler ihs ihh =>
    intro s x h hc
    exact Safe.bind (ihs s x h hc.1) fun y hy =>
      Safe.bound vs y (ihh _ _
        (union_sub_union _ (diff_sub_diff _ (sub_trans (failureSet_under stmt s).1
            (Fx_sound stmt s x h .fail y hy)))) hc.2)

/-- **A checked construct never reads a variable that has no value.** `s` is the set the analysis starts from:
for a function body, its parameters, the module variables and object fields, and the variables of other
modules. If every variable in `s` has a value when `c` starts, and `c` passes the check, then no execution of
`c` reads a variable that has no value. -/
theorem no_unassigned_read (c : C V) (s x : VSet V) (h : s ⊆ x) (hc : Checked (rdOf κ) c s) :
    ¬ ReadsUnassigned κ c x :=
  fun ⟨y, hy⟩ => checked_safe c s x h hc y hy

/-- The set a method body starts from: every variable that is not local, and its parameters `ps`. -/
def bodyStart (κ : V → VarKind) (ps : List V) : VSet V := fun v => κ v ≠ .local ∨ v ∈ ps

/-- **A body never reads a variable that has no value**, when every variable that is not local, and every
parameter, has a value as it starts. -/
theorem body_no_unassigned_read (κ : V → VarKind) (ps : List V) (c : C V) (x : VSet V)
    (h : bodyStart κ ps ⊆ x) (hc : Checked (rdOf κ) c (bodyStart κ ps)) : ¬ ReadsUnassigned κ c x :=
  no_unassigned_read c _ x h hc

/-! ## A bare `self` -/

/-- Where `self` is used as a value, a field with no value means an unassigned read, and only that does. So in a
program that passes the check, `self` is never evaluated as a value before every field has one. A function value may
still hold the object earlier, through `self.x` in its body, but it can read only the fields its body names, and those
are checked where it is created. -/
theorem selfRef_reads_iff (κ : V → VarKind) (x : VSet V) :
    ReadsUnassigned κ .selfRef x ↔ ∃ v, κ v = .field ∧ ¬ v ∈ x :=
  ⟨fun ⟨_, h, _⟩ => h.elim (fun h => by cases h) (fun h => h.2), fun h => ⟨x, Or.inr ⟨rfl, h⟩, rfl⟩⟩

/-- **Reading through the reference later is no worse than reading at once.** If the code that gets the object reads
its fields at some later point, when more variables may have a value, a run of it reads one with no value exactly when
a run of `selfRef` does. -/
theorem selfRef_later (κ : V → VarKind) (x : VSet V) :
    (∃ y, Gs.later x (Gs.readsAny (rdOf κ .holder)) .unassignedRead y) ↔ ReadsUnassigned κ .selfRef x := by
  constructor
  · rintro ⟨_, h | ⟨_, x', hx, ⟨h | ⟨_, v, hv, hn⟩, _⟩⟩⟩
    · cases h.1
    · cases h
    · exact ⟨x, Or.inr ⟨rfl, v, hv, fun h => hn (hx v h)⟩, rfl⟩
  · rintro ⟨y, h⟩
    exact ⟨y, Or.inr ⟨rfl, x, sub_refl x, h⟩⟩

/-- **In a method, `self` is free.** Every field is in a method's starting set, so a bare `self` passes the check
there. Only the `init` of a class can fail it. -/
theorem selfRef_checked_in_method (κ : V → VarKind) (ps : List V) : Checked (rdOf κ) .selfRef (bodyStart κ ps) := by
  intro v hv
  refine Or.inl fun hl => ?_
  have hf : κ v = .field := hv
  rw [hf] at hl
  cases hl

/-- **A check that ignores calls is unsound.** The check with `rd` giving no variable for every target is the
check that ignores what a call may read. `G` does not take `rd`: what code may read at runtime comes from the
declaration table `κ`, here one module variable. `f()`, where `f` is defined in this module and may read the module's one
variable, passes it from a set where that variable has no value, and some run of it reads the variable. The real
check rejects it. -/
theorem ignoring_calls_unsound :
    ∃ (κ : Unit → VarKind) (c : C Unit),
      Checked (fun _ _ => False) c (fun _ => False) ∧ ReadsUnassigned κ c (fun _ => False) ∧
        ¬ Checked (rdOf κ) c (fun _ => False) :=
  ⟨fun _ => .module, .operation .functionCallHere .none,
    ⟨trivial, fun _ _ _ h => h.elim⟩,
    ⟨_, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨Or.inr ⟨rfl, (), ⟨(fun h => by cases h), (fun h => by cases h)⟩, id⟩, rfl⟩⟩)⟩,
    fun h => h.2 .here rfl () ⟨(fun h => by cases h), (fun h => by cases h)⟩⟩

namespace CondExample

/-- No variable has a value. -/
def noVars : VSet Unit := fun _ => False

/-- `if c { } else { use(v); }`, with `v` unassigned. -/
def readInElse (c : C Unit) : C Unit := .ifElseStmt c .none (.localRef ())

/-- **The construct decides the branches, not a tag.** With a literal other than `true` as the condition, `G` has a
run that takes the else branch and reads `v` with no value, whatever the declaration table. -/
theorem literal_cond_reads (κ : Unit → VarKind) :
    ReadsUnassigned κ (readInElse (.unchanged .literal)) noVars :=
  ⟨noVars, Or.inr ⟨noVars, by simp [Gx, Gs.leave, Unchanged.target],
    Or.inr ⟨by decide, Or.inr ⟨rfl, fun h => h⟩, rfl⟩⟩⟩

/-- So the check rejects it. -/
theorem literal_cond_not_checked (κ : Unit → VarKind) :
    ¬ Checked (rdOf κ) (readInElse (.unchanged .literal)) noVars :=
  fun h => no_unassigned_read _ noVars noVars (fun _ h => h) h (literal_cond_reads κ)

/-- With the literal `true` as the condition, the else branch never runs, and the check accepts it. -/
theorem true_cond_checked (rd : Defined → VSet Unit) :
    Checked rd (readInElse (.unchanged .trueLiteral)) noVars :=
  ⟨fun t ht => by simp [Unchanged.target] at ht, trivial, trivial⟩

end CondExample

namespace DeclExample

/-- `int v; use(v);`, run where `v` still has a value: in a loop, the declaration runs again on each iteration,
and `v` holds the value the previous iteration gave it. -/
def redeclared : C Unit := .localNoInitVarDeclStmt () (.localRef ())

/-- **A declaration without an initializer takes the value away.** Even where `v` had a value before, `use(v)`
right after `int v;` reads `v` with no value. -/
theorem redeclared_reads_unassigned (κ : Unit → VarKind) : ReadsUnassigned κ redeclared univ :=
  ⟨_, _, ⟨Or.inr ⟨rfl, fun h => h.2 (List.mem_singleton.mpr rfl)⟩, rfl⟩, rfl⟩

/-- So the check rejects it, even from a set where `v` is assigned. -/
theorem redeclared_not_checked (κ : Unit → VarKind) : ¬ Checked (rdOf κ) redeclared univ :=
  fun h => no_unassigned_read _ univ univ (sub_refl _) h (redeclared_reads_unassigned κ)

end DeclExample

namespace IterExample

/-- No variable has a value. -/
def noVars : VSet Unit := fun _ => False

/-- **`foreach` over an object calls its methods.** `foreach var _ in obj { }`, where `obj` is an object of a
class of this module and the module's one variable has no value: the call of `iterator()` has a run that reads it.
-/
theorem iter_reads_unassigned :
    ReadsUnassigned (fun _ => .module) (.foreachObjectHere [] .none .none : C Unit) noVars :=
  ⟨_, Or.inl ⟨by decide, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨Or.inr ⟨rfl, (), ⟨(fun h => by cases h), (fun h => by cases h)⟩, id⟩, rfl⟩⟩)⟩⟩

/-- So the check rejects it. -/
theorem iter_not_checked :
    ¬ Checked (rdOf (fun _ => .module)) (.foreachObjectHere [] .none .none : C Unit) noVars :=
  fun h => no_unassigned_read _ noVars noVars (fun _ h => h) h iter_reads_unassigned

/-- `from var _ in obj` over an object of a class of this module calls `iterator()` too. -/
theorem from_reads_unassigned :
    ReadsUnassigned (fun _ => .module) (.fromObjectHere [] .none .none : C Unit) noVars :=
  ⟨_, Or.inl ⟨by decide, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨Or.inr ⟨rfl, (), ⟨(fun h => by cases h), (fun h => by cases h)⟩, id⟩, rfl⟩⟩)⟩⟩

/-- And so does `join var _ in obj on l equals r`. -/
theorem join_reads_unassigned :
    ReadsUnassigned (fun _ => .module) (.joinObjectHere [] .none .none .none .none : C Unit) noVars :=
  ⟨_, Or.inl ⟨by decide, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨Or.inr ⟨rfl, (), ⟨(fun h => by cases h), (fun h => by cases h)⟩, id⟩, rfl⟩⟩)⟩⟩

end IterExample

namespace HandOverExample

/-- A variable `b` of this module, and a local variable `g`. -/
inductive HV where
  | b
  | g
  deriving DecidableEq

/-- `b` is a variable of this module, `g` a local variable. -/
def κH : HV → VarKind
  | .b => .module
  | .g => .local

/-- No variable has a value. -/
def noVars : VSet HV := fun _ => False

/-- `f`, a reference to a function of this module, which may read `b`. -/
def fRef : C HV := .unchanged .functionReferenceHere

/-- `m:apply(f)`, or `[1].map(f)`: a function of this module handed to imported code. -/
def handed : C HV := .operation .functionCallImported fRef

/-- `function () g = f; m:apply(g);`: the same function, handed over through a variable. -/
def handedThroughVariable : C HV :=
  .localInitVarDeclStmt [.g] fRef (.operation .functionCallImported (.localRef .g))

/-- `m:apply(function () returns function () { return f; })`: handed over by an anonymous function. -/
def handedInside : C HV :=
  .operation .functionCallImported (.deferred .explicitAnonymousFunctionExpr [] (.returnStmt fRef))

/-- Once `f` is a value, some later call of it reads `b` with no value. -/
theorem fRef_reads (x : VSet HV) (h : ¬ HV.b ∈ x) : Gx κH fRef x .unassignedRead x :=
  Or.inr ⟨rfl, x, sub_refl _, Or.inr ⟨rfl, .b, ⟨(fun h => by cases h), (fun h => by cases h)⟩, h⟩, rfl⟩

/-- **Imported code can call back.** `m:apply(f)` has a run in which `m:apply` calls `f`, and `f` reads `b`. -/
theorem handed_reads_unassigned : ReadsUnassigned κH handed noVars :=
  ⟨_, Or.inl (Or.inl ⟨by decide, fRef_reads _ id⟩)⟩

/-- So has `function () g = f; m:apply(g);`, though no function is named in the call. -/
theorem handedThroughVariable_reads_unassigned : ReadsUnassigned κH handedThroughVariable noVars :=
  ⟨_, _, Or.inl ⟨by decide, fRef_reads _ fun h => h.1⟩, rfl⟩

/-- So has the call that is given an anonymous function that returns `f`. -/
theorem handedInside_reads_unassigned : ReadsUnassigned κH handedInside noVars :=
  ⟨_, Or.inl (Or.inl ⟨by decide, Or.inr ⟨rfl, noVars, sub_refl _, _,
    Or.inl ⟨by decide, fRef_reads _ fun h => h.elim (fun h => h.1) (fun h => by cases h)⟩, rfl⟩⟩)⟩

/-- **So the check rejects all three**, at the reference to `f`, wherever the value goes after it. -/
theorem handOver_not_checked :
    ¬ Checked (rdOf κH) handed noVars ∧ ¬ Checked (rdOf κH) handedThroughVariable noVars ∧
      ¬ Checked (rdOf κH) handedInside noVars :=
  ⟨fun h => no_unassigned_read _ _ _ (sub_refl _) h handed_reads_unassigned,
    fun h => no_unassigned_read _ _ _ (sub_refl _) h handedThroughVariable_reads_unassigned,
    fun h => no_unassigned_read _ _ _ (sub_refl _) h handedInside_reads_unassigned⟩

/-- `m:onStop(f); return error("no");`: `init` hands `f` over and then stops, so `b` never gets a value. -/
def handedThenStops : C HV :=
  .sequence handed (.returnStmt (.operation .errorConstructorExpr (.unchanged .literal)))

/-- **The check does not count on a later assignment.** The imported code can call `f` after `init` has failed, as a
stop handler is, so `f` reads `b` with no value. The check rejects it, at the reference to `f`. -/
theorem handedThenStops_reads_unassigned : ReadsUnassigned κH handedThenStops noVars :=
  ⟨_, Or.inl ⟨by decide, Or.inl (Or.inl ⟨by decide, fRef_reads _ id⟩)⟩⟩

theorem handedThenStops_not_checked : ¬ Checked (rdOf κH) handedThenStops noVars :=
  fun h => no_unassigned_read _ _ _ (sub_refl _) h handedThenStops_reads_unassigned

/-- `b = 1; m:apply(f);` is accepted: every variable that `f` may read has a value where `f` is referred to. -/
theorem handed_after_assignment_checked :
    Checked (rdOf κH) (.sequence (.moduleAssign .b (.unchanged .literal)) handed) noVars := by
  refine ⟨fun t ht => by simp [Unchanged.target] at ht, fun t ht v hv => ?_, fun t ht v hv => ?_⟩
  · cases ht
    cases v with
    | b => exact Or.inr (List.mem_singleton.mpr rfl)
    | g => exact absurd rfl hv.1
  · cases ht
    cases v <;> cases hv

/-- `m:apply(function (int x) returns int { return x; })` is accepted with `b` unassigned: the body of an anonymous
function is checked where it appears, so only what it reads is asked for. -/
theorem handedLiteral_checked :
    Checked (rdOf κH) (.operation .functionCallImported
      (.deferred .explicitAnonymousFunctionExpr [.g] (.returnStmt (.localRef .g)))) noVars :=
  ⟨Or.inr (List.mem_singleton.mpr rfl), fun t ht v hv => by cases ht; cases v <;> cases hv⟩

/-- `function f(int x) ...`, `m:apply(f)` in a function body is accepted, whatever `f` reads. -/
theorem handed_in_body_checked : Checked (rdOf κH) handed (bodyStart κH []) :=
  ⟨fun t ht v hv => by cases ht; exact Or.inl hv.1,
    fun t ht v hv => by cases ht; exact Or.inl fun h => by cases (show κH v = .external from hv).symm.trans h⟩

end HandOverExample

end DA
