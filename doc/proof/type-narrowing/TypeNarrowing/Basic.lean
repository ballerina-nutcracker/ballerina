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

/-!
# Values, types, stores and static states

A type is a set of values. `v is U` is membership in `U`, and `v == c` is membership in the singleton type of `c`:
the runtime rules in `Constructs.lean` are written with membership, so these two facts are part of the model and
not separate axioms.

A store gives each variable its value, or nothing when it has none yet. A static state gives each variable the
type narrowing has for it, and the set of variables that a closure may have captured.
-/

namespace TN

/-- A type: a set of values. -/
abbrev Ty (Val : Type) : Type := Val → Prop

/-- How a construct is left. An expression completes with `tt` or `ff`, a statement with `done`. -/
inductive Exit where
  /-- An expression completed. As a condition, it evaluated to true. -/
  | tt
  /-- An expression completed. As a condition, it evaluated to false. -/
  | ff
  /-- A statement completed. -/
  | done
  /-- `break`. -/
  | brk
  /-- `continue`. -/
  | cont
  /-- `return`. -/
  | ret
  /-- A failed `check`. -/
  | fail
  /-- A panic. -/
  | panic
  /-- A variable reference read a value outside the static type the reference has. Soundness is that no run
  leaves this way. -/
  | wrong
  deriving DecidableEq, Repr

namespace Exit

/-- The exit of a condition that evaluated to `b`. -/
def ofBool : Bool → Exit
  | true => tt
  | false => ff

/-- Every exit but completion. -/
def abrupt : Exit → Bool
  | tt | ff | done => false
  | _ => true

/-- The exits that leave an enclosing loop as they are. -/
def leaves : Exit → Bool
  | ret | fail | panic | wrong => true
  | _ => false

end Exit

/-- The declarations of a function: the declared type of each variable, and the variables that are never
assigned once they have a value (parameters and `final` variables). With them, the read-only difference of the
language specification, written `T −ro U` there. The specification defines it by cases on the uniform types.
The model takes it as given, with the two facts the specification states about it. -/
structure Decl (V Val : Type) where
  /-- The declared type. -/
  D : V → Ty Val
  /-- Parameters and `final` variables. -/
  stable : V → Prop
  /-- The read-only difference `T −ro U`. -/
  rodiff : Ty Val → Ty Val → Ty Val
  /-- "If a value x belongs to T but does not belong to S, then x belongs to T −ro S." -/
  rodiff_has : ∀ (T U : Ty Val) (v : Val), T v → ¬ U v → rodiff T U v
  /-- The read-only difference is a subtype of `T`. -/
  rodiff_sub : ∀ (T U : Ty Val) (v : Val), rodiff T U v → T v

/-- A store: the value of each variable, if it has one. -/
abbrev Store (V Val : Type) : Type := V → Option Val

/-- The runtime state: the store, and the variables captured by a closure created so far. -/
structure RS (V Val : Type) where
  /-- The store. -/
  σ : Store V Val
  /-- The variables that some closure created so far refers to. -/
  K : V → Prop

/-- The static state at a program point. -/
structure St (V Val : Type) where
  /-- The narrowed type of each variable. -/
  nar : V → Ty Val
  /-- The variables that a closure created on some path to this point may refer to. -/
  cap : V → Prop
  /-- The variables that may have been assigned on some path to this point, counted from the start of the
  function or of the innermost enclosing loop. -/
  asg : V → Prop

variable {V Val : Type}

/-- `f` with the value at `x` replaced. -/
def upd [DecidableEq V] {α : Type} (f : V → α) (x : V) (a : α) : V → α := fun y => if y = x then a else f y

@[simp] theorem upd_same [DecidableEq V] {α : Type} (f : V → α) (x : V) (a : α) : upd f x a x = a := by
  simp [upd]

theorem upd_other [DecidableEq V] {α : Type} (f : V → α) {x y : V} (a : α) (h : y ≠ x) : upd f x a y = f y := by
  simp [upd, h]

/-- Every value in a store belongs to the declared type of its variable. -/
def InD (κ : Decl V Val) (σ : Store V Val) : Prop := ∀ x v, σ x = some v → κ.D x v

namespace St

/-- The type a reference to `x` has: its narrowed type, widened to the declared type when a closure may
assign `x`. A stable variable is never widened, because nothing assigns it. -/
def eff (κ : Decl V Val) (S : St V Val) (x : V) : Ty Val :=
  fun v => S.nar x v ∨ (S.cap x ∧ ¬ κ.stable x ∧ κ.D x v)

/-- The state of a point no run reaches: every type is `never`. -/
def bot : St V Val := ⟨fun _ _ => False, fun _ => False, fun _ => False⟩

/-- The state where two paths merge: the union of the types. -/
def join (S T : St V Val) : St V Val :=
  ⟨fun x v => S.nar x v ∨ T.nar x v, fun x => S.cap x ∨ T.cap x, fun x => S.asg x ∨ T.asg x⟩

@[inherit_doc] infixl:65 " ⊔ " => join

/-- `S` is at least as narrow as `T`. -/
def le (κ : Decl V Val) (S T : St V Val) : Prop :=
  (∀ x, S.cap x → T.cap x) ∧ ∀ x v, S.eff κ x v → T.eff κ x v

/-- The true outcome of `x is U`. -/
def narrowT [DecidableEq V] (x : V) (U : Ty Val) (S : St V Val) : St V Val :=
  { S with nar := upd S.nar x (fun v => S.nar x v ∧ U v) }

/-- The false outcome of `x is U`: the read-only difference. -/
def narrowF [DecidableEq V] (κ : Decl V Val) (x : V) (U : Ty Val) (S : St V Val) : St V Val :=
  { S with nar := upd S.nar x (κ.rodiff (S.nar x) U) }

/-- After an assignment to `x`: its declared type. -/
def setD [DecidableEq V] (κ : Decl V Val) (x : V) (S : St V Val) : St V Val :=
  { S with nar := upd S.nar x (κ.D x), asg := fun y => S.asg y ∨ y = x }

/-- The state a loop is checked from: no variable is assigned within the loop yet. -/
def clearAsg (S : St V Val) : St V Val := { S with asg := fun _ => False }

/-- The state after a loop: the variables assigned before it count as assigned again. -/
def withAsg (a : V → Prop) (S : St V Val) : St V Val := { S with asg := fun x => S.asg x ∨ a x }

/-- The loop rule of the specification, for the state `E` at the end of the loop body or at a `continue`, and
the state `S` the loop is checked from: a variable that may have been assigned within the loop is not narrowed
at the top of the loop, where a captured variable that is not stable counts as not narrowed. With it, the rule for closures: one created in the loop is known at the top. -/
def loopOk (κ : Decl V Val) (S E : St V Val) : Prop :=
  (∀ x, E.cap x → S.cap x) ∧ ∀ x, E.asg x → ∀ v, κ.D x v → S.eff κ x v

/-- After a closure that refers to the variables `c` is created. -/
def addCaps (c : V → Prop) (S : St V Val) : St V Val :=
  { S with cap := fun x => S.cap x ∨ c x }

/-- The state a closure body starts from, when the closure is created at `S` and `L` are the variables the body
declares, its parameters included. A stable variable of an enclosing function keeps its type. Every other
variable has its declared type, and those of enclosing functions count as captured for the whole body. -/
def bodyStart (κ : Decl V Val) (L : V → Prop) (S : St V Val) : St V Val :=
  ⟨fun x v => (κ.stable x ∧ ¬ L x ∧ S.eff κ x v) ∨ ((¬ κ.stable x ∨ L x) ∧ κ.D x v), fun x => ¬ L x, fun _ => False⟩

theorem le_refl (κ : Decl V Val) (S : St V Val) : le κ S S := ⟨fun _ h => h, fun _ _ h => h⟩

theorem le_trans {κ : Decl V Val} {S T U : St V Val} (h₁ : le κ S T) (h₂ : le κ T U) : le κ S U :=
  ⟨fun x h => h₂.1 x (h₁.1 x h), fun x v h => h₂.2 x v (h₁.2 x v h)⟩

theorem le_join_left (κ : Decl V Val) (S T : St V Val) : le κ S (S ⊔ T) :=
  ⟨fun _ h => Or.inl h, fun _ _ h => h.elim (fun h => Or.inl (Or.inl h)) (fun h => Or.inr ⟨Or.inl h.1, h.2⟩)⟩

theorem le_join_right (κ : Decl V Val) (S T : St V Val) : le κ T (S ⊔ T) :=
  ⟨fun _ h => Or.inr h, fun _ _ h => h.elim (fun h => Or.inl (Or.inr h)) (fun h => Or.inr ⟨Or.inr h.1, h.2⟩)⟩

theorem le_addCaps (κ : Decl V Val) (c : V → Prop) (S : St V Val) : le κ S (addCaps c S) := by
  refine ⟨fun _ h => Or.inl h, fun x v h => ?_⟩
  unfold eff addCaps at *
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr ⟨Or.inl h.1, h.2⟩

theorem addCaps_idem (c : V → Prop) (S : St V Val) : addCaps c (addCaps c S) = addCaps c S := by
  simp only [addCaps]
  congr 1
  funext x
  exact propext ⟨fun h => h.elim id Or.inr, Or.inl⟩

theorem loopStart_idem (c : V → Prop) (S : St V Val) :
    clearAsg (addCaps c (clearAsg (addCaps c S))) = clearAsg (addCaps c S) := by
  simp only [addCaps, clearAsg]
  congr 1
  funext x
  exact propext ⟨fun h => h.elim id Or.inr, Or.inl⟩

/-- `R` follows `S` on some path: a variable not assigned on the way is at least as narrow as it was. This is
the specification's rule that narrowing lasts until a possible assignment, and that a construct with no rule of
its own leaves the type as it was. -/
def Fr (S R : St V Val) : Prop := ∀ x v, R.nar x v → (R.asg x ∨ S.nar x v) ∧ (S.asg x → R.asg x)

theorem Fr.refl (S : St V Val) : Fr S S := fun _ _ h => ⟨Or.inr h, id⟩

theorem Fr.trans {S A R : St V Val} (h₁ : Fr S A) (h₂ : Fr A R) : Fr S R := by
  intro x v hr
  obtain ⟨h, hm⟩ := h₂ x v hr
  rcases h with h | h
  · exact ⟨Or.inl h, fun _ => h⟩
  · obtain ⟨h', hm'⟩ := h₁ x v h
    exact ⟨h'.elim (fun h' => Or.inl (hm h')) Or.inr, fun hs => hm (hm' hs)⟩

theorem Fr.bot (S : St V Val) : Fr S bot := fun _ _ h => h.elim

theorem Fr.join {S A B : St V Val} (h₁ : Fr S A) (h₂ : Fr S B) : Fr S (A ⊔ B) := by
  intro x v hr
  rcases hr with hr | hr
  · obtain ⟨h, hm⟩ := h₁ x v hr
    exact ⟨h.elim (fun h => Or.inl (Or.inl h)) Or.inr, fun hs => Or.inl (hm hs)⟩
  · obtain ⟨h, hm⟩ := h₂ x v hr
    exact ⟨h.elim (fun h => Or.inl (Or.inr h)) Or.inr, fun hs => Or.inr (hm hs)⟩

end St

/-- The store and the static state agree: every captured variable is known as captured, and the type of each
variable has its value. A variable with no value yet is not narrowed: its type has every value of the declared
type, so whatever is assigned to it later is covered. -/
def Agree (κ : Decl V Val) (s : RS V Val) (S : St V Val) : Prop :=
  (∀ x, s.K x → S.cap x) ∧ ∀ x v, κ.D x v → (s.σ x = some v ∨ s.σ x = none) → S.eff κ x v

theorem Agree.mono {κ : Decl V Val} {s : RS V Val} {S T : St V Val} (h : Agree κ s S) (hle : St.le κ S T) :
    Agree κ s T :=
  ⟨fun x hx => hle.1 x (h.1 x hx), fun x v hd hv => hle.2 x v (h.2 x v hd hv)⟩

/-- The loop rule lets a run go back to the top of the loop: the store at the end of the body agrees with the
state the loop was checked from. -/
theorem Agree.back {κ : Decl V Val} {s : RS V Val} {S E : St V Val} (h : Agree κ s E) (hf : St.Fr S E)
    (hok : St.loopOk κ S E) : Agree κ s S := by
  refine ⟨fun x hx => hok.1 x (h.1 x hx), fun x v hd hv => ?_⟩
  rcases h.2 x v hd hv with h0 | h0
  · rcases (hf x v h0).1 with h1 | h1
    · exact hok.2 x h1 v hd
    · exact Or.inl h1
  · exact Or.inr ⟨hok.1 x h0.1, h0.2⟩

/-- Agreement does not depend on the set of assigned variables. -/
theorem Agree.of_eq {κ : Decl V Val} {s : RS V Val} {S T : St V Val} (h : Agree κ s S) (hn : S.nar = T.nar)
    (hc : S.cap = T.cap) : Agree κ s T := by
  unfold Agree St.eff at *
  rw [← hn, ← hc]
  exact h

theorem Agree.clearAsg {κ : Decl V Val} {s : RS V Val} {S : St V Val} (h : Agree κ s S) :
    Agree κ s (St.clearAsg S) := h.of_eq rfl rfl

theorem Agree.withAsg {κ : Decl V Val} {s : RS V Val} {S : St V Val} (h : Agree κ s S) (a : V → Prop) :
    Agree κ s (St.withAsg a S) := h.of_eq rfl rfl

theorem Agree.join_left {κ : Decl V Val} {s : RS V Val} {S : St V Val} (h : Agree κ s S) (T : St V Val) :
    Agree κ s (S ⊔ T) := h.mono (St.le_join_left κ S T)

theorem Agree.join_right {κ : Decl V Val} {s : RS V Val} {T : St V Val} (h : Agree κ s T) (S : St V Val) :
    Agree κ s (S ⊔ T) := h.mono (St.le_join_right κ S T)

end TN
