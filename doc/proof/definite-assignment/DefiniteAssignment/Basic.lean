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
# Sets of variables and the operations the rules are built from

`F` gives a set of variables and `G` gives the possible sets of variables. A construct can also be left by a jump
(`break`, `continue`, `fail`, `return`, a panic), so both are computed for each way of leaving. `F` and `G` as
used in the soundness statement are the values for leaving normally.

On the runtime side a construct is also left when it reads a variable that has no value. That is the event
definite assignment exists to rule out, and `References.lean` proves that it never happens in a program that
passes the check.

A way of leaving that no execution takes has the universal set on the static side and no possible set on the
runtime side. This file defines the operations that the rules in `Constructs.lean` use, on both sides, and proves
each pair sound once.
-/

namespace DA

/-- A set of variables. -/
def VSet (V : Type) : Type := V → Prop

namespace VSet

variable {V : Type}

instance : Membership V (VSet V) := ⟨fun s v => s v⟩
instance : HasSubset (VSet V) := ⟨fun a b => ∀ v, v ∈ a → v ∈ b⟩
instance : Inter (VSet V) := ⟨fun a b v => v ∈ a ∧ v ∈ b⟩
instance : Union (VSet V) := ⟨fun a b v => v ∈ a ∨ v ∈ b⟩
instance : SDiff (VSet V) := ⟨fun a b v => v ∈ a ∧ ¬ v ∈ b⟩

/-- The universal set: every variable. -/
def univ : VSet V := fun _ => True

/-- The variables in a list. -/
def ofList (vs : List V) : VSet V := fun v => v ∈ vs

/-- Two sets have the same members. -/
def Same (a b : VSet V) : Prop := a ⊆ b ∧ b ⊆ a

theorem sub_refl (a : VSet V) : a ⊆ a := fun _ h => h

theorem sub_trans {a b c : VSet V} (h₁ : a ⊆ b) (h₂ : b ⊆ c) : a ⊆ c := fun v h => h₂ v (h₁ v h)

theorem sub_univ (a : VSet V) : a ⊆ univ := fun _ _ => trivial

theorem inter_sub_left (a b : VSet V) : a ∩ b ⊆ a := fun _ h => h.1

theorem inter_sub_right (a b : VSet V) : a ∩ b ⊆ b := fun _ h => h.2

theorem sub_inter {a b c : VSet V} (h₁ : a ⊆ b) (h₂ : a ⊆ c) : a ⊆ b ∩ c := fun v h => ⟨h₁ v h, h₂ v h⟩

theorem sub_union_left (a b : VSet V) : a ⊆ a ∪ b := fun _ h => Or.inl h

theorem union_sub_union {a b : VSet V} (c : VSet V) (h : a ⊆ b) : a ∪ c ⊆ b ∪ c :=
  fun v hv => hv.elim (fun hv => Or.inl (h v hv)) Or.inr

theorem diff_sub_diff {s x : VSet V} (b : VSet V) (h : s ⊆ x) : s \ b ⊆ x \ b :=
  fun v hv => ⟨h v hv.1, hv.2⟩

/-- Leaving the scope of `vs` keeps the order between a static set and a runtime set. -/
theorem restore_sub {s x a y : VSet V} (vs : List V) (hsx : s ⊆ x) (hay : a ⊆ y) :
    (a \ ofList vs) ∪ (s ∩ ofList vs) ⊆ (y \ ofList vs) ∪ (x ∩ ofList vs) := by
  intro v h
  cases h with
  | inl h => exact Or.inl ⟨hay v h.1, h.2⟩
  | inr h => exact Or.inr ⟨hsx v h.1, h.2⟩

/-- Entering and then leaving the scope of `vs` loses no variable. -/
theorem sub_restore {s a : VSet V} (vs : List V) (h : s \ ofList vs ⊆ a) :
    s ⊆ (a \ ofList vs) ∪ (s ∩ ofList vs) := by
  intro v hv
  cases Classical.em (v ∈ ofList vs) with
  | inl hin => exact Or.inr ⟨hv, hin⟩
  | inr hout => exact Or.inl ⟨h v ⟨hv, hout⟩, hout⟩

end VSet

open VSet

/-- The ways execution can leave a construct. -/
inductive Exit where
  /-- Execution reaches the end of the construct. -/
  | normal
  /-- A `break` leaves the nearest enclosing loop. -/
  | brk
  /-- A `continue` starts the next iteration of the nearest enclosing loop. -/
  | cont
  /-- A `fail` statement or a failed `check` goes to the nearest enclosing `on fail` clause. -/
  | fail
  /-- A `return` leaves the function with a value that is not an error. -/
  | ret
  /-- A `return` leaves the function with an error. No `on fail` clause catches it, so it is not `fail`. In an
  `init` it means that initialization failed: `new` gives the error and no object, and the module's `main` does
  not run. -/
  | errRet
  /-- A panic goes to the nearest enclosing `trap`. -/
  | panic
  /-- A variable that has no value is read. Nothing catches this. -/
  | unassignedRead
  deriving DecidableEq, Repr

/-- What the compiler knows about a condition from its static type. -/
inductive Cond where
  /-- The type is `boolean`: the condition can be true or false. -/
  | any
  /-- The type is the singleton `true`. -/
  | tt
  /-- The type is the singleton `false`. -/
  | ff
  deriving DecidableEq, Repr

namespace Cond

variable {V : Type}

/-- The static set on the branch taken when the condition is true. No execution takes it if the type is `false`. -/
def onTrue (k : Cond) (n : VSet V) : VSet V :=
  match k with
  | .ff => univ
  | _ => n

/-- The static set on the branch taken when the condition is false. No execution takes it if the type is `true`. -/
def onFalse (k : Cond) (n : VSet V) : VSet V :=
  match k with
  | .tt => univ
  | _ => n

theorem onTrue_of_ne {k : Cond} (h : k ≠ .ff) (n : VSet V) : k.onTrue n = n := by
  cases k <;> first | rfl | exact absurd rfl h

theorem onFalse_of_ne {k : Cond} (h : k ≠ .tt) (n : VSet V) : k.onFalse n = n := by
  cases k <;> first | rfl | exact absurd rfl h

theorem sub_onTrue (k : Cond) (n : VSet V) : n ⊆ k.onTrue n := by
  cases k
  · exact sub_refl n
  · exact sub_refl n
  · exact sub_univ n

theorem sub_onFalse (k : Cond) (n : VSet V) : n ⊆ k.onFalse n := by
  cases k
  · exact sub_refl n
  · exact sub_univ n
  · exact sub_refl n

end Cond

/-- The static side: for each way of leaving, the set of variables definitely assigned there. -/
abbrev Fs (V : Type) : Type := Exit → VSet V

/-- The runtime side: for each way of leaving, the possible sets of variables that have a value there. -/
abbrev Gs (V : Type) : Type := Exit → VSet V → Prop

namespace Fs

variable {V : Type}

/-- Leave by `t` with `s`. No other way of leaving is taken, so each has the universal set. -/
def leave (t : Exit) (s : VSet V) : Fs V :=
  fun e => if e = t then s else univ

/-- `A`, then `k` from where `A` leaves by `t`. -/
def bind (t : Exit) (A : Fs V) (k : VSet V → Fs V) : Fs V :=
  fun e => if e = t then k (A t) t else A e ∩ k (A t) e

/-- Either `A` or `B`. -/
def meet (A B : Fs V) : Fs V :=
  fun e => A e ∩ B e

/-- `A`, or nothing, starting from `n`. -/
def optional (n : VSet V) (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .normal => A .normal ∩ n
    | e => A e

/-- `A` is the clauses of a non-exhaustive match, from `n`. When the match leaves normally the clause bodies are
ignored, since none of them may run, so it is `n`. The other ways of leaving are those of the clauses. -/
def nonExhaustive (n : VSet V) (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .normal => n
    | e => A e

/-- `A`, after which the operation completes or panics. -/
def op (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .panic => A .panic ∩ A .normal
    | e => A e

/-- `A`, after which the check passes or fails. -/
def check (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .fail => A .fail ∩ A .normal
    | e => A e

/-- `A`, which never completes: no execution leaves it normally, so that way of leaving has the universal set. The
other ways of leaving are those of `A`. -/
def never (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .normal => univ
    | e => A e

/-- `A`, whose panics are trapped, from `s`. After a panic, execution goes on after the `trap`. What is assigned there is
`s`: the statements inside an expression are in a body or a `do` clause that may not run, so they do not count. -/
def trapped (s : VSet V) (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .normal => s
    | .panic => univ
    | e => A e

/-- `A`, then `k` from the set `f` where `A` leaves by `fail`. `f` is the failure set of the construct. -/
def recover (f : VSet V) (A : Fs V) (k : VSet V → Fs V) : Fs V :=
  fun e => if e = .fail then k f .fail else A e ∩ k f e

/-- Leave the scope of the variables `vs`, which was entered with `s`. -/
def restore (vs : List V) (s : VSet V) (A : Fs V) : Fs V :=
  fun e => (A e \ ofList vs) ∪ (s ∩ ofList vs)

/-- `k` in the scope of the variables `vs`, which have a value there. -/
def bound (vs : List V) (s : VSet V) (k : VSet V → Fs V) : Fs V :=
  restore vs s (k ((s \ ofList vs) ∪ ofList vs))

/-- A loop with condition `A` and body `B`. When it leaves normally: for a condition that is always true, only a
`break` of the body leaves, so it is what the body assigns there; otherwise the condition can end the loop before
the body runs, so it is what the condition assigns. -/
def loop (k : Cond) (A B : Fs V) : Fs V :=
  fun e =>
    match e with
    | .normal =>
      match k with
      | .tt => B .brk
      | _ => A .normal
    | .brk => A .brk
    | .cont => A .cont
    | e => A e ∩ B e

/-- Fetching the next member of a collection: it completes, panics or fails, and assigns nothing. -/
def step (n : VSet V) : Fs V :=
  fun e =>
    match e with
    | .normal => n
    | .panic => n
    | .fail => n
    | _ => univ

/-- `k` once for each member of a collection, with `vs` bound to the member. -/
def each (vs : List V) (n : VSet V) (k : VSet V → Fs V) : Fs V :=
  loop .any (step n) (bound vs n k)

/-- Leave the function with `s`, by a `return` whose value may or may not be an error. -/
def returns (s : VSet V) : Fs V :=
  fun e =>
    match e with
    | .ret => s
    | .errRet => s
    | _ => univ

/-- A read of a variable. It assigns nothing. -/
def read (s : VSet V) : Fs V :=
  fun e =>
    match e with
    | .normal => s
    | .unassignedRead => s
    | _ => univ

/-- `foreach` over an object: `E` gives the object, then its `iterator()` method runs, then `k` once for each
member, each fetched by a call of the iterator's `next()` method. The two calls read, and may panic. -/
def overObject (E : Fs V) (vs : List V) (k : VSet V → Fs V) : Fs V :=
  ((E.bind .normal read).op).bind .normal fun n => each vs n fun m => (read m).op.bind .normal k

/-- A body `A` that runs later or on another strand. Where it appears nothing is assigned, and none of its
jumps leaves it. -/
def later (s : VSet V) (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .normal => s
    | .unassignedRead => A .unassignedRead
    | _ => univ

end Fs

/-- `a` if `h` holds, and otherwise `b`. -/
def pick (h : Bool) (a b : VSet V) : VSet V := if h then a else b

/-- The failure set of a part `A` followed by the rest: `fa`, the failure set of the part, if the part can fail, and
otherwise `fb`, that of the rest. A part that cannot fail has every variable in `A .fail`, apart from the variables it
declares itself, which the rest cannot name, so the intersection takes nothing else away. -/
def firstOf (h : Bool) (fa : VSet V) (A : Fs V) (fb : VSet V) : VSet V := pick h fa (A .fail ∩ fb)

/-- `a` after leaving the scope of the variables `vs`, which was entered with `s`. -/
def leaveScope (vs : List V) (s a : VSet V) : VSet V := (a \ ofList vs) ∪ (s ∩ ofList vs)

namespace Gs

variable {V : Type}

/-- Leave by `t` with `x`. -/
def leave (t : Exit) (x : VSet V) : Gs V :=
  fun e y => e = t ∧ y = x

/-- `R`, then `k` from each place where `R` leaves by `t`. -/
def bind (t : Exit) (R : Gs V) (k : VSet V → Gs V) : Gs V :=
  fun e z => (e ≠ t ∧ R e z) ∨ ∃ y, R t y ∧ k y e z

/-- Either `R` or `S`. -/
def join (R S : Gs V) : Gs V :=
  fun e y => R e y ∨ S e y

/-- `R`, but only if `p` holds. -/
def guard (p : Prop) (R : Gs V) : Gs V :=
  fun e y => p ∧ R e y

/-- `R`, or nothing, starting from `x`. -/
def optional (x : VSet V) (R : Gs V) : Gs V :=
  fun e y => R e y ∨ (e = .normal ∧ y = x)

/-- `R`, after which the operation completes or panics. -/
def op (R : Gs V) : Gs V :=
  fun e y => R e y ∨ (e = .panic ∧ R .normal y)

/-- `R`, after which the check passes or fails. -/
def check (R : Gs V) : Gs V :=
  fun e y => R e y ∨ (e = .fail ∧ R .normal y)

/-- `R`, which never completes: `R` without its runs that leave normally. The other ways of leaving are kept. -/
def never (R : Gs V) : Gs V :=
  fun e y => e ≠ .normal ∧ R e y

/-- Leave the scope of the variables `vs`, which was entered with `x`. -/
def restore (vs : List V) (x : VSet V) (R : Gs V) : Gs V :=
  fun e z => ∃ y, R e y ∧ z = (y \ ofList vs) ∪ (x ∩ ofList vs)

/-- `k` in the scope of the variables `vs`, which have a value there. -/
def bound (vs : List V) (x : VSet V) (k : VSet V → Gs V) : Gs V :=
  restore vs x (k ((x \ ofList vs) ∪ ofList vs))

/-- A loop that starts an iteration with `x`, over any number of iterations. `Ge` is the condition and `Gc` the
body. -/
inductive loop (k : Cond) (Ge Gc : VSet V → Gs V) : VSet V → Exit → VSet V → Prop where
  /-- The condition does not complete normally. -/
  | condJump {x e y} : e ≠ .normal → Ge x e y → loop k Ge Gc x e y
  /-- The condition is false. -/
  | done {x y} : k ≠ .tt → Ge x .normal y → loop k Ge Gc x .normal y
  /-- The body breaks. -/
  | brk {x x₁ y} : k ≠ .ff → Ge x .normal x₁ → Gc x₁ .brk y → loop k Ge Gc x .normal y
  /-- The body fails, returns or panics. -/
  | bodyJump {x x₁ e y} : k ≠ .ff → Ge x .normal x₁ → e ≠ .normal → e ≠ .brk → e ≠ .cont →
      Gc x₁ e y → loop k Ge Gc x e y
  /-- The body completes or continues, and the loop goes round again. -/
  | next {x x₁ x₂ e y} : k ≠ .ff → Ge x .normal x₁ → (Gc x₁ .normal x₂ ∨ Gc x₁ .cont x₂) →
      loop k Ge Gc x₂ e y → loop k Ge Gc x e y

/-- A `retry` whose current attempt starts with `x`, over any number of attempts. -/
inductive retry (Gc : VSet V → Gs V) : VSet V → Exit → VSet V → Prop where
  /-- This attempt is the last one, whichever way it leaves. -/
  | last {x e y} : Gc x e y → retry Gc x e y
  /-- This attempt fails and the body runs again. -/
  | again {x x₁ e y} : Gc x .fail x₁ → retry Gc x₁ e y → retry Gc x e y

/-- Fetching the next member of a collection: it completes, panics or fails, and assigns nothing. -/
def step (x : VSet V) : Gs V :=
  fun e y => (e = .normal ∨ e = .panic ∨ e = .fail) ∧ y = x

/-- `k` once for each member of a collection, with `vs` bound to the member. -/
def each (vs : List V) (x : VSet V) (k : VSet V → Gs V) : Gs V :=
  loop .any step (fun x₁ => bound vs x₁ k) x

/-- Leave the function with `x`, by a `return` whose value may or may not be an error. -/
def returns (x : VSet V) : Gs V :=
  fun e y => (e = .ret ∨ e = .errRet) ∧ y = x

/-- A read of the variable `v`. It assigns nothing. If `v` has no value, it is an unassigned read. -/
def read (v : V) (x : VSet V) : Gs V :=
  fun e y => (e = .normal ∨ (e = .unassignedRead ∧ ¬ v ∈ x)) ∧ y = x

/-- Running code that may read any variable of `r`, and assigns nothing. If some variable of `r` has no value,
some run reads it: an unassigned read. -/
def readsAny (r : VSet V) (x : VSet V) : Gs V :=
  fun e y => (e = .normal ∨ (e = .unassignedRead ∧ ∃ v, v ∈ r ∧ ¬ v ∈ x)) ∧ y = x

/-- `foreach` over an object whose class is defined where `r` says code may read: `R` gives the object, then its
`iterator()` method runs, then `k` once for each member, each fetched by a call of `next()`. -/
def overObject (r : VSet V) (R : Gs V) (vs : List V) (k : VSet V → Gs V) : Gs V :=
  ((R.bind .normal (readsAny r)).op).bind .normal fun y => each vs y fun y' => (readsAny r y').op.bind .normal k

/-- A body `k` that runs later or on another strand. Where it appears nothing is assigned. When it runs, every
variable that had a value where it appeared still has one. Only an unassigned read in it is recorded. -/
def later (x : VSet V) (k : VSet V → Gs V) : Gs V :=
  fun e y => (e = .normal ∧ y = x) ∨ (e = .unassignedRead ∧ ∃ x', x ⊆ x' ∧ k x' .unassignedRead y)

end Gs

/-! ## Soundness of each operation -/

variable {V : Type}

/-- `A` is sound for `R`: for each way of leaving, every possible runtime set contains the static set. -/
def Sound (A : Fs V) (R : Gs V) : Prop :=
  ∀ e y, R e y → A e ⊆ y

/-- `A` keeps every variable of `s`, whichever way the construct is left. -/
def Ext (s : VSet V) (A : Fs V) : Prop :=
  ∀ e, s ⊆ A e

theorem Ext.mono {s s' : VSet V} {A : Fs V} (h : s' ⊆ s) (hA : Ext s A) : Ext s' A :=
  fun e => sub_trans h (hA e)

theorem Ext.leave (t : Exit) (s : VSet V) : Ext s (Fs.leave t s) := by
  intro e
  show s ⊆ (if e = t then s else univ)
  split
  · exact sub_refl s
  · exact sub_univ s

theorem Ext.bind {s : VSet V} {A : Fs V} {k : VSet V → Fs V} (t : Exit)
    (hA : Ext s A) (hk : Ext (A t) (k (A t))) : Ext s (A.bind t k) := by
  intro e
  show s ⊆ (if e = t then k (A t) t else A e ∩ k (A t) e)
  split
  · exact sub_trans (hA t) (hk t)
  · exact sub_inter (hA e) (sub_trans (hA t) (hk e))

theorem Ext.meet {s : VSet V} {A B : Fs V} (hA : Ext s A) (hB : Ext s B) : Ext s (A.meet B) :=
  fun e => sub_inter (hA e) (hB e)

theorem Ext.optional {s n : VSet V} {A : Fs V} (hn : s ⊆ n) (hA : Ext s A) : Ext s (A.optional n) := by
  intro e
  cases e
  · exact sub_inter (hA .normal) hn
  all_goals exact hA _

theorem Ext.nonExhaustive {s n : VSet V} {A : Fs V} (hn : s ⊆ n) (hA : Ext s A) :
    Ext s (A.nonExhaustive n) := by
  intro e
  cases e
  · exact hn
  all_goals exact hA _

theorem Ext.op {s : VSet V} {A : Fs V} (hA : Ext s A) : Ext s A.op := by
  intro e
  cases e
  case panic => exact sub_inter (hA .panic) (hA .normal)
  all_goals exact hA _

theorem Ext.check {s : VSet V} {A : Fs V} (hA : Ext s A) : Ext s A.check := by
  intro e
  cases e
  case fail => exact sub_inter (hA .fail) (hA .normal)
  all_goals exact hA _

theorem Ext.never {s : VSet V} {A : Fs V} (hA : Ext s A) : Ext s A.never := by
  intro e
  cases e
  case normal => exact sub_univ s
  all_goals exact hA _

theorem Ext.restore {s : VSet V} {A : Fs V} (vs : List V) (hA : Ext (s \ ofList vs) A) :
    Ext s (A.restore vs s) :=
  fun e => sub_restore vs (hA e)

theorem Ext.bound {s : VSet V} {k : VSet V → Fs V} (vs : List V)
    (hk : Ext ((s \ ofList vs) ∪ ofList vs) (k ((s \ ofList vs) ∪ ofList vs))) :
    Ext s (Fs.bound vs s k) :=
  Ext.restore vs (Ext.mono (sub_union_left _ _) hk)

theorem Ext.loop {s : VSet V} {A B : Fs V} (k : Cond)
    (hA : Ext s A) (hB : Ext (k.onTrue (A .normal)) B) : Ext s (Fs.loop k A B) := by
  have hsB : ∀ e, s ⊆ B e :=
    fun e => sub_trans (hA .normal) (sub_trans (k.sub_onTrue _) (hB e))
  intro e
  cases e
  · cases k
    · exact hA .normal
    · exact hsB .brk
    · exact hA .normal
  · exact hA .brk
  · exact hA .cont
  · exact sub_inter (hA .fail) (hsB .fail)
  · exact sub_inter (hA .ret) (hsB .ret)
  · exact sub_inter (hA .errRet) (hsB .errRet)
  · exact sub_inter (hA .panic) (hsB .panic)
  · exact sub_inter (hA .unassignedRead) (hsB .unassignedRead)

theorem Ext.step (n : VSet V) : Ext n (Fs.step n) := by
  intro e
  cases e
  case normal => exact sub_refl n
  case panic => exact sub_refl n
  case fail => exact sub_refl n
  all_goals exact sub_univ n

theorem Ext.each {n : VSet V} {k : VSet V → Fs V} (vs : List V) (hk : ∀ m, Ext m (k m)) :
    Ext n (Fs.each vs n k) :=
  Ext.loop .any (Ext.step n) (Ext.bound vs (hk _))

theorem Ext.returns (s : VSet V) : Ext s (Fs.returns s) := by
  intro e
  cases e
  case ret => exact sub_refl s
  case errRet => exact sub_refl s
  all_goals exact sub_univ s

theorem Ext.read (s : VSet V) : Ext s (Fs.read s) := by
  intro e
  cases e
  case normal => exact sub_refl s
  case unassignedRead => exact sub_refl s
  all_goals exact sub_univ s

theorem Ext.later {s : VSet V} {A : Fs V} (hA : Ext s A) : Ext s (Fs.later s A) := by
  intro e
  cases e
  case normal => exact sub_refl s
  case unassignedRead => exact hA .unassignedRead
  all_goals exact sub_univ s

theorem Sound.leave {s x : VSet V} (t : Exit) (h : s ⊆ x) : Sound (Fs.leave t s) (Gs.leave t x) := by
  rintro e y ⟨rfl, hy⟩
  show (if e = e then s else univ) ⊆ y
  rw [if_pos rfl, hy]
  exact h

theorem Sound.bind {A : Fs V} {R : Gs V} {kF : VSet V → Fs V} {kG : VSet V → Gs V} (t : Exit)
    (hA : Sound A R) (hk : ∀ y, A t ⊆ y → Sound (kF (A t)) (kG y)) :
    Sound (A.bind t kF) (R.bind t kG) := by
  intro e z h
  show (if e = t then kF (A t) t else A e ∩ kF (A t) e) ⊆ z
  cases h with
  | inl h =>
    rw [if_neg h.1]
    exact sub_trans (inter_sub_left _ _) (hA e z h.2)
  | inr h =>
    obtain ⟨y, hy, hz⟩ := h
    have hB := hk y (hA t y hy) e z hz
    split
    · next heq => subst heq; exact hB
    · exact sub_trans (inter_sub_right _ _) hB

theorem Sound.meet {A B : Fs V} {R S : Gs V} (hA : Sound A R) (hB : Sound B S) :
    Sound (A.meet B) (R.join S) := by
  intro e y h
  cases h with
  | inl h => exact sub_trans (inter_sub_left _ _) (hA e y h)
  | inr h => exact sub_trans (inter_sub_right _ _) (hB e y h)

theorem Sound.guard {A : Fs V} {R : Gs V} (p : Prop) (h : p → Sound A R) : Sound A (R.guard p) :=
  fun e y hout => h hout.1 e y hout.2

theorem Sound.optional {n x : VSet V} {A : Fs V} {R : Gs V} (hn : n ⊆ x) (hA : Sound A R) :
    Sound (A.optional n) (R.optional x) := by
  intro e y h
  cases h with
  | inl h =>
    have := hA e y h
    cases e
    · exact sub_trans (inter_sub_left _ _) this
    all_goals exact this
  | inr h =>
    obtain ⟨rfl, rfl⟩ := h
    exact sub_trans (inter_sub_right _ _) hn

/-- Ignoring the clause bodies is sound: a clause that runs ends with at least `n`, by `hE`, and where none runs the
set is `x`. -/
theorem Sound.nonExhaustive {n x : VSet V} {A : Fs V} {R : Gs V} (hn : n ⊆ x) (hE : Ext n A)
    (hA : Sound A R) : Sound (A.nonExhaustive n) (R.optional x) := by
  intro e y h
  cases h with
  | inl h =>
    have := hA e y h
    cases e
    · exact sub_trans (hE .normal) this
    all_goals exact this
  | inr h =>
    obtain ⟨rfl, rfl⟩ := h
    exact hn

theorem Sound.op {A : Fs V} {R : Gs V} (hA : Sound A R) : Sound A.op R.op := by
  intro e y h
  cases h with
  | inl h =>
    have := hA e y h
    cases e
    case panic => exact sub_trans (inter_sub_left _ _) this
    all_goals exact this
  | inr h =>
    obtain ⟨rfl, h⟩ := h
    exact sub_trans (inter_sub_right _ _) (hA .normal y h)

theorem Sound.check {A : Fs V} {R : Gs V} (hA : Sound A R) : Sound A.check R.check := by
  intro e y h
  cases h with
  | inl h =>
    have := hA e y h
    cases e
    case fail => exact sub_trans (inter_sub_left _ _) this
    all_goals exact this
  | inr h =>
    obtain ⟨rfl, h⟩ := h
    exact sub_trans (inter_sub_right _ _) (hA .normal y h)

theorem Sound.never {A : Fs V} {R : Gs V} (hA : Sound A R) : Sound A.never R.never := by
  rintro e y ⟨hne, h⟩
  have := hA e y h
  cases e
  case normal => exact absurd rfl hne
  all_goals exact this

theorem Sound.restore {s x : VSet V} {A : Fs V} {R : Gs V} (vs : List V) (hsx : s ⊆ x) (h : Sound A R) :
    Sound (A.restore vs s) (R.restore vs x) := by
  rintro e z ⟨y, hy, rfl⟩
  exact restore_sub vs hsx (h e y hy)

theorem Sound.bound {s x : VSet V} {kF : VSet V → Fs V} {kG : VSet V → Gs V} (vs : List V) (hsx : s ⊆ x)
    (hk : ∀ s' x', s' ⊆ x' → Sound (kF s') (kG x')) :
    Sound (Fs.bound vs s kF) (Gs.bound vs x kG) :=
  Sound.restore vs hsx (hk _ _ (union_sub_union _ (diff_sub_diff _ hsx)))

theorem Sound.loop {k : Cond} {s : VSet V} {A B : Fs V} {Ge Gc : VSet V → Gs V}
    (hsA : s ⊆ A .normal)
    (hB : Ext (k.onTrue (A .normal)) B)
    (hE : ∀ x, s ⊆ x → Sound A (Ge x))
    (hC : ∀ x, k.onTrue (A .normal) ⊆ x → Sound B (Gc x))
    (x : VSet V) (hx : s ⊆ x) :
    Sound (Fs.loop k A B) (Gs.loop k Ge Gc x) := by
  have hbody : ∀ {x x₁ : VSet V}, s ⊆ x → k ≠ .ff → Ge x .normal x₁ → Sound B (Gc x₁) := by
    intro x x₁ hx hk he
    apply hC
    rw [Cond.onTrue_of_ne hk]
    exact hE x hx .normal x₁ he
  -- A state that the body hands to the next iteration still has every variable of `s`.
  have hnext : ∀ {x x₁ x₂ : VSet V}, s ⊆ x → k ≠ .ff → Ge x .normal x₁ →
      (Gc x₁ .normal x₂ ∨ Gc x₁ .cont x₂) → s ⊆ x₂ := by
    intro x x₁ x₂ hx hk he hc
    have hs : s ⊆ k.onTrue (A .normal) := sub_trans hsA (k.sub_onTrue _)
    cases hc with
    | inl hc => exact sub_trans hs (sub_trans (hB .normal) (hbody hx hk he .normal x₂ hc))
    | inr hc => exact sub_trans hs (sub_trans (hB .cont) (hbody hx hk he .cont x₂ hc))
  intro e y h
  have key : ∀ x e y, Gs.loop k Ge Gc x e y → s ⊆ x → Fs.loop k A B e ⊆ y := by
    intro x e y h
    induction h with
    | condJump hne ho =>
      intro hx
      have hA := hE _ hx _ _ ho
      rename_i e y
      cases e
      · exact absurd rfl hne
      · exact hA
      · exact hA
      · exact sub_trans (inter_sub_left _ _) hA
      · exact sub_trans (inter_sub_left _ _) hA
      · exact sub_trans (inter_sub_left _ _) hA
      · exact sub_trans (inter_sub_left _ _) hA
      · exact sub_trans (inter_sub_left _ _) hA
    | done hk ho =>
      intro hx
      have hA := hE _ hx _ _ ho
      show Fs.loop k A B .normal ⊆ _
      cases k
      · exact hA
      · exact absurd rfl hk
      · exact hA
    | brk hk he hb =>
      intro hx
      rename_i x x₁ y
      have hy := hbody hx hk he _ _ hb
      have h1 : A .normal ⊆ y := sub_trans (k.sub_onTrue _) (sub_trans (hB .brk) hy)
      show Fs.loop k A B .normal ⊆ _
      cases k
      · exact h1
      · exact hy
      · exact absurd rfl hk
    | bodyJump hk he hn hb hc ho =>
      intro hx
      have hBe := hbody hx hk he _ _ ho
      rename_i e y
      cases e
      · exact absurd rfl hn
      · exact absurd rfl hb
      · exact absurd rfl hc
      · exact sub_trans (inter_sub_right _ _) hBe
      · exact sub_trans (inter_sub_right _ _) hBe
      · exact sub_trans (inter_sub_right _ _) hBe
      · exact sub_trans (inter_sub_right _ _) hBe
      · exact sub_trans (inter_sub_right _ _) hBe
    | next hk he hc _ ih =>
      intro hx
      exact ih (hnext hx hk he hc)
  exact key x e y h hx

theorem Sound.retry {s : VSet V} {A : Fs V} {Gc : VSet V → Gs V}
    (hsA : s ⊆ A .fail)
    (hC : ∀ x, s ⊆ x → Sound A (Gc x))
    (x : VSet V) (hx : s ⊆ x) :
    Sound A (Gs.retry Gc x) := by
  intro e y h
  have key : ∀ x e y, Gs.retry Gc x e y → s ⊆ x → A e ⊆ y := by
    intro x e y h
    induction h with
    | last ho => intro hx; exact hC _ hx _ _ ho
    | again hf _ ih => intro hx; exact ih (sub_trans hsA (hC _ hx _ _ hf))
  exact key x e y h hx

theorem Sound.step {n x : VSet V} (h : n ⊆ x) : Sound (Fs.step n) (Gs.step x) := by
  rintro e y ⟨he, rfl⟩
  rcases he with rfl | rfl | rfl <;> exact h

theorem Sound.each {n x : VSet V} {kF : VSet V → Fs V} {kG : VSet V → Gs V} (vs : List V)
    (hke : ∀ m, Ext m (kF m))
    (hk : ∀ s' x', s' ⊆ x' → Sound (kF s') (kG x'))
    (hnx : n ⊆ x) :
    Sound (Fs.each vs n kF) (Gs.each vs x kG) :=
  Sound.loop (sub_refl n) (Ext.bound vs (hke _)) (fun _ h => Sound.step h)
    (fun _ h => Sound.bound vs h hk) x hnx

theorem Sound.returns {s x : VSet V} (h : s ⊆ x) : Sound (Fs.returns s) (Gs.returns x) := by
  rintro e y ⟨he, rfl⟩
  rcases he with rfl | rfl <;> exact h

theorem Sound.read {s x : VSet V} (v : V) (h : s ⊆ x) : Sound (Fs.read s) (Gs.read v x) := by
  rintro e y ⟨he, rfl⟩
  rcases he with rfl | ⟨rfl, _⟩ <;> exact h

theorem Sound.readsAny {s x : VSet V} (r : VSet V) (h : s ⊆ x) : Sound (Fs.read s) (Gs.readsAny r x) := by
  rintro e y ⟨he, rfl⟩
  rcases he with rfl | ⟨rfl, _⟩ <;> exact h

/-- A reference to a function, whose code may run later: where it appears nothing is assigned. -/
theorem Sound.laterReads {s x : VSet V} (r : VSet V) (h : s ⊆ x) :
    Sound (Fs.read s) (Gs.later x (Gs.readsAny r)) := by
  intro e y hout
  rcases hout with ⟨rfl, rfl⟩ | ⟨rfl, x', hx', _, rfl⟩
  · exact h
  · exact sub_trans h hx'

theorem Ext.overObject {s : VSet V} {E : Fs V} {k : VSet V → Fs V} (vs : List V) (hE : Ext s E)
    (hk : ∀ m, Ext m (k m)) : Ext s (Fs.overObject E vs k) :=
  Ext.bind .normal (Ext.op (Ext.bind .normal hE (Ext.read _)))
    (Ext.each vs fun m => Ext.bind .normal (Ext.op (Ext.read m)) (hk _))

theorem Sound.overObject {E : Fs V} {R : Gs V} {kF : VSet V → Fs V} {kG : VSet V → Gs V} (r : VSet V)
    (vs : List V) (hE : Sound E R) (hke : ∀ m, Ext m (kF m)) (hk : ∀ s' x', s' ⊆ x' → Sound (kF s') (kG x')) :
    Sound (Fs.overObject E vs kF) (Gs.overObject r R vs kG) :=
  Sound.bind .normal (Sound.op (Sound.bind .normal hE fun _ hy => Sound.readsAny r hy)) fun _ hy =>
    Sound.each vs (fun m => Ext.bind .normal (Ext.op (Ext.read m)) (hke _))
      (fun _ _ h' => Sound.bind .normal (Sound.op (Sound.readsAny r h')) fun _ hz => hk _ _ hz) hy

theorem Sound.later {s x : VSet V} {A : Fs V} {k : VSet V → Gs V} (h : s ⊆ x)
    (hk : ∀ x', s ⊆ x' → Sound A (k x')) : Sound (Fs.later s A) (Gs.later x k) := by
  intro e y hout
  cases hout with
  | inl hout =>
    obtain ⟨rfl, rfl⟩ := hout
    exact h
  | inr hout =>
    obtain ⟨rfl, x', hx', hy⟩ := hout
    exact hk x' (sub_trans h hx') .unassignedRead y hy

theorem Ext.trapped {s : VSet V} {A : Fs V} (hA : Ext s A) : Ext s (Fs.trapped s A) := by
  intro e
  cases e
  case normal => exact sub_refl s
  case panic => exact sub_univ s
  all_goals exact hA _

theorem Sound.trapped {s : VSet V} {A : Fs V} {R : Gs V} (hE : Ext s A) (hA : Sound A R) :
    Sound (Fs.trapped s A) (R.bind .panic (Gs.leave .normal)) := by
  intro e z h
  rcases h with ⟨hne, h⟩ | ⟨y, hy, rfl, rfl⟩
  · have := hA e z h
    cases e
    case normal => exact sub_trans (hE .normal) this
    case panic => exact absurd rfl hne
    all_goals exact this
  · exact sub_trans (hE .panic) (hA .panic _ hy)

theorem Ext.recover {s f : VSet V} {A : Fs V} {k : VSet V → Fs V} (hA : Ext s A) (hf : s ⊆ f)
    (hk : Ext f (k f)) : Ext s (Fs.recover f A k) := by
  intro e
  show s ⊆ (if e = .fail then k f .fail else A e ∩ k f e)
  split
  · exact sub_trans hf (hk .fail)
  · exact sub_inter (hA e) (sub_trans hf (hk e))

/-- Going on from the failure set is sound, since the set holds only variables assigned at every failure. -/
theorem Sound.recover {f : VSet V} {A : Fs V} {R : Gs V} {kF : VSet V → Fs V} {kG : VSet V → Gs V}
    (hf : f ⊆ A .fail) (hA : Sound A R) (hk : ∀ y, f ⊆ y → Sound (kF f) (kG y)) :
    Sound (Fs.recover f A kF) (R.bind .fail kG) := by
  intro e z h
  show (if e = .fail then kF f .fail else A e ∩ kF f e) ⊆ z
  rcases h with ⟨hne, h⟩ | ⟨y, hy, hz⟩
  · rw [if_neg hne]
    exact sub_trans (inter_sub_left _ _) (hA e z h)
  · have hB := hk y (sub_trans hf (hA .fail y hy)) e z hz
    split
    · next heq => subst heq; exact hB
    · exact sub_trans (inter_sub_right _ _) hB

/-! ## Failure sets -/

theorem sub_pick {s a b : VSet V} {h : Bool} (ha : s ⊆ a) (hb : s ⊆ b) : s ⊆ pick h a b := by
  cases h
  · exact hb
  · exact ha

theorem pick_sub {s a b : VSet V} {h : Bool} (ha : a ⊆ s) (hb : b ⊆ s) : pick h a b ⊆ s := by
  cases h
  · exact hb
  · exact ha

theorem sub_firstOf {s fa fb : VSet V} {h : Bool} {A : Fs V} (hA : Ext s A) (ha : s ⊆ fa) (hb : s ⊆ fb) :
    s ⊆ firstOf h fa A fb :=
  sub_pick ha (sub_inter (hA .fail) hb)

/-- `a` is within what `A` gives at every failure and at the normal end. -/
def Under (a : VSet V) (A : Fs V) : Prop := a ⊆ A .fail ∧ a ⊆ A .normal

theorem Under.mono {a b : VSet V} {A : Fs V} (h : b ⊆ a) (hA : Under a A) : Under b A :=
  ⟨sub_trans h hA.1, sub_trans h hA.2⟩

theorem Under.of_ext {a : VSet V} {A : Fs V} (h : Ext a A) : Under a A := ⟨h .fail, h .normal⟩

theorem Under.keep {a : VSet V} {A : Fs V} {k : VSet V → Fs V} (hA : Under a A)
    (hk : Ext (A .normal) (k (A .normal))) : Under a (A.bind .normal k) :=
  ⟨sub_inter hA.1 (sub_trans hA.2 (hk .fail)), sub_trans hA.2 (hk .normal)⟩

theorem Under.first {h : Bool} {fa fb : VSet V} {A : Fs V} {k : VSet V → Fs V} (hA : Under fa A)
    (hk : Ext (A .normal) (k (A .normal))) (hB : Under fb (k (A .normal))) :
    Under (firstOf h fa A fb) (A.bind .normal k) := by
  cases h
  · exact ⟨fun v hv => ⟨hv.1, hB.1 v hv.2⟩, fun v hv => hB.2 v hv.2⟩
  · exact Under.keep hA hk

theorem Under.op {a : VSet V} {A : Fs V} (h : Under a A) : Under a A.op := h

theorem Under.check {a : VSet V} {A : Fs V} (h : Under a A) : Under a A.check := ⟨sub_inter h.1 h.2, h.2⟩

theorem Under.optional {a n : VSet V} {A : Fs V} (h : Under a A) : Under (a ∩ n) (A.optional n) :=
  ⟨fun v hv => h.1 v hv.1, fun v hv => ⟨h.2 v hv.1, hv.2⟩⟩

theorem Under.nonExhaustive {a n : VSet V} {A : Fs V} (h : Under a A) : Under (a ∩ n) (A.nonExhaustive n) :=
  ⟨fun v hv => h.1 v hv.1, fun _ hv => hv.2⟩

theorem Under.meet {a b : VSet V} {A B : Fs V} (hA : Under a A) (hB : Under b B) : Under (a ∩ b) (A.meet B) :=
  ⟨fun v hv => ⟨hA.1 v hv.1, hB.1 v hv.2⟩, fun v hv => ⟨hA.2 v hv.1, hB.2 v hv.2⟩⟩

theorem Under.restore {a s : VSet V} {A : Fs V} (vs : List V) (h : Under a A) :
    Under (leaveScope vs s a) (A.restore vs s) :=
  ⟨restore_sub vs (sub_refl s) h.1, restore_sub vs (sub_refl s) h.2⟩

theorem Under.overObject {a : VSet V} {E : Fs V} {k : VSet V → Fs V} (vs : List V) (h : Under a E)
    (hk : ∀ m, Ext m (k m)) : Under a (Fs.overObject E vs k) :=
  Under.keep (Under.op (Under.keep h (Ext.read _)))
    (Ext.each vs fun m => Ext.bind .normal (Ext.op (Ext.read m)) (hk _))

end DA
