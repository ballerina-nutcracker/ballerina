#!/usr/bin/env python3
# Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
#
# WSO2 LLC. licenses this file to you under the Apache License,
# Version 2.0 (the "License"); you may not use this file except
# in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.
"""Mutation test for the definite assignment proof.

Each mutation makes one rule wrong in a temporary copy of the project and runs `lake build`. The proof is doing
its job only if the build then fails. The unchanged project must build.

A failed build shows that the proof does not go through for the wrong rule. It does not by itself show that the
wrong rule is unsound: `DefiniteAssignment/Mutation.lean` proves that, for the relaxed if-else rule.

Usage: python3 mutation_test.py
"""

import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent

# (name, what the wrong rule says, file, text to replace, replacement)
MUTATIONS = [
    (
        "module init: configurables assigned at the start",
        "module initialization starts with the configurable variables assigned",
        "DefiniteAssignment/Init.lean",
        "def initStart (κ : V → VarKind) : VSet V := fun v => κ v = .external",
        "def initStart (κ : V → VarKind) : VSet V := fun v => κ v = .external ∨ κ v = .configurable",
    ),
    (
        "module init: a read of a configurable does not order the initializers",
        "the order need not put a configurable before an initializer that names it",
        "DefiniteAssignment/Init.lean",
        "  | .configurableRef w => w = v",
        "  | .configurableRef _ => False",
    ),
    (
        "module init: configurable defaults not checked",
        "stage one skips the default of a configurable variable",
        "DefiniteAssignment/Init.lean",
        "  (∀ d ∈ u.decls, ∀ e, d.init = some e → Checked",
        "  (∀ d ∈ u.decls, ∀ e, d.init = some e → κ d.v ≠ .configurable → Checked",
    ),
    (
        "module init: annotation values not checked",
        "stage one skips the annotation values",
        "DefiniteAssignment/Init.lean",
        "  (∀ d ∈ u.decls, ∀ e, d.init = some e → Checked",
        "  (∀ d ∈ u.decls, ∀ e, d.init = some e → κ d.v ≠ .annotation → Checked",
    ),
    (
        "annotation access through a typedesc value: reads nothing",
        "`t.@a` is accepted before the annotation values are evaluated",
        "DefiniteAssignment/Constructs.lean",
        "  | .annotation => fun v => κ v = .annotation",
        "  | .annotation => fun _ => False",
    ),
    (
        "type descriptor in a body: defaults not checked",
        "a default in a type descriptor may read a variable that is not assigned where the descriptor appears",
        "DefiniteAssignment/References.lean",
        "  | .deferred _ vs body, s => Checked",
        "  | .deferred .typeDescriptorDefault _ _, _ => True\n  | .deferred _ vs body, s => Checked",
    ),
    (
        "if-else: either branch",
        "a variable assigned on one branch of if-else counts as assigned",
        "DefiniteAssignment/Constructs.lean",
        "(Fx thenBlock ((condOf e).onTrue n)).meet (Fx elseBlock ((condOf e).onFalse n))",
        "fun x => Fx thenBlock ((condOf e).onTrue n) x ∪ Fx elseBlock ((condOf e).onFalse n) x",
    ),
    (
        "condition: the check trusts a type the construct does not have",
        "the check takes a literal other than `true` to be always true, as a tag could",
        "DefiniteAssignment/Constructs.lean",
        "def condOf : C V → Cond\n  | .unchanged .trueLiteral => .tt",
        "def condOf : C V → Cond\n  | .unchanged .literal => .tt\n  | .unchanged .trueLiteral => .tt",
    ),
    (
        "condition: G skips a branch the construct can take",
        "at runtime, a literal other than `true` never takes the else branch",
        "DefiniteAssignment/Constructs.lean",
        "def runCond : C V → Cond\n  | .unchanged .trueLiteral => .tt",
        "def runCond : C V → Cond\n  | .unchanged .literal => .tt\n  | .unchanged .trueLiteral => .tt",
    ),
    (
        "declaration: counts as assigning",
        "a declaration without an initializer gives the variable a value",
        "DefiniteAssignment/Constructs.lean",
        "| .localNoInitVarDeclStmt v rest, s => (Fx rest (s \\ ofList [v])).restore [v] s",
        "| .localNoInitVarDeclStmt v rest, s => (Fx rest (s ∪ ofList [v])).restore [v] s",
    ),
    (
        "declaration: runtime keeps the old value",
        "at runtime a declaration without an initializer leaves the value the variable had, as on the next iteration of a loop",
        "DefiniteAssignment/Constructs.lean",
        "| .localNoInitVarDeclStmt v rest, x => (Gx κ rest (x \\ ofList [v])).restore [v] x",
        "| .localNoInitVarDeclStmt v rest, x => (Gx κ rest x).restore [v] x",
    ),
    (
        "exhaustive match: any clause",
        "a variable assigned in one clause of an exhaustive match counts as assigned",
        "DefiniteAssignment/Constructs.lean",
        """      (Fs.bound vs s fun n => (Fx guard n).bind .normal (Fx body)).meet
        (((Fs.bound vs s (Fx guard)).optional s).bind .normal (Fx rest))""",
        """      fun e => (Fs.bound vs s fun n => (Fx guard n).bind .normal (Fx body)) e ∪
        (((Fs.bound vs s (Fx guard)).optional s).bind .normal (Fx rest)) e""",
    ),
    (
        "exhaustive match: keeps the path where no clause matches",
        "after an exhaustive match, F has only what was assigned before the clauses, as the one rule for every match did",
        "DefiniteAssignment/Constructs.lean",
        "  | .noClause, _ => fun _ => univ",
        "  | .noClause, s => .leave .normal s",
    ),
    (
        "exhaustive match: runtime drops a clause",
        "at runtime only the first clause of a match can run",
        "DefiniteAssignment/Constructs.lean",
        "        (((Gs.bound vs x (Gx κ guard)).optional x).bind .normal (Gx κ rest))",
        "        (((Gs.bound vs x (Gx κ guard)).optional x).bind .normal fun _ _ _ => False)",
    ),
    (
        "non-exhaustive match: counts the clause bodies",
        "F of a non-exhaustive match is that of an exhaustive one",
        "DefiniteAssignment/Constructs.lean",
        "| .matchNonExhaustive e clauses, s => (Fx e s).bind .normal fun n => (Fx clauses n).nonExhaustive n",
        "| .matchNonExhaustive e clauses, s => (Fx e s).bind .normal (Fx clauses)",
    ),
    (
        "non-exhaustive match: runtime always runs a clause",
        "at runtime a non-exhaustive match never ends with no clause run",
        "DefiniteAssignment/Constructs.lean",
        "| .matchNonExhaustive e clauses, x => (Gx κ e x).bind .normal fun y => (Gx κ clauses y).optional y",
        "| .matchNonExhaustive e clauses, x => (Gx κ e x).bind .normal (Gx κ clauses)",
    ),
    (
        "non-exhaustive match: drops the clauses' other exits",
        "a return, panic, fail, break or continue in a clause of a non-exhaustive match is ignored",
        "DefiniteAssignment/Basic.lean",
        """def nonExhaustive (n : VSet V) (A : Fs V) : Fs V :=
  fun e =>
    match e with
    | .normal => n
    | e => A e""",
        """def nonExhaustive (n : VSet V) (_ : Fs V) : Fs V :=
  .leave .normal n""",
    ),
    (
        "exhaustive match: clauses not checked",
        "a reference in a clause of an exhaustive match is accepted wherever it appears",
        "DefiniteAssignment/References.lean",
        "| .matchExhaustive e clauses, s => Checked rd e s ∧ Checked rd clauses (F e s)",
        "| .matchExhaustive e _, s => Checked rd e s",
    ),
    (
        "non-exhaustive match: clauses not checked",
        "a reference in a clause of a non-exhaustive match is accepted wherever it appears",
        "DefiniteAssignment/References.lean",
        "| .matchNonExhaustive e clauses, s => Checked rd e s ∧ Checked rd clauses (F e s)",
        "| .matchNonExhaustive e _, s => Checked rd e s",
    ),
    (
        "while: ignores break",
        "after `while true`, every variable counts as assigned, whatever the breaks did",
        "DefiniteAssignment/Basic.lean",
        "      | .tt => B .brk",
        "      | .tt => univ",
    ),
    (
        "foreach: body always runs",
        "variables assigned in a foreach body count as assigned after the loop",
        "DefiniteAssignment/Constructs.lean",
        "| .foreachStmt vs e body, s => (Fx e s).bind .normal fun n => .each vs n (Fx body)",
        "| .foreachStmt vs e body, s => (Fx e s).bind .normal fun n => .bound vs n (Fx body)",
    ),
    (
        "xml step: the extension always runs",
        "what the extension of an XML step assigns counts after the step, as if the XML value always had an item",
        "DefiniteAssignment/Constructs.lean",
        "  | .xmlStepExpr e extension, s => (Fx e s).bind .normal fun n => .loop .any (.leave .normal n) (Fx extension n)",
        "  | .xmlStepExpr e extension, s => (Fx e s).bind .normal (Fx extension)",
    ),
    (
        "xml step: the extension is not checked",
        "an extension of an XML step may read any variable",
        "DefiniteAssignment/References.lean",
        "  | .xmlStepExpr e extension, s => Checked rd e s ∧ Checked rd extension (F e s)",
        "  | .xmlStepExpr e _, s => Checked rd e s",
    ),
    (
        "trap: ignores the panic",
        "after `trap e`, everything e assigns before its end counts as assigned",
        "DefiniteAssignment/Constructs.lean",
        "| .trapExpr e, s => (Fx e s).trapped s",
        "| .trapExpr e, s => Fx e s",
    ),
    (
        "scope exit: keeps the variable",
        "a variable assigned in a block still counts as assigned after its scope ends",
        "DefiniteAssignment/Basic.lean",
        "fun e => (A e \\ ofList vs) ∪ (s ∩ ofList vs)",
        "fun e => A e ∪ s",
    ),
    (
        "reference: not checked",
        "a local variable reference is accepted wherever it appears",
        "DefiniteAssignment/References.lean",
        "| .localRef v, s => v ∈ s",
        "| .localRef _, _ => True",
    ),
    (
        "compound assignment: read not checked",
        "`v += e` is accepted when v is not assigned",
        "DefiniteAssignment/References.lean",
        "| .localCompound v e, s => v ∈ s ∧ Checked rd e s",
        "| .localCompound _ e, s => True ∧ Checked rd e s",
    ),
    (
        "module reference: not checked",
        "a reference to a module variable is accepted wherever it appears",
        "DefiniteAssignment/References.lean",
        "| .moduleRef v, s => v ∈ s",
        "| .moduleRef _, _ => True",
    ),
    (
        "field reference: not checked",
        "a reference to a field of self is accepted wherever it appears",
        "DefiniteAssignment/References.lean",
        "| .fieldRef v, s => v ∈ s",
        "| .fieldRef _, _ => True",
    ),
    (
        "external reference: not checked",
        "a reference to another module's variable is accepted wherever it appears",
        "DefiniteAssignment/References.lean",
        "| .externalRef v, s => v ∈ s",
        "| .externalRef _, _ => True",
    ),
    (
        "configurable reference: not checked",
        "a reference to a configurable variable is accepted wherever it appears",
        "DefiniteAssignment/References.lean",
        "  | .configurableRef v, s => v ∈ s",
        "  | .configurableRef v, s => True",
    ),
    (
        "module compound assignment: read not checked",
        "`x += e` to a module variable is accepted when x is not assigned",
        "DefiniteAssignment/References.lean",
        "| .moduleCompound v e, s => v ∈ s ∧ Checked rd e s",
        "| .moduleCompound _ e, s => True ∧ Checked rd e s",
    ),
    (
        "retry: shouldRetry not checked",
        "the call of the retry manager's `shouldRetry` after a failed attempt is not checked",
        "DefiniteAssignment/References.lean",
        "  | .retryStmt m q body, s => Checked rd m s ∧ Checked rd body (F m s) ∧ Checked rd q (attemptSet body (F m s))",
        "  | .retryStmt m q body, s => Checked rd m s ∧ Checked rd body (F m s)",
    ),
    (
        "foreach over an object: methods read nothing",
        "at runtime `foreach` over an object calls no `iterator()` or `next()`",
        "DefiniteAssignment/Constructs.lean",
        "  | .foreachObject vs e body, x => .overObject (rdOf κ .unknown) (Gx κ e x) vs (Gx κ body)",
        "  | .foreachObject vs e body, x => .overObject (fun _ => False) (Gx κ e x) vs (Gx κ body)",
    ),
    (
        "foreach over an object: method reads not checked",
        "the check of `foreach` over an object ignores what `iterator()` and `next()` read",
        "DefiniteAssignment/References.lean",
        "      Checked rd e s ∧ rd .unknown ⊆ F e s ∧ Checked rd body ((F e s \\ ofList vs) ∪ ofList vs)",
        "      Checked rd e s ∧ True ∧ Checked rd body ((F e s \\ ofList vs) ∪ ofList vs)",
    ),
    (
        "from over an object: methods read nothing",
        "at runtime a `from` clause over an object calls no `iterator()` or `next()`",
        "DefiniteAssignment/Constructs.lean",
        "  | .fromObject vs e rest, x => .overObject (rdOf κ .unknown) (Gx κ e x) vs (Gx κ rest)",
        "  | .fromObject vs e rest, x => .overObject (fun _ => False) (Gx κ e x) vs (Gx κ rest)",
    ),
    (
        "join over an object: method reads not checked",
        "the check of a `join` clause over an object ignores what `iterator()` and `next()` read",
        "DefiniteAssignment/References.lean",
        """  | .joinObject vs e l r rest, s =>
      Checked rd e s ∧ rd .unknown ⊆ F e s ∧""",
        """  | .joinObject vs e l r rest, s =>
      Checked rd e s ∧ True ∧""",
    ),
    (
        "foreach over an object: methods taken to be imported",
        "the check of `foreach` over an object asks only for what imported code may read",
        "DefiniteAssignment/References.lean",
        "  | .foreachObject vs e body, s =>\n      Checked rd e s ∧ rd .unknown ⊆ F e s",
        "  | .foreachObject vs e body, s =>\n      Checked rd e s ∧ rd .imported ⊆ F e s",
    ),
    (
        "method call: taken to run imported code",
        "a method call may read only variables of other modules",
        "DefiniteAssignment/Constructs.lean",
        "  | .methodCallExpr => some .unknown",
        "  | .methodCallExpr => some .imported",
    ),
    (
        "start of a function value: taken to run imported code",
        "a `start` of a method or a function value may read only variables of other modules",
        "DefiniteAssignment/Constructs.lean",
        "  | .startUnknown => some .unknown",
        "  | .startUnknown => some .imported",
    ),
    (
        "call: what it may read not checked",
        "a call, reference, start, new or record with defaults is accepted whatever its code may read",
        "DefiniteAssignment/References.lean",
        "  | .operation p parts, s => Checked rd parts s ∧ ∀ t, p.target = some t → rd t ⊆ F parts s",
        "  | .operation p parts, s => Checked rd parts s",
    ),
    (
        "call: reads nothing at runtime",
        "at runtime a call, reference, start, new or record with defaults reads no variable",
        "DefiniteAssignment/Constructs.lean",
        "      | some t => ((Gx κ parts x).bind .normal (Gs.readsAny (rdOf κ t))).op",
        "      | some t => (Gx κ parts x).op",
    ),
    (
        "function reference: not checked",
        "a reference to a function of this module asks for no variable",
        "DefiniteAssignment/References.lean",
        "  | .unchanged p, s => ∀ t, p.target = some t → rd t ⊆ s",
        "  | .unchanged _, _ => True",
    ),
    (
        "function reference: never called",
        "at runtime nothing calls the function that a reference gives",
        "DefiniteAssignment/Constructs.lean",
        "      | some t => Gs.later x (Gs.readsAny (rdOf κ t))",
        "      | some _ => .leave .normal x",
    ),
    (
        "function reference: a plain value",
        "a reference to a function of this module is like a literal, in the check and at runtime",
        "DefiniteAssignment/Constructs.lean",
        "  | .functionReferenceHere => some .here",
        "  | .functionReferenceHere => none",
    ),
    (
        "call: code of this module reads nothing",
        "the declaration table gives code of this module no variable to read, as a free `rd` could",
        "DefiniteAssignment/Constructs.lean",
        "  | .here => fun v => κ v ≠ .local ∧ κ v ≠ .field",
        "  | .here => fun _ => False",
    ),
    (
        "init: initializers count as assigned",
        "a module variable with an initializer counts as assigned from the start, and only init is checked",
        "DefiniteAssignment/Init.lean",
        """  Checked rd u.toC (initStart κ) ∧ moduleVars κ ⊆ F u.toC (initStart κ) ∧
    moduleVars κ ⊆ Fx u.toC (initStart κ) .ret""",
        """  Checked rd u.body (initStart κ ∪ ofList u.initialized) ∧
    moduleVars κ ⊆ F u.body (initStart κ ∪ ofList u.initialized) ∧
    moduleVars κ ⊆ Fx u.body (initStart κ ∪ ofList u.initialized) .ret""",
    ),
    (
        "init: module variables in the starting set",
        "initialization starts with the module variables assigned, as a function body does",
        "DefiniteAssignment/Init.lean",
        "def initStart (κ : V → VarKind) : VSet V := fun v => κ v = .external",
        "def initStart (κ : V → VarKind) : VSet V := fun v => κ v ≠ .local",
    ),
    (
        "init: return not checked",
        "a variable need not be assigned when init returns early",
        "DefiniteAssignment/Init.lean",
        """  Checked rd u.toC (initStart κ) ∧ moduleVars κ ⊆ F u.toC (initStart κ) ∧
    moduleVars κ ⊆ Fx u.toC (initStart κ) .ret""",
        """  Checked rd u.toC (initStart κ) ∧ moduleVars κ ⊆ F u.toC (initStart κ) ∧
    True""",
    ),
    (
        "init: only declared variables must be assigned",
        "init must assign the variables that a declaration lists, not every variable of the module",
        "DefiniteAssignment/Init.lean",
        """  Checked rd u.toC (initStart κ) ∧ moduleVars κ ⊆ F u.toC (initStart κ) ∧
    moduleVars κ ⊆ Fx u.toC (initStart κ) .ret""",
        """  Checked rd u.toC (initStart κ) ∧ ofList u.vars ⊆ F u.toC (initStart κ) ∧
    ofList u.vars ⊆ Fx u.toC (initStart κ) .ret""",
    ),
    (
        "record: defaults run no code",
        "building a record of this module with its defaults runs no code of this module",
        "DefiniteAssignment/Constructs.lean",
        "  | .recordHereWithDefaults => some .here",
        "  | .recordHereWithDefaults => none",
    ),
    (
        "error constructor: defaults run no code",
        "building an error with the defaults of this module runs no code of this module, as before",
        "DefiniteAssignment/Constructs.lean",
        "  | .errorDefaultsHere => some .here\n",
        "",
    ),
    (
        "error constructor: defaults of this module taken as imported",
        "the defaults of this module that an error constructor runs read only other modules' variables",
        "DefiniteAssignment/Constructs.lean",
        "  | .errorDefaultsHere => some .here",
        "  | .errorDefaultsHere => some .imported",
    ),
    (
        "error constructor: imported defaults taken as code of this module",
        "the defaults of an imported module that an error constructor runs may read this module's variables",
        "DefiniteAssignment/Constructs.lean",
        "  | .errorDefaultsImported => some .imported",
        "  | .errorDefaultsImported => some .here",
    ),
    (
        "record: constant defaults run code",
        "building a record with constant defaults only may read what code of this module may read",
        "DefiniteAssignment/Constructs.lean",
        "  | .recordConstDefaults => none",
        "  | .recordConstDefaults => some .here",
    ),
    (
        "constant default: a call allowed",
        "a constant default may run any code",
        "DefiniteAssignment/Defaults.lean",
        "  | .operation p parts => p.target = none ∧ ReadsNothing parts",
        "  | .operation _ parts => True ∧ ReadsNothing parts",
    ),
    (
        "imports-only: rule dropped",
        "the imports-only rule without its restriction: only the check that takes this module's code to read nothing",
        "DefiniteAssignment/Init.lean",
        "  ImportsOnly u.toC ∧ CheckedInitWith (noHere (rdOf κ)) κ u",
        "  True ∧ CheckedInitWith (noHere (rdOf κ)) κ u",
    ),
    (
        "imports-only: code of this module allowed",
        "a call, new or record with defaults of this module may run during initialization",
        "DefiniteAssignment/Init.lean",
        "  | .operation p parts => p.target ≠ some .here ∧ p.target ≠ some .unknown ∧ ImportsOnly parts",
        "  | .operation p parts => True ∧ p.target ≠ some .unknown ∧ ImportsOnly parts",
    ),
    (
        "imports-only: function references allowed",
        "init may refer to a function of this module",
        "DefiniteAssignment/Init.lean",
        "  | .unchanged p => p.target ≠ some .here",
        "  | .unchanged _ => True",
    ),
    (
        "imports-only: function-value calls allowed",
        "init may call through a function value",
        "DefiniteAssignment/Init.lean",
        "  | .operation p parts => p.target ≠ some .here ∧ p.target ≠ some .unknown ∧ ImportsOnly parts",
        "  | .operation p parts => p.target ≠ some .here ∧ True ∧ ImportsOnly parts",
    ),
    (
        "imports-only: initializers not checked",
        "with only imported code, the initializers need not be checked",
        "DefiniteAssignment/Init.lean",
        "  ImportsOnly u.toC ∧ CheckedInitWith (noHere (rdOf κ)) κ u",
        "  ImportsOnly u.toC ∧ WeakCheckedInit κ u",
    ),
    (
        "retry: the manager runs no code",
        "building a `retry` manager and calling its `shouldRetry` run nothing, as before they were constructs",
        "DefiniteAssignment/Constructs.lean",
        """  | .retryStmt m q body, x =>
      (Gx κ m x).bind .normal (.retry fun y =>
        (Gx κ body y).bind .fail fun f => (Gx κ q f).bind .normal (.leave .fail))""",
        """  | .retryStmt m q body, x =>
      (Gs.leave .normal x).bind .normal (.retry fun y =>
        (Gx κ body y).bind .fail fun f => (Gs.leave .normal f).bind .normal (.leave .fail))""",
    ),
    (
        "imports-only: retry manager not covered",
        "the imports-only rule looks only at the body of a `retry`",
        "DefiniteAssignment/Init.lean",
        "  | .retryStmt m q body => ImportsOnly m ∧ ImportsOnly q ∧ ImportsOnly body",
        "  | .retryStmt m q body => ImportsOnly body",
    ),
    (
        "record default: restriction dropped",
        "a record field's default may call code of this module, checked as if that code read nothing",
        "DefiniteAssignment/Defaults.lean",
        "  ImportsOnly e ∧ Checked (noHere (rdOf κ)) e (s \\ ofList ms)",
        "  True ∧ Checked (noHere (rdOf κ)) e (s \\ ofList ms)",
    ),
    (
        "class init: starts with the fields assigned",
        "class init starts from the set a method starts from, with every field",
        "DefiniteAssignment/Class.lean",
        "def fieldStart (κ : V → VarKind) : VSet V := fun v => κ v ≠ .local ∧ κ v ≠ .field",
        "def fieldStart (κ : V → VarKind) : VSet V := fun v => κ v ≠ .local",
    ),
    (
        "bare self: not checked",
        "a bare `self`, such as the receiver of `self.m()`, is accepted before every field is assigned",
        "DefiniteAssignment/References.lean",
        "  | .selfRef, s => rd .holder ⊆ s",
        "  | .selfRef, _ => True",
    ),
    (
        "bare self: gives no field away",
        "neither `G` nor the check has other code read a field through a bare `self`",
        "DefiniteAssignment/Constructs.lean",
        "  | .holder => fun v => κ v = .field",
        "  | .holder => fun _ => False",
    ),
    (
        "calls: a function of this module reads fields",
        "code of this module is taken to read the fields of an object being built, which is too strict",
        "DefiniteAssignment/Constructs.lean",
        "  | .here => fun v => κ v ≠ .local ∧ κ v ≠ .field",
        "  | .here => fun v => κ v ≠ .local",
    ),
    (
        "calls: a function value reads fields",
        "a function value is taken to read the fields of an object being built, which is too strict",
        "DefiniteAssignment/Constructs.lean",
        "  | .unknown => fun v => κ v ≠ .local ∧ κ v ≠ .field",
        "  | .unknown => fun v => κ v ≠ .local",
    ),
    (
        "class init: return not checked",
        "a field need not be assigned when `init` returns early",
        "DefiniteAssignment/Class.lean",
        """  Checked rd u.toC (fieldStart κ) ∧ fieldVars κ ⊆ F u.toC (fieldStart κ) ∧
    fieldVars κ ⊆ Fx u.toC (fieldStart κ) .ret""",
        """  Checked rd u.toC (fieldStart κ) ∧ fieldVars κ ⊆ F u.toC (fieldStart κ) ∧
    True""",
    ),
    (
        "class init: initializers see init's parameters",
        "the parameters of `init` are bound before the field initializers run",
        "DefiniteAssignment/Class.lean",
        "def ClassUnit.toC (u : ClassUnit V) : C V := runFields u.fields u.initCall",
        "def ClassUnit.toC (u : ClassUnit V) : C V := .localInitVarDeclStmt u.params .none (runFields u.fields u.body)",
    ),
    (
        "class two stages: initializer assumes every initialized field",
        "stage one lets a field initializer assume every field that has an initializer",
        "DefiniteAssignment/Class.lean",
        "Checked (rdOf κ) e (fieldStart κ) ∧ ∀ s, Fx e s .ret = univ",
        "Checked (rdOf κ) e (fieldStage2 κ u) ∧ ∀ s, Fx e s .ret = univ",
    ),
    (
        "class imports-only: rule dropped",
        "class init may call this module's code, checked as if that code read nothing",
        "DefiniteAssignment/Class.lean",
        "  ImportsOnly u.toC ∧ CheckedClassWith (noHere (rdOf κ)) κ u",
        "  True ∧ CheckedClassWith (noHere (rdOf κ)) κ u",
    ),
    (
        "object constructor: runs no code",
        "an `object-constructor-expr` runs no code of this module, as before",
        "DefiniteAssignment/Constructs.lean",
        "  | .objectConstructorExpr => some .here\n",
        "",
    ),
    (
        "imports-only: foreach over an object allowed",
        "the imports-only rule lets `foreach` iterate over an object",
        "DefiniteAssignment/Init.lean",
        "  | .foreachObject _ _ _ => False",
        "  | .foreachObject _ e body => ImportsOnly e ∧ ImportsOnly body",
    ),
    (
        "imports-only: from and join over an object allowed",
        "the imports-only rule lets a query iterate over an object",
        "DefiniteAssignment/Init.lean",
        """  | .fromObject _ _ _ => False
  | .joinObject _ _ _ _ _ => False""",
        """  | .fromObject _ e rest => ImportsOnly e ∧ ImportsOnly rest
  | .joinObject _ e l r rest => ImportsOnly e ∧ ImportsOnly l ∧ ImportsOnly r ∧ ImportsOnly rest""",
    ),
    (
        "parameter default: later parameters",
        "a parameter default is checked with every parameter assigned",
        "DefiniteAssignment/Defaults.lean",
        "  Checked (rdOf κ) (paramsRun ps body) (s \\ ofList (ps.map (·.v)))",
        "  Checked (rdOf κ) (paramsRun ps body) (s ∪ ofList (ps.map (·.v)))",
    ),
    (
        "two stages: initializer assumes every initialized variable",
        "an initializer may read any variable that has an initializer, not only those it names",
        "DefiniteAssignment/Init.lean",
        "  fun v => v ∈ initStart κ ∨ (v ∈ u.initialized ∧ SortEdge v e)",
        "  fun v => v ∈ initStart κ ∨ v ∈ u.initialized",
    ),
    (
        "two stages: order ignores references",
        "the initializers may run in any order, whatever they name",
        "DefiniteAssignment/Init.lean",
        "      (∀ e, d.init = some e → ∀ w, SortEdge w e → w ∈ u.initialized → w ∈ done) ∧",
        "      True ∧",
    ),
    (
        "self: a bare self is not checked",
        "self may be used as a value before every field is assigned",
        "DefiniteAssignment/References.lean",
        "  | .selfRef, s => rd .holder ⊆ s",
        "  | .selfRef, _ => True",
    ),
    (
        "self: checked as a call of imported code",
        "a bare self needs what code of an imported module may read, which has no field",
        "DefiniteAssignment/References.lean",
        "  | .selfRef, s => rd .holder ⊆ s",
        "  | .selfRef, s => rd .imported ⊆ s",
    ),
    (
        "self: whoever holds the object reads nothing",
        "code that gets the object cannot read its fields",
        "DefiniteAssignment/Constructs.lean",
        "  | .holder => fun v => κ v = .field",
        "  | .holder => fun _ => False",
    ),
    (
        "imports-only: a bare self is not checked",
        "the imports-only rule takes whoever holds the object to read nothing",
        "DefiniteAssignment/Init.lean",
        "  | .holder => rd .holder",
        "  | .holder => fun _ => False",
    ),
    (
        "two stages: bodies that run later give no edge",
        "the sort and stage one look only at references outside a body that runs later",
        "DefiniteAssignment/Init.lean",
        "  | .deferred _ _ body => SortEdge v body",
        "  | .deferred _ _ _ => False",
    ),
    (
        "two stages: a call gives an edge to the variable it calls through",
        "calling `g()` counts as naming `g`, though the compiler's sort does not see it",
        "DefiniteAssignment/Init.lean",
        """  | .operation .functionValueCallExpr (.moduleRef _) => False
  | .operation .functionValueCallExpr (.sequence (.moduleRef _) args) => SortEdge v args
""",
        "",
    ),
    (
        "two stages: stage one assumes the variable a call goes through",
        "stage one counts `g` as assigned in `g()`, without an edge in the sort",
        "DefiniteAssignment/Init.lean",
        "(v ∈ u.initialized ∧ SortEdge v e)",
        "(v ∈ u.initialized ∧ (SortEdge v e ∨ ∃ p, e = .operation p (.moduleRef v)))",
    ),
    (
        "two stages: return from init not checked",
        "a module variable need not be assigned when init returns early",
        "DefiniteAssignment/Init.lean",
        """    Checked (rdOf κ) u.body (stage2Set κ u) ∧ moduleVars κ ⊆ F u.body (stage2Set κ u) ∧
    moduleVars κ ⊆ Fx u.body (stage2Set κ u) .ret""",
        """    Checked (rdOf κ) u.body (stage2Set κ u) ∧ moduleVars κ ⊆ F u.body (stage2Set κ u) ∧
    True""",
    ),
    (
        "return: any value taken for an error",
        "`return e` with `e` of type `error?` counts as a return of an error, so nothing is required there",
        "DefiniteAssignment/Constructs.lean",
        "  | .returnStmt e, s => (Fx e s).bind .normal .returns",
        "  | .returnStmt e, s => (Fx e s).bind .normal (.leave .errRet)",
    ),
    (
        "return of an error: treated as an ordinary return",
        "every variable must be assigned where `init` returns an error, as before",
        "DefiniteAssignment/Constructs.lean",
        "  | .returnErrorStmt e, s => (Fx e s).bind .normal (.leave .errRet)",
        "  | .returnErrorStmt e, s => (Fx e s).bind .normal .returns",
    ),
    (
        "return of an error: not checked",
        "the expression of a return of an error may read any variable",
        "DefiniteAssignment/References.lean",
        "  | .returnErrorStmt e, s => Checked rd e s",
        "  | .returnErrorStmt _, _ => True",
    ),
    (
        "return of an error: caught by on fail",
        "at runtime a returned error goes to the enclosing `on fail`, as the error of a failed `check` does",
        "DefiniteAssignment/Constructs.lean",
        "  | .returnErrorStmt e, x => (Gx κ e x).bind .normal (.leave .errRet)",
        "  | .returnErrorStmt e, x => (Gx κ e x).bind .normal (.leave .fail)",
    ),
    (
        "never: the end can be reached",
        "an expression that never completes has, where it would complete, the set of its part, as before `neverExpr`",
        "DefiniteAssignment/Constructs.lean",
        "  | .neverExpr e, s => (Fx e s).never",
        "  | .neverExpr e, s => Fx e s",
    ),
    (
        "never: nothing is reached",
        "an expression that never completes has the universal set where it panics or fails too",
        "DefiniteAssignment/Constructs.lean",
        "  | .neverExpr e, s => (Fx e s).never",
        "  | .neverExpr _, _ => fun _ => univ",
    ),
    (
        "never: G lets it complete",
        "at runtime an expression of type `never` can complete",
        "DefiniteAssignment/Constructs.lean",
        "  | .neverExpr e, x => (Gx κ e x).never",
        "  | .neverExpr e, x => Gx κ e x",
    ),
    (
        "never: every check always fails",
        "a `check` never completes, whatever the type of its operand",
        "DefiniteAssignment/Constructs.lean",
        "  | .checkExpr e, s => (Fx e s).check\n",
        "  | .checkExpr e, s => (Fx e s).check.never\n",
    ),
    (
        "never: its part is not checked",
        "the check does not look inside an expression that never completes",
        "DefiniteAssignment/References.lean",
        "  | .neverExpr e, s => Checked rd e s",
        "  | .neverExpr _, _ => True",
    ),
    (
        "service: every module variable assigned",
        "a service is checked as other code of the module is, with every module variable assigned",
        "DefiniteAssignment/Service.lean",
        """∀ s ∈ m.services, CheckedService κ (stage2Set κ m.toInitUnit) s""",
        """∀ s ∈ m.services, CheckedService κ (functionStart κ) s""",
    ),
    (
        "service: fields assigned at the start",
        "a service's field initializers and init start with its fields assigned",
        "DefiniteAssignment/Service.lean",
        """  Checked (rdOf (s.kinds κ)) s.cls.toC (b \\ ofList s.vars) ∧""",
        """  Checked (rdOf (s.kinds κ)) s.cls.toC (b ∪ ofList s.vars) ∧""",
    ),
    (
        "service: methods not checked",
        "an ordinary method of a service is not checked as code that may run early",
        "DefiniteAssignment/Service.lean",
        """    (∀ m ∈ s.methods, Checked (rdOf (s.kinds κ)) m.2 (((b ∪ ofList s.vars) \\ ofList m.1) ∪ ofList m.1)) ∧
""",
        """    True ∧
""",
    ),
    (
        "service: on expressions not checked",
        "the on expressions and the calls of attach are not checked",
        "DefiniteAssignment/Service.lean",
        """    Checked (rdOf κ) s.attach b ∧ ∀ s', Fx s.attach s' .ret = univ""",
        """    True ∧ ∀ s', Fx s.attach s' .ret = univ""",
    ),
    (
        "service: return from init not checked",
        "a service's fields need not be assigned when its init returns early",
        "DefiniteAssignment/Service.lean",
        """ofList s.vars ⊆ Fx s.cls.toC (b \\ ofList s.vars) .ret ∧""",
        """True ∧""",
    ),
    (
        "failure set: a sequence counts its end",
        "the failure set of a sequence is that of its last part, though an earlier part can fail",
        "DefiniteAssignment/Constructs.lean",
        "      firstOf (mayFail first) (failureSet first s) (Fx first s) (failureSet rest (Fx first s .normal))",
        "      failureSet rest (Fx first s .normal)",
    ),
    (
        "failure set: if-else counts one branch",
        "the failure set of an if-else is that of the then block",
        "DefiniteAssignment/Constructs.lean",
        """        (failureSet thenBlock ((condOf e).onTrue (Fx e s .normal)) ∩
          failureSet elseBlock ((condOf e).onFalse (Fx e s .normal)))""",
        """        (failureSet thenBlock ((condOf e).onTrue (Fx e s .normal)))""",
    ),
    (
        "failure set: while ignores break",
        "the failure set of a loop is that of its body, though the loop can end by a break before it",
        "DefiniteAssignment/Constructs.lean",
        """        (failureSet body ((condOf e).onTrue (Fx e s .normal)) ∩
          Fs.loop (condOf e) (Fx e s) (Fx body ((condOf e).onTrue (Fx e s .normal))) .normal)""",
        """        (failureSet body ((condOf e).onTrue (Fx e s .normal)))""",
    ),
    (
        "failure set: a non-exhaustive match counts its clauses only",
        "the failure set of a match that may run no clause is that of its clauses",
        "DefiniteAssignment/Constructs.lean",
        "(failureSet clauses (Fx e s .normal) ∩ Fx e s .normal)",
        "(failureSet clauses (Fx e s .normal))",
    ),
    (
        "on fail: starts from the end of the statement",
        "the clause starts with what is assigned when the statement completes",
        "DefiniteAssignment/Constructs.lean",
        "(Fx stmt s).recover (failureSet stmt s) fun f",
        "(Fx stmt s).recover (Fx stmt s .normal) fun f",
    ),
    (
        "on fail: checked from the end of the statement",
        "the clause is checked with what is assigned when the statement completes",
        "DefiniteAssignment/References.lean",
        "((failureSet stmt s \\ ofList vs) ∪ ofList vs)",
        "((F stmt s \\ ofList vs) ∪ ofList vs)",
    ),
]


def build(project: Path) -> tuple[bool, str]:
    result = subprocess.run(["lake", "build"], cwd=project, capture_output=True, text=True, check=False)
    return result.returncode == 0, result.stdout + result.stderr


def failing_theorems(output: str) -> str:
    """The theorems whose proofs no longer check, in the order Lean reports them."""
    names = []
    for match in re.finditer(r"error: \S*?(DefiniteAssignment/\w+\.lean):(\d+):\d+:", output):
        path, line = match.group(1), int(match.group(2))
        lines = (ROOT / path).read_text(encoding="utf-8").splitlines()
        for text in reversed(lines[:line]):
            found = re.match(r"theorem (\S+)", text)
            if found:
                if found.group(1) not in names:
                    names.append(found.group(1))
                break
    return ", ".join(names) if names else "the build"


def main() -> int:
    ok, output = build(ROOT)
    if not ok:
        print("The unchanged project does not build:")
        print(output)
        return 1
    print("unchanged project: builds")
    failed = False
    for name, meaning, path, old, new in MUTATIONS:
        with tempfile.TemporaryDirectory() as tmp:
            project = Path(tmp) / "project"
            shutil.copytree(ROOT, project, symlinks=True)
            target = project / path
            source = target.read_text(encoding="utf-8")
            if source.count(old) != 1:
                print(f"{name}: the text to mutate was not found exactly once in {path}")
                failed = True
                continue
            target.write_text(source.replace(old, new), encoding="utf-8")
            ok, output = build(project)
        if re.search(r"unknown identifier|unexpected token", output):
            print(f"{name}: BROKEN, the mutated text is not valid Lean")
            failed = True
        elif ok:
            print(f"{name}: NOT CAUGHT, the build still passes with: {meaning}")
            failed = True
        else:
            print(f"{name}: rejected, fails in {failing_theorems(output)}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
