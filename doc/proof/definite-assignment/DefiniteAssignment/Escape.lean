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
import DefiniteAssignment.Class

/-!
# Who can read a field while the object is built

The model has one variable for each field, not one for each object, so it cannot say by itself that a function
which has no reference to the object cannot read its fields. This file has the argument for the way `G` says it:
a call reads no field, and the construct `selfRef`, a bare `self`, reads every one.

A field is read by code other than `init` only after `init` gave that code a way to it, and there are two ways:
a bare `self`, which gives away the object, and an anonymous function that reads `self.x`, which gives away `x`.
Either can be used long after it was given away, but a field that has a value keeps one. So if other code reads
a field that has no value, that field had none already when it was given away, where `G` has the read.
-/

namespace DA

open VSet

variable {V : Type}

/-! ## A field that is given away early is read late -/

/-- What happens to the fields of one object while it is built, in the order it happens. -/
inductive Event (V : Type) where
  /-- `init` assigns the field `v`. -/
  | assign (v : V)
  /-- `init` uses a bare `self`: from here on other code may hold a reference to the object. -/
  | escape
  /-- `init` makes an anonymous function whose body reads the field `v`: from here on other code may call it. -/
  | capture (v : V)
  /-- Code other than `init` reads the field `v`: a method, a function, or an anonymous function being called. -/
  | otherRead (v : V)

/-- **How a program can behave.** Other code reads a field only if it was given a way to it: `r` is the fields it
was given a way to so far. -/
def Reachable : VSet V → List (Event V) → Prop
  | _, [] => True
  | r, .assign _ :: es => Reachable r es
  | _, .escape :: es => Reachable univ es
  | r, .capture v :: es => Reachable (r ∪ ofList [v]) es
  | r, .otherRead v :: es => v ∈ r ∧ Reachable r es

/-- Other code reads a field while it has no value. `x` is the fields that have one at the start. -/
def OtherReadsUnassigned : VSet V → List (Event V) → Prop
  | _, [] => False
  | x, .assign v :: es => OtherReadsUnassigned (x ∪ ofList [v]) es
  | x, .escape :: es => OtherReadsUnassigned x es
  | x, .capture _ :: es => OtherReadsUnassigned x es
  | x, .otherRead v :: es => ¬ v ∈ x ∨ OtherReadsUnassigned x es

/-- A field is given away while it has no value. This is the read that `G` has: `selfRef` reads every field where
`self` is used, and `deferred` the fields of its body from where the function is made. -/
def GivenAwayUnassigned : VSet V → List (Event V) → Prop
  | _, [] => False
  | x, .assign v :: es => GivenAwayUnassigned (x ∪ ofList [v]) es
  | x, .escape :: es => (∃ v, ¬ v ∈ x) ∨ GivenAwayUnassigned x es
  | x, .capture v :: es => ¬ v ∈ x ∨ GivenAwayUnassigned x es
  | x, .otherRead _ :: es => GivenAwayUnassigned x es

theorem givenAway_of_otherRead (es : List (Event V)) :
    ∀ r x : VSet V, r ⊆ x → Reachable r es → OtherReadsUnassigned x es → GivenAwayUnassigned x es := by
  induction es with
  | nil => intro _ _ _ _ h; exact h
  | cons e es ih =>
    intro r x hrx hr h
    cases e with
    | assign v => exact ih r _ (sub_trans hrx (sub_union_left _ _)) hr h
    | escape =>
      by_cases hall : ∀ v, v ∈ x
      · exact Or.inr (ih univ x (fun v _ => hall v) hr h)
      · exact Or.inl (Classical.not_forall.mp hall)
    | capture v =>
      by_cases hv : v ∈ x
      · refine Or.inr (ih _ x ?_ hr h)
        exact fun w hw => hw.elim (hrx w) fun hw => by rw [List.mem_singleton.mp hw]; exact hv
      · exact Or.inl hv
    | otherRead v =>
      rcases h with h | h
      · exact absurd (hrx v hr.1) h
      · exact ih r x hrx hr.2 h

/-- **Reading at the point of escape is enough.** At the start no code other than `init` has a way to the object.
If some other code reads a field that has no value, then a bare `self` or an anonymous function gave that field
away while it had none. So `G` misses no such read by having it there, and a call that is given nothing needs no
field. -/
theorem no_field_read_without_escape (x : VSet V) (es : List (Event V)) (hr : Reachable (fun _ => False) es)
    (h : OtherReadsUnassigned x es) : GivenAwayUnassigned x es :=
  givenAway_of_otherRead es _ x (fun _ h => h.elim) hr h

/-- **A class starts with everything a call may read.** So a call of a function of this module, a `new` of a class
of this module, a record default or a call of a function value needs nothing from `init` or from a field
initializer. For module initialization `rdOf κ .here` still has the module's variables, which `initStart` does
not, so the same call is restricted there. -/
theorem call_reads_only_fieldStart (κ : V → VarKind) :
    rdOf κ .here = fieldStart κ ∧ rdOf κ .unknown = fieldStart κ := ⟨rfl, rfl⟩

/-- **An operation on `self` needs every field.** `self.m()`, `self->m()`, `start self.m()`, `self.m`, `f(self)`,
`[self]` and `self is T` all have the bare `self` among their parts. -/
theorem self_operation_needs_fields (κ : V → VarKind) (p : Operation) (s : VSet V)
    (h : Checked (rdOf κ) (.operation p .selfRef) s) : fieldVars κ ⊆ s := h.1

/-! ## Examples -/

namespace EscapeExample

/-- The fields `x`, `y` and `g`, and a variable `b` of the module. -/
inductive HV where
  | x
  | y
  | g
  | b
  deriving DecidableEq

/-- The declaration table. -/
def κH : HV → VarKind
  | .b => .module
  | _ => .field

/-- `1`. -/
def one : C HV := .unchanged .literal

/-- `helper()`, a function of this module. -/
def helper : C HV := .operation .functionCallHere .none

/-- `function () returns int { return self.x; }` -/
def readsX : C HV := .deferred .explicitAnonymousFunctionExpr [] (.returnStmt (.fieldRef .x))

/-- `self.g()`, where `g` is a field of a function type: it reads `self.g` and calls the function it holds. -/
def callG : C HV := .operation .functionValueCallExpr (.fieldRef .g)

theorem mem_union (v : HV) (a b : VSet HV) : (v ∈ a ∪ b) = (v ∈ a ∨ v ∈ b) := rfl
theorem mem_inter (v : HV) (a b : VSet HV) : (v ∈ a ∩ b) = (v ∈ a ∧ v ∈ b) := rfl
theorem mem_diff (v : HV) (a b : VSet HV) : (v ∈ a \ b) = (v ∈ a ∧ ¬ v ∈ b) := rfl
theorem mem_univ (v : HV) : (v ∈ (univ : VSet HV)) = True := rfl
theorem mem_ofList (v : HV) (l : List HV) : (v ∈ ofList l) = (v ∈ l) := rfl
theorem mem_start (v : HV) : (v ∈ fieldStart κH) = (v = .b) := by
  cases v <;> simp [Membership.mem, fieldStart, κH]
theorem mem_fields (v : HV) : (v ∈ fieldVars κH) = (v ≠ .b) := by
  cases v <;> simp [Membership.mem, fieldVars, κH]
theorem sub_def (a b : VSet HV) : (a ⊆ b) = ∀ v, v ∈ a → v ∈ b := rfl

/-- Works out the check, or `F`, of a program of this section. -/
macro "work_out" "[" ds:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| simp [Checked, F, Fx, Fs.bind, Fs.leave, Fs.op, Fs.read, Fs.later, Fs.bound, Fs.restore, Unchanged.target,
      Operation.target, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, one, helper, readsX, callG,
      sub_def, mem_union, mem_inter, mem_diff, mem_univ, mem_ofList, mem_start, mem_fields, $ds,*])

/-- `class A { int x; int y; int g; function init() { self.x = helper(); self.y = 2; self.g = 3; } }` -/
def callsHelper : ClassUnit HV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩, ⟨.g, none⟩], [],
    .sequence (.fieldAssign .x helper) (.sequence (.fieldAssign .y one) (.fieldAssign .g one))⟩

/-- **No run of it reads a field that has no value**, shown on `G` alone, without the check: `helper` can read
`b`, which has its value, and has no reference to the object. -/
theorem callsHelper_safe : ¬ ReadsUnassigned κH callsHelper.toC (fieldStart κH) := by
  have hone : ∀ x, Safe (Gx κH one x) := fun x => Safe.leave x (by decide)
  rintro ⟨y, h⟩
  refine Safe.bind (Safe.leave _ (by decide)) (fun _ hy => ?_) y h
  refine Safe.bind (Safe.leave _ (by decide)) (fun _ hy₁ => ?_)
  refine Safe.bind (Safe.leave _ (by decide)) (fun _ hy₂ => ?_)
  obtain ⟨_, rfl⟩ := hy; obtain ⟨_, rfl⟩ := hy₁; obtain ⟨_, rfl⟩ := hy₂
  refine Safe.restore _ _ (Safe.bind (Safe.leave _ (by decide)) fun _ hy => ?_)
  obtain ⟨_, rfl⟩ := hy
  refine Safe.bind (Safe.bind (Safe.op (Safe.bind (Safe.leave _ (by decide)) fun _ hy => Safe.readsAny ?_))
    fun _ _ => Safe.leave _ (by decide)) fun _ _ => Safe.bind (Safe.bind (hone _) fun _ _ => Safe.leave _ (by decide))
    fun _ _ => Safe.bind (hone _) fun _ _ => Safe.leave _ (by decide)
  obtain ⟨_, rfl⟩ := hy
  exact fun v hv => Or.inl ⟨hv, fun h => by cases h⟩

/-- The read sets before this rule: code of this module, and a function value, was taken to read fields too. -/
def withFields (κ : V → VarKind) : Defined → VSet V
  | .here => fun v => κ v ≠ .local
  | .unknown => fun v => κ v ≠ .local
  | t => rdOf κ t

/-- **Taking other code to read fields is too strict.** The check with those read sets rejects `callsHelper`,
which `callsHelper_safe` shows to be safe. -/
theorem callsHelper_rejected_with_fields : ¬ CheckedClassWith (withFields κH) κH callsHelper := by
  intro h
  exact absurd (h.1.2.2.2.2.1.2 .here rfl .x (fun h => by cases h)) (by work_out [callsHelper])

/-- **The check accepts it.** -/
theorem callsHelper_checked : CheckedClass κH callsHelper := by
  refine ⟨?_, ?_, ?_⟩
  · work_out [callsHelper]
    intro v hv; cases v <;> simp_all [Membership.mem, rdOf, κH]
  · work_out [callsHelper]
    intro v; cases v <;> simp
  · work_out [callsHelper]

/-- `class B { int x = helper(); C y = new C(); int g = 1; function init() { } }`, `C` a class of this module. -/
def fieldCalls : ClassUnit HV :=
  ⟨[⟨.x, some helper⟩, ⟨.y, some (.operation .newHere .none)⟩, ⟨.g, some one⟩], [], .none⟩

/-- **The rule accepts field initializers that run code of this module.** -/
theorem fieldCalls_twoStage : TwoStageClass κH fieldCalls := by
  have hh : rdOf κH .here ⊆ fieldStart κH := fun _ h => h
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hret : ∀ p : Operation, p.target = some .here → ∀ s, Fx (.operation p .none : C HV) s .ret = univ := by
      intro p hp s
      funext v
      simp [Fx, hp, Fs.op, Fs.bind, Fs.leave, Fs.read]
      exact ⟨fun _ => trivial, fun _ => ⟨trivial, trivial⟩⟩
    intro d hd e he
    simp only [fieldCalls, List.mem_cons, List.not_mem_nil, or_false] at hd
    rcases hd with rfl | rfl | rfl <;> cases he
    · exact ⟨⟨trivial, fun t ht => by cases ht; exact fun v hv => hh v hv⟩, hret _ rfl⟩
    · exact ⟨⟨trivial, fun t ht => by cases ht; exact fun v hv => hh v hv⟩, hret _ rfl⟩
    · exact ⟨fun t ht => by simp [Unchanged.target] at ht, fun s => by simp [one, Fx, Fs.leave, Unchanged.target]⟩
  · work_out [fieldCalls]
  · work_out [fieldCalls, fieldStage2, ClassUnit.initialized, initsOf]
    intro v; cases v <;> simp
  · work_out [fieldCalls]

/-- `class D { int x; int y; function () returns int g; function init() { self.x = 1; self.g = function () returns
int { return self.x; }; self.y = self.g(); } }`, the program of issue #2087 with a closure over an assigned
field. -/
def callsFieldValue : ClassUnit HV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩, ⟨.g, none⟩], [],
    .sequence (.fieldAssign .x one) (.sequence (.fieldAssign .g readsX) (.fieldAssign .y callG))⟩

/-- **The check accepts a call of a function-typed field** while `y` is unassigned: the function it holds was
checked where it was made, and `self.g()` does not pass `self`. -/
theorem callsFieldValue_checked : CheckedClass κH callsFieldValue := by
  refine ⟨?_, ?_, ?_⟩
  · work_out [callsFieldValue]
    intro v hv; cases v <;> simp_all [Membership.mem, rdOf, κH]
  · work_out [callsFieldValue]
    intro v; cases v <;> simp
  · work_out [callsFieldValue]

/-- `init` as `self.x = 1; self.y = run(function () returns int { return self.x; }); self.g = m:keep(function ()
returns int { return self.x; });`, where `run` is a function of this module and `m:keep` an imported one. -/
def handsClosureOn : ClassUnit HV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩, ⟨.g, none⟩], [],
    .sequence (.fieldAssign .x one) (.sequence (.fieldAssign .y (.operation .functionCallHere readsX))
      (.fieldAssign .g (.operation .functionCallImported readsX)))⟩

/-- **Other code may hold a closure over `self` while a field has no value.** The function holds the object, but the
code it is given to can only call it, and it reads `x` alone, which had its value where the function was made. So
the check accepts `init`, though `y` and `g` have no value when `run` calls the function. -/
theorem handsClosureOn_checked : CheckedClass κH handsClosureOn := by
  refine ⟨?_, ?_, ?_⟩
  · work_out [handsClosureOn]
    refine ⟨?_, ?_⟩ <;> intro v hv <;> cases v <;> simp_all [Membership.mem, rdOf, κH]
  · work_out [handsClosureOn]
    intro v; cases v <;> simp
  · work_out [handsClosureOn]

/-- The same with the function made before `x` has a value: `self.g = function () returns int { return self.x; };
self.x = self.g(); self.y = 1;`. -/
def callsFieldValueEarly : ClassUnit HV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩, ⟨.g, none⟩], [],
    .sequence (.fieldAssign .g readsX) (.sequence (.fieldAssign .x callG) (.fieldAssign .y one))⟩

/-- Calling the function there reads `x` with no value. -/
theorem callsFieldValueEarly_reads_unassigned :
    ReadsUnassigned κH callsFieldValueEarly.toC (fieldStart κH) := by
  refine ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, Or.inr ⟨_, ⟨rfl, rfl⟩, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inl ⟨by decide, Or.inl ⟨by decide, Or.inr ⟨rfl, _, sub_refl _, ⟨_, Or.inl ⟨by decide,
      ⟨Or.inr ⟨rfl, ?_⟩, rfl⟩⟩, rfl⟩⟩⟩⟩⟩, rfl⟩⟩⟩⟩⟩
  work_out [callsFieldValueEarly]

/-- **The check rejects it where the function is made**, not where it is called. -/
theorem callsFieldValueEarly_not_checked : ¬ CheckedClass κH callsFieldValueEarly := by
  intro h
  have := h.1
  revert this
  work_out [callsFieldValueEarly]

/-- `class E { int x; int y; int g; function init() { self.x = 1; self.y = 1; self.g = 1; self.m(); } }` -/
def callsMethodLast : ClassUnit HV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩, ⟨.g, none⟩], [],
    .sequence (.fieldAssign .x one) (.sequence (.fieldAssign .y one) (.sequence (.fieldAssign .g one)
      (.operation .methodCallExpr .selfRef)))⟩

/-- **Once every field is assigned, `init` may use `self` freely.** -/
theorem callsMethodLast_checked : CheckedClass κH callsMethodLast := by
  refine ⟨?_, ?_, ?_⟩
  · work_out [callsMethodLast]
    refine ⟨fun v hv => ?_, fun v hv => ?_⟩ <;> cases v <;> simp_all [Membership.mem, rdOf, κH]
  · work_out [callsMethodLast]
    intro v; cases v <;> simp
  · work_out [callsMethodLast]

end EscapeExample

end DA
