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
import DefiniteAssignment.Init

/-!
# Class initialization: the fields of an object

A class's field initializers run in order when an object is built, and then its `init` method. A method body
starts with the fields of `self` in its starting set; this file proves that for the code that gives them their
values, the same way `Init.lean` does for module variables.

The unit runs as a construct: each field initializer as an assignment of its field, `self.x = e`, then the call
of `init`, which binds its parameters for its body. The field initializers run before `init` is called, so they
start from `fieldStart`: every variable that is neither local nor a field, without the parameters of `init` and
without any field. A field without an initializer must be assigned by `init` on every path, and a reference
`self.x` is checked like a reference to a local variable. The compiler runs the initializers in the order of the
declarations and does not sort them, but `self` is not in scope in a field initializer, so an initializer names no
field, in a body that runs later neither. The two-stage rule, `TwoStageClass`, checks each one with no field
assigned, and is proved for every order.

Code of this module reads fields only through a reference to the object, so a bare `self`, the construct
`selfRef`, must find every field assigned, and `self.m()` with it, since `self` is its receiver. A call that is
not on `self`, such as `helper()` or `new C()`, needs no field: what it may read, `rdOf κ .here`, is `fieldStart`,
which every field initializer and `init` start from. `Escape.lean` has the argument and the examples. So the check
needs no imports-only rule for class init. The one below is still sound, and rejects more: calls, method calls,
method references, `new`, `start`, client actions and records built with defaults may target only imported
modules, and no call goes through a function value.

The fields in `κ` are those of the one object being built. A class whose object is built inside `init`, by `new`
or by an object constructor, is a unit of its own with its own table, and a `self` in its methods is not the
`selfRef` of this one. A `self` in the field initializers of an object constructor is.
-/

namespace DA

open VSet

variable {V : Type}

/-- A class: its field declarations in the order their initializers run, then the parameters and body of `init`.
-/
structure ClassUnit (V : Type) where
  /-- The field declarations. -/
  fields : List (Decl V)
  /-- The parameters of `init`. -/
  params : List V
  /-- The body of `init`. -/
  body : C V

/-- What a field declaration does when its initializer runs: `self.x = e`, or nothing. -/
def Decl.runField : Decl V → C V
  | ⟨_, none⟩ => .none
  | ⟨v, some e⟩ => .fieldAssign v e

/-- The field initializers of `ds` in order, then `body`. -/
def runFields : List (Decl V) → C V → C V
  | [], body => body
  | d :: ds, body => .sequence d.runField (runFields ds body)

/-- The call of `init`, after the field initializers: its parameters are bound, as locals with a value, for its
body. -/
def ClassUnit.initCall (u : ClassUnit V) : C V := .localInitVarDeclStmt u.params .none u.body

/-- The class's initialization as one construct: the field initializers, then the call of `init`. -/
def ClassUnit.toC (u : ClassUnit V) : C V := runFields u.fields u.initCall

/-- The fields that have an initializer. -/
def ClassUnit.initialized (u : ClassUnit V) : List V := initsOf u.fields

/-- The set class initialization starts from: every variable that is neither local nor a field. No field has a
value yet, and neither do the parameters of `init`, which is called only after the field initializers. -/
def fieldStart (κ : V → VarKind) : VSet V := fun v => κ v ≠ .local ∧ κ v ≠ .field

/-- The fields, by the declaration table: every one must have a value when `init` ends. -/
def fieldVars (κ : V → VarKind) : VSet V := fun v => κ v = .field

/-- **The check for class initialization in written order, with `rd` for what code may read.** -/
def CheckedClassWith (rd : Defined → VSet V) (κ : V → VarKind) (u : ClassUnit V) : Prop :=
  Checked rd u.toC (fieldStart κ) ∧ fieldVars κ ⊆ F u.toC (fieldStart κ) ∧
    fieldVars κ ⊆ Fx u.toC (fieldStart κ) .ret

/-- **The check for class initialization in written order.** What code may read is given by the kinds. -/
def CheckedClass (κ : V → VarKind) (u : ClassUnit V) : Prop := CheckedClassWith (rdOf κ) κ u

/-- **No unassigned read while an object is built**, with the initializers in written order. -/
theorem class_no_unassigned_read (κ : V → VarKind) (u : ClassUnit V) (x : VSet V)
    (h : fieldStart κ ⊆ x) (hc : CheckedClass κ u) : ¬ ReadsUnassigned κ u.toC x :=
  no_unassigned_read u.toC _ x h hc.1

/-- **Building an object assigns every field**, when `init` completes or returns. -/
theorem class_assigns_all (κ : V → VarKind) (u : ClassUnit V) (x : VSet V)
    (h : fieldStart κ ⊆ x) (y : VSet V)
    (hF : fieldVars κ ⊆ F u.toC (fieldStart κ) ∧ fieldVars κ ⊆ Fx u.toC (fieldStart κ) .ret)
    (hy : G κ u.toC x y ∨ Gx κ u.toC x .ret y) : fieldVars κ ⊆ y :=
  hy.elim (fun hy => sub_trans hF.1 (Fx_sound u.toC _ x h .normal y hy))
    (fun hy => sub_trans hF.2 (Fx_sound u.toC _ x h .ret y hy))

/-- **A method body after `init`.** A body checked from the variables that are not local, the set a method
starts from before its parameters are added, reads no variable that has no value when it runs from where `init`
ended. -/
theorem method_safe_after_init (κ : V → VarKind) (u : ClassUnit V) (x y : VSet V)
    (h : fieldStart κ ⊆ x) (hc : CheckedClass κ u) (hy : G κ u.toC x y ∨ Gx κ u.toC x .ret y)
    (c : C V) (hb : Checked (rdOf κ) c (bodyStart κ [])) : ¬ ReadsUnassigned κ c y := by
  refine no_unassigned_read c _ y ?_ hb
  have hext : ∀ e, fieldStart κ ⊆ Fx u.toC (fieldStart κ) e := Fx_ext u.toC _
  intro v hv
  rcases hv with hv | hv
  · by_cases hf : κ v = .field
    · exact class_assigns_all κ u x h y hc.2 hy v hf
    · have hs : v ∈ fieldStart κ := ⟨hv, hf⟩
      exact hy.elim (fun hy => Fx_sound u.toC _ x h .normal y hy v (hext .normal v hs))
        (fun hy => Fx_sound u.toC _ x h .ret y hy v (hext .ret v hs))
  · cases hv

/-- **The imports-only rule for class initialization.** No code of this module runs or is referred to while the
object is built, no call goes through a function value, and the unit passes the check that takes code of this
module to read nothing. -/
def ImportsOnlyClass (κ : V → VarKind) (u : ClassUnit V) : Prop :=
  ImportsOnly u.toC ∧ CheckedClassWith (noHere (rdOf κ)) κ u

/-- **The imports-only rule gives definite assignment for class init.** Its proof uses the restriction, through
`checked_of_importsOnly`. -/
theorem importsOnlyClass_sound (κ : V → VarKind) (u : ClassUnit V) (x : VSet V)
    (h : fieldStart κ ⊆ x) (hc : ImportsOnlyClass κ u) :
    ¬ ReadsUnassigned κ u.toC x ∧ ∀ y, G κ u.toC x y ∨ Gx κ u.toC x .ret y → fieldVars κ ⊆ y :=
  have hreal : CheckedClass κ u :=
    ⟨checked_of_importsOnly (rdOf κ) u.toC _ hc.1 hc.2.1, hc.2.2.1, hc.2.2.2⟩
  ⟨class_no_unassigned_read κ u x h hreal, fun y hy => class_assigns_all κ u x h y hreal.2 hy⟩

/-! ## Two stages and the order of the field initializers -/

theorem F_fieldAssign (v : V) (e : C V) (s : VSet V) :
    F (.fieldAssign v e) s = F e s ∪ ofList [v] := by
  simp [F, Fx, Fs.bind, Fs.leave]

/-- The set stage two calls `init` from: the variables that are neither local nor fields, and the initialized
fields. The call adds the parameters. -/
def fieldStage2 (κ : V → VarKind) (u : ClassUnit V) : VSet V := fieldStart κ ∪ ofList u.initialized

/-- **The two-stage rule for class init.** Stage one: each field initializer passes the check from `fieldStart`, with
no field assigned, and is an expression, which never returns. Stage two: the call of `init` passes the check from `fieldStage2`, and
every field is assigned when it completes or returns. -/
def TwoStageClass (κ : V → VarKind) (u : ClassUnit V) : Prop :=
  (∀ d ∈ u.fields, ∀ e, d.init = some e → Checked (rdOf κ) e (fieldStart κ) ∧ ∀ s, Fx e s .ret = univ) ∧
    Checked (rdOf κ) u.initCall (fieldStage2 κ u) ∧ fieldVars κ ⊆ F u.initCall (fieldStage2 κ u) ∧
    fieldVars κ ⊆ Fx u.initCall (fieldStage2 κ u) .ret

theorem twoStageClass_run (κ : V → VarKind) (u : ClassUnit V) (hc : TwoStageClass κ u) :
    ∀ (ds : List (Decl V)) (done : List V) (x : VSet V),
      (∀ d ∈ ds, d ∈ u.fields) →
      (∀ v, v ∈ u.initialized → v ∈ done ∨ v ∈ initsOf ds) →
      fieldStart κ ∪ ofList done ⊆ x → SafeEnds (Gx κ (runFields ds u.initCall) x) (fieldVars κ) := by
  intro ds
  induction ds with
  | nil =>
    intro done x _ hcov hx
    have h2 : fieldStage2 κ u ⊆ x := by
      intro v hv
      cases hv with
      | inl hv => exact hx v (Or.inl hv)
      | inr hv =>
        rcases hcov v hv with hd | hd
        · exact hx v (Or.inr hd)
        · simp [initsOf] at hd
    refine ⟨checked_safe u.initCall _ x h2 hc.2.1, fun y hy => ?_⟩
    rcases hy with hy | hy
    · exact sub_trans hc.2.2.1 (Fx_sound u.initCall _ x h2 .normal y hy)
    · exact sub_trans hc.2.2.2 (Fx_sound u.initCall _ x h2 .ret y hy)
  | cons d ds ih =>
    intro done x hmem hcov hx
    obtain ⟨v, i⟩ := d
    cases i with
    | none =>
      have hrest := ih done x (fun d hd => hmem d (List.mem_cons_of_mem _ hd))
        (fun w hw => by simpa [initsOf] using hcov w hw) hx
      refine ⟨Safe.bind (Safe.leave x (by decide)) fun y hy => by rw [hy.2]; exact hrest.1, ?_⟩
      intro y hy
      rcases hy with (⟨hne, he⟩ | ⟨y₁, hy₁, hy⟩) | (⟨_, he⟩ | ⟨y₁, hy₁, hy⟩)
      · exact absurd rfl hne
      · rw [hy₁.2] at hy; exact hrest.2 y (Or.inl hy)
      · exact absurd he.1 (by decide)
      · rw [hy₁.2] at hy; exact hrest.2 y (Or.inr hy)
    | some e =>
      have hd : (⟨v, some e⟩ : Decl V) ∈ u.fields := hmem _ (List.mem_cons_self)
      obtain ⟨hce, hre⟩ := hc.1 _ hd e rfl
      have h1 : fieldStart κ ⊆ x := fun w hw => hx w (Or.inl hw)
      have hS : ∀ y, Gx κ (.fieldAssign v e) x .normal y → fieldStart κ ∪ ofList (done ++ [v]) ⊆ y := by
        intro y hy w hw
        have hF := Fx_sound (κ := κ) (.fieldAssign v e) (fieldStart κ ∪ ofList done) x hx .normal y hy
        apply hF
        show w ∈ F (.fieldAssign v e) _
        rw [F_fieldAssign]
        rcases hw with hw | hw
        · exact Or.inl (Fx_ext e _ .normal w (Or.inl hw))
        · rcases List.mem_append.mp hw with hw | hw
          · exact Or.inl (Fx_ext e _ .normal w (Or.inr hw))
          · exact Or.inr hw
      have hrest : ∀ y, Gx κ (.fieldAssign v e) x .normal y →
          SafeEnds (Gx κ (runFields ds u.initCall) y) (fieldVars κ) := fun y hy =>
        ih (done ++ [v]) y (fun d hd => hmem d (List.mem_cons_of_mem _ hd))
            (fun w hw => by
            rcases hcov w hw with h | h
            · exact Or.inl (List.mem_append_left _ h)
            · simp [initsOf] at h
              rcases h with h | h
              · exact Or.inl (List.mem_append_right _ (by simp [h]))
              · exact Or.inr (by simpa [initsOf] using h))
          (hS y hy)
      refine ⟨Safe.bind (Safe.bind (checked_safe e _ x h1 hce) fun _ _ => Safe.leave _ (by decide))
        fun y hy => (hrest y hy).1, ?_⟩
      intro y hy
      rcases hy with (⟨hne, _⟩ | ⟨y₁, hy₁, hy⟩) | (⟨_, he⟩ | ⟨y₁, hy₁, hy⟩)
      · exact absurd rfl hne
      · exact (hrest y₁ hy₁).2 y (Or.inl hy)
      · rcases he with ⟨_, he⟩ | ⟨_, _, he⟩
        · have := Fx_sound (κ := κ) e (fieldStart κ ∪ ofList done) x hx .ret y he
          rw [hre] at this
          exact fun w _ => this w trivial
        · exact absurd he.1 (by decide)
      · exact (hrest y₁ hy₁).2 y (Or.inr hy)

/-- **The two-stage rule gives definite assignment for class init, in every order.** If the class passes it,
then for every order of the field initializers, the order of the declarations among them, building an object reads no variable that has no
value, and when `init` completes or returns every field has a value. -/
theorem twoStageClass_sound (κ : V → VarKind) (u : ClassUnit V) (hc : TwoStageClass κ u)
    (ds : List (Decl V)) (hds : ds.Perm u.fields) (x : VSet V) (hx : fieldStart κ ⊆ x) :
    ¬ ReadsUnassigned κ (runFields ds u.initCall) x ∧
      ∀ y, G κ (runFields ds u.initCall) x y ∨ Gx κ (runFields ds u.initCall) x .ret y → fieldVars κ ⊆ y := by
  have h := twoStageClass_run κ u hc ds [] x (fun d hd => hds.mem_iff.mp hd)
    (fun v hv => Or.inr ((hds.filterMap _).mem_iff.mpr hv)) (fun v hv => hv.elim (hx v) (fun h => by cases h))
  exact ⟨fun ⟨y, hy⟩ => h.1 y hy, h.2⟩

namespace ClassExample

/-- Two fields, `x` and `y`. -/
inductive FV where
  | x
  | y
  deriving DecidableEq

/-- Both are fields. -/
def κF : FV → VarKind := fun _ => .field

/-- No variable has a value. -/
def none' : VSet FV := fun _ => False

/-- `1`. -/
def one : C FV := .unchanged .literal

theorem fieldStart_empty : fieldStart κF = none' :=
  funext fun _ => propext ⟨fun h => h.2 rfl, fun h => h.elim⟩

/-- `class C { int x; int y; function init() { self.y = self.x; self.x = 1; } }` -/
def readFirst : ClassUnit FV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩], [], .sequence (.fieldAssign .y (.fieldRef .x)) (.fieldAssign .x one)⟩

/-- **A method's starting set is wrong for `init`.** Checked from the set a method body starts from, which has
every field, the body of `init` passes: `self.x` is in that set. -/
theorem readFirst_passes_from_method_start : Checked (rdOf κF) readFirst.body (bodyStart κF []) :=
  ⟨Or.inl (fun h => by cases h), fun t ht => by simp [one, Unchanged.target] at ht⟩

/-- But building the object reads `self.x` before it has a value. -/
theorem readFirst_reads_unassigned : ReadsUnassigned κF readFirst.toC none' :=
  ⟨_, Or.inr ⟨none', ⟨rfl, rfl⟩, Or.inr ⟨none', ⟨rfl, rfl⟩, ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inl ⟨by decide, Or.inl ⟨by decide, ⟨Or.inr ⟨rfl, fun h => h.elim (fun h => h.1) (fun h => by cases h)⟩,
      rfl⟩⟩⟩⟩, rfl⟩⟩⟩⟩

/-- The check for class init, from `fieldStart`, rejects it. -/
theorem readFirst_not_checked : ¬ CheckedClass κF readFirst := fun h =>
  class_no_unassigned_read κF readFirst none' (fieldStart_empty ▸ sub_refl _) h readFirst_reads_unassigned

/-- `class C { int x; int y; function init() { self.x = 1; self.m(); self.y = 1; } }`, where `m` is a method of
this class that may read `self.y`. The receiver is a part of the call: a bare `self`, since the call hands the
object to `m`. -/
def callsMethod : ClassUnit FV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩], [],
    .sequence (.fieldAssign .x one) (.sequence (.operation .methodCallHere .selfRef) (.fieldAssign .y one))⟩

/-- `self.m()` has a run that reads `self.y` before `init` assigns it. -/
theorem callsMethod_reads_unassigned : ReadsUnassigned κF callsMethod.toC none' := by
  refine ⟨_, Or.inr ⟨none', ⟨rfl, rfl⟩, Or.inr ⟨none', ⟨rfl, rfl⟩, ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inr ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
    Or.inl ⟨by decide, Or.inl (Or.inl ⟨by decide, ⟨Or.inr ⟨rfl, .y, rfl, ?_⟩, rfl⟩⟩)⟩⟩⟩, rfl⟩⟩⟩⟩
  rintro ((h | h) | h)
  · exact h.1
  · cases h
  · cases h with
    | tail _ h => cases h

/-- The imports-only rule rejects it: `self.m()` calls a method of this class. -/
theorem callsMethod_not_importsOnly : ¬ ImportsOnlyClass κF callsMethod :=
  fun h => h.1.2.2.2.2.1.1 rfl

/-- The check rejects it too. -/
theorem callsMethod_not_checked : ¬ CheckedClass κF callsMethod := fun h =>
  class_no_unassigned_read κF callsMethod none' (fieldStart_empty ▸ sub_refl _) h callsMethod_reads_unassigned

/-- The read sets of a check that takes a bare `self` to be harmless. -/
def noSelf (rd : Defined → VSet V) : Defined → VSet V
  | .holder => fun _ => False
  | t => rd t

/-- **A check that ignores what a bare `self` gives away is unsound for class init.** It accepts `callsMethod`:
what `m` reads of the object, it reads through the receiver. -/
theorem callsMethod_passes_ignoring_self : CheckedClassWith (noSelf (noHere (rdOf κF))) κF callsMethod := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Checked, callsMethod, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, one,
      Unchanged.target, Operation.target, noHere, noSelf]
    exact ⟨fun _ h => h.elim, fun _ h => h.elim⟩
  · intro v _
    cases v <;> simp [callsMethod, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, F, Fx, Fs.bind,
      Fs.leave, Fs.op, Fs.read, Fs.restore, one, Unchanged.target, Operation.target]
    · exact Or.inl ⟨Or.inl (Or.inr (List.mem_singleton.mpr rfl)), fun h => by cases h⟩
    · exact Or.inl ⟨Or.inr (List.mem_singleton.mpr rfl), fun h => by cases h⟩
  · intro v _
    simp [callsMethod, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, Fx, Fs.bind, Fs.leave, Fs.op,
      Fs.read, Fs.restore, one, Unchanged.target, Operation.target]
    repeat' constructor
    all_goals exact fun h => by cases h

/-- The same `init` calling a method of an imported object instead: `self.x = 1; m:obj.m(); self.y = 1;`. -/
def callsImported : ClassUnit FV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩], [],
    .sequence (.fieldAssign .x one) (.sequence (.operation .methodCallImported .none) (.fieldAssign .y one))⟩

/-- The imports-only rule accepts it. -/
theorem callsImported_importsOnly : ImportsOnlyClass κF callsImported := by
  refine ⟨by simp [ImportsOnly, callsImported, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, one,
    Operation.target, Unchanged.target], ?_, ?_, ?_⟩
  · simp [Checked, callsImported, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, one,
      Unchanged.target, Operation.target, noHere, rdOf, κF]
    exact fun _ h => h.elim
  · intro v _
    cases v <;> simp [callsImported, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, F, Fx, Fs.bind,
      Fs.leave, Fs.op, Fs.read, Fs.restore, one, Unchanged.target, Operation.target]
    · exact Or.inl ⟨Or.inl (Or.inr (List.mem_singleton.mpr rfl)), fun h => by cases h⟩
    · exact Or.inl ⟨Or.inr (List.mem_singleton.mpr rfl), fun h => by cases h⟩
  · intro v _
    simp [callsImported, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, Fx, Fs.bind, Fs.leave, Fs.op,
      Fs.read, Fs.restore, one, Unchanged.target, Operation.target]
    repeat' constructor
    all_goals exact fun h => by cases h

/-! ### The parameters of `init` and the order of the field initializers -/

/-- A field `x`, a field `f`, and the parameter `p` of `init`. -/
inductive CV where
  | x
  | f
  | p
  deriving DecidableEq

/-- `p` is a local of `init`; the others are fields. -/
def κC : CV → VarKind
  | .p => .local
  | _ => .field

/-- No variable has a value. -/
def noC : VSet CV := fun _ => False

theorem fieldStart_C : fieldStart κC = noC :=
  funext fun v => propext ⟨fun h => by cases v; exact h.2 rfl; exact h.2 rfl; exact h.1 rfl, fun h => h.elim⟩

/-- `class C { int x = p; function f = ...; function init(int p) { } }`: the initializer of `x` reads `p`. -/
def paramRead : ClassUnit CV := ⟨[⟨.x, some (.localRef .p)⟩, ⟨.f, some (.unchanged .literal)⟩], [.p], .none⟩

/-- **The field initializers run before `init` is called.** They read `p` while it has no value. -/
theorem paramRead_reads_unassigned : ReadsUnassigned κC paramRead.toC noC :=
  ⟨_, Or.inl ⟨by decide, Or.inl ⟨by decide, ⟨Or.inr ⟨rfl, id⟩, rfl⟩⟩⟩⟩

/-- So the check rejects it, in written order and under the two-stage rule. -/
theorem paramRead_not_checked : ¬ CheckedClass κC paramRead := fun h =>
  class_no_unassigned_read κC paramRead noC (fieldStart_C ▸ sub_refl _) h paramRead_reads_unassigned

/-- `class C { int x = self.f; int f = 1; }`, if a field initializer could name `self`: `x` reads a later field. -/
def laterField : ClassUnit CV := ⟨[⟨.x, some (.fieldRef .f)⟩, ⟨.f, some (.unchanged .literal)⟩], [], .none⟩

/-- It would read `f` before `f` has a value: field initializers are not sorted. -/
theorem laterField_reads_unassigned : ReadsUnassigned κC (runFields laterField.fields laterField.initCall) noC :=
  ⟨_, Or.inl ⟨by decide, Or.inl ⟨by decide, ⟨Or.inr ⟨rfl, id⟩, rfl⟩⟩⟩⟩

/-- **So the two-stage rule takes no field as assigned in a field initializer**, not even one it reads directly. -/
theorem laterField_not_twoStage : ¬ TwoStageClass κC laterField :=
  fun h => (twoStageClass_sound κC laterField h _ (List.Perm.refl _) noC (fieldStart_C ▸ sub_refl _)).1
    laterField_reads_unassigned

/-- The two-stage rule rejects `paramRead` too: stage one has no parameter of `init`. -/
theorem paramRead_not_twoStage : ¬ TwoStageClass κC paramRead :=
  fun h => (twoStageClass_sound κC paramRead h _ (List.Perm.refl _) noC (fieldStart_C ▸ sub_refl _)).1
    paramRead_reads_unassigned

end ClassExample

/-! ## `self` as a value -/

namespace SelfExample

/-- Two fields, `x` and `y`, and two locals of `init`, `c` and `n`. -/
inductive SV where
  | x
  | y
  | c
  | n
  deriving DecidableEq

/-- `x` and `y` are fields; `c` and `n` are locals. -/
def κS : SV → VarKind
  | .x => .field
  | .y => .field
  | _ => .local

/-- No variable has a value. -/
def noS : VSet SV := fun _ => False

theorem fieldStart_S : fieldStart κS = noS :=
  funext fun v => propext ⟨fun h => by cases v <;> first | exact h.2 rfl | exact h.1 rfl, fun h => h.elim⟩

/-- `1`. -/
def one : C SV := .unchanged .literal

/-- `class C { int x; int y; function init() { self.x = 1; C c = self; int n = c.y; self.y = 1; } }` -/
def aliasFirst : ClassUnit SV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩], [], .sequence (.fieldAssign .x one)
    (.localInitVarDeclStmt [.c] .selfRef (.localInitVarDeclStmt [.n] (.operation .fieldAccessExpr (.localRef .c))
      (.fieldAssign .y one)))⟩

/-- The same class with `init` as `self.x = 1; m:register(self); self.y = 1;`, where `m:register` is imported. -/
def registerFirst : ClassUnit SV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩], [], .sequence (.fieldAssign .x one)
    (.sequence (.operation .functionCallImported .selfRef) (.fieldAssign .y one))⟩

/-- The same class with `init` as `self.x = 1; function () returns C c = function () returns C { return self; };
self.y = 1;`. -/
def lambdaFirst : ClassUnit SV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩], [], .sequence (.fieldAssign .x one)
    (.localInitVarDeclStmt [.c] (.deferred .explicitAnonymousFunctionExpr [] (.returnStmt .selfRef))
      (.fieldAssign .y one))⟩

/-- The same class with `init` as `self.x = 1; self.y = 1; m:register(self);`. -/
def registerLast : ClassUnit SV :=
  ⟨[⟨.x, none⟩, ⟨.y, none⟩], [], .sequence (.fieldAssign .x one)
    (.sequence (.fieldAssign .y one) (.operation .functionCallImported .selfRef))⟩

/-- `c.y` reads `y` through the alias before `init` assigns it. -/
theorem aliasFirst_reads_unassigned : ReadsUnassigned κS aliasFirst.toC noS := by
  refine ⟨_, Or.inr ⟨noS, ⟨rfl, rfl⟩, Or.inr ⟨noS, ⟨rfl, rfl⟩, ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inr ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ⟨_, Or.inl ⟨by decide, ⟨Or.inr ⟨rfl, .y, rfl, ?_⟩, rfl⟩⟩, rfl⟩⟩⟩,
    rfl⟩⟩⟩⟩
  rintro ⟨(h | h) | h, _⟩
  · exact h.1
  · cases h
  · cases h with | tail _ h => cases h

/-- `m:register` may read `y` of the object it is given, though it is code of an imported module, which can name no
field of this module's classes by itself. -/
theorem registerFirst_reads_unassigned : ReadsUnassigned κS registerFirst.toC noS := by
  refine ⟨_, Or.inr ⟨noS, ⟨rfl, rfl⟩, Or.inr ⟨noS, ⟨rfl, rfl⟩, ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inr ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, Or.inl ⟨by decide, Or.inl (Or.inl ⟨by decide,
      ⟨Or.inr ⟨rfl, .y, rfl, ?_⟩, rfl⟩⟩)⟩⟩⟩, rfl⟩⟩⟩⟩
  rintro ((h | h) | h)
  · exact h.1
  · cases h
  · cases h with | tail _ h => cases h

/-- So the check rejects both, and so do the two-stage and the imports-only rule. -/
theorem aliasFirst_rejected :
    ¬ CheckedClass κS aliasFirst ∧ ¬ TwoStageClass κS aliasFirst ∧ ¬ ImportsOnlyClass κS aliasFirst :=
  have hs : fieldStart κS ⊆ noS := fieldStart_S ▸ sub_refl _
  ⟨fun h => class_no_unassigned_read κS aliasFirst noS hs h aliasFirst_reads_unassigned,
    fun h => (twoStageClass_sound κS aliasFirst h aliasFirst.fields
      (List.Perm.refl _) noS hs).1
      aliasFirst_reads_unassigned,
    fun h => (importsOnlyClass_sound κS aliasFirst noS hs h).1 aliasFirst_reads_unassigned⟩

theorem registerFirst_rejected :
    ¬ CheckedClass κS registerFirst ∧ ¬ TwoStageClass κS registerFirst ∧ ¬ ImportsOnlyClass κS registerFirst :=
  have hs : fieldStart κS ⊆ noS := fieldStart_S ▸ sub_refl _
  ⟨fun h => class_no_unassigned_read κS registerFirst noS hs h registerFirst_reads_unassigned,
    fun h => (twoStageClass_sound κS registerFirst h registerFirst.fields
      (List.Perm.refl _) noS hs).1
      registerFirst_reads_unassigned,
    fun h => (importsOnlyClass_sound κS registerFirst noS hs h).1 registerFirst_reads_unassigned⟩

/-- A lambda may run at once, and then what it returns is the object while `y` has no value. -/
theorem lambdaFirst_reads_unassigned : ReadsUnassigned κS lambdaFirst.toC noS := by
  refine ⟨_, Or.inr ⟨noS, ⟨rfl, rfl⟩, Or.inr ⟨noS, ⟨rfl, rfl⟩, ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inr ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ⟨_, Or.inl ⟨by decide, Or.inr ⟨rfl, _, sub_refl _,
      ⟨_, Or.inl ⟨by decide, ⟨Or.inr ⟨rfl, .y, rfl, ?_⟩, rfl⟩⟩, rfl⟩⟩⟩, rfl⟩⟩⟩,
    rfl⟩⟩⟩⟩
  rintro (⟨⟨(h | h) | h, _⟩, _⟩ | h)
  · exact h.1
  · cases h
  · cases h with | tail _ h => cases h
  · cases h

/-- So a `self` that a lambda captures is checked where the lambda is created. -/
theorem lambdaFirst_not_checked : ¬ CheckedClass κS lambdaFirst :=
  fun h => class_no_unassigned_read κS lambdaFirst noS (fieldStart_S ▸ sub_refl _) h lambdaFirst_reads_unassigned

/-- `rd`, with a bare `self` taken to hand nothing to anyone: the check as it was without a rule for `selfRef`. -/
def noSelf (rd : Defined → VSet SV) : Defined → VSet SV
  | .holder => fun _ => False
  | t => rd t

theorem mem_u (a b : VSet SV) (v : SV) : v ∈ a ∪ b ↔ v ∈ a ∨ v ∈ b := Iff.rfl
theorem mem_i (a b : VSet SV) (v : SV) : v ∈ a ∩ b ↔ v ∈ a ∧ v ∈ b := Iff.rfl
theorem mem_d (a b : VSet SV) (v : SV) : v ∈ a \ b ↔ v ∈ a ∧ ¬ v ∈ b := Iff.rfl
theorem mem_l (l : List SV) (v : SV) : v ∈ ofList l ↔ v ∈ l := Iff.rfl
theorem mem_n (v : SV) : v ∈ noS ↔ False := Iff.rfl
theorem mem_univ (v : SV) : v ∈ (univ : VSet SV) ↔ True := Iff.rfl
theorem sub_iff (a b : VSet SV) : a ⊆ b ↔ ∀ v, v ∈ a → v ∈ b := Iff.rfl

/-- Decides a check of one of the classes above: it unfolds the rules, and tries every variable. -/
macro "check_class" : tactic => `(tactic|
  first
  | (intro v hv; cases v <;> first | (cases hv; done) | simp [registerFirst, aliasFirst, lambdaFirst,
      registerLast, one, ImportsOnly, Checked, ClassUnit.toC, ClassUnit.initCall, fieldStage2,
      ClassUnit.initialized, initsOf, runFields, Decl.runField, F, Fx, Fs.bind, Fs.leave, Fs.op, Fs.read,
      Fs.later, Fs.restore, Unchanged.target, Operation.target, noHere, noSelf, rdOf, fieldStart_S, κS, mem_u,
      mem_i, mem_d, mem_l, mem_n, mem_univ, sub_iff])
  | simp [registerFirst, aliasFirst, lambdaFirst, registerLast, one, ImportsOnly, Checked, ClassUnit.toC,
      ClassUnit.initCall, fieldStage2, ClassUnit.initialized, initsOf, runFields, Decl.runField, F, Fx,
      Fs.bind, Fs.leave, Fs.op, Fs.read, Fs.later, Fs.restore, Unchanged.target, Operation.target, noHere,
      noSelf, rdOf, fieldStart_S, κS, mem_u, mem_i, mem_d, mem_l, mem_n, mem_univ, sub_iff] <;>
      (try refine ⟨?_, ?_⟩) <;> (intro v hv; cases v <;> first | (cases hv; done) | simp))

/-- **A check with no rule for a bare `self` is unsound.** It accepts both classes. -/
theorem ignoring_self_unsound :
    (CheckedClassWith (noSelf (rdOf κS)) κS aliasFirst ∧ ReadsUnassigned κS aliasFirst.toC noS) ∧
      CheckedClassWith (noSelf (rdOf κS)) κS registerFirst ∧ ReadsUnassigned κS registerFirst.toC noS := by
  refine ⟨⟨⟨?_, ?_, ?_⟩, aliasFirst_reads_unassigned⟩, ⟨?_, ?_, ?_⟩, registerFirst_reads_unassigned⟩ <;> check_class

/-- **After the last field is assigned, `self` may go anywhere.** `m:register(self)` at the end of `init` passes the
check, the two-stage rule and the imports-only rule. -/
theorem registerLast_accepted :
    CheckedClass κS registerLast ∧ TwoStageClass κS registerLast ∧ ImportsOnlyClass κS registerLast := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  case refine_4 =>
    intro d hd e he
    simp [registerLast] at hd
    rcases hd with rfl | rfl <;> cases he
  all_goals check_class

end SelfExample

end DA
