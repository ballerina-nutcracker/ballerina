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
# Code that runs without being written in a function body or a variable initializer

Three kinds of expression run at a place where no statement stands.

* **A default held in a type descriptor written in a body**: `record {| int a = x; |} r = {};` or
  `function (int p = x) returns int g = h;`. It is the `deferred` construct `typeDescriptorDefault`, placed where
  the descriptor appears: before the initializer of the variable the descriptor is the type of.
* **An annotation value** that is not a constant. The compiler makes a module variable for it, whose initializer is
  the value, so it is an entry of the module's `decls`, of the kind `annotation`. `T.@a` is a reference to that
  variable, and `t.@a`, with a typedesc value `t`, reads some annotation variable.
* **The default of a `configurable` variable**. The variable is an entry of `decls`, like any other variable with an
  initializer.
-/

namespace DA

open VSet

variable {V : Type}

/-- The initializer of `configurable T x = e;`: the configured value, or `e` when none is configured. The
initializer of `configurable T x = ?;` is `.unchanged .literal`: it runs no code. -/
def configurableInit (e : C V) : C V := .nilConditionalExpr .none e

namespace DescriptorExample

/-- Two local variables. -/
inductive LV where
  | x
  | r
  deriving DecidableEq

/-- No variable. -/
def empty : VSet LV := fun _ => False

/-- Both are local variables. -/
def κL : LV → VarKind := fun _ => .local

/-- `record {| int a = x; |} r = {};`: the descriptor's default, then the record built with its defaults. -/
def declareR : C LV :=
  .localInitVarDeclStmt [.r]
    (.sequence (.deferred .typeDescriptorDefault [] (.localRef .x)) (.operation .recordHereWithDefaults .none)) .none

/-- `int x; record {| int a = x; |} r = {};`. -/
def early : C LV := .localNoInitVarDeclStmt .x declareR

/-- Building `r` runs the default, which reads `x` with no value. -/
theorem early_reads_unassigned : ReadsUnassigned κL early empty :=
  ⟨_, _, ⟨_, Or.inl ⟨by decide, Or.inl ⟨by decide, Or.inr ⟨rfl, _, sub_refl _,
    ⟨_, ⟨Or.inr ⟨rfl, fun h => h.elim (fun h => h.1.1.1) (fun h => nomatch h)⟩, rfl⟩, rfl⟩⟩⟩⟩, rfl⟩, rfl⟩

/-- So the check rejects it. -/
theorem early_not_checked : ¬ Checked (rdOf κL) early empty :=
  fun h => no_unassigned_read _ _ _ (sub_refl _) h early_reads_unassigned

/-- `int x; x = 1; record {| int a = x; |} r = {};`. -/
def assigned : C LV := .localNoInitVarDeclStmt .x (.sequence (.localAssign .x (.unchanged .literal)) declareR)

/-- With `x` assigned before the descriptor, the check accepts it. -/
theorem assigned_checked : Checked (rdOf κL) assigned empty :=
  ⟨fun t ht => by simp [Unchanged.target] at ht,
    ⟨⟨Or.inl ⟨⟨Or.inr (List.mem_singleton.mpr rfl), fun h => absurd (List.mem_singleton.mp h) (by decide)⟩, fun h => nomatch h⟩,
      trivial, fun t ht v hv => by cases ht; exact absurd rfl hv.1⟩, trivial⟩⟩

/-- `int x; function (int p = x) returns int r = h; x = 1;`, with the function called only after `x = 1`: the
default never reads `x` unassigned, but the check does not follow when a default runs. -/
def calledLater : C LV :=
  .localNoInitVarDeclStmt .x (.localInitVarDeclStmt [.r]
    (.sequence (.deferred .typeDescriptorDefault [] (.localRef .x)) (.unchanged .functionReferenceHere))
    (.localAssign .x (.unchanged .literal)))

/-- **The rule is conservative where the descriptor comes first**, as for an anonymous function: the check rejects
the program. -/
theorem calledLater_not_checked : ¬ Checked (rdOf κL) calledLater empty :=
  fun h => h.1.1.elim (fun h => h.1.1.1) (fun h => nomatch h)

end DescriptorExample

namespace EntryExample

/-- The module's variables. -/
inductive EV where
  /-- `a`. -/
  | a
  /-- `b`. -/
  | b
  /-- The variable that holds the annotation value of a type. -/
  | t
  deriving DecidableEq

/-- `1`. -/
def one : C EV := .unchanged .literal

/-- `f()`, where `f` is defined in this module. -/
def callHere : C EV := .operation .functionCallHere .none

/-- `a` and `b` are configurable. -/
def κCfg : EV → VarKind
  | .t => .annotation
  | _ => .configurable

/-- `configurable int a = f(); configurable int b = 5;`, where `f` returns `b`. -/
def cfgCall : InitUnit EV := ⟨[⟨.a, some (configurableInit callHere)⟩, ⟨.b, some (configurableInit one)⟩], .none⟩

/-- The default of `a` runs `f`, which reads `b` before `b` has its value. -/
theorem cfgCall_reads_unassigned : ReadsUnassigned κCfg cfgCall.toC (initStart κCfg) :=
  ⟨_, Or.inl ⟨by decide, Or.inl ⟨by decide, Or.inr ⟨_, ⟨rfl, rfl⟩, Or.inl (Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩,
    ⟨Or.inr ⟨rfl, .b, ⟨(fun h => by cases h), (fun h => by cases h)⟩, (fun h => by cases h)⟩, rfl⟩⟩))⟩⟩⟩⟩

/-- `a` and `b` are ordinary module variables. -/
def κAnn : EV → VarKind
  | .t => .annotation
  | _ => .module

/-- `int b = 1; @info {code: f()} type T record {};`, where `f` returns `b`: the annotation value runs first. -/
def annCall : InitUnit EV := ⟨[⟨.t, some callHere⟩, ⟨.b, some one⟩, ⟨.a, some one⟩], .none⟩

/-- The annotation value runs `f`, which reads `b` before `b` has its value. -/
theorem annCall_reads_unassigned : ReadsUnassigned κAnn annCall.toC (initStart κAnn) :=
  ⟨_, Or.inl ⟨by decide, Or.inl ⟨by decide, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩,
    ⟨Or.inr ⟨rfl, .b, ⟨(fun h => by cases h), (fun h => by cases h)⟩, (fun h => by cases h)⟩, rfl⟩⟩)⟩⟩⟩

/-- So the check rejects both modules, in written order and in every order. -/
theorem cfgCall_not_checked : ¬ CheckedInit κCfg cfgCall :=
  fun h => init_no_unassigned_read _ _ _ (sub_refl _) h cfgCall_reads_unassigned

theorem annCall_not_checked : ¬ CheckedInit κAnn annCall :=
  fun h => init_no_unassigned_read _ _ _ (sub_refl _) h annCall_reads_unassigned

/-- The order of `cfgCall` as it is written is valid: the default of `a` reads no configurable directly. -/
theorem cfgCall_not_twoStage : ¬ TwoStage κCfg cfgCall :=
  fun h => (twoStage_sound _ _ h cfgCall.decls ⟨List.Perm.refl _,
    (fun _ h _ hw => by cases h; simp [SortEdge, configurableInit, callHere] at hw),
    (fun _ h _ hw => by cases h; simp [SortEdge, configurableInit, one] at hw), trivial⟩ _ (sub_refl _)).1
    cfgCall_reads_unassigned

/-- The order that runs the annotation value first is valid too, and it is the one the compiler picks. -/
theorem annCall_not_twoStage : ¬ TwoStage κAnn annCall :=
  fun h => (twoStage_sound _ _ h annCall.decls ⟨List.Perm.refl _,
    (fun _ h _ hw => by cases h; simp [SortEdge, callHere] at hw),
    (fun _ h _ hw => by cases h; simp [SortEdge, one] at hw),
    (fun _ h _ hw => by cases h; simp [SortEdge, one] at hw), trivial⟩ _ (sub_refl _)).1
    annCall_reads_unassigned

theorem one_ok (s : VSet EV) : Checked (rdOf κAnn) one s ∧ ∀ s, Fx one s .ret = univ :=
  ⟨fun t ht => by simp [one, Unchanged.target] at ht, fun s => by simp [one, Fx, Fs.leave, Unchanged.target]⟩

/-- `@info {code: b} type T record {}; int b = 1; int a = (T.@info ?: {code: 0}).code;`. -/
def annDirect : InitUnit EV := ⟨[⟨.t, some (.moduleRef .b)⟩, ⟨.b, some one⟩, ⟨.a, some (.moduleRef .t)⟩], .none⟩

/-- **Direct reads are accepted, in any written order.** The annotation value names `b`, and `a` names the
annotation, so every valid order runs `b`, then the annotation value, then `a`. -/
theorem annDirect_twoStage : TwoStage κAnn annDirect := by
  refine ⟨?_, trivial, ?_, ?_⟩
  · intro d hd e he
    simp [annDirect] at hd
    rcases hd with rfl | rfl | rfl <;> cases he
    · exact ⟨Or.inr ⟨List.mem_cons_of_mem _ List.mem_cons_self, rfl⟩, fun _ => rfl⟩
    · exact one_ok _
    · exact ⟨Or.inr ⟨List.mem_cons_self, rfl⟩, fun _ => rfl⟩
  · intro v _
    refine Or.inr ?_
    cases v with
    | a => exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ List.mem_cons_self)
    | b => exact List.mem_cons_of_mem _ List.mem_cons_self
    | t => exact List.mem_cons_self
  · intro v _; trivial

/-- `int a = (u.@info ?: {code: 0}).code;`, where `u` is a typedesc value of another module: it reads the annotation
value of whatever type `u` holds. -/
def viaTypedesc : C EV := .operation .annotAccessValueExpr .none

/-- It can read the annotation value `t` before it is evaluated. -/
theorem viaTypedesc_reads_unassigned : ReadsUnassigned κAnn viaTypedesc (initStart κAnn) :=
  ⟨_, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨Or.inr ⟨rfl, .t, rfl, (fun h => by cases h)⟩, rfl⟩⟩)⟩

/-- So the check rejects it there. -/
theorem viaTypedesc_not_checked : ¬ Checked (rdOf κAnn) viaTypedesc (initStart κAnn) :=
  fun h => no_unassigned_read _ _ _ (sub_refl _) h viaTypedesc_reads_unassigned

/-- It is accepted once the annotation values are evaluated, whatever the other variables: in `init`, for
instance, where `a` and `b` may still have no value. -/
theorem viaTypedesc_checked : Checked (rdOf κAnn) viaTypedesc (ofList [.t]) :=
  ⟨trivial, fun t ht v hv => by
    cases ht
    cases v with
    | t => exact List.mem_cons_self
    | a => cases hv
    | b => cases hv⟩

/-! ### The alternative: annotation values last

If the compiler evaluated the annotation values after every initializer, and reading one before it is evaluated is
not counted as an unassigned read (the access gives `()`, which its type always allows), an annotation value is an
expression that runs at the start of `init`. The two-stage rule covers that as it is. -/

/-- The annotation values `vals` in order, and then the body of `init`. -/
def evalFirst : List (C V) → C V → C V
  | [], body => body
  | e :: es, body => .sequence e (evalFirst es body)

/-- **Annotation values that run after every initializer start from `stage2Set`.** -/
theorem annotationsLast_sound {W : Type} (κ : W → VarKind) (decls : List (Decl W)) (vals : List (C W)) (body : C W)
    (hc : TwoStage κ ⟨decls, evalFirst vals body⟩) (ds : List (Decl W))
    (hds : ValidOrder ⟨decls, evalFirst vals body⟩ ds) (x : VSet W) (hx : initStart κ ⊆ x) :
    ¬ ReadsUnassigned κ (runAll ds (evalFirst vals body)) x :=
  (twoStage_sound κ _ hc ds hds x hx).1

/-- No annotation variable: `t` is a variable of another module here. -/
def κLast : EV → VarKind
  | .t => .external
  | _ => .module

/-- `int a = 1; int b = 1; @info {code: f()} type T record {};`, with the annotation values last. -/
def annLast : InitUnit EV := ⟨[⟨.a, some one⟩, ⟨.b, some one⟩], evalFirst [callHere] .none⟩

/-- The rule then accepts an annotation value that calls a function of this module, when every variable of the
module has an initializer. -/
theorem annLast_twoStage : TwoStage κLast annLast := by
  have hall : ∀ v : EV, κLast v ≠ .local → v ∈ stage2Set κLast annLast := by
    intro v _
    cases v with
    | a => exact Or.inr List.mem_cons_self
    | b => exact Or.inr (List.mem_cons_of_mem _ List.mem_cons_self)
    | t => exact Or.inl rfl
  refine ⟨?_, ⟨⟨trivial, fun t ht v hv => by cases ht; exact hall v hv.1⟩, trivial⟩, ?_, ?_⟩
  · intro d hd e he
    simp [annLast] at hd
    rcases hd with rfl | rfl <;> cases he <;>
      exact ⟨fun t ht => by simp [one, Unchanged.target] at ht, (one_ok univ).2⟩
  · intro v hv
    exact Fx_ext annLast.body _ .normal v (hall v (by cases v <;> simp [κLast] ))
  · intro v hv
    exact Fx_ext annLast.body _ .ret v (hall v (by cases v <;> simp [κLast] ))

/-- `int a = 1; int b; @info {code: f()} type T record {}; function init() { b = 1; }`, annotation values last. -/
def annLastPending : InitUnit EV := ⟨[⟨.a, some one⟩, ⟨.b, none⟩], evalFirst [callHere] (.moduleAssign .b one)⟩

/-- A variable that `init` assigns still has no value there, so the rule rejects this one. -/
theorem annLastPending_not_twoStage : ¬ TwoStage κLast annLastPending := by
  intro h
  rcases h.2.1.1.2 .here rfl .b ⟨(fun h => by cases h), (fun h => by cases h)⟩ with h | h
  · cases h
  · exact absurd (List.mem_singleton.mp h) (by decide)

end EntryExample

end DA
