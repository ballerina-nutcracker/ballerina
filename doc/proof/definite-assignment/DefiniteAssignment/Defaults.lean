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
# Default expressions

A default expression must never read a variable that has no value. There are two kinds.

A parameter's default runs when a call leaves the parameter out, before the body, and can read the parameters
before it. A function's parameters run as a construct in order: a parameter without a default is assigned by the
caller, and a parameter with one is assigned either by the caller or by its default, which `G` has as the two
branches of an `if-else`. The body follows. The whole is checked like a function body, from the starting set
without the parameters.

A record field's default runs whenever a value of the record type is built without that field: in a function
body, or while a module initializes. The proposed rule checks it from the set that module initialization starts
from, so it holds wherever it runs, and lets it call only what imported modules define.
-/

namespace DA

open VSet

variable {V : Type} {κ : V → VarKind}

/-- A parameter, with its default if it has one. -/
structure Param (V : Type) where
  /-- The parameter. -/
  v : V
  /-- Its default expression, or `none`. -/
  default : Option (C V)

/-- What a parameter does when the function is called: the caller gives it a value, or its default does. -/
def Param.run : Param V → C V
  | ⟨p, none⟩ => .localAssign p .none
  | ⟨p, some e⟩ => .ifElseStmt .none (.localAssign p .none) (.localAssign p e)

/-- The parameters in order, then `body`. -/
def paramsRun : List (Param V) → C V → C V
  | [], body => body
  | p :: ps, body => .sequence p.run (paramsRun ps body)

/-- **The check for a function with defaults.** The defaults and the body are checked in order from `s`, the set
for the body, without the parameters. -/
def CheckedFn (κ : V → VarKind) (ps : List (Param V)) (body : C V) (s : VSet V) : Prop :=
  Checked (rdOf κ) (paramsRun ps body) (s \ ofList (ps.map (·.v)))

/-- **Parameter defaults read only assigned variables.** If the function passes the check, no call of it, with
or without the defaults, reads a variable that has no value, in a default or in the body. -/
theorem fn_no_unassigned_read (ps : List (Param V)) (body : C V) (s x : VSet V)
    (h : s \ ofList (ps.map (·.v)) ⊆ x) (hc : CheckedFn κ ps body s) :
    ¬ ReadsUnassigned κ (paramsRun ps body) x :=
  no_unassigned_read _ _ x h hc

/-- **The proposed rule for a record field's default.** `e` calls only what imported modules define, and passes
the check that takes code of this module to read nothing, from `s` without the module's variables `ms`. `s` is
the set for a function body of the module. Like the imports-only rule for module init, the restriction is what
lets the check leave out what code of this module reads. -/
def RecordDefaultOk (κ : V → VarKind) (ms : List V) (e : C V) (s : VSet V) : Prop :=
  ImportsOnly e ∧ Checked (noHere (rdOf κ)) e (s \ ofList ms)

/-- **A record field's default is safe wherever it runs.** If it passes the proposed rule, it reads no variable
that has no value at any point where the variables of `s` other than the module's have a value: during module
initialization, and after it. The proof uses the restriction, through `checked_of_importsOnly`. -/
theorem recordDefault_safe (ms : List V) (e : C V) (s x : VSet V) (h : s \ ofList ms ⊆ x)
    (hc : RecordDefaultOk κ ms e s) : ¬ ReadsUnassigned κ e x :=
  no_unassigned_read e _ x h (checked_of_importsOnly (rdOf κ) e _ hc.1 hc.2)

/-- `c` is an expression that refers to no variable, no function of this module, and runs no code: literals, and operators, constructors and
records with constant defaults over them. A reference to a `const` is the literal it stands for. Every constant
expression has this form. -/
def ReadsNothing : C V → Prop
  | .none => True
  | .sequence first rest => ReadsNothing first ∧ ReadsNothing rest
  | .unchanged p => p.target = none
  | .wrapper _ part => ReadsNothing part
  | .operation p parts => p.target = none ∧ ReadsNothing parts
  | .logicalExpr a b => ReadsNothing a ∧ ReadsNothing b
  | .nilConditionalExpr a b => ReadsNothing a ∧ ReadsNothing b
  | .ternaryConditionalExpr c a b => ReadsNothing c ∧ ReadsNothing a ∧ ReadsNothing b
  | _ => False

/-- Such an expression passes the check from every set, whatever code of any module may read. -/
theorem readsNothing_checked (rd : Defined → VSet V) (c : C V) : ReadsNothing c → ∀ s, Checked rd c s := by
  induction c <;> intro h s
  case unchanged p => intro t ht; have h' : p.target = none := h; rw [h'] at ht; cases ht
  case operation p parts ih => exact ⟨ih h.2 s, fun t ht => by rw [h.1] at ht; cases ht⟩
  all_goals simp_all [ReadsNothing, Checked]

/-- **A constant default reads nothing**, wherever the record is built. This is why `recordConstDefaults` has no
target: `G` does not run defaults, and running these would add no read. -/
theorem readsNothing_safe (c : C V) (h : ReadsNothing c) (x : VSet V) : ¬ ReadsUnassigned κ c x :=
  no_unassigned_read c x x (sub_refl _) (readsNothing_checked _ c h x)

namespace DefaultExample

/-- The default `{}` of a field `Inner inner = {};` reads nothing when the defaults of `Inner` are constant, and is
not known to when one of them is not: a constant default is decided through the records it builds. -/
theorem nestedDefault : ReadsNothing (.operation .recordConstDefaults .none : C V) ∧
    ¬ ReadsNothing (.operation .recordHereWithDefaults .none : C V) :=
  ⟨⟨rfl, trivial⟩, fun h => by cases h.1⟩

/-- Two parameters. -/
inductive PV where
  | a
  | b
  deriving DecidableEq

/-- No variable. -/
def empty : VSet PV := fun _ => False

/-- `function f(int a, int b = a) {}` -/
def earlier : List (Param PV) := [⟨.a, none⟩, ⟨.b, some (.localRef .a)⟩]

/-- `function f(int b = a, int a = 1) {}`: the default reads a later parameter. -/
def later : List (Param PV) := [⟨.b, some (.localRef .a)⟩, ⟨.a, some (.unchanged .literal)⟩]

/-- A default can read an earlier parameter. -/
theorem earlier_checked (κ : PV → VarKind) : CheckedFn κ earlier .none empty := by
  refine ⟨trivial, ⟨trivial, trivial, ?_⟩, trivial⟩
  exact Or.inr (List.mem_singleton.mpr rfl)

/-- When `b` takes its default, it reads `a` before `a` has a value. -/
theorem later_reads_unassigned (κ : PV → VarKind) : ReadsUnassigned κ (paramsRun later .none) (empty \ ofList (later.map (·.v))) :=
  ⟨_, Or.inl ⟨by decide, Or.inr ⟨_, ⟨rfl, rfl⟩, Or.inr ⟨by decide,
    Or.inl ⟨by decide, ⟨Or.inr ⟨rfl, fun h => h.1⟩, rfl⟩⟩⟩⟩⟩⟩

/-- So the check rejects a default that reads a later parameter. -/
theorem later_not_checked (κ : PV → VarKind) : ¬ CheckedFn κ later .none empty :=
  fun h => fn_no_unassigned_read later .none empty _ (sub_refl _) h (later_reads_unassigned κ)

/-- Every parameter is a variable of the module here, for the record default example. -/
def κR : PV → VarKind := fun _ => .module

/-- **The record default rule needs its restriction.** Without it, the check that takes code of this module to read
nothing accepts the default `f()`, where `f` is defined in this module, from a set without the module's
variables, and the call has a run that reads `a` with no value. -/
theorem recordDefault_needs_importsOnly :
    Checked (noHere (rdOf κR)) (.operation .functionCallHere .none) (univ \ ofList [PV.a, PV.b]) ∧
      ReadsUnassigned κR (.operation .functionCallHere .none) (univ \ ofList [PV.a, PV.b]) :=
  ⟨⟨trivial, fun t ht v hv => by cases ht; exact hv.elim⟩,
    ⟨_, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨Or.inr ⟨rfl, .a, ⟨(fun h => by cases h), (fun h => by cases h)⟩,
      fun h => h.2 List.mem_cons_self⟩, rfl⟩⟩)⟩⟩

end DefaultExample

end DA
