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
# Expressions that never complete

```ballerina
int x;
if c {
    x = 1;
} else {
    check error("stop");
}
return x;
```

A `check` of an operand that is always an error, and a call of a function that returns `never`, have the static
type `never` and no run that completes. So `return x` runs only after `x = 1`. `G` has no such run for `neverExpr`,
and the rule gives the universal set where the expression would complete.
-/

namespace DA

open VSet

namespace NeverExample

/-- The only variable, `x`. -/
abbrev x : Unit := ()

/-- `x` is a local variable, so no other code reads it. -/
def κL : Unit → VarKind := fun _ => .local

/-- No variable. -/
def empty : VSet Unit := fun _ => False

/-- A condition that can be true or false. -/
def cond : C Unit := .unchanged .literal

/-- `{ x = 1; }` -/
def assign : C Unit := .localAssign x (.unchanged .literal)

/-- `error("stop")` -/
def anError : C Unit := .operation .errorConstructorExpr (.unchanged .literal)

/-- `check error("stop");`, which always fails. -/
def stopCheck : C Unit := .wrapper .checkingStmt (.neverExpr (.checkExpr anError))

/-- `fatal();`, where `fatal` is a function of this module that returns `never`. -/
def stopCall : C Unit := .wrapper .callStmt (.neverExpr (.operation .functionCallHere .none))

/-- `if c { x = 1; } else { stop }` -/
def branch (stop : C Unit) : C Unit := .ifElseStmt cond assign stop

/-- `int x; if c { x = 1; } else { stop } return x;` -/
def program (stop : C Unit) : C Unit :=
  .localNoInitVarDeclStmt x (.sequence (branch stop) (.returnStmt (.localRef x)))

theorem empty_diff : (empty \ ofList [x]) = empty :=
  funext fun _ => propext ⟨fun h => h.1, fun h => h.elim⟩

/-- **The program is safe at runtime, whatever the rule says.** If `stop` has no run that completes, and reads no
variable that has no value, then no run of the program reads `x` with no value. The proof is about `G` alone. -/
theorem program_safe (κ : Unit → VarKind) (stop : C Unit) (hn : ∀ y, ¬ G κ stop empty y)
    (hs : Safe (Gx κ stop empty)) : ¬ ReadsUnassigned κ (program stop) empty := by
  rintro ⟨z, hz⟩
  refine Safe.restore [x] empty (R := Gx κ (.sequence (branch stop) (.returnStmt (.localRef x)))
    (empty \ ofList [x])) ?_ z hz
  rw [empty_diff]
  refine Safe.bind (Safe.bind (Safe.leave _ (by decide)) fun y hy => ?_) fun y hy => ?_
  · rw [hy.2]
    exact Safe.join (Safe.guard fun _ => Safe.bind (Safe.leave _ (by decide)) fun _ _ => Safe.leave _ (by decide))
      (Safe.guard fun _ => hs)
  · refine Safe.bind (Safe.read ?_) fun _ _ => Safe.returns _
    obtain ⟨y₁, hy₁, h⟩ := (G_ifElse cond assign stop empty y rfl).mp hy
    rcases h with (⟨hne, _⟩ | ⟨_, _, h⟩) | h
    · exact absurd rfl hne
    · rw [h.2]; exact Or.inr (List.mem_singleton.mpr rfl)
    · rw [hy₁.2] at h; exact (hn y h).elim

theorem anError_safe (κ : Unit → VarKind) : Safe (Gx κ anError empty) := Safe.op (Safe.leave _ (by decide))

/-- No run of the program with `check error("stop")` reads `x` with no value. -/
theorem stopCheck_safe (κ : Unit → VarKind) : ¬ ReadsUnassigned κ (program stopCheck) empty :=
  program_safe κ stopCheck (fun _ h => h.1 rfl) (Safe.never (Safe.check (anError_safe κ)))

/-- No run of the program with `fatal()` reads `x` with no value. -/
theorem stopCall_safe : ¬ ReadsUnassigned κL (program stopCall) empty :=
  program_safe κL stopCall (fun _ h => h.1 rfl)
    (Safe.never (Safe.op (Safe.bind (Safe.leave _ (by decide)) fun _ _ => Safe.readsAny fun _ h => (h.1 rfl).elim)))

/-- **The check accepts the program with `check error("stop")`.** -/
theorem stopCheck_checked : Checked (rdOf κL) (program stopCheck) empty := by
  refine ⟨⟨fun t ht => by simp [Unchanged.target] at ht, fun t ht => by simp [Unchanged.target] at ht,
    ⟨fun t ht => by simp [Unchanged.target] at ht, fun t ht => by simp [Operation.target] at ht⟩⟩, ?_⟩
  exact ⟨Or.inr (List.mem_singleton.mpr rfl), trivial⟩

/-- **The check accepts the program with `fatal()`.** -/
theorem stopCall_checked : Checked (rdOf κL) (program stopCall) empty := by
  refine ⟨⟨fun t ht => by simp [Unchanged.target] at ht, fun t ht => by simp [Unchanged.target] at ht,
    ⟨trivial, fun t ht v hv => ?_⟩⟩, ?_⟩
  · cases ht; exact (hv.1 rfl).elim
  · exact ⟨Or.inr (List.mem_singleton.mpr rfl), trivial⟩

/-- `check g();`, where `g` returns `error?`: the same `check`, of an operand that need not be an error. -/
def mayStop : C Unit := .wrapper .checkingStmt (.checkExpr (.operation .functionCallHere .none))

/-- When `g` returns nil the `check` completes, and the program reads `x` with no value. -/
theorem mayStop_reads_unassigned : ReadsUnassigned κL (program mayStop) empty := by
  refine ⟨_, empty, ?_, rfl⟩
  show Gx κL (.sequence (branch mayStop) (.returnStmt (.localRef x))) (empty \ ofList [x]) .unassignedRead empty
  rw [empty_diff]
  refine Or.inr ⟨empty, ?_, Or.inl ⟨by decide, Or.inr ⟨rfl, id⟩, rfl⟩⟩
  exact (G_ifElse cond assign mayStop empty empty rfl).mpr
    ⟨empty, ⟨rfl, rfl⟩, Or.inr (Or.inl (Or.inl (Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl rfl, rfl⟩)))⟩

/-- So the check rejects it: only an expression of static type `never` is a `neverExpr`. -/
theorem mayStop_not_checked : ¬ Checked (rdOf κL) (program mayStop) empty :=
  fun h => no_unassigned_read _ empty empty (sub_refl _) h mayStop_reads_unassigned

/-- `int x; error e = trap fatal(); return x;` -/
def trapped : C Unit :=
  .localNoInitVarDeclStmt x (.sequence (.trapExpr stopCall) (.returnStmt (.localRef x)))

/-- **`trap` completes when its expression panics.** `fatal()` never completes, but `trap fatal()` does, and the
program reads `x` with no value. -/
theorem trapped_reads_unassigned : ReadsUnassigned κL trapped empty := by
  refine ⟨_, empty, ?_, rfl⟩
  show Gx κL (.sequence (.trapExpr stopCall) (.returnStmt (.localRef x))) (empty \ ofList [x]) .unassignedRead empty
  rw [empty_diff]
  exact Or.inr ⟨empty, Or.inr ⟨empty, ⟨by decide, Or.inr ⟨rfl, Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl rfl, rfl⟩⟩⟩,
    rfl, rfl⟩, Or.inl ⟨by decide, Or.inr ⟨rfl, id⟩, rfl⟩⟩

/-- So the check rejects it: the universal set is only where `fatal()` would complete, not where it panics. -/
theorem trapped_not_checked : ¬ Checked (rdOf κL) trapped empty :=
  fun h => no_unassigned_read _ empty empty (sub_refl _) h trapped_reads_unassigned

/-- `int x; items/*.get(fatal()); return x;` -/
def stepped : C Unit :=
  .localNoInitVarDeclStmt x (.sequence
    (.xmlStepExpr (.unchanged .literal) (.operation .functionCallImported stopCall)) (.returnStmt (.localRef x)))

/-- **An XML step completes when there is no item.** `fatal()` never completes, but it runs once for each item, so the
step completes when `items` is empty, and the program reads `x` with no value. -/
theorem stepped_reads_unassigned : ReadsUnassigned κL stepped empty := by
  refine ⟨_, empty, ?_, rfl⟩
  show Gx κL (.sequence _ (.returnStmt (.localRef x))) (empty \ ofList [x]) .unassignedRead empty
  rw [empty_diff]
  exact Or.inr ⟨empty, Or.inr ⟨empty, ⟨rfl, rfl⟩, Gs.loop.done (by decide) ⟨rfl, rfl⟩⟩,
    Or.inl ⟨by decide, Or.inr ⟨rfl, id⟩, rfl⟩⟩

/-- So the check rejects it. -/
theorem stepped_not_checked : ¬ Checked (rdOf κL) stepped empty :=
  fun h => no_unassigned_read _ empty empty (sub_refl _) h stepped_reads_unassigned

/-- `int x; from var _ in items where fatal() collect x;`. The `collect` clause runs once, whatever the members. -/
def collected : C Unit :=
  .localNoInitVarDeclStmt x (.sequence
    (.fromClause [] (.unchanged .literal) (.whereClause stopCall .none)) (.operation .collectClause (.localRef x)))

/-- **A `collect` clause runs even when there is no member**, or none that the clauses before it let through. `fatal()`
never completes, but it does not run when `items` is empty, and the clause reads `x` with no value. The same holds for
a `limit` clause. -/
theorem collected_reads_unassigned : ReadsUnassigned κL collected empty := by
  refine ⟨_, empty, ?_, rfl⟩
  show Gx κL (.sequence _ (.operation .collectClause (.localRef x))) (empty \ ofList [x]) .unassignedRead empty
  rw [empty_diff]
  exact Or.inr ⟨empty, Or.inr ⟨empty, ⟨rfl, rfl⟩, Gs.loop.done (by decide) ⟨Or.inl rfl, rfl⟩⟩,
    Or.inl ⟨Or.inr ⟨rfl, id⟩, rfl⟩⟩

/-- So the check rejects it. -/
theorem collected_not_checked : ¬ Checked (rdOf κL) collected empty :=
  fun h => no_unassigned_read _ empty empty (sub_refl _) h collected_reads_unassigned

/-- `int x; from var _ in items join var _ in fatal() on x equals 1`. -/
def joinedOn : C Unit :=
  .localNoInitVarDeclStmt x (.fromClause [] (.unchanged .literal)
    (.joinClause [] (.sequence (.localRef x) stopCall) (.unchanged .literal) .none))

/-- The compiler evaluates what follows `on` before the collection, so the program reads `x` with no value although
the collection never completes, and the check rejects it. -/
theorem joinedOn_not_checked : ¬ Checked (rdOf κL) joinedOn empty := by
  intro h
  rcases h.2.1.1 with h | h
  · exact h.1.1
  · cases h

/-- `int x; from var _ in items outer join var _ in items on 1 equals fatal() select x`. -/
def joinedOuter : C Unit :=
  .localNoInitVarDeclStmt x (.fromClause [] (.unchanged .literal)
    (.joinClause [] (.sequence (.unchanged .literal) (.unchanged .literal))
      (.nilConditionalExpr .none stopCall) (.operation .selectClause (.localRef x))))

/-- The clauses after an outer join run for a member that matches nothing, even if the joined collection is empty and
`fatal()` never runs, so the check rejects the program. -/
theorem joinedOuter_not_checked : ¬ Checked (rdOf κL) joinedOuter empty := by
  intro h
  rcases h.2.2.2.1.2 with h | h
  · rcases h.1 with h | h
    · exact h.1.1
    · cases h
  · cases h

end NeverExample

/-- **What the compiler must guarantee.** If `e` has no run that completes, then `neverExpr e` has exactly the runs
of `e`, so calling it a `neverExpr` changes nothing about the program. The compiler takes this from the static type
`never`: no value has that type, so an expression of that type cannot complete with one. -/
theorem neverExpr_exact {V : Type} (κ : V → VarKind) (e : C V) (x : VSet V) (h : ∀ y, ¬ G κ e x y) :
    Gx κ (.neverExpr e) x = Gx κ e x :=
  funext fun ex => funext fun y => propext
    ⟨fun hy => hy.2, fun hy => ⟨fun he => by subst he; exact h y hy, hy⟩⟩

/-- **The rule is unsound for an expression that completes.** There is an expression, and a run of it that
completes, where the rule for `neverExpr` gives a variable that has no value at the end. So the theorems hold for a
program only if every expression the compiler makes a `neverExpr` never completes. -/
theorem neverRule_unsound :
    ∃ (e : C Unit) (s x y : VSet Unit), s ⊆ x ∧ G NeverExample.κL e x y ∧ ¬ F (.neverExpr e) s ⊆ y :=
  ⟨NeverExample.cond, NeverExample.empty, NeverExample.empty, NeverExample.empty, sub_refl _, ⟨rfl, rfl⟩,
    fun h => h NeverExample.x trivial⟩

/-! ## Initialization that never completes

The module and class rules require every variable where `init` completes or returns. Where it does neither, there is
nothing to require: the module does not start, or `new` gives no object. -/

namespace NeverInitExample

/-- The module's one variable, `b`. -/
abbrev b : Unit := ()

/-- `b` is a variable of this module. -/
def κM : Unit → VarKind := fun _ => .module

/-- `b` is a field, for the class examples. -/
def κF : Unit → VarKind := fun _ => .field

/-- No variable has a value. -/
def empty : VSet Unit := fun _ => False

theorem initStart_empty : initStart κM = empty :=
  funext fun _ => propext ⟨fun h => by rcases h with h | h <;> (cases h), fun h => h.elim⟩

theorem fieldStart_empty : fieldStart κF = empty :=
  funext fun _ => propext ⟨fun h => h.2 rfl, fun h => h.elim⟩

theorem literal_ok (rd : Defined → VSet Unit) (s : VSet Unit) : Checked rd (.unchanged .literal) s :=
  fun t ht => by simp [Unchanged.target] at ht

theorem stopCheck_ok (rd : Defined → VSet Unit) (s : VSet Unit) : Checked rd NeverExample.stopCheck s :=
  ⟨literal_ok rd s, fun t ht => by simp [Operation.target] at ht⟩

/-- `int b; function init() returns error? { if c { b = 1; } else { check error("i"); } }` -/
def viaStop : InitUnit Unit :=
  ⟨[⟨b, none⟩], .ifElseStmt NeverExample.cond (.moduleAssign b (.unchanged .literal)) NeverExample.stopCheck⟩

/-- **The check accepts it.** `init` completes only where it assigned `b`. By `init_assigns_all`, `b` has a value in
every module that starts. -/
theorem viaStop_checked : CheckedInit κM viaStop := by
  refine ⟨⟨trivial, literal_ok _ _, literal_ok _ _, stopCheck_ok _ _⟩, ?_, ?_⟩
  · intro v _; exact ⟨Or.inr (List.mem_singleton.mpr rfl), trivial⟩
  · intro v _
    simp [viaStop, InitUnit.toC, runAll, Decl.run, Fx, Fs.bind, Fs.leave, Fs.meet, Fs.never, Fs.check, Fs.op,
      NeverExample.cond, NeverExample.stopCheck, NeverExample.anError, Unchanged.target, Operation.target]
    repeat' constructor

/-- It has a run that completes, so `viaStop_checked` is not about a module that never starts. -/
theorem viaStop_completes : ∃ y, G κM viaStop.toC empty y ∧ b ∈ y :=
  ⟨empty ∪ ofList [b], Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inl ⟨by decide,
    Or.inr ⟨empty, ⟨rfl, rfl⟩, rfl, rfl⟩⟩⟩⟩, Or.inr (List.mem_singleton.mpr rfl)⟩

/-- `int b; function init() returns error? { check error("i"); }` -/
def neverStarts : InitUnit Unit := ⟨[⟨b, none⟩], NeverExample.stopCheck⟩

/-- **The check accepts an `init` that assigns nothing and always fails.** -/
theorem neverStarts_checked : CheckedInit κM neverStarts := by
  refine ⟨⟨trivial, stopCheck_ok _ _⟩, fun _ _ => trivial, ?_⟩
  intro v _
  simp [neverStarts, InitUnit.toC, runAll, Decl.run, Fx, Fs.bind, Fs.leave, Fs.never, Fs.check, Fs.op,
    NeverExample.stopCheck, NeverExample.anError, Unchanged.target, Operation.target]
  repeat' constructor

/-- **The module does not start.** `init` neither completes nor returns, whatever has a value before it.
`body_safe_after_init` is about a body that runs from where initialization ended, and here it ended nowhere. Code
that `init` itself runs or starts, on this strand or another, is checked where it is started. -/
theorem neverStarts_never_ends (x y : VSet Unit) :
    ¬ (G κM neverStarts.toC x y ∨ Gx κM neverStarts.toC x .ret y) := by
  rintro ((⟨hne, _⟩ | ⟨_, _, h⟩) | (⟨_, h⟩ | ⟨_, _, h⟩))
  · exact hne rfl
  · exact h.1 rfl
  · exact absurd h.1 (by decide)
  · rcases h.2 with (h | h) | h
    · exact absurd h.1 (by decide)
    · exact absurd h.1 (by decide)
    · exact absurd h.1 (by decide)

/-- `int b; function init() { if c { b = 1; } else { fatal(); } }`, where `fatal` is a function of this module that
returns `never`. -/
def viaFatal : InitUnit Unit :=
  ⟨[⟨b, none⟩], .ifElseStmt NeverExample.cond (.moduleAssign b (.unchanged .literal)) NeverExample.stopCall⟩

/-- A function that never completes may still read a variable before it panics: `fatal` may read `b`. -/
theorem viaFatal_reads_unassigned : ReadsUnassigned κM viaFatal.toC empty :=
  ⟨empty, Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inr ⟨by decide, by decide,
    Or.inl (Or.inr ⟨empty, ⟨rfl, rfl⟩, Or.inr ⟨rfl, b, ⟨(fun h => by cases h), (fun h => by cases h)⟩, id⟩, rfl⟩)⟩⟩⟩⟩

/-- So the check still rejects it, as it does any call of a function of this module before `b` has a value. -/
theorem viaFatal_not_checked : ¬ CheckedInit κM viaFatal := fun h =>
  init_no_unassigned_read κM viaFatal empty (initStart_empty ▸ sub_refl _) h viaFatal_reads_unassigned

/-- `class C { int b; function init() returns error? { if c { self.b = 1; } else { check error("i"); } } }` -/
def classStop : ClassUnit Unit :=
  ⟨[⟨b, none⟩], [], .ifElseStmt NeverExample.cond (.fieldAssign b (.unchanged .literal)) NeverExample.stopCheck⟩

/-- **The check for class init accepts it too**, and by `class_assigns_all` every object that is built has `b`. -/
theorem classStop_checked : CheckedClass κF classStop := by
  refine ⟨⟨trivial, trivial, literal_ok _ _, literal_ok _ _, stopCheck_ok _ _⟩, ?_, ?_⟩
  · intro v _
    exact Or.inl ⟨⟨Or.inr (List.mem_singleton.mpr rfl), trivial⟩, fun h => by cases h⟩
  · intro v _
    simp [classStop, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField, Fx, Fs.bind, Fs.leave, Fs.meet,
      Fs.never, Fs.check, Fs.op, Fs.restore, NeverExample.cond, NeverExample.stopCheck, NeverExample.anError,
      Unchanged.target, Operation.target]
    repeat' constructor
    all_goals exact fun h => by cases h

end NeverInitExample

end DA
