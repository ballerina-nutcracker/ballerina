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
import DefiniteAssignment.Constructs

/-!
# Soundness of F

`F_sound` is the statement: for every construct `c`, any variable in the result of `F` is in all the sets of `G`.
It is proved by induction on `c`, so it holds for every construct the grammar can build.
-/

namespace DA

open VSet

variable {V : Type} {κ : V → VarKind}

/-- No variable is dropped: whichever way the construct is left, and in the failure set. -/
theorem Fx_and_failureSet_ext (c : C V) : (∀ s, Ext s (Fx c s)) ∧ ∀ s, s ⊆ failureSet c s := by
  induction c with
  | none =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.leave .normal s
    · intro s; exact sub_refl s
  | sequence first rest ih₁ ih₂ =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ih₁.1 s) (ih₂.1 _)
    · intro s; exact sub_firstOf (ih₁.1 s) (ih₁.2 s) (sub_trans (ih₁.1 s .normal) (ih₂.2 _))
  | unchanged p =>
    refine ⟨?_, ?_⟩
    · intro s
      show Ext s (match p.target with | some _ => Fs.read s | none => Fs.leave .normal s)
      split
      · exact Ext.read s
      · exact Ext.leave .normal s
    · intro s; exact sub_refl s
  | localRef v =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.read s
    · intro s; exact sub_refl s
  | moduleRef v =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.read s
    · intro s; exact sub_refl s
  | fieldRef v =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.read s
    · intro s; exact sub_refl s
  | selfRef =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.read s
    · intro s; exact sub_refl s
  | externalRef v =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.read s
    · intro s; exact sub_refl s
  | configurableRef v =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.read s
    · intro s; exact sub_refl s
  | deferred p vs body ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.later (Ext.bound vs (ih.1 _))
    · intro s; exact sub_refl s
  | wrapper p part ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact ih.1 s
    · intro s; exact ih.2 s
  | operation p parts ih =>
    refine ⟨?_, ?_⟩
    · intro s
      show Ext s (match p.target with
        | some _ => ((Fx parts s).bind .normal Fs.read).op | none => (Fx parts s).op)
      split
      · exact Ext.op (Ext.bind .normal (ih.1 s) (Ext.read _))
      · exact Ext.op (ih.1 s)
    · intro s; exact ih.2 s
  | letExpr vs value body ihv ihb =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.restore vs (Ext.bind .normal (ihv.1 _) (Ext.mono (sub_union_left _ _) (ihb.1 _)))
    · intro s; exact sub_restore vs (sub_firstOf (ihv.1 _) (ihv.2 _) (sub_trans (ihv.1 _ .normal) (sub_trans
          (sub_union_left _ _) (ihb.2 _))))
  | logicalExpr a b iha ihb =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (iha.1 s) (Ext.optional (sub_refl _) (ihb.1 _))
    · intro s; exact sub_firstOf (iha.1 s) (iha.2 s) (sub_trans (iha.1 s .normal) (sub_inter (ihb.2 _) (sub_refl _)))
  | nilConditionalExpr a b iha ihb =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (iha.1 s) (Ext.optional (sub_refl _) (ihb.1 _))
    · intro s; exact sub_firstOf (iha.1 s) (iha.2 s) (sub_trans (iha.1 s .normal) (sub_inter (ihb.2 _) (sub_refl _)))
  | ternaryConditionalExpr c a b ihc iha ihb =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ihc.1 s) (Ext.meet (iha.1 _) (ihb.1 _))
    · intro s; exact sub_firstOf (ihc.1 s) (ihc.2 s) (sub_trans (ihc.1 s .normal) (sub_inter (iha.2 _) (ihb.2 _)))
  | checkExpr e ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.check (ih.1 s)
    · intro s; exact ih.2 s
  | trapExpr e ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.trapped (ih.1 s)
    · intro s; exact sub_refl s
  | neverExpr e ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.never (ih.1 s)
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_univ _)
  | fromClause vs e rest ihe ihr =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ihe.1 s) (Ext.each vs ihr.1)
    · intro s; exact ihe.2 s
  | whereClause e rest ihe ihr =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ihe.1 s) (Ext.optional (sub_refl _) (ihr.1 _))
    · intro s; exact sub_firstOf (ihe.1 s) (ihe.2 s) (sub_trans (ihe.1 s .normal) (sub_inter (ihr.2 _) (sub_refl _)))
  | letClause vs e rest ihe ihr =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.restore vs (Ext.bind .normal (ihe.1 _) (Ext.mono (sub_union_left _ _) (ihr.1 _)))
    · intro s; exact sub_restore vs (sub_firstOf (ihe.1 _) (ihe.2 _) (sub_trans (ihe.1 _ .normal) (sub_trans
          (sub_union_left _ _) (ihr.2 _))))
  | joinClause vs e l r rest ihe ihl ihr ihrest =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ihe.1 s) (Ext.each vs fun m =>
        Ext.bind .normal (Ext.op (Ext.bind .normal (ihl.1 m) (ihr.1 _)))
          (Ext.optional (sub_refl _) (ihrest.1 _)))
    · intro s; exact ihe.2 s
  | fromObjectHere vs e rest ihe ihr =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.overObject vs (ihe.1 s) ihr.1
    · intro s; exact ihe.2 s
  | joinObjectHere vs e l r rest ihe ihl ihr ihrest =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.overObject vs (ihe.1 s) fun m =>
        Ext.bind .normal (Ext.op (Ext.bind .normal (ihl.1 m) (ihr.1 _))) (Ext.optional (sub_refl _) (ihrest.1 _))
    · intro s; exact ihe.2 s
  | fromObjectImported vs e rest ihe ihr =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.overObject vs (ihe.1 s) ihr.1
    · intro s; exact ihe.2 s
  | joinObjectImported vs e l r rest ihe ihl ihr ihrest =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.overObject vs (ihe.1 s) fun m =>
        Ext.bind .normal (Ext.op (Ext.bind .normal (ihl.1 m) (ihr.1 _))) (Ext.optional (sub_refl _) (ihrest.1 _))
    · intro s; exact ihe.2 s
  | groupByClause vs keys rest ihk ihr =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (Ext.op (ihk.1 s)) (Ext.bound vs (ihr.1 _))
    · intro s; exact sub_firstOf (ihk.1 s) (ihk.2 s) (sub_trans (ihk.1 s .normal) (sub_restore vs (sub_trans
          (sub_union_left _ _) (ihr.2 _))))
  | localInitVarDeclStmt vs e rest ihe ihr =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.restore vs (Ext.bind .normal (ihe.1 _) (Ext.mono (sub_union_left _ _) (ihr.1 _)))
    · intro s; exact sub_restore vs (sub_firstOf (ihe.1 _) (ihe.2 _) (sub_trans (ihe.1 _ .normal) (sub_trans
          (sub_union_left _ _) (ihr.2 _))))
  | localNoInitVarDeclStmt v rest ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.restore [v] (ih.1 _)
    · intro s; exact sub_restore [v] (ih.2 _)
  | localAssign v e ih =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ih.1 s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _))
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_trans (ih.1 s .normal) (sub_union_left _ _))
  | moduleAssign v e ih =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ih.1 s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _))
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_trans (ih.1 s .normal) (sub_union_left _ _))
  | fieldAssign v e ih =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ih.1 s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _))
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_trans (ih.1 s .normal) (sub_union_left _ _))
  | localCompound v e ih =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Ext.read s) (ih.1 s)))
        (Ext.mono (sub_union_left _ _) (Ext.leave .normal _))
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_trans (ih.1 s .normal) (sub_union_left _ _))
  | moduleCompound v e ih =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Ext.read s) (ih.1 s)))
        (Ext.mono (sub_union_left _ _) (Ext.leave .normal _))
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_trans (ih.1 s .normal) (sub_union_left _ _))
  | fieldCompound v e ih =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Ext.read s) (ih.1 s)))
        (Ext.mono (sub_union_left _ _) (Ext.leave .normal _))
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_trans (ih.1 s .normal) (sub_union_left _ _))
  | destructuringAssignmentStmt vs e ih =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ih.1 s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _))
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_trans (ih.1 s .normal) (sub_union_left _ _))
  | ifElseStmt e thenBlock elseBlock ihe iht ihf =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ihe.1 s)
        (Ext.meet (Ext.mono ((condOf e).sub_onTrue _) (iht.1 _)) (Ext.mono ((condOf e).sub_onFalse _) (ihf.1 _)))
    · intro s; exact sub_firstOf (ihe.1 s) (ihe.2 s) (sub_trans (ihe.1 s .normal) (sub_inter (sub_trans
          ((condOf e).sub_onTrue _) (iht.2 _)) (sub_trans ((condOf e).sub_onFalse _) (ihf.2 _))))
  | matchExhaustive e clauses ihe ihc =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ihe.1 s) (ihc.1 _)
    · intro s; exact sub_firstOf (ihe.1 s) (ihe.2 s) (sub_trans (ihe.1 s .normal) (ihc.2 _))
  | matchNonExhaustive e clauses ihe ihc =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ihe.1 s) (Ext.nonExhaustive (sub_refl _) (ihc.1 _))
    · intro s; exact sub_firstOf (ihe.1 s) (ihe.2 s) (sub_trans (ihe.1 s .normal) (sub_inter (ihc.2 _) (sub_refl _)))
  | matchClause vs guard body rest ihg ihb ihr =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.meet (Ext.bound vs (Ext.bind .normal (ihg.1 _) (ihb.1 _)))
        (Ext.bind .normal (Ext.optional (sub_refl s) (Ext.bound vs (ihg.1 _))) (ihr.1 _))
    · intro s; exact sub_inter
          (sub_restore vs (sub_trans (sub_union_left _ _)
            (sub_firstOf (ihg.1 _) (ihg.2 _) (sub_trans (ihg.1 _ .normal) (ihb.2 _)))))
          (sub_firstOf (Ext.optional (sub_refl s) (Ext.bound vs (ihg.1 _)))
            (sub_inter (sub_restore vs (sub_trans (sub_union_left _ _) (ihg.2 _))) (sub_refl s))
            (sub_trans (Ext.optional (sub_refl s) (Ext.bound vs (ihg.1 _)) .normal) (ihr.2 _)))
  | noClause =>
    refine ⟨?_, ?_⟩
    · intro s _; exact sub_univ s
    · intro s; exact sub_univ s
  | foreachStmt vs e body ihe ihb =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ihe.1 s) (Ext.each vs ihb.1)
    · intro s; exact ihe.2 s
  | foreachObjectHere vs e body ihe ihb =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.overObject vs (ihe.1 s) ihb.1
    · intro s; exact ihe.2 s
  | foreachObjectImported vs e body ihe ihb =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.overObject vs (ihe.1 s) ihb.1
    · intro s; exact ihe.2 s
  | whileStmt e body ihe ihb =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.loop (condOf e) (ihe.1 s) (ihb.1 _)
    · intro s; exact sub_firstOf (ihe.1 s) (ihe.2 s) (sub_inter
          (sub_trans (ihe.1 s .normal) (sub_trans ((condOf e).sub_onTrue _) (ihb.2 _)))
          (Ext.loop (condOf e) (ihe.1 s) (ihb.1 _) .normal))
  | breakStmt =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.leave .brk s
    · intro s; exact sub_univ s
  | continueStmt =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.leave .cont s
    · intro s; exact sub_univ s
  | panicStmt e ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ih.1 s) (Ext.leave .panic _)
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_univ _)
  | returnStmt e ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ih.1 s) (Ext.returns _)
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_univ _)
  | returnErrorStmt e ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ih.1 s) (Ext.leave .errRet _)
    · intro s; exact sub_firstOf (ih.1 s) (ih.2 s) (sub_univ _)
  | failStmt e ih =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.bind .normal (ih.1 s) (Ext.leave .fail _)
    · intro s; exact ih.2 s
  | retryStmt m q body ihm ihq ihb =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ihm.1 s) (Ext.recover (ihb.1 _) (sub_pick (ihb.2 _) (ihb.1 _ .fail))
        (Ext.bind .normal (ihq.1 _) (Ext.leave .fail _)))
    · intro s; exact sub_firstOf (ihm.1 s) (ihm.2 s) (sub_trans (ihm.1 s .normal) (ihb.2 _))
  | retryTransactionStmt m q body ihm ihq ihb =>
    refine ⟨?_, ?_⟩
    · intro s
      exact Ext.bind .normal (ihm.1 s) (Ext.recover (ihb.1 _) (sub_pick (ihb.2 _) (ihb.1 _ .fail))
        (Ext.bind .normal (ihq.1 _) (Ext.leave .fail _)))
    · intro s; exact sub_firstOf (ihm.1 s) (ihm.2 s) (sub_trans (ihm.1 s .normal) (ihb.2 _))
  | stmtWithOnFail stmt vs handler ihs ihh =>
    refine ⟨?_, ?_⟩
    · intro s; exact Ext.recover (ihs.1 s) (ihs.2 s) (Ext.bound vs (ihh.1 _))
    · intro s; exact sub_inter (ihs.1 s .normal)
          (sub_trans (ihs.2 s) (sub_restore vs (sub_trans (sub_union_left _ _) (ihh.2 _))))

/-- `F` never drops a variable, whichever way the construct is left. -/
theorem Fx_ext (c : C V) (s : VSet V) : Ext s (Fx c s) := (Fx_and_failureSet_ext c).1 s

/-- The failure set never drops a variable. -/
theorem failureSet_ext (c : C V) (s : VSet V) : s ⊆ failureSet c s := (Fx_and_failureSet_ext c).2 s

theorem attemptSet_ext (body : C V) (n : VSet V) : n ⊆ attemptSet body n :=
  sub_pick (failureSet_ext body n) (Fx_ext body n .fail)

/-- **The failure set holds at every failure**: each of its variables is definitely assigned wherever `c` leaves by a
failed `check` or a `fail`, the first one or a later one, and at the end of `c`. -/
theorem failureSet_under (c : C V) : ∀ s, Under (failureSet c s) (Fx c s) := by
  induction c with
  | none =>
    intro s
    exact Under.of_ext (Ext.leave .normal s)
  | sequence first rest ih₁ ih₂ =>
    intro s
    exact Under.first (ih₁ s) (Fx_ext _ _) (ih₂ _)
  | unchanged p =>
    intro s
    exact Under.of_ext (Fx_ext (.unchanged p) s)
  | localRef v =>
    intro s
    exact Under.of_ext (Ext.read s)
  | moduleRef v =>
    intro s
    exact Under.of_ext (Ext.read s)
  | fieldRef v =>
    intro s
    exact Under.of_ext (Ext.read s)
  | selfRef =>
    intro s
    exact Under.of_ext (Ext.read s)
  | externalRef v =>
    intro s
    exact Under.of_ext (Ext.read s)
  | configurableRef v =>
    intro s
    exact Under.of_ext (Ext.read s)
  | deferred p vs body ih =>
    intro s
    exact Under.of_ext (Fx_ext (.deferred p vs body) s)
  | wrapper p part ih =>
    intro s
    exact ih s
  | operation p parts ih =>
    intro s
    show Under (failureSet parts s) (match p.target with
      | some _ => ((Fx parts s).bind .normal Fs.read).op | none => (Fx parts s).op)
    split
    · exact Under.op (Under.keep (ih s) (Ext.read _))
    · exact Under.op (ih s)
  | letExpr vs value body ihv ihb =>
    intro s
    exact Under.restore vs (Under.first (ihv _) (Ext.mono (sub_union_left _ _) (Fx_ext _ _)) (ihb _))
  | logicalExpr a b iha ihb =>
    intro s
    exact Under.first (iha s) (Ext.optional (sub_refl _) (Fx_ext _ _)) (Under.optional (ihb _))
  | nilConditionalExpr a b iha ihb =>
    intro s
    exact Under.first (iha s) (Ext.optional (sub_refl _) (Fx_ext _ _)) (Under.optional (ihb _))
  | ternaryConditionalExpr c a b ihc iha ihb =>
    intro s
    exact Under.first (ihc s) (Ext.meet (Fx_ext _ _) (Fx_ext _ _)) (Under.meet (iha _) (ihb _))
  | checkExpr e ih =>
    intro s
    exact Under.check (ih s)
  | trapExpr e ih =>
    intro s
    exact Under.of_ext (Ext.trapped (Fx_ext e s))
  | neverExpr e ih =>
    intro s
    cases hm : mayFail e
    · exact ⟨fun v hv => by simp only [failureSet, hm, firstOf, pick] at hv; exact hv.1, sub_univ _⟩
    · exact ⟨fun v hv => (ih s).1 v (by simpa only [failureSet, hm, firstOf, pick] using hv), sub_univ _⟩
  | fromClause vs e rest ihe ihr =>
    intro s
    exact Under.keep (ihe s) (Ext.each vs (Fx_ext rest))
  | whereClause e rest ihe ihr =>
    intro s
    exact Under.first (ihe s) (Ext.optional (sub_refl _) (Fx_ext _ _)) (Under.optional (ihr _))
  | letClause vs e rest ihe ihr =>
    intro s
    exact Under.restore vs (Under.first (ihe _) (Ext.mono (sub_union_left _ _) (Fx_ext _ _)) (ihr _))
  | joinClause vs e l r rest ihe ihl ihr ihrest =>
    intro s
    exact Under.keep (ihe s) (Ext.each vs fun m =>
      Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _)))
        (Ext.optional (sub_refl _) (Fx_ext rest _)))
  | fromObjectHere vs e rest ihe ihr =>
    intro s
    exact Under.overObject vs (ihe s) (Fx_ext rest)
  | joinObjectHere vs e l r rest ihe ihl ihr ihrest =>
    intro s
    exact Under.overObject vs (ihe s) fun m =>
      Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _))) (Ext.optional (sub_refl _) (Fx_ext rest _))
  | fromObjectImported vs e rest ihe ihr =>
    intro s
    exact Under.overObject vs (ihe s) (Fx_ext rest)
  | joinObjectImported vs e l r rest ihe ihl ihr ihrest =>
    intro s
    exact Under.overObject vs (ihe s) fun m =>
      Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _))) (Ext.optional (sub_refl _) (Fx_ext rest _))
  | groupByClause vs keys rest ihk ihr =>
    intro s
    exact Under.first (Under.op (ihk s)) (Ext.bound vs (Fx_ext _ _)) (Under.restore vs (ihr _))
  | localInitVarDeclStmt vs e rest ihe ihr =>
    intro s
    exact Under.restore vs (Under.first (ihe _) (Ext.mono (sub_union_left _ _) (Fx_ext _ _)) (ihr _))
  | localNoInitVarDeclStmt v rest ih =>
    intro s
    exact Under.restore [v] (ih _)
  | localAssign v e ih =>
    intro s
    exact Under.first (ih s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _)) (Under.of_ext (Ext.leave .normal _))
  | moduleAssign v e ih =>
    intro s
    exact Under.first (ih s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _)) (Under.of_ext (Ext.leave .normal _))
  | fieldAssign v e ih =>
    intro s
    exact Under.first (ih s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _)) (Under.of_ext (Ext.leave .normal _))
  | localCompound v e ih =>
    intro s
    have hA : Under (failureSet e s) ((Fs.read s).bind .normal (Fx e)).op :=
      Under.op ⟨sub_inter (sub_univ _) (ih s).1, (ih s).2⟩
    have hk : Ext (Fx e s .normal) (Fs.leave .normal (Fx e s .normal ∪ ofList [v])) :=
      Ext.mono (sub_union_left _ _) (Ext.leave .normal _)
    show Under (firstOf (mayFail e) _ _ _) _
    cases mayFail e
    · exact ⟨fun u hu => ⟨⟨trivial, hu.1⟩, trivial⟩, fun u hu => hu.2⟩
    · exact Under.keep hA hk
  | moduleCompound v e ih =>
    intro s
    have hA : Under (failureSet e s) ((Fs.read s).bind .normal (Fx e)).op :=
      Under.op ⟨sub_inter (sub_univ _) (ih s).1, (ih s).2⟩
    have hk : Ext (Fx e s .normal) (Fs.leave .normal (Fx e s .normal ∪ ofList [v])) :=
      Ext.mono (sub_union_left _ _) (Ext.leave .normal _)
    show Under (firstOf (mayFail e) _ _ _) _
    cases mayFail e
    · exact ⟨fun u hu => ⟨⟨trivial, hu.1⟩, trivial⟩, fun u hu => hu.2⟩
    · exact Under.keep hA hk
  | fieldCompound v e ih =>
    intro s
    have hA : Under (failureSet e s) ((Fs.read s).bind .normal (Fx e)).op :=
      Under.op ⟨sub_inter (sub_univ _) (ih s).1, (ih s).2⟩
    have hk : Ext (Fx e s .normal) (Fs.leave .normal (Fx e s .normal ∪ ofList [v])) :=
      Ext.mono (sub_union_left _ _) (Ext.leave .normal _)
    show Under (firstOf (mayFail e) _ _ _) _
    cases mayFail e
    · exact ⟨fun u hu => ⟨⟨trivial, hu.1⟩, trivial⟩, fun u hu => hu.2⟩
    · exact Under.keep hA hk
  | destructuringAssignmentStmt vs e ih =>
    intro s
    exact Under.first (ih s) (Ext.mono (sub_union_left _ _) (Ext.leave .normal _)) (Under.of_ext (Ext.leave .normal _))
  | ifElseStmt e thenBlock elseBlock ihe iht ihf =>
    intro s
    exact Under.first (ihe s)
      (Ext.meet (Ext.mono ((condOf e).sub_onTrue _) (Fx_ext _ _)) (Ext.mono ((condOf e).sub_onFalse _) (Fx_ext _ _)))
      (Under.meet (iht _) (ihf _))
  | matchExhaustive e clauses ihe ihc =>
    intro s
    exact Under.first (ihe s) (Fx_ext _ _) (ihc _)
  | matchNonExhaustive e clauses ihe ihc =>
    intro s
    exact Under.first (ihe s) (Ext.nonExhaustive (sub_refl _) (Fx_ext _ _)) (Under.nonExhaustive (ihc _))
  | matchClause vs guard body rest ihg ihb ihr =>
    intro s
    exact Under.meet (Under.restore vs (Under.first (ihg _) (Fx_ext _ _) (ihb _)))
      (Under.first (Under.optional (Under.restore vs (ihg _))) (Fx_ext _ _) (ihr _))
  | noClause =>
    intro s
    exact ⟨sub_univ _, sub_univ _⟩
  | foreachStmt vs e body ihe ihb =>
    intro s
    exact Under.keep (ihe s) (Ext.each vs (Fx_ext body))
  | foreachObjectHere vs e body ihe ihb =>
    intro s
    exact Under.overObject vs (ihe s) (Fx_ext body)
  | foreachObjectImported vs e body ihe ihb =>
    intro s
    exact Under.overObject vs (ihe s) (Fx_ext body)
  | whileStmt e body ihe ihb =>
    intro s
    have hB : ∀ x, Fx e s .normal ⊆ Fx body ((condOf e).onTrue (Fx e s .normal)) x :=
      fun x => sub_trans ((condOf e).sub_onTrue _) (Fx_ext body _ x)
    have hL : Fx e s .normal ⊆ Fs.loop (condOf e) (Fx e s) (Fx body ((condOf e).onTrue (Fx e s .normal))) .normal := by
      cases hk : condOf e
      · exact sub_refl _
      · have := hB .brk; rw [hk] at this; exact this
      · exact sub_refl _
    show Under (firstOf (mayFail e) _ _ _) (Fs.loop (condOf e) (Fx e s) _)
    cases mayFail e
    · exact ⟨fun v hv => ⟨hv.1, (ihb _).1 v hv.2.1⟩, fun v hv => hv.2.2⟩
    · exact ⟨sub_inter (ihe s).1 (sub_trans (ihe s).2 (hB .fail)), sub_trans (ihe s).2 hL⟩
  | breakStmt =>
    intro s
    exact ⟨sub_univ _, sub_univ _⟩
  | continueStmt =>
    intro s
    exact ⟨sub_univ _, sub_univ _⟩
  | panicStmt e ih =>
    intro s
    exact Under.first (ih s) (Ext.leave .panic _) ⟨sub_univ _, sub_univ _⟩
  | returnStmt e ih =>
    intro s
    exact Under.first (ih s) (Ext.returns _) ⟨sub_univ _, sub_univ _⟩
  | returnErrorStmt e ih =>
    intro s
    exact Under.first (ih s) (Ext.leave .errRet _) ⟨sub_univ _, sub_univ _⟩
  | failStmt e ih =>
    intro s
    exact Under.keep (ih s) (Ext.leave .fail _)
  | retryStmt m q body ihm ihq ihb =>
    intro s
    have hr : ∀ n, Under (failureSet body n)
        ((Fx body n).recover (attemptSet body n) fun f => (Fx q f).bind .normal (.leave .fail)) := by
      intro n
      have hf : failureSet body n ⊆ attemptSet body n := sub_pick (sub_refl _) (ihb n).1
      have hq := Ext.bind .normal (Fx_ext q (attemptSet body n)) (Ext.leave .fail _)
      exact ⟨sub_trans hf (hq .fail), sub_inter (ihb n).2 (sub_trans hf (hq .normal))⟩
    exact Under.first (ihm s) (Ext.recover (Fx_ext body _) (attemptSet_ext body _)
      (Ext.bind .normal (Fx_ext q _) (Ext.leave .fail _))) (hr _)
  | retryTransactionStmt m q body ihm ihq ihb =>
    intro s
    have hr : ∀ n, Under (failureSet body n)
        ((Fx body n).recover (attemptSet body n) fun f => (Fx q f).bind .normal (.leave .fail)) := by
      intro n
      have hf : failureSet body n ⊆ attemptSet body n := sub_pick (sub_refl _) (ihb n).1
      have hq := Ext.bind .normal (Fx_ext q (attemptSet body n)) (Ext.leave .fail _)
      exact ⟨sub_trans hf (hq .fail), sub_inter (ihb n).2 (sub_trans hf (hq .normal))⟩
    exact Under.first (ihm s) (Ext.recover (Fx_ext body _) (attemptSet_ext body _)
      (Ext.bind .normal (Fx_ext q _) (Ext.leave .fail _))) (hr _)
  | stmtWithOnFail stmt vs handler ihs ihh =>
    intro s
    have hh := Under.restore (s := failureSet stmt s) vs (ihh ((failureSet stmt s \ ofList vs) ∪ ofList vs))
    exact ⟨fun v hv => hh.1 v hv.2, fun v hv => ⟨hv.1, hh.2 v hv.2⟩⟩

theorem attemptSet_sub (body : C V) (n : VSet V) : attemptSet body n ⊆ Fx body n .fail :=
  pick_sub (failureSet_under body n).1 (sub_refl _)

/-- Soundness for every way of leaving a construct. -/
theorem Fx_sound (c : C V) : ∀ s x, s ⊆ x → Sound (Fx c s) (Gx κ c x) := by
  induction c with
  | none => intro s x h; exact Sound.leave .normal h
  | sequence first rest ih₁ ih₂ =>
    intro s x h; exact Sound.bind .normal (ih₁ s x h) fun y hy => ih₂ _ y hy
  | unchanged p =>
    intro s x h
    show Sound (match p.target with | some _ => Fs.read s | none => Fs.leave .normal s)
      (match p.target with | some t => Gs.later x (Gs.readsAny (rdOf κ t)) | none => Gs.leave .normal x)
    split
    · exact Sound.laterReads _ h
    · exact Sound.leave .normal h
  | localRef v => intro s x h; exact Sound.read v h
  | moduleRef v => intro s x h; exact Sound.read v h
  | fieldRef v => intro s x h; exact Sound.read v h
  | selfRef => intro s x h; exact Sound.readsAny _ h
  | externalRef v => intro s x h; exact Sound.read v h
  | configurableRef v => intro s x h; exact Sound.read v h
  | deferred p vs body ih => intro s x h; exact Sound.later h fun x' hx' => Sound.bound vs hx' ih
  | wrapper p part ih => intro s x h; exact ih s x h
  | operation p parts ih =>
    intro s x h
    show Sound (match p.target with
        | some _ => ((Fx parts s).bind .normal Fs.read).op | none => (Fx parts s).op)
      (match p.target with
        | some t => ((Gx κ parts x).bind .normal (Gs.readsAny (rdOf κ t))).op | none => (Gx κ parts x).op)
    split
    · exact Sound.op (Sound.bind .normal (ih s x h) fun y hy => Sound.readsAny _ hy)
    · exact Sound.op (ih s x h)
  | letExpr vs value body ihv ihb =>
    intro s x h
    exact Sound.restore vs h (Sound.bind .normal (ihv _ _ (diff_sub_diff _ h)) fun y hy =>
      ihb _ _ (union_sub_union _ hy))
  | logicalExpr a b iha ihb =>
    intro s x h
    exact Sound.bind .normal (iha s x h) fun y hy => Sound.optional hy (ihb _ y hy)
  | nilConditionalExpr a b iha ihb =>
    intro s x h
    exact Sound.bind .normal (iha s x h) fun y hy => Sound.optional hy (ihb _ y hy)
  | ternaryConditionalExpr c a b ihc iha ihb =>
    intro s x h
    exact Sound.bind .normal (ihc s x h) fun y hy => Sound.meet (iha _ y hy) (ihb _ y hy)
  | checkExpr e ih => intro s x h; exact Sound.check (ih s x h)
  | trapExpr e ih =>
    intro s x h; exact Sound.trapped (Fx_ext e s) (ih s x h)
  | neverExpr e ih => intro s x h; exact Sound.never (ih s x h)
  | fromClause vs e rest ihe ihr =>
    intro s x h
    exact Sound.bind .normal (ihe s x h) fun y hy => Sound.each vs (Fx_ext rest) ihr hy
  | whereClause e rest ihe ihr =>
    intro s x h
    exact Sound.bind .normal (ihe s x h) fun y hy => Sound.optional hy (ihr _ y hy)
  | letClause vs e rest ihe ihr =>
    intro s x h
    exact Sound.restore vs h (Sound.bind .normal (ihe _ _ (diff_sub_diff _ h)) fun y hy =>
      ihr _ _ (union_sub_union _ hy))
  | joinClause vs e l r rest ihe ihl ihr ihrest =>
    intro s x h
    refine Sound.bind .normal (ihe s x h) fun y hy => Sound.each vs ?_ ?_ hy
    · intro m
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _)))
        (Ext.optional (sub_refl _) (Fx_ext rest _))
    · intro s' x' h'
      exact Sound.bind .normal (Sound.op (Sound.bind .normal (ihl s' x' h') fun y₂ hy₂ => ihr _ y₂ hy₂))
        fun p hp => Sound.optional hp (ihrest _ p hp)
  | fromObjectHere vs e rest ihe ihr =>
    intro s x h; exact Sound.overObject _ vs (ihe s x h) (Fx_ext rest) ihr
  | joinObjectHere vs e l r rest ihe ihl ihr ihrest =>
    intro s x h
    refine Sound.overObject _ vs (ihe s x h) ?_ ?_
    · intro m
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _)))
        (Ext.optional (sub_refl _) (Fx_ext rest _))
    · intro s' x' h'
      exact Sound.bind .normal (Sound.op (Sound.bind .normal (ihl s' x' h') fun y₂ hy₂ => ihr _ y₂ hy₂))
        fun p hp => Sound.optional hp (ihrest _ p hp)
  | fromObjectImported vs e rest ihe ihr =>
    intro s x h; exact Sound.overObject _ vs (ihe s x h) (Fx_ext rest) ihr
  | joinObjectImported vs e l r rest ihe ihl ihr ihrest =>
    intro s x h
    refine Sound.overObject _ vs (ihe s x h) ?_ ?_
    · intro m
      exact Ext.bind .normal (Ext.op (Ext.bind .normal (Fx_ext l m) (Fx_ext r _)))
        (Ext.optional (sub_refl _) (Fx_ext rest _))
    · intro s' x' h'
      exact Sound.bind .normal (Sound.op (Sound.bind .normal (ihl s' x' h') fun y₂ hy₂ => ihr _ y₂ hy₂))
        fun p hp => Sound.optional hp (ihrest _ p hp)
  | groupByClause vs keys rest ihk ihr =>
    intro s x h
    exact Sound.bind .normal (Sound.op (ihk s x h)) fun y hy => Sound.bound vs hy ihr
  | localInitVarDeclStmt vs e rest ihe ihr =>
    intro s x h
    exact Sound.restore vs h (Sound.bind .normal (ihe _ _ (diff_sub_diff _ h)) fun y hy =>
      ihr _ _ (union_sub_union _ hy))
  | localNoInitVarDeclStmt v rest ih =>
    intro s x h
    exact Sound.restore [v] h (ih _ _ (by first | exact diff_sub_diff _ h | exact fun u hu => h u hu.1))
  | localAssign v e ih =>
    intro s x h
    exact Sound.bind .normal (ih s x h) fun y hy => Sound.leave .normal (union_sub_union _ hy)
  | moduleAssign v e ih =>
    intro s x h
    exact Sound.bind .normal (ih s x h) fun y hy => Sound.leave .normal (union_sub_union _ hy)
  | fieldAssign v e ih =>
    intro s x h
    exact Sound.bind .normal (ih s x h) fun y hy => Sound.leave .normal (union_sub_union _ hy)
  | localCompound v e ih =>
    intro s x h
    exact Sound.bind .normal (Sound.op (Sound.bind .normal (Sound.read v h) fun y hy => ih s y hy))
      fun y hy => Sound.leave .normal (union_sub_union _ hy)
  | moduleCompound v e ih =>
    intro s x h
    exact Sound.bind .normal (Sound.op (Sound.bind .normal (Sound.read v h) fun y hy => ih s y hy))
      fun y hy => Sound.leave .normal (union_sub_union _ hy)
  | fieldCompound v e ih =>
    intro s x h
    exact Sound.bind .normal (Sound.op (Sound.bind .normal (Sound.read v h) fun y hy => ih s y hy))
      fun y hy => Sound.leave .normal (union_sub_union _ hy)
  | destructuringAssignmentStmt vs e ih =>
    intro s x h
    exact Sound.bind .normal (ih s x h) fun y hy => Sound.leave .normal (union_sub_union _ hy)
  | ifElseStmt e thenBlock elseBlock ihe iht ihf =>
    intro s x h
    refine Sound.bind .normal (ihe s x h) fun y hy => Sound.meet ?_ ?_
    · refine Sound.guard _ fun hk => iht _ y ?_
      rw [condOf_eq_runCond, Cond.onTrue_of_ne hk]
      exact hy
    · refine Sound.guard _ fun hk => ihf _ y ?_
      rw [condOf_eq_runCond, Cond.onFalse_of_ne hk]
      exact hy
  | matchExhaustive e clauses ihe ihc =>
    intro s x h; exact Sound.bind .normal (ihe s x h) fun y hy => ihc _ y hy
  | matchNonExhaustive e clauses ihe ihc =>
    intro s x h
    exact Sound.bind .normal (ihe s x h) fun y hy => Sound.nonExhaustive hy (Fx_ext clauses _) (ihc _ y hy)
  | matchClause vs guard body rest ihg ihb ihr =>
    intro s x h
    exact Sound.meet
      (Sound.bound vs h fun s' x' h' => Sound.bind .normal (ihg s' x' h') fun y hy => ihb _ y hy)
      (Sound.bind .normal (Sound.optional h (Sound.bound vs h ihg)) fun y hy => ihr _ y hy)
  | noClause => intro s x _ e y h; exact h.elim
  | foreachStmt vs e body ihe ihb =>
    intro s x h
    exact Sound.bind .normal (ihe s x h) fun y hy => Sound.each vs (Fx_ext body) ihb hy
  | foreachObjectHere vs e body ihe ihb =>
    intro s x h; exact Sound.overObject _ vs (ihe s x h) (Fx_ext body) ihb
  | foreachObjectImported vs e body ihe ihb =>
    intro s x h; exact Sound.overObject _ vs (ihe s x h) (Fx_ext body) ihb
  | whileStmt e body ihe ihb =>
    intro s x h
    exact Sound.loop (Fx_ext e s .normal) (Fx_ext body _) (ihe s) (ihb _) x h
  | breakStmt => intro s x h; exact Sound.leave .brk h
  | continueStmt => intro s x h; exact Sound.leave .cont h
  | panicStmt e ih =>
    intro s x h; exact Sound.bind .normal (ih s x h) fun y hy => Sound.leave .panic hy
  | returnStmt e ih =>
    intro s x h; exact Sound.bind .normal (ih s x h) fun y hy => Sound.returns hy
  | returnErrorStmt e ih =>
    intro s x h; exact Sound.bind .normal (ih s x h) fun y hy => Sound.leave .errRet hy
  | failStmt e ih =>
    intro s x h; exact Sound.bind .normal (ih s x h) fun y hy => Sound.leave .fail hy
  | retryStmt m q body ihm ihq ihb =>
    intro s x h
    exact Sound.bind .normal (ihm s x h) fun y hy =>
      Sound.retry ((Ext.recover (Fx_ext body _) (attemptSet_ext body _)
          (Ext.bind .normal (Fx_ext q _) (Ext.leave .fail _))) .fail)
        (fun x' hx' => Sound.recover (attemptSet_sub body _) (ihb _ x' hx') fun f hf =>
          Sound.bind .normal (ihq _ f hf) fun z hz => Sound.leave .fail hz) y hy
  | retryTransactionStmt m q body ihm ihq ihb =>
    intro s x h
    exact Sound.bind .normal (ihm s x h) fun y hy =>
      Sound.retry ((Ext.recover (Fx_ext body _) (attemptSet_ext body _)
          (Ext.bind .normal (Fx_ext q _) (Ext.leave .fail _))) .fail)
        (fun x' hx' => Sound.recover (attemptSet_sub body _) (ihb _ x' hx') fun f hf =>
          Sound.bind .normal (ihq _ f hf) fun z hz => Sound.leave .fail hz) y hy
  | stmtWithOnFail stmt vs handler ihs ihh =>
    intro s x h
    exact Sound.recover (failureSet_under stmt s).1 (ihs s x h) fun y hy => Sound.bound vs hy ihh

/-- **F is sound.** For every construct `c`: if every variable in `s` has a value before `c` runs, then any
variable in the result of `F` is in all the sets of `G`. -/
theorem F_sound (c : C V) (s x : VSet V) (h : s ⊆ x) :
    ∀ y, G κ c x y → ∀ v, v ∈ F c s → v ∈ y :=
  fun y hy => Fx_sound c s x h .normal y hy

/-- **The failure set is sound.** Wherever an execution of `c` leaves by a failed `check` or a `fail`, or completes,
every variable of the failure set has a value. -/
theorem failureSet_sound (c : C V) (s x : VSet V) (h : s ⊆ x) (y : VSet V)
    (hy : Gx κ c x .fail y ∨ G κ c x y) : failureSet c s ⊆ y :=
  hy.elim (fun hy => sub_trans (failureSet_under c s).1 (Fx_sound c s x h .fail y hy))
    (fun hy => sub_trans (failureSet_under c s).2 (Fx_sound c s x h .normal y hy))

/-! ## The rules in the form they were first written down -/

/-- `F: (a then b) s = F: b (F: a s)`. -/
theorem F_sequence (a b : C V) (s : VSet V) : F (.sequence a b) s = F b (F a s) := by
  simp [F, Fx, Fs.bind]

/-- One attempt of a `retry`: the body, then, if it fails, the call of `shouldRetry`, after which the attempt
fails. -/
theorem attempt_ext (body q : C V) (n : VSet V) :
    n ⊆ ((Fx body n).recover (attemptSet body n) fun f => (Fx q f).bind .normal (.leave .fail)) .fail :=
  (Ext.recover (Fx_ext body n) (attemptSet_ext body n) (Ext.bind .normal (Fx_ext q _) (Ext.leave .fail _))) .fail

theorem attempt_sound (body q : C V) (n : VSet V) :
    ∀ x, n ⊆ x → Sound ((Fx body n).recover (attemptSet body n) fun f => (Fx q f).bind .normal (.leave .fail))
      ((Gx κ body x).bind .fail fun f => (Gx κ q f).bind .normal (.leave .fail)) :=
  fun x hx => Sound.recover (attemptSet_sub body n) (Fx_sound body n x hx) fun f hf =>
    Sound.bind .normal (Fx_sound q _ f hf) fun _ hz => Sound.leave .fail hz

/-- `F: while s = F: conditional-expr s`, for a condition that can be true or false. -/
theorem F_while (e body : C V) (s : VSet V) (hk : condOf e = .any) :
    Same (F (.whileStmt e body) s) (F e s) := by
  have heq : F (.whileStmt e body) s = Fs.loop .any (Fx e s) (Fx body (Fx e s .normal)) .normal := by
    simp [F, Fx, hk, Cond.onTrue]
  rw [heq]
  exact ⟨sub_refl _, sub_refl _⟩

/-- `F: if-else s = F: cond s | (F: if-true (F: cond s) & F: if-false (F: cond s))`. -/
theorem F_ifElse (e thenBlock elseBlock : C V) (s : VSet V) (hk : condOf e = .any) :
    Same (F (.ifElseStmt e thenBlock elseBlock) s)
      (F e s ∪ (F thenBlock (F e s) ∩ F elseBlock (F e s))) := by
  have heq : F (.ifElseStmt e thenBlock elseBlock) s
      = F thenBlock (F e s) ∩ F elseBlock (F e s) := by
    simp [F, Fx, Fs.bind, Fs.meet, hk, Cond.onTrue, Cond.onFalse]
  rw [heq]
  exact ⟨fun v hv => Or.inr hv, fun v hv =>
    hv.elim (fun hn => ⟨Fx_ext thenBlock _ .normal v hn, Fx_ext elseBlock _ .normal v hn⟩) id⟩

/-- `F: foreach s = F: collection s`: like `while`, a `foreach` adds nothing that holds on every path. -/
theorem F_foreach (vs : List V) (e body : C V) (s : VSet V) :
    Same (F (.foreachStmt vs e body) s) (F e s) := by
  have heq : F (.foreachStmt vs e body) s = Fs.each vs (F e s) (Fx body) .normal := by
    simp [F, Fx, Fs.bind]
  rw [heq]
  exact ⟨sub_refl _, sub_refl _⟩

/-- `F: (v = e) s = F: e s | {v}`. -/
theorem F_assignment (v : V) (e : C V) (s : VSet V) :
    F (.localAssign v e) s = F e s ∪ ofList [v] := by
  simp [F, Fx, Fs.bind, Fs.leave]

/-- `F: (v = e) s = F: e s | {v}` for a module variable `v`. -/
theorem F_moduleAssign (v : V) (e : C V) (s : VSet V) :
    F (.moduleAssign v e) s = F e s ∪ ofList [v] := by
  simp [F, Fx, Fs.bind, Fs.leave]

/-- `F: break s` is the universal set, and `G: break x` has no set. -/
theorem F_break (s : VSet V) : F (.breakStmt : C V) s = univ := by
  simp [F, Fx, Fs.leave]

theorem G_break (x y : VSet V) : ¬ G κ (.breakStmt : C V) x y := by
  intro h
  exact absurd h.1 (by decide)

/-- `G: (a then b) x` is every set of `G: b y₁`, for each `y₁` in `G: a x`. -/
theorem G_sequence (a b : C V) (x y : VSet V) :
    G κ (.sequence a b) x y ↔ ∃ y₁, G κ a x y₁ ∧ G κ b y₁ y := by
  constructor
  · intro h
    cases h with
    | inl h => exact absurd rfl h.1
    | inr h => exact h
  · exact Or.inr

/-- `G: if-else x = [G: if-true (G: cond x), G: if-false (G: cond x)]`. -/
theorem G_ifElse (e thenBlock elseBlock : C V) (x y : VSet V) (hk : condOf e = .any) :
    G κ (.ifElseStmt e thenBlock elseBlock) x y ↔
      ∃ y₁, G κ e x y₁ ∧ (G κ thenBlock y₁ y ∨ G κ elseBlock y₁ y) := by
  constructor
  · intro h
    cases h with
    | inl h => exact absurd rfl h.1
    | inr h =>
      obtain ⟨y₁, h₁, h₂⟩ := h
      exact ⟨y₁, h₁, h₂.elim (fun h => Or.inl h.2) (fun h => Or.inr h.2)⟩
  · rintro ⟨y₁, h₁, h₂⟩
    exact Or.inr ⟨y₁, h₁, h₂.elim (fun h => Or.inl ⟨by rw [← condOf_eq_runCond, hk]; decide, h⟩) (fun h => Or.inr ⟨by rw [← condOf_eq_runCond, hk]; decide, h⟩)⟩

/-- `G: while x` has the sets of `G: cond x`: the loop that runs no iteration. -/
theorem G_while_zero (e body : C V) (x y : VSet V) (hk : condOf e = .any) (h : G κ e x y) :
    G κ (.whileStmt e body) x y :=
  Gs.loop.done (by rw [← condOf_eq_runCond, hk]; decide) h

/-- `G: while x` has the sets reached after one more iteration: if the condition gives `y₁`, the body then gives
`y₂`, and the loop from `y₂` gives `y`, then the loop from `x` gives `y`. So it has the sets for every number of
iterations. -/
theorem G_while_next (e body : C V) (x y₁ y₂ y : VSet V) (hk : condOf e = .any)
    (h₁ : G κ e x y₁) (h₂ : G κ body y₁ y₂) (h₃ : G κ (.whileStmt e body) y₂ y) :
    G κ (.whileStmt e body) x y :=
  Gs.loop.next (by rw [← condOf_eq_runCond, hk]; decide) h₁ (Or.inl h₂) h₃

/-! ## Expressions that never complete

`neverExpr e` is `e` without its end. An always-failing `check` is then a `fail`, and an always-failing
`checkpanic`, or a call that never returns, is a `panic`. -/

theorem F_never (e : C V) (s : VSet V) : F (.neverExpr e) s = univ := rfl
theorem G_never (e : C V) (x y : VSet V) : ¬ G κ (.neverExpr e) x y := fun h => h.1 rfl

/-- `never` is the operation `bind`, with nothing after the end. -/
theorem Gs.never_bind (R : Gs V) (t : Exit) (ht : t ≠ .normal) (e : Exit) (y : VSet V) :
    (e ≠ .normal ∧ (R e y ∨ (e = t ∧ R .normal y))) ↔ R.bind .normal (Gs.leave t) e y := by
  constructor
  · rintro ⟨hne, h | ⟨rfl, h⟩⟩
    · exact Or.inl ⟨hne, h⟩
    · exact Or.inr ⟨y, h, rfl, rfl⟩
  · rintro (⟨hne, h⟩ | ⟨z, h, rfl, rfl⟩)
    · exact ⟨hne, Or.inl h⟩
    · exact ⟨ht, Or.inr ⟨rfl, h⟩⟩

theorem inter_univ (a : VSet V) : a ∩ univ = a :=
  funext fun _ => propext ⟨fun h => h.1, fun h => ⟨h, trivial⟩⟩

/-- **`check e`, where `e` is always an error, is `fail e`**, at runtime and in the rule. -/
theorem Gx_never_check (e : C V) (x : VSet V) : Gx κ (.neverExpr (.checkExpr e)) x = Gx κ (.failStmt e) x :=
  funext fun ex => funext fun y => propext (Gs.never_bind (Gx κ e x) .fail (by decide) ex y)
theorem Fx_never_check (e : C V) (s : VSet V) : Fx (.neverExpr (.checkExpr e)) s = Fx (.failStmt e) s := by
  funext ex
  cases ex <;> simp [Fx, Fs.never, Fs.check, Fs.bind, Fs.leave, inter_univ]

/-- **`checkpanic e`, where `e` is always an error, is `panic e`**, at runtime and in the rule. -/
theorem Gx_never_checkpanic (e : C V) (x : VSet V) :
    Gx κ (.neverExpr (.operation .checkpanicExpr e)) x = Gx κ (.panicStmt e) x :=
  funext fun ex => funext fun y => propext (Gs.never_bind (Gx κ e x) .panic (by decide) ex y)
theorem Fx_never_checkpanic (e : C V) (s : VSet V) :
    Fx (.neverExpr (.operation .checkpanicExpr e)) s = Fx (.panicStmt e) s := by
  funext ex
  cases ex <;> simp [Fx, Fs.never, Fs.op, Fs.bind, Fs.leave, Operation.target, inter_univ]

/-! ## Match

`match e { P₁ => { b₁ } ... Pₙ => { bₙ } }`. `noClause` ends the list: no clause is left to run, so, like a
construct that never reaches its end, it has the universal set and no runtime set. That is the intersection, and
the union, of no clauses. -/

theorem F_noClause (s : VSet V) : F (.noClause : C V) s = univ := rfl
theorem G_noClause (x y : VSet V) : ¬ G κ (.noClause : C V) x y := id

/-- `F` of an exhaustive match: the clauses, from the set after `e`. -/
theorem F_matchExhaustive (e clauses : C V) (s : VSet V) :
    F (.matchExhaustive e clauses) s = F clauses (F e s) := by
  simp [F, Fx, Fs.bind]

/-- `F` of a non-exhaustive match: the set after `e`. The clause bodies are ignored. -/
theorem F_matchNonExhaustive (e clauses : C V) (s : VSet V) :
    F (.matchNonExhaustive e clauses) s = F e s := by
  simp [F, Fx, Fs.bind, Fs.nonExhaustive]

/-- `F` of the clauses: this clause and the rest, each resolved from the same set `s`, and intersected. A guard that
is false, or a pattern that does not match, gives the rest nothing beyond `s`. -/
theorem F_matchClause (vs : List V) (guard body rest : C V) (s : VSet V) :
    F (.matchClause vs guard body rest) s =
      (Fs.bound vs s fun n => (Fx guard n).bind .normal (Fx body)) .normal ∩ F rest s := by
  have hs : ((Fs.bound vs s (Fx guard)).optional s) .normal = s :=
    funext fun v => propext ⟨fun h => h.2, fun h => ⟨Ext.bound vs (Fx_ext guard _) .normal v h, h⟩⟩
  show _ ∩ (if Exit.normal = .normal then Fx rest (((Fs.bound vs s (Fx guard)).optional s) .normal) .normal
    else _) = _
  rw [if_pos rfl, hs]
  rfl

/-- `G` of an exhaustive match: the sets of the clauses, from each set after `e`. -/
theorem G_matchExhaustive (e clauses : C V) (x y : VSet V) :
    G κ (.matchExhaustive e clauses) x y ↔ ∃ y₁, G κ e x y₁ ∧ G κ clauses y₁ y :=
  ⟨fun h => h.elim (fun h => absurd rfl h.1) id, Or.inr⟩

/-- `G` of a non-exhaustive match: the sets of the clauses, and the set after `e`, where no clause runs. -/
theorem G_matchNonExhaustive (e clauses : C V) (x y : VSet V) :
    G κ (.matchNonExhaustive e clauses) x y ↔ ∃ y₁, G κ e x y₁ ∧ (G κ clauses y₁ y ∨ y = y₁) := by
  constructor
  · rintro (h | ⟨y₁, h₁, h₂⟩)
    · exact absurd rfl h.1
    · exact ⟨y₁, h₁, h₂.imp id (·.2)⟩
  · rintro ⟨y₁, h₁, h₂⟩
    exact Or.inr ⟨y₁, h₁, h₂.imp id (⟨rfl, ·⟩)⟩

/-- `P₁ => { b₁ } ... Pₙ => { bₙ }`, for patterns that declare no variable and clauses with no guard. -/
def clausesOf : List (C V) → C V
  | [] => .noClause
  | b :: bs => .matchClause [] .none b (clausesOf bs)

theorem bound_nil (s : VSet V) : (s \ ofList []) ∪ ofList [] = s :=
  funext fun _ => propext
    ⟨fun h => h.elim (·.1) (fun h => by cases h), fun h => Or.inl ⟨h, fun h => by cases h⟩⟩

theorem F_clausesOf (bs : List (C V)) (n : VSet V) (v : V) :
    v ∈ F (clausesOf bs) n ↔ ∀ b ∈ bs, v ∈ F b n := by
  induction bs with
  | nil => exact ⟨fun _ _ h => (by cases h), fun _ => trivial⟩
  | cons b bs ih =>
    have hb : (Fs.bound [] n fun n => (Fx (.none : C V) n).bind .normal (Fx b)) .normal = F b n := by
      show (Fs.bind .normal (Fx (.none : C V) ((n \ ofList []) ∪ ofList [])) (Fx b) .normal \ ofList []) ∪
        (n ∩ ofList []) = _
      rw [bound_nil]
      funext v
      exact propext
        ⟨fun h => h.elim (·.1) (fun h => by cases h.2), fun h => Or.inl ⟨h, fun h => by cases h⟩⟩
    show v ∈ F (.matchClause [] .none b (clausesOf bs)) n ↔ _
    rw [F_matchClause, hb, List.forall_mem_cons, ← ih]
    exact Iff.rfl

theorem G_clausesOf (bs : List (C V)) (x y : VSet V) :
    G κ (clausesOf bs) x y ↔ ∃ b ∈ bs, G κ b x y := by
  induction bs generalizing x with
  | nil => exact ⟨fun h => h.elim, fun ⟨_, h, _⟩ => by cases h⟩
  | cons b bs ih =>
    have hr : ∀ z w : VSet V, z = (w \ ofList []) ∪ (x ∩ ofList []) ↔ z = w := by
      intro z w
      rw [show (w \ ofList []) ∪ (x ∩ ofList []) = w from funext fun _ => propext
        ⟨fun h => h.elim (·.1) (fun h => by cases h.2), fun h => Or.inl ⟨h, fun h => by cases h⟩⟩]
    constructor
    · rintro (⟨w, hw, hz⟩ | ⟨hne, _⟩ | ⟨z, hz, hy⟩)
      · rcases hw with ⟨hne, _⟩ | ⟨w₁, ⟨_, rfl⟩, hw⟩
        · exact absurd rfl hne
        · rw [bound_nil] at hw
          rw [(hr _ _).mp hz]
          exact ⟨b, List.mem_cons_self, hw⟩
      · exact absurd rfl hne
      · have hzx : z = x := by
          rcases hz with ⟨w, ⟨_, rfl⟩, hz⟩ | ⟨_, hz⟩
          · rw [(hr _ _).mp hz, bound_nil]
          · exact hz
        subst hzx
        obtain ⟨b', hb', h⟩ := (ih z).mp hy
        exact ⟨b', List.mem_cons_of_mem _ hb', h⟩
    · rintro ⟨b', hb', h⟩
      rcases List.mem_cons.mp hb' with rfl | hb'
      · refine Or.inl ⟨y, Or.inr ⟨_, ⟨rfl, rfl⟩, ?_⟩, ((hr _ _).mpr rfl)⟩
        rw [bound_nil]; exact h
      · exact Or.inr (Or.inr ⟨x, Or.inr ⟨rfl, rfl⟩, (ih x).mpr ⟨b', hb', h⟩⟩)

/-- **Exhaustive match, `F`.** The intersection of the bodies, each resolved from the set after `e`. -/
theorem F_exhaustive_bodies (e : C V) (bs : List (C V)) (s : VSet V) (v : V) :
    v ∈ F (.matchExhaustive e (clausesOf bs)) s ↔ ∀ b ∈ bs, v ∈ F b (F e s) := by
  rw [F_matchExhaustive]; exact F_clausesOf bs _ v

/-- **Exhaustive match, `G`.** One set for each body, kept separate. -/
theorem G_exhaustive_bodies (e : C V) (bs : List (C V)) (x y : VSet V) :
    G κ (.matchExhaustive e (clausesOf bs)) x y ↔ ∃ y₁, G κ e x y₁ ∧ ∃ b ∈ bs, G κ b y₁ y := by
  simp only [G_matchExhaustive, G_clausesOf]

/-- **Non-exhaustive match, `G`.** One set for each body, and the set after `e`, where no clause runs. -/
theorem G_nonExhaustive_bodies (e : C V) (bs : List (C V)) (x y : VSet V) :
    G κ (.matchNonExhaustive e (clausesOf bs)) x y ↔
      ∃ y₁, G κ e x y₁ ∧ ((∃ b ∈ bs, G κ b y₁ y) ∨ y = y₁) := by
  simp only [G_matchNonExhaustive, G_clausesOf]

/-! ## Iteration

`Fs.loop` and `Gs.loop` are the one iteration rule. `k` is what the condition can be, `A` and `Ge` the condition,
`B` and `Gc` the body. Every construct that iterates is defined on top of it: `while` directly, and `foreach` and
the query `from` and `join` clauses through `each`, whose condition is fetching the next member. -/

/-- `while`: the iteration rule with the condition `e`. -/
theorem Fx_while (e body : C V) (s : VSet V) :
    Fx (.whileStmt e body) s = Fs.loop (condOf e) (Fx e s) (Fx body ((condOf e).onTrue (Fx e s .normal))) := rfl
theorem Gx_while (e body : C V) (x : VSet V) :
    Gx κ (.whileStmt e body) x = Gs.loop (runCond e) (Gx κ e) (Gx κ body) x := rfl

/-- `F` of `while` when the condition is always true: the body's set at its breaks. -/
theorem F_while_true (e body : C V) (s : VSet V) (h : condOf e = .tt) :
    F (.whileStmt e body) s = Fx body ((condOf e).onTrue (F e s)) .brk := by
  simp [F, Fx, Fs.loop, h]

/-- `F` of `while` for any other condition: the condition's set. -/
theorem F_while_other (e body : C V) (s : VSet V) (h : condOf e ≠ .tt) :
    F (.whileStmt e body) s = F e s := by
  cases hk : condOf e
  · simp [F, Fx, Fs.loop, hk]
  · exact absurd hk h
  · simp [F, Fx, Fs.loop, hk]

/-- `each`: the iteration rule whose condition fetches the next member, which can always end the loop. -/
theorem Fs_each (vs : List V) (n : VSet V) (k : VSet V → Fs V) :
    Fs.each vs n k = Fs.loop .any (Fs.step n) (Fs.bound vs n k) := rfl
theorem Gs_each (vs : List V) (x : VSet V) (k : VSet V → Gs V) :
    Gs.each vs x k = Gs.loop .any Gs.step (fun x₁ => Gs.bound vs x₁ k) x := rfl

/-- `foreach` over a list, map, table, string, XML value, stream or range. -/
theorem Fx_foreach (vs : List V) (e body : C V) (s : VSet V) :
    Fx (.foreachStmt vs e body) s = (Fx e s).bind .normal fun n => Fs.each vs n (Fx body) := rfl
theorem Gx_foreach (vs : List V) (e body : C V) (x : VSet V) :
    Gx κ (.foreachStmt vs e body) x = (Gx κ e x).bind .normal fun y => Gs.each vs y (Gx κ body) := rfl

/-- `foreach` over an object: `each` after calling `iterator()`, with a call of `next()` before each member. -/
theorem Fx_foreachObject (vs : List V) (e body : C V) (s : VSet V) :
    Fx (.foreachObjectHere vs e body) s = Fs.overObject (Fx e s) vs (Fx body) ∧
    Fx (.foreachObjectImported vs e body) s = Fs.overObject (Fx e s) vs (Fx body) := ⟨rfl, rfl⟩
theorem Gx_foreachObject (vs : List V) (e body : C V) (x : VSet V) :
    Gx κ (.foreachObjectHere vs e body) x = Gs.overObject (rdOf κ .here) (Gx κ e x) vs (Gx κ body) ∧
    Gx κ (.foreachObjectImported vs e body) x = Gs.overObject (rdOf κ .imported) (Gx κ e x) vs (Gx κ body) :=
  ⟨rfl, rfl⟩

/-- A query's `from` clause: `each` over the rest of the query. -/
theorem Fx_from (vs : List V) (e rest : C V) (s : VSet V) :
    Fx (.fromClause vs e rest) s = (Fx e s).bind .normal fun n => Fs.each vs n (Fx rest) := rfl
theorem Gx_from (vs : List V) (e rest : C V) (x : VSet V) :
    Gx κ (.fromClause vs e rest) x = (Gx κ e x).bind .normal fun y => Gs.each vs y (Gx κ rest) := rfl

/-- A query's `join` clause: `each` over the joined collection, matching `l` with `r`. -/
theorem Fx_join (vs : List V) (e l r rest : C V) (s : VSet V) :
    Fx (.joinClause vs e l r rest) s =
      (Fx e s).bind .normal fun n =>
        Fs.each vs n fun m => ((Fx l m).bind .normal (Fx r)).op.bind .normal fun p => (Fx rest p).optional p := rfl
theorem Gx_join (vs : List V) (e l r rest : C V) (x : VSet V) :
    Gx κ (.joinClause vs e l r rest) x =
      (Gx κ e x).bind .normal fun y =>
        Gs.each vs y fun m => ((Gx κ l m).bind .normal (Gx κ r)).op.bind .normal fun p => (Gx κ rest p).optional p :=
  rfl

/-- A query's `from` over an object: `each` after calling `iterator()`. -/
theorem Fx_fromObject (vs : List V) (e rest : C V) (s : VSet V) :
    Fx (.fromObjectHere vs e rest) s = Fs.overObject (Fx e s) vs (Fx rest) ∧
    Fx (.fromObjectImported vs e rest) s = Fs.overObject (Fx e s) vs (Fx rest) := ⟨rfl, rfl⟩
theorem Gx_fromObject (vs : List V) (e rest : C V) (x : VSet V) :
    Gx κ (.fromObjectHere vs e rest) x = Gs.overObject (rdOf κ .here) (Gx κ e x) vs (Gx κ rest) ∧
    Gx κ (.fromObjectImported vs e rest) x = Gs.overObject (rdOf κ .imported) (Gx κ e x) vs (Gx κ rest) :=
  ⟨rfl, rfl⟩

end DA
