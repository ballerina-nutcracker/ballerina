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
# An `init` that returns an error

When a module's `init` returns an error, initialization has failed: `main` does not run, and no module that imports
this one initializes. When a class's `init` returns an error, `new` gives the error and no object. So a variable
that has no value there is never read by a body that relies on `init` having finished, and the unit checks require
every variable only where `init` completes or returns something other than an error.

A `return` is one of two constructs, by the static type of its expression. `returnErrorStmt` is a `return` whose
value is always an error, and leaves by `errRet`. `returnStmt` is any other, `return e` with `e` of type `error?`
among them: its value may be an error or not, so it leaves by either exit, and the variables are required there.
-/

namespace DA

open VSet

variable {V : Type}

/-- **The type is needed in one direction only.** Every run of a `return` of an error is a run of a `return` whose
value may be anything. So taking a `return` of an error for an ordinary one is safe, and only `returnErrorStmt`
depends on the type checker. -/
theorem returnError_sub_return (κ : V → VarKind) (e : C V) (x : VSet V) (t : Exit) (y : VSet V)
    (h : Gx κ (.returnErrorStmt e) x t y) : Gx κ (.returnStmt e) x t y := by
  rcases h with ⟨hne, h⟩ | ⟨z, hz, ht, hy⟩
  · by_cases hn : t = .normal
    · exact absurd hn hne
    · exact Or.inl ⟨hn, h⟩
  · exact Or.inr ⟨z, hz, Or.inr ht, hy⟩

/-- **A `return` in a body that runs later does not leave `init`.** An anonymous function, method or worker written
in `init` returns from itself, whatever it returns. -/
theorem deferred_never_returns (κ : V → VarKind) (p : Deferred) (vs : List V) (body : C V) (x y : VSet V) :
    ¬ Gx κ (.deferred p vs body) x .ret y ∧ ¬ Gx κ (.deferred p vs body) x .errRet y := by
  constructor <;> (rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h)

/-- **`on fail` does not catch a returned error**, unlike the error of a failed `check`, which leaves by `fail`. -/
theorem onFail_keeps_errRet (κ : V → VarKind) (handler : C V) (x : VSet V) :
    ∃ y, Gx κ (.stmtWithOnFail (.returnErrorStmt .none) [] handler) x .errRet y :=
  ⟨x, Or.inl ⟨by decide, Or.inr ⟨x, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩⟩

/-! ## Code that still runs after `init` failed

A failed module initialization still stops the program in order: the `gracefulStop` of each listener and each handler
given to `runtime:onGracefulStop` run, and they may be code of this module. The same holds for an object whose `init`
gave `self` away and then returned an error. Such code was handed out by a construct whose target is this module, a
`new` or an object constructor for example, and there every variable that it may read had a value. -/

/-- A run never takes a value away, whichever way it leaves. -/
theorem Gx_ext (κ : V → VarKind) (c : C V) (x y : VSet V) (e : Exit) (h : Gx κ c x e y) : x ⊆ y :=
  sub_trans (Fx_ext c x e) (Fx_sound c x x (sub_refl x) e y h)

/-- **Code of this module that initialization handed out is safe after every way of leaving**, a returned error, a
failed `check` and a panic among them. `p` is a construct whose target is this module, `rest` is what runs after it,
and `body` is a body checked from what code of this module may read: a function body, or a method body of an
object other than the one being built. In a module unit no variable is a field, so that is every variable that is
not local. -/
theorem handed_out_safe (κ : V → VarKind) (p : Operation) (parts rest : C V) (s x z y : VSet V) (e : Exit)
    (hp : p.target = some .here) (h : s ⊆ x) (hc : Checked (rdOf κ) (.operation p parts) s)
    (hz : G κ (.operation p parts) x z) (hy : Gx κ rest z e y)
    (body : C V) (hb : Checked (rdOf κ) body (rdOf κ .here)) : ¬ ReadsUnassigned κ body y := by
  refine no_unassigned_read body _ y (fun v hv' => ?_) hb
  exact Gx_ext κ rest z y e hy v (Fx_sound (.operation p parts) s x h .normal z hz v (by
    have := hc.2 .here hp v hv'
    simpa [Fx, hp, Fs.op, Fs.bind, Fs.read] using this))

/-- **A method of an object that `init` gave away is safe after every way of leaving**, a returned error among them.
A bare `self` passes the check only where every field has a value, and a field keeps its value, so whoever holds the
object finds every field assigned, whatever `init` does next. `x` has what code of this module may read, as every
class initialization starts with. -/
theorem self_handed_out_safe (κ : V → VarKind) (rest : C V) (s x z y : VSet V) (e : Exit)
    (h : s ⊆ x) (hs : rdOf κ .here ⊆ x) (hc : Checked (rdOf κ) (.selfRef : C V) s)
    (hz : G κ (.selfRef : C V) x z) (hy : Gx κ rest z e y)
    (body : C V) (hb : Checked (rdOf κ) body (bodyStart κ [])) : ¬ ReadsUnassigned κ body y := by
  refine no_unassigned_read body _ y (fun v hv => ?_) hb
  have hxz : x ⊆ z := Gx_ext κ .selfRef x z .normal hz
  have hzy : z ⊆ y := Gx_ext κ rest z y e hy
  rcases hv with hv | hv
  · by_cases hf : κ v = .field
    · exact hzy v (hxz v (h v (hc v hf)))
    · exact hzy v (hxz v (hs v ⟨hv, hf⟩))
  · cases hv

namespace ErrorReturnExample

/-- The variable `init` must assign, and a local or parameter of `init`. -/
inductive EV where
  | x
  | p
  deriving DecidableEq

/-- `x` is a variable of this module. -/
def κM : EV → VarKind
  | .x => .module
  | .p => .local

/-- `x` is a field. -/
def κF : EV → VarKind
  | .x => .field
  | .p => .local

/-- No variable has a value. -/
def empty : VSet EV := fun _ => False

/-- `1`, or any other literal. -/
def one : C EV := .unchanged .literal

/-- `error("no")`. -/
def err : C EV := .operation .errorConstructorExpr one

theorem startM : initStart κM = empty :=
  funext fun v => propext ⟨fun h => (by cases v <;> rcases h with h | h <;> cases h), fun h => h.elim⟩

theorem startF : fieldStart κF = empty :=
  funext fun v => propext ⟨fun h => by cases v; exact h.2 rfl; exact h.1 rfl, fun h => h.elim⟩

/-- `int x; function init() returns error? { if <cond> { <ret> } x = 1; }` -/
def moduleOf (ret : C EV) : InitUnit EV :=
  ⟨[⟨.x, none⟩], .sequence (.ifElseStmt one ret .none) (.moduleAssign .x one)⟩

/-- `class C { int x; function init(boolean p) returns error? { if p { <ret> } self.x = 1; } }`, the class of
issue #1223 when `ret` is `return error("no");`. -/
def classOf (ret : C EV) : ClassUnit EV :=
  ⟨[⟨.x, none⟩], [.p], .sequence (.ifElseStmt (.localRef .p) ret .none) (.fieldAssign .x one)⟩

theorem stage2M (ret : C EV) : stage2Set κM (moduleOf ret) = empty := by
  unfold stage2Set
  rw [startM]
  exact funext fun v => propext ⟨fun h => h.elim id (fun h => nomatch h), Or.inl⟩

theorem stage2F (ret : C EV) : fieldStage2 κF (classOf ret) = empty := by
  unfold fieldStage2
  rw [startF]
  exact funext fun v => propext ⟨fun h => h.elim id (fun h => nomatch h), Or.inl⟩

/-- `return error("no");` -/
def early : C EV := .returnErrorStmt err

/-- `return e;`, where the static type of `e` is `error?`. -/
def nullable : C EV := .returnStmt one

/-- `check error("no");` as a statement. -/
def viaCheck : C EV := .checkExpr err

/-! ### No run of the two programs is dangerous -/

theorem one_ok (rd : Defined → VSet EV) (s : VSet EV) : Checked rd one s :=
  fun t ht => by simp [Unchanged.target] at ht

theorem err_ok (rd : Defined → VSet EV) (s : VSet EV) : Checked rd err s :=
  ⟨one_ok rd s, fun t ht => by simp [Operation.target] at ht⟩

/-- No run of the module's initialization reads a variable that has no value. -/
theorem module_no_unassigned_read : ¬ ReadsUnassigned κM (moduleOf early).toC empty :=
  no_unassigned_read _ empty empty (sub_refl _)
    ⟨trivial, ⟨one_ok _ _, err_ok _ _, trivial⟩, one_ok _ _⟩

/-- No run that builds the object reads a variable that has no value. -/
theorem class_no_unassigned_read' : ¬ ReadsUnassigned κF (classOf early).toC empty :=
  no_unassigned_read _ empty empty (sub_refl _)
    ⟨trivial, trivial, ⟨Or.inr (List.mem_singleton.mpr rfl), err_ok _ _, trivial⟩, one_ok _ _⟩

/-- In the module every `return` is of an error: no run leaves by an ordinary one. -/
theorem module_no_ret (y : VSet EV) : ¬ Gx κM (moduleOf early).toC empty .ret y := by
  simp [moduleOf, early, err, one, InitUnit.toC, runAll, Decl.run, Gx, Gs.bind, Gs.leave, Gs.op, Gs.join, Gs.guard,
    Unchanged.target, Operation.target]

/-- Nor in the class. -/
theorem class_no_ret (y : VSet EV) : ¬ Gx κF (classOf early).toC empty .ret y := by
  simp [classOf, early, err, one, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, Gx, Gs.bind, Gs.leave,
    Gs.op, Gs.join, Gs.guard, Gs.read, Gs.restore, Unchanged.target, Operation.target]

/-- **A body that runs after the module initialized finds `x` assigned**: where initialization completes, or returns
something other than an error, `x` has a value. -/
theorem module_x_assigned (y : VSet EV)
    (hy : G κM (moduleOf early).toC empty y ∨ Gx κM (moduleOf early).toC empty .ret y) : EV.x ∈ y :=
  hy.elim (fun hy => Fx_sound (moduleOf early).toC empty empty (sub_refl _) .normal y hy .x
    (Or.inr (List.mem_singleton.mpr rfl))) (fun hy => (module_no_ret y hy).elim)

/-- The same for the object that `new` gives. -/
theorem class_x_assigned (y : VSet EV)
    (hy : G κF (classOf early).toC empty y ∨ Gx κF (classOf early).toC empty .ret y) : EV.x ∈ y :=
  hy.elim (fun hy => Fx_sound (classOf early).toC empty empty (sub_refl _) .normal y hy .x
    (Or.inl ⟨Or.inr (List.mem_singleton.mpr rfl), fun h => by cases h with | tail _ h => cases h⟩))
    (fun hy => (class_no_ret y hy).elim)

/-- The exemption is used: a run returns the error while `x` has no value. -/
theorem module_error_leaves_x : Gx κM (moduleOf early).toC empty .errRet empty :=
  Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl ⟨by decide, Or.inr ⟨empty, ⟨rfl, rfl⟩,
    Or.inl ⟨by decide, Or.inr ⟨empty, Or.inl ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩⟩⟩⟩

/-! ### The checks accept them -/

/-- **The module check accepts an `init` that returns an error before it assigns `x`.** -/
theorem module_checked : CheckedInit κM (moduleOf early) := by
  refine ⟨⟨trivial, ⟨one_ok _ _, err_ok _ _, trivial⟩, one_ok _ _⟩, ?_, ?_⟩
  · intro v hv
    cases v with
    | x => exact Or.inr (List.mem_singleton.mpr rfl)
    | p => rcases hv with h | h | h <;> cases h
  · intro v _
    simp [moduleOf, early, err, one, InitUnit.toC, runAll, Decl.run, Fx, Fs.bind, Fs.leave, Fs.op, Fs.meet,
      Unchanged.target, Operation.target, startM]
    repeat' constructor

/-- So does the two-stage rule. -/
theorem module_twoStage : TwoStage κM (moduleOf early) := by
  refine ⟨fun d hd e he => ?_, ⟨⟨one_ok _ _, err_ok _ _, trivial⟩, one_ok _ _⟩, ?_, ?_⟩
  · cases List.mem_singleton.mp hd; cases he
  · intro v hv
    cases v with
    | x => exact Or.inr (List.mem_singleton.mpr rfl)
    | p => rcases hv with h | h | h <;> cases h
  · rw [stage2M]
    intro v _
    simp [moduleOf, early, err, one, Fx, Fs.bind, Fs.leave, Fs.op, Fs.meet, Unchanged.target, Operation.target]
    repeat' constructor

/-- **The class check accepts the class of issue #1223.** -/
theorem class_checked : CheckedClass κF (classOf early) := by
  refine ⟨⟨trivial, trivial, ⟨Or.inr (List.mem_singleton.mpr rfl), err_ok _ _, trivial⟩, one_ok _ _⟩, ?_, ?_⟩
  · intro v hv
    cases v with
    | x => exact Or.inl ⟨Or.inr (List.mem_singleton.mpr rfl), fun h => by cases h with | tail _ h => cases h⟩
    | p => cases hv
  · intro v hv
    cases v with
    | p => cases hv
    | x =>
      simp [classOf, early, err, one, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, Fx, Fs.bind,
        Fs.leave, Fs.op, Fs.meet, Fs.read, Fs.restore, Unchanged.target, Operation.target, startF]
      repeat' constructor
      all_goals try exact (fun h => nomatch h : ¬ EV.x ∈ ofList [EV.p])

/-- So does the two-stage rule. -/
theorem class_twoStage : TwoStageClass κF (classOf early) := by
  refine ⟨fun d hd e he => ?_,
    ⟨trivial, ⟨Or.inr (List.mem_singleton.mpr rfl), err_ok _ _, trivial⟩, one_ok _ _⟩, ?_, ?_⟩
  · cases List.mem_singleton.mp hd; cases he
  · intro v hv
    cases v with
    | x => exact Or.inl ⟨Or.inr (List.mem_singleton.mpr rfl), fun h => by cases h with | tail _ h => cases h⟩
    | p => cases hv
  · rw [stage2F]
    intro v hv
    cases v with
    | p => cases hv
    | x =>
      simp [classOf, early, err, one, ClassUnit.initCall, Fx, Fs.bind, Fs.leave, Fs.op, Fs.meet, Fs.read, Fs.restore,
        Unchanged.target, Operation.target]
      repeat' constructor
      all_goals try exact (fun h => nomatch h : ¬ EV.x ∈ ofList [EV.p])

/-- **The exemption is needed.** `x` is not assigned at the `return` of the error, so a rule that wanted every
variable there too would reject both. -/
theorem required_at_error_rejects : ¬ moduleVars κM ⊆ Fx (moduleOf early).toC (initStart κM) .errRet ∧
    ¬ fieldVars κF ⊆ Fx (classOf early).toC (fieldStart κF) .errRet := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · exact Fx_sound (κ := κM) (moduleOf early).toC (initStart κM) empty (startM ▸ sub_refl _) .errRet empty
      module_error_leaves_x .x (h .x (Or.inl rfl))
  · have := h .x rfl
    simp [classOf, early, err, one, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, Fx, Fs.bind,
      Fs.leave, Fs.op, Fs.meet, Fs.read, Fs.restore, Unchanged.target, Operation.target, startF] at this
    rcases this.2 with ⟨h, _⟩ | ⟨h, _⟩
    · rcases h.2.1.2.1.2 with ⟨h, _⟩ | h
      · exact h
      · nomatch h
    · exact h

/-! ### `check` in `init` -/

/-- **A failed `check` was exempt already.** `if 1 { check error("no"); } x = 1;` is accepted: the check leaves by
`fail`, which nothing in `init` catches, so `init` returns the error. -/
theorem viaCheck_exits : Gx κM (moduleOf viaCheck).toC empty .fail empty ∧
    ¬ moduleVars κM ⊆ Fx (moduleOf viaCheck).toC (initStart κM) .fail ∧ CheckedInit κM (moduleOf viaCheck) := by
  have hrun : Gx κM (moduleOf viaCheck).toC empty .fail empty :=
    Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl ⟨by decide, Or.inr ⟨empty, ⟨rfl, rfl⟩,
      Or.inl ⟨by decide, Or.inr ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩⟩⟩⟩⟩
  refine ⟨hrun, fun h => ?_, ⟨trivial, ⟨one_ok _ _, err_ok _ _, trivial⟩, one_ok _ _⟩, ?_, ?_⟩
  · exact Fx_sound (κ := κM) (moduleOf viaCheck).toC (initStart κM) empty (startM ▸ sub_refl _) .fail empty
      hrun .x (h .x (Or.inl rfl))
  · intro v hv
    cases v with
    | x => exact Or.inr (List.mem_singleton.mpr rfl)
    | p => rcases hv with h | h | h <;> cases h
  · intro v _
    simp [moduleOf, viaCheck, err, one, InitUnit.toC, runAll, Decl.run, Fx, Fs.bind, Fs.leave, Fs.op, Fs.meet,
      Fs.check, Unchanged.target, Operation.target]
    repeat' constructor

/-! ### `return` of a value that may not be an error -/

/-- `if 1 { return e; } x = 1;` with `e` of type `error?`: when `e` is `()`, `init` succeeds with `x` unassigned. -/
theorem nullable_returns : Gx κM (moduleOf nullable).toC empty .ret empty ∧
    Gx κF (classOf nullable).toC empty .ret empty := by
  refine ⟨Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl ⟨by decide, Or.inr ⟨empty, ⟨rfl, rfl⟩,
    Or.inl ⟨by decide, Or.inr ⟨empty, ⟨rfl, rfl⟩, ⟨Or.inl rfl, rfl⟩⟩⟩⟩⟩⟩, ?_⟩
  refine Or.inr ⟨empty, ⟨rfl, rfl⟩, ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, Or.inl ⟨by decide, Or.inr ⟨_, ⟨Or.inl rfl, rfl⟩,
    Or.inl ⟨by decide, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨Or.inl rfl, rfl⟩⟩⟩⟩⟩⟩, ?_⟩⟩
  funext v
  refine propext ⟨fun h => h.elim, fun h => ?_⟩
  rcases h with ⟨(⟨h, _⟩ | h), hn⟩ | ⟨h, _⟩
  · exact h
  · exact hn h
  · exact h

/-- **So `return e` with `e` of type `error?` stays an ordinary return.** The check rejects both, as the corpus test
`init-early-nullable-error-return-e.bal` expects. -/
theorem nullable_not_checked : ¬ CheckedInit κM (moduleOf nullable) ∧ ¬ CheckedClass κF (classOf nullable) :=
  ⟨fun h => init_assigns_all κM _ empty (startM ▸ sub_refl _) empty h.2 (Or.inr nullable_returns.1) .x (Or.inl rfl),
    fun h => class_assigns_all κF _ empty (startF ▸ sub_refl _) empty h.2 (Or.inr nullable_returns.2) .x rfl⟩

/-- **Taking `error?` for `error` is unsound.** The check accepts the module with its `return` classified as a return
of an error. If the value may be `()`, `init` ends with `x` unassigned and `main` runs, and `use(x)` reads it. -/
theorem nullable_as_error_unsound : CheckedInit κM (moduleOf early) ∧
    ∃ y, Gx κM (moduleOf nullable).toC empty .ret y ∧ ReadsUnassigned κM (.moduleRef .x) y :=
  ⟨module_checked, empty, nullable_returns.1, empty, Or.inr ⟨rfl, id⟩, rfl⟩

/-! ### A listener whose `gracefulStop` reads `x` -/

/-- `int x; listener L l = new; function init() returns error? { return error("no"); }`, with `L` a class of this
module whose `gracefulStop` reads `x`. `p` stands for `l`. -/
def listener : InitUnit EV := ⟨[⟨.x, none⟩, ⟨.p, some (.operation .newHere .none)⟩], early⟩

/-- `x` and `l` are variables of this module. -/
def κL : EV → VarKind := fun _ => .module

/-- `gracefulStop` runs after the error is returned and reads `x` with no value. -/
theorem listener_stop_reads_unassigned :
    ∃ y, Gx κL listener.toC empty .errRet y ∧ ReadsUnassigned κL (.moduleRef .x) y := by
  refine ⟨_, Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inr ⟨_, Or.inr ⟨empty, Or.inl (Or.inr ⟨empty, ⟨rfl, rfl⟩,
    ⟨Or.inl rfl, rfl⟩⟩), ⟨rfl, rfl⟩⟩, Or.inr ⟨_, Or.inl ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩⟩, _, Or.inr ⟨rfl, ?_⟩, rfl⟩
  exact fun h => h.elim id (fun h => nomatch h)

/-- **The check rejects it at `new`, not at the `return`**: the object is of a class of this module, so it may be
built only where `x` has a value. This is what keeps the exemption for a returned error sound. -/
theorem listener_not_checked : ¬ CheckedInit κL listener := by
  intro h
  have := h.1.2.1.2 .here rfl .x ⟨(fun h => nomatch h), (fun h => nomatch h)⟩
  rcases this with h | h <;> cases h

end ErrorReturnExample

end DA
