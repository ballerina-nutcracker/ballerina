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
import DefiniteAssignment.Basic

/-!
# Ballerina constructs, F and G

`C` is the type of Ballerina constructs: one constructor for each production of the expression, action and
statement grammar of the language specification. It is defined recursively, as the grammar is, so it contains
every Ballerina function body.

`F c s` is the set of variables definitely assigned at the end of `c` when `s` is definitely assigned before it.
`G c x` is the possible sets of variables that have a value at the end of `c` when `x` is the set that has a
value before it. Both are defined by recursion on `c`, one equation per construct.
-/

namespace DA

open VSet

/-- Where the target of a call, a method reference, a `start` or a `new` is defined. -/
inductive Defined where
  /-- In the module that contains the construct. -/
  | here
  /-- In a module that this module imports. -/
  | imported
  /-- Not known: the target of a call through a function value, which is whatever function the value holds, and of a
  method call, which is a method of whatever object it is called on. -/
  | unknown
  /-- Any code that holds a reference to `self`: a method of its class, or whatever code `self` is given to. No
  call has it as its target; a bare `self`, the construct `selfRef`, does. -/
  | holder
  /-- No code: an annotation value of this module, read through a typedesc value, so which one is not known. -/
  | annotation
  deriving Repr, DecidableEq

/-- Productions that leave the set unchanged, because nothing in them assigns. -/
inductive Unchanged where
  /-- `literal`. -/
  | literal
  /-- `transactional-expr`. -/
  | transactionalExpr
  /-- `xmlns-decl-stmt`. -/
  | xmlnsDeclStmt
  /-- `client-decl-stmt`. -/
  | clientDeclStmt
  /-- The literal `true`. -/
  | trueLiteral
  /-- The literal `false`. -/
  | falseLiteral
  /-- A `variable-reference-expr` that names a function of this module. -/
  | functionReferenceHere
  /-- A `variable-reference-expr` that names a function of an imported module. -/
  | functionReferenceImported
  deriving Repr

/-- Productions whose body runs later or on another strand, so the body changes nothing where they appear. -/
inductive Deferred where
  /-- `explicit-anonymous-function-expr`. -/
  | explicitAnonymousFunctionExpr
  /-- `infer-anonymous-function-expr`. -/
  | inferAnonymousFunctionExpr
  /-- `method-defn`, `remote-method-defn` and `resource-method-defn` in an `object-constructor-expr`. -/
  | methodDefn
  /-- `named-worker-decl`. -/
  | namedWorkerDecl
  /-- A `query-expr` whose `query-construct-type` is `stream`: its clauses run when the stream is read. -/
  | streamQueryExpr
  /-- A default held in a type descriptor that is written in a body: a field default of a `record-type-descriptor`,
  or a parameter default of a `function-type-descriptor` or of a method of an `object-type-descriptor`. It runs when
  a value of the type is built, or a function of the type is called, without it. Its parameters are the ones before
  it in the same function type. -/
  | typeDescriptorDefault
  deriving Repr

/-- Productions with the rule of their one part. -/
inductive Wrapper where
  /-- `( expression )` and `( action-or-expr )`. -/
  | parenthesized
  /-- `action-stmt`. -/
  | actionStmt
  /-- `call-stmt`. -/
  | callStmt
  /-- `checking-stmt`. -/
  | checkingStmt
  /-- `do-stmt`. -/
  | doStmt
  /-- `lock-stmt`. -/
  | lockStmt
  /-- `transaction-stmt`. -/
  | transactionStmt
  /-- `fork-stmt`, whose part is its `named-worker-decl`s. -/
  | forkStmt
  /-- `query-expr`, `query-action-or-expr` and `query-action`, whose part is the clauses. -/
  | queryExpr
  /-- `do-clause`. -/
  | doClause
  deriving Repr

/-- Productions that evaluate their parts in order and then perform an operation that can panic. -/
inductive Operation where
  /-- `string-template-expr`. -/
  | stringTemplateExpr
  /-- `xml-template-expr`. -/
  | xmlTemplateExpr
  /-- `tagged-data-template-expr`. -/
  | taggedDataTemplateExpr
  /-- `raw-template-expr`. -/
  | rawTemplateExpr
  /-- `list-constructor-expr`. -/
  | listConstructorExpr
  /-- `table-constructor-expr`. -/
  | tableConstructorExpr
  /-- `mapping-constructor-expr` that builds a map. -/
  | mappingConstructorExpr
  /-- `mapping-constructor-expr` that leaves out at least one field whose default is defined in an imported module and
  is not a constant expression, and none that `recordHereWithDefaults` is for. The default runs imported code. -/
  | recordImported
  /-- `mapping-constructor-expr` that leaves out at least one field whose default is defined in this module and is not
  a constant expression, so the default, code of this module, runs. The other fields do not matter. -/
  | recordHereWithDefaults
  /-- `mapping-constructor-expr` that builds a value of a record type of any module, where every field it leaves out
  that has a default has a constant expression as the default, such as `type R record { int a = 5; }; R r = {};`. -/
  | recordConstDefaults
  /-- `mapping-constructor-expr` that builds a value of a record type of this module with every field given, so no
  default runs. -/
  | recordHereAllGiven
  /-- `object-constructor-expr`: its field initializers are its parts, and building the object runs its `init`
  method, code of this module, since the object's class is defined where the expression is. -/
  | objectConstructorExpr
  /-- `new-expr`, explicit and implicit, of a class of this module. -/
  | newHere
  /-- `new-expr`, explicit and implicit, of a class of an imported module. -/
  | newImported
  /-- `field-access-expr` that is not a field of `self`. `self.x` is a `fieldRef`. -/
  | fieldAccessExpr
  /-- `optional-field-access-expr`. -/
  | optionalFieldAccessExpr
  /-- `xml-attribute-access-expr`: required and optional. -/
  | xmlAttributeAccessExpr
  /-- `annot-access-expr` of an annotation whose value is a constant, or is of another module. An access that names a
  type, class or service of this module whose annotation value is evaluated while the module initializes is a
  `moduleRef` of the variable that holds the value. -/
  | annotAccessExpr
  /-- `annot-access-expr` whose operand is a typedesc value, `t.@a`: it reads the annotation value of whatever type
  the operand holds. -/
  | annotAccessValueExpr
  /-- `member-access-expr`. -/
  | memberAccessExpr
  /-- `function-call-expr` of a function of this module. A function whose body is `external` is one of them: its
  native code can look up a function of this module by name and call it, and the call runs the defaults of the
  parameters it leaves out. -/
  | functionCallHere
  /-- `function-call-expr` of a function of an imported module, and `method-call-expr` on a value that is not an
  object or a stream, which calls a function of the language library. -/
  | functionCallImported
  /-- `method-call-expr` on an object, whatever its static type, or on a stream, which calls the `next` or `close` of
  the object that generates it. The code it runs is not known where it is called, as for a function value. An object
  type says which methods an object has, not which class it is of. A method of an imported class can run code of this
  module too: the `start` of a listener runs the methods of the services attached to it. -/
  | methodCallExpr
  /-- The call of a listener's `attach` that a service declaration makes, for a listener class of this module. -/
  | attachHere
  /-- The call of a listener's `attach` that a service declaration makes, for an imported listener class. `attach`
  keeps the service and runs none of its remote or resource methods. -/
  | attachImported
  /-- The call of `shouldRetry` that a `retry-stmt` makes, for a retry manager class of this module. The statement
  names the class, so it is known. -/
  | shouldRetryHere
  /-- The call of `shouldRetry` that a `retry-stmt` makes, for an imported retry manager class. -/
  | shouldRetryImported
  /-- A `function-call-expr` whose function is a value, such as a variable of a function type: the function it
  runs is not known where it is called. -/
  | functionValueCallExpr
  /-- A `field-access-expr` that names a method of an object, giving a function value. As for a method call, the code
  that it gives is not known. -/
  | methodReferenceExpr
  /-- `error-constructor-expr` that runs no default: the detail type has none, or the named arguments give every
  field that has one. -/
  | errorConstructorExpr
  /-- `error-constructor-expr` that leaves out a field of the detail record whose default is defined in this
  module, so the default, code of this module, runs. -/
  | errorDefaultsHere
  /-- `error-constructor-expr` that leaves out fields of the detail record whose defaults are all defined in
  imported modules, so only imported code runs. -/
  | errorDefaultsImported
  /-- `type-cast-expr` and `type-cast-action-or-expr`. -/
  | typeCastExpr
  /-- `typeof-expr`. -/
  | typeofExpr
  /-- `unary-numeric-expr`. -/
  | unaryNumericExpr
  /-- `unary-logical-expr`. -/
  | unaryLogicalExpr
  /-- `multiplicative-expr`. -/
  | multiplicativeExpr
  /-- `additive-expr`. -/
  | additiveExpr
  /-- `shift-expr`. -/
  | shiftExpr
  /-- `range-expr`. -/
  | rangeExpr
  /-- `relational-expr`. -/
  | relationalExpr
  /-- `is-expr`. -/
  | isExpr
  /-- `equality-expr`. -/
  | equalityExpr
  /-- `binary-bitwise-expr`: and, xor and or. -/
  | binaryBitwiseExpr
  /-- `checking-expr` and `checking-action-or-expr` with `checkpanic`. -/
  | checkpanicExpr
  /-- `xml-filter-expr`. -/
  | xmlFilterExpr
  /-- `start-action` of a function of this module. Its operands are those of the call. The call itself is not one, since
  it runs on another strand, so a call that returns `never` does not make `start` one. -/
  | startHere
  /-- `start-action` of a function of an imported module. -/
  | startImported
  /-- `start-action` of a method of an object, or of a function value. -/
  | startUnknown
  /-- `wait-action`: single, multiple and alternate. -/
  | waitAction
  /-- `send-action`: synchronous and asynchronous. -/
  | sendAction
  /-- `receive-action`: single and multiple. -/
  | receiveAction
  /-- `flush-action`. -/
  | flushAction
  /-- `client-remote-method-call-action`, a method call. -/
  | clientRemoteMethodCallAction
  /-- `client-resource-access-action`, a method call. -/
  | clientResourceAccessAction
  /-- `commit-action`. -/
  | commitAction
  /-- `rollback-stmt`. -/
  | rollbackStmt
  /-- `assignment-stmt` and `compound-assignment-stmt` whose `lvexpr` is a `member-access-lvexpr`, or a
  `field-access-lvexpr` that is not a field of `self`. They assign to no variable. Both evaluate the
  value before the target, and the key of a member access in the target before its container, so the parts of
  `e₁[e₂][e₃] = e₄` are `e₄`, `e₃`, `e₂`, `e₁`. -/
  | memberAssignmentStmt
  /-- `order-by-clause`. -/
  | orderByClause
  /-- `limit-clause`. Its expression runs once for the query, not for each member, so it is not part of `rest` of the
  `fromClause`, but follows the `fromClause` in a `sequence`. -/
  | limitClause
  /-- `select-clause` and `select-action-clause`, with the `on-conflict-clause`. -/
  | selectClause
  /-- `collect-clause`. Like `limitClause`, it runs once, so it follows the `fromClause` in a `sequence`. The variables
  that the query declares have a value in it, so they are declared by a `letExpr` around it. -/
  | collectClause
  deriving Repr

/-- The four kinds of variable reference, by where the variable is declared. -/
inductive VarKind where
  /-- A local variable, declared by a construct that encloses the reference: `x`. -/
  | local
  /-- A variable of this module, declared at module level: `x`. -/
  | module
  /-- A field of the object the method runs on: `self.x`. -/
  | field
  /-- A variable of another module: `m:x`. -/
  | external
  /-- A `configurable` module variable of this module. It gets its value among the module's initializers: the
  configured value, or else its default, which can run any code. -/
  | configurable
  /-- The variable that holds an annotation value of this module that is not a constant. The value is evaluated among
  the module's initializers. -/
  | annotation
  deriving Repr, DecidableEq

/-- Where the function is defined whose value `p` gives, if it is a function of this module. The value can go
anywhere: into a variable, a list or an object, or to imported code as an argument, and whatever holds it may call
it. A function of an imported module reads no variable of this module, so a reference to one asks for nothing here;
the variables of other modules that it reads are asked for where it is called. -/
def Unchanged.target : Unchanged → Option Defined
  | .functionReferenceHere => some .here
  | _ => none

/-- Where the code that `p` runs is defined, if it runs any: the target of a call, a method reference,
a `start`, a `new` or a client action, and the defaults of a record type, which a mapping constructor and an error
constructor run for the fields they leave out. A default that is a constant expression refers to no variable and
calls nothing (`readsNothing_safe`), so a record that runs no other default has no target. -/
def Operation.target : Operation → Option Defined
  | .newHere => some .here
  | .newImported => some .imported
  | .functionCallHere => some .here
  | .functionCallImported => some .imported
  | .functionValueCallExpr => some .unknown
  | .methodCallExpr => some .unknown
  | .attachHere => some .here
  | .attachImported => some .imported
  | .shouldRetryHere => some .here
  | .shouldRetryImported => some .imported
  | .methodReferenceExpr => some .unknown
  | .startHere => some .here
  | .startImported => some .imported
  | .startUnknown => some .unknown
  | .clientRemoteMethodCallAction => some .unknown
  | .clientResourceAccessAction => some .unknown
  | .recordImported => some .imported
  | .recordHereWithDefaults => some .here
  | .recordConstDefaults => none
  | .objectConstructorExpr => some .here
  | .errorDefaultsHere => some .here
  | .errorDefaultsImported => some .imported
  | .annotAccessValueExpr => some .annotation
  | _ => none

/-- A Ballerina construct. `V` is the type of variables. -/
inductive C (V : Type) : Type where
  /-- An empty list, an empty `statement-block`, or an optional part that is absent. -/
  | none
  /-- `first` and then `rest`: a `statement*`, an `arg-list`, or any other list of parts in the grammar. -/
  | sequence (first rest : C V)
  /-- A production that leaves the set unchanged. -/
  | unchanged (p : Unchanged)
  /-- `variable-reference-expr` `x` for a local variable `v`, declared by a construct that encloses it. -/
  | localRef (v : V)
  /-- `variable-reference-expr` `x` for a variable `v` of this module. -/
  | moduleRef (v : V)
  /-- `field-access-expr` `self.x` for a field `v` of the object a method runs on. -/
  | fieldRef (v : V)
  /-- `self` on its own, used for anything but `self.x`: an argument, a value, an operand, and the receiver of
  `self.m()`, `self->m()`, `start self.m()` and the method reference `self.m`. From here on other code may hold a
  reference to the object. -/
  | selfRef
  /-- `variable-reference-expr` `m:x` for a variable `v` of another module. -/
  | externalRef (v : V)
  /-- `variable-reference-expr` `x` for a `configurable` variable `v` of this module. -/
  | configurableRef (v : V)
  /-- A production whose body runs later or on another strand. `vs` is its parameters, which have a value in
  the body. -/
  | deferred (p : Deferred) (vs : List V) (body : C V)
  /-- A production with the rule of its one part. -/
  | wrapper (p : Wrapper) (part : C V)
  /-- A production that evaluates its parts in order and then performs an operation that can panic. -/
  | operation (p : Operation) (parts : C V)
  /-- `let-expr` with one `let-var-decl`, which declares `vs`. Several declarations nest. -/
  | letExpr (vs : List V) (value body : C V)
  /-- `logical-expr`: `a && b` and `a || b`. -/
  | logicalExpr (a b : C V)
  /-- `nil-conditional-expr`: `a ?: b`. -/
  | nilConditionalExpr (a b : C V)
  /-- `ternary-conditional-expr`: `c ? a : b`. -/
  | ternaryConditionalExpr (c a b : C V)
  /-- `xml-step-expr` `e/*` with a step extension: `e/*[i]` or `e/*.m(a)`. `extension` is what is evaluated for each
  item of `e`: for `.m(a)`, a call of a language library method with the argument `a`. If `e` has no item, nothing in it
  runs. Without an extension it is `none`. -/
  | xmlStepExpr (e extension : C V)
  /-- `checking-expr` and `checking-action-or-expr` with `check`. -/
  | checkExpr (e : C V)
  /-- `trap-expr` and `trap-action-or-expr`. -/
  | trapExpr (e : C V)
  /-- An expression `e` whose static type is `never`, so it never completes: a call of a function that returns
  `never`, or a `check` or `checkpanic` whose operand is always an error. `e` is the construct of the expression
  itself. The type checker decides this, as it decides that a match is exhaustive. -/
  | neverExpr (e : C V)
  /-- `from-clause` and `from-action-clause`, declaring `vs`. `rest` is the clauses that follow. -/
  | fromClause (vs : List V) (e rest : C V)
  /-- `where-clause`. -/
  | whereClause (e rest : C V)
  /-- `let-clause` and `let-action-clause` with one declaration, which declares `vs`. -/
  | letClause (vs : List V) (e rest : C V)
  /-- `join-clause`: `join vs in e₁ on l equals r`. The compiler evaluates `l` before the collection, so `e` is
  `sequence l e₁`. In an `outer join`, `r` may not run before the clauses that follow, so it is
  `nilConditionalExpr none r₁`. -/
  | joinClause (vs : List V) (e r rest : C V)
  /-- `from-clause` over an iterable object or a stream: it calls the object's `iterator()`, then the iterator's
  `next()` before each member. Both are method calls, so what they run is not known (`methodCallExpr`). -/
  | fromObject (vs : List V) (e rest : C V)
  /-- `join-clause` over an iterable object or a stream, calling `iterator()` and `next()`. Its parts are
  those of `joinClause`. -/
  | joinObject (vs : List V) (e r rest : C V)
  /-- A `group by` clause, declaring `vs` for its keys. The compiler accepts it; the specification does not
  have it. -/
  | groupByClause (vs : List V) (keys rest : C V)
  /-- `local-init-var-decl-stmt`, declaring the variables `vs` of its binding pattern. `rest` is the statements
  that follow it in its block, which are the scope of `vs`. -/
  | localInitVarDeclStmt (vs : List V) (e rest : C V)
  /-- `local-no-init-var-decl-stmt`, declaring `v`. `rest` is the statements that follow it in its block. -/
  | localNoInitVarDeclStmt (v : V) (rest : C V)
  /-- `assignment-stmt` `x = e` to a local variable `v`. -/
  | localAssign (v : V) (e : C V)
  /-- `assignment-stmt` `x = e` to a variable `v` of this module. -/
  | moduleAssign (v : V) (e : C V)
  /-- `assignment-stmt` `self.x = e` to a field `v`. -/
  | fieldAssign (v : V) (e : C V)
  /-- `compound-assignment-stmt` `x op= e` to a local variable `v`. It reads `v` and then assigns it. -/
  | localCompound (v : V) (e : C V)
  /-- `compound-assignment-stmt` `x op= e` to a variable `v` of this module. -/
  | moduleCompound (v : V) (e : C V)
  /-- `compound-assignment-stmt` `self.x op= e` to a field `v`. -/
  | fieldCompound (v : V) (e : C V)
  /-- `destructuring-assignment-stmt`, assigning to the variables `vs` of its binding pattern. -/
  | destructuringAssignmentStmt (vs : List V) (e : C V)
  /-- `if-else-stmt`. A missing `else` is `none`, and `else if` is an `ifElseStmt` as the else block. -/
  | ifElseStmt (e thenBlock elseBlock : C V)
  /-- `match-stmt` whose clauses cover every value of `e`, so one of them always runs. The type checker decides
  this, from the clauses without a guard. `clauses` is a list of `matchClause` that ends in `noClause`. -/
  | matchExhaustive (e clauses : C V)
  /-- `match-stmt` whose clauses may leave a value of `e` out, so it can end with no clause run. -/
  | matchNonExhaustive (e clauses : C V)
  /-- `match-clause` whose patterns declare `vs`. A missing `match-guard` is `none`. `rest` is the clauses that
  follow. -/
  | matchClause (vs : List V) (guard body rest : C V)
  /-- The empty list of `match-clause`s, which ends every list of them. It has no clause to run. -/
  | noClause
  /-- `foreach-stmt`, declaring `vs`, over a list, map, table, string, XML value or range. -/
  | foreachStmt (vs : List V) (e body : C V)
  /-- `foreach-stmt` over an iterable object: it calls the object's `iterator()` method, then the iterator's
  `next()` method before each iteration. Both are method calls, so what they run is not known. A stream is iterated in
  the same way, with the `next()` of the object that generates it. The object that a `range-expr` gives is not one of
  these: its methods are the language library's. -/
  | foreachObject (vs : List V) (e body : C V)
  /-- `while-stmt`. -/
  | whileStmt (e body : C V)
  /-- `break-stmt`. -/
  | breakStmt
  /-- `continue-stmt`. -/
  | continueStmt
  /-- `panic-stmt`. -/
  | panicStmt (e : C V)
  /-- `return-stmt` whose value may be something other than an error: the static type of `e` is not a subtype of
  `error`, such as `error?`. A `return` with no expression has `none`. -/
  | returnStmt (e : C V)
  /-- `return-stmt` whose value is always an error: the static type of `e` is a subtype of `error`. The type
  checker decides this. -/
  | returnErrorStmt (e : C V)
  /-- `fail-stmt`. -/
  | failStmt (e : C V)
  /-- `retry-stmt`. `manager` builds the retry manager of its `retry-spec`, as the `new` of the manager's class
  with the spec's arguments, so it runs that class's `init`. `shouldRetry` is the call of the manager's
  `shouldRetry` method, which runs after each attempt that fails. Each is the construct for where the class is
  defined: `newHere` and `shouldRetryHere` for a class of this module, the imported ones otherwise. -/
  | retryStmt (manager shouldRetry body : C V)
  /-- `retry-transaction-stmt`, with `manager` and `shouldRetry` as for `retry-stmt`. -/
  | retryTransactionStmt (manager shouldRetry body : C V)
  /-- `stmt-with-on-fail`: a statement with an `on-fail-clause` that declares `vs` for the error. -/
  | stmtWithOnFail (stmt : C V) (vs : List V) (handler : C V)

variable {V : Type}

/-- What the compiler knows about a condition from its static type: the type of the literal `true` is `true`, of
the literal `false` is `false`, and of any other construct `boolean`. `F` and the check of `if` and `while` use it.
-/
def condOf : C V → Cond
  | .unchanged .trueLiteral => .tt
  | .unchanged .falseLiteral => .ff
  | _ => .any

/-- What a condition evaluates to at runtime, read from the construct: the literal `true` always evaluates to true,
the literal `false` to false, and any other construct can evaluate to either. `G` uses it, so which branches `G`
runs is decided by the condition's construct, not by a tag or by the static type. -/
def runCond : C V → Cond
  | .unchanged .trueLiteral => .tt
  | .unchanged .falseLiteral => .ff
  | _ => .any

/-- The static type of a condition agrees with what it evaluates to. -/
theorem condOf_eq_runCond (e : C V) : condOf e = runCond e := by
  cases e <;> try rfl
  all_goals rename_i p; cases p <;> rfl

/-- `c` contains a `check` or a `fail` whose failure leaves `c`, or an iteration, whose fetch of the next member can
fail. A failure inside a body that runs later stays in that body, and one that an `on fail` clause handles leaves only
if the clause itself fails. A panic is not a failure, so `checkpanic` is not counted. -/
def mayFail : C V → Bool
  | .none => false
  | .sequence a b => mayFail a || mayFail b
  | .unchanged _ => false
  | .localRef _ => false
  | .moduleRef _ => false
  | .fieldRef _ => false
  | .selfRef => false
  | .externalRef _ => false
  | .configurableRef _ => false
  | .deferred _ _ _ => false
  | .wrapper _ part => mayFail part
  | .operation _ parts => mayFail parts
  | .letExpr _ value body => mayFail value || mayFail body
  | .logicalExpr a b => mayFail a || mayFail b
  | .nilConditionalExpr a b => mayFail a || mayFail b
  | .ternaryConditionalExpr c a b => mayFail c || mayFail a || mayFail b
  | .xmlStepExpr e extension => mayFail e || mayFail extension
  | .checkExpr _ => true
  | .trapExpr e => mayFail e
  | .neverExpr e => mayFail e
  | .fromClause _ _ _ => true
  | .whereClause e rest => mayFail e || mayFail rest
  | .letClause _ e rest => mayFail e || mayFail rest
  | .joinClause _ _ _ _ => true
  | .fromObject _ _ _ => true
  | .joinObject _ _ _ _ => true
  | .groupByClause _ keys rest => mayFail keys || mayFail rest
  | .localInitVarDeclStmt _ e rest => mayFail e || mayFail rest
  | .localNoInitVarDeclStmt _ rest => mayFail rest
  | .localAssign _ e => mayFail e
  | .moduleAssign _ e => mayFail e
  | .fieldAssign _ e => mayFail e
  | .localCompound _ e => mayFail e
  | .moduleCompound _ e => mayFail e
  | .fieldCompound _ e => mayFail e
  | .destructuringAssignmentStmt _ e => mayFail e
  | .ifElseStmt e thenBlock elseBlock => mayFail e || mayFail thenBlock || mayFail elseBlock
  | .matchExhaustive e clauses => mayFail e || mayFail clauses
  | .matchNonExhaustive e clauses => mayFail e || mayFail clauses
  | .matchClause _ guard body rest => mayFail guard || mayFail body || mayFail rest
  | .noClause => false
  | .foreachStmt _ _ _ => true
  | .foreachObject _ _ _ => true
  | .whileStmt e body => mayFail e || mayFail body
  | .breakStmt => false
  | .continueStmt => false
  | .panicStmt e => mayFail e
  | .returnStmt e => mayFail e
  | .returnErrorStmt e => mayFail e
  | .failStmt _ => true
  | .retryStmt m _ body => mayFail m || mayFail body
  | .retryTransactionStmt m _ body => mayFail m || mayFail body
  | .stmtWithOnFail _ _ handler => mayFail handler

mutual

/-- The static rule for every way of leaving `c`. `F` is its value for leaving normally. -/
def Fx : C V → VSet V → Fs V
  | .none, s => .leave .normal s
  | .sequence first rest, s => (Fx first s).bind .normal (Fx rest)
  | .unchanged p, s =>
      match p.target with
      | some _ => .read s
      | none => .leave .normal s
  | .localRef _, s => .read s
  | .moduleRef _, s => .read s
  | .fieldRef _, s => .read s
  | .selfRef, s => .read s
  | .externalRef _, s => .read s
  | .configurableRef _, s => .read s
  | .deferred _ vs body, s => .later s (.bound vs s (Fx body))
  | .wrapper _ part, s => Fx part s
  | .operation p parts, s =>
      match p.target with
      | some _ => ((Fx parts s).bind .normal Fs.read).op
      | none => (Fx parts s).op
  | .letExpr vs value body, s =>
      ((Fx value (s \ ofList vs)).bind .normal fun n => Fx body (n ∪ ofList vs)).restore vs s
  | .logicalExpr a b, s => (Fx a s).bind .normal fun n => (Fx b n).optional n
  | .nilConditionalExpr a b, s => (Fx a s).bind .normal fun n => (Fx b n).optional n
  | .ternaryConditionalExpr c a b, s => (Fx c s).bind .normal fun n => (Fx a n).meet (Fx b n)
  | .xmlStepExpr e extension, s => (Fx e s).bind .normal fun n => .loop .any (.leave .normal n) (Fx extension n)
  | .checkExpr e, s => (Fx e s).check
  | .trapExpr e, s => (Fx e s).trapped s
  | .neverExpr e, s => (Fx e s).never
  | .fromClause vs e rest, s => (Fx e s).bind .normal fun n => .each vs n (Fx rest)
  | .whereClause e rest, s => (Fx e s).bind .normal fun n => (Fx rest n).optional n
  | .letClause vs e rest, s =>
      ((Fx e (s \ ofList vs)).bind .normal fun n => Fx rest (n ∪ ofList vs)).restore vs s
  | .joinClause vs e r rest, s =>
      (Fx e s).bind .normal fun n =>
        .each vs n fun m =>
          (Fx r m).op.bind .normal fun p => (Fx rest p).optional p
  | .fromObject vs e rest, s => .overObject (Fx e s) vs (Fx rest)
  | .joinObject vs e r rest, s =>
      .overObject (Fx e s) vs fun m => (Fx r m).op.bind .normal fun p => (Fx rest p).optional p
  | .groupByClause vs keys rest, s => (Fx keys s).op.bind .normal fun n => .bound vs n (Fx rest)
  | .localInitVarDeclStmt vs e rest, s =>
      ((Fx e (s \ ofList vs)).bind .normal fun n => Fx rest (n ∪ ofList vs)).restore vs s
  | .localNoInitVarDeclStmt v rest, s => (Fx rest (s \ ofList [v])).restore [v] s
  | .localAssign v e, s => (Fx e s).bind .normal fun n => .leave .normal (n ∪ ofList [v])
  | .moduleAssign v e, s => (Fx e s).bind .normal fun n => .leave .normal (n ∪ ofList [v])
  | .fieldAssign v e, s => (Fx e s).bind .normal fun n => .leave .normal (n ∪ ofList [v])
  | .localCompound v e, s =>
      ((Fs.read s).bind .normal (Fx e)).op.bind .normal fun n => .leave .normal (n ∪ ofList [v])
  | .moduleCompound v e, s =>
      ((Fs.read s).bind .normal (Fx e)).op.bind .normal fun n => .leave .normal (n ∪ ofList [v])
  | .fieldCompound v e, s =>
      ((Fs.read s).bind .normal (Fx e)).op.bind .normal fun n => .leave .normal (n ∪ ofList [v])
  | .destructuringAssignmentStmt vs e, s => (Fx e s).bind .normal fun n => .leave .normal (n ∪ ofList vs)
  | .ifElseStmt e thenBlock elseBlock, s =>
      (Fx e s).bind .normal fun n =>
        (Fx thenBlock ((condOf e).onTrue n)).meet (Fx elseBlock ((condOf e).onFalse n))
  | .matchExhaustive e clauses, s => (Fx e s).bind .normal (Fx clauses)
  | .matchNonExhaustive e clauses, s => (Fx e s).bind .normal fun n => (Fx clauses n).nonExhaustive n
  | .matchClause vs guard body rest, s =>
      (Fs.bound vs s fun n => (Fx guard n).bind .normal (Fx body)).meet
        (((Fs.bound vs s (Fx guard)).optional s).bind .normal (Fx rest))
  | .noClause, _ => fun _ => univ
  | .foreachStmt vs e body, s => (Fx e s).bind .normal fun n => .each vs n (Fx body)
  | .foreachObject vs e body, s => .overObject (Fx e s) vs (Fx body)
  | .whileStmt e body, s => .loop (condOf e) (Fx e s) (Fx body ((condOf e).onTrue (Fx e s .normal)))
  | .breakStmt, s => .leave .brk s
  | .continueStmt, s => .leave .cont s
  | .panicStmt e, s => (Fx e s).bind .normal (.leave .panic)
  | .returnStmt e, s => (Fx e s).bind .normal .returns
  | .returnErrorStmt e, s => (Fx e s).bind .normal (.leave .errRet)
  | .failStmt e, s => (Fx e s).bind .normal (.leave .fail)
  | .retryStmt m q body, s =>
      (Fx m s).bind .normal fun n =>
        (Fx body n).recover (pick (mayFail body) (failureSet body n) (Fx body n .fail)) fun f =>
          (Fx q f).bind .normal (.leave .fail)
  | .retryTransactionStmt m q body, s =>
      (Fx m s).bind .normal fun n =>
        (Fx body n).recover (pick (mayFail body) (failureSet body n) (Fx body n .fail)) fun f =>
          (Fx q f).bind .normal (.leave .fail)
  | .stmtWithOnFail stmt vs handler, s => (Fx stmt s).recover (failureSet stmt s) fun f => .bound vs f (Fx handler)

/-- **The failure set.** The variables definitely assigned in `c` at the first `check` or `fail`, or at the end of `c`
if it has none, when `s` is the set before `c`. Where control flow branches, it is the intersection of the failure sets
of the branches; a branch without a `check` counts with its end. An assigned variable stays assigned, so every later
failure in `c` has at least these variables (`failureSet_under`). An `on fail` clause starts from this set. -/
def failureSet : C V → VSet V → VSet V
  | .none, s => s
  | .sequence first rest, s =>
      firstOf (mayFail first) (failureSet first s) (Fx first s) (failureSet rest (Fx first s .normal))
  | .unchanged _, s => s
  | .localRef _, s => s
  | .moduleRef _, s => s
  | .fieldRef _, s => s
  | .selfRef, s => s
  | .externalRef _, s => s
  | .configurableRef _, s => s
  | .deferred _ _ _, s => s
  | .wrapper _ part, s => failureSet part s
  | .operation _ parts, s => failureSet parts s
  | .letExpr vs e rest, s =>
      leaveScope vs s (firstOf (mayFail e) (failureSet e (s \ ofList vs)) (Fx e (s \ ofList vs))
        (failureSet rest (Fx e (s \ ofList vs) .normal ∪ ofList vs)))
  | .logicalExpr a b, s =>
      firstOf (mayFail a) (failureSet a s) (Fx a s) (failureSet b (Fx a s .normal) ∩ Fx a s .normal)
  | .nilConditionalExpr a b, s =>
      firstOf (mayFail a) (failureSet a s) (Fx a s) (failureSet b (Fx a s .normal) ∩ Fx a s .normal)
  | .ternaryConditionalExpr c a b, s =>
      firstOf (mayFail c) (failureSet c s) (Fx c s)
        (failureSet a (Fx c s .normal) ∩ failureSet b (Fx c s .normal))
  | .xmlStepExpr e extension, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (failureSet extension (Fx e s .normal) ∩ Fx e s .normal)
  | .checkExpr e, s => failureSet e s
  | .trapExpr _, s => s
  | .neverExpr e, s => firstOf (mayFail e) (failureSet e s) (Fx e s) univ
  | .fromClause _ e _, s => failureSet e s
  | .whereClause e rest, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (failureSet rest (Fx e s .normal) ∩ Fx e s .normal)
  | .letClause vs e rest, s =>
      leaveScope vs s (firstOf (mayFail e) (failureSet e (s \ ofList vs)) (Fx e (s \ ofList vs))
        (failureSet rest (Fx e (s \ ofList vs) .normal ∪ ofList vs)))
  | .joinClause _ e _ _, s => failureSet e s
  | .fromObject _ e _, s => failureSet e s
  | .joinObject _ e _ _, s => failureSet e s
  | .groupByClause vs keys rest, s =>
      firstOf (mayFail keys) (failureSet keys s) (Fx keys s)
        (leaveScope vs (Fx keys s .normal) (failureSet rest ((Fx keys s .normal \ ofList vs) ∪ ofList vs)))
  | .localInitVarDeclStmt vs e rest, s =>
      leaveScope vs s (firstOf (mayFail e) (failureSet e (s \ ofList vs)) (Fx e (s \ ofList vs))
        (failureSet rest (Fx e (s \ ofList vs) .normal ∪ ofList vs)))
  | .localNoInitVarDeclStmt v rest, s => leaveScope [v] s (failureSet rest (s \ ofList [v]))
  | .localAssign v e, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (Fx e s .normal ∪ ofList [v])
  | .moduleAssign v e, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (Fx e s .normal ∪ ofList [v])
  | .fieldAssign v e, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (Fx e s .normal ∪ ofList [v])
  | .localCompound v e, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (Fx e s .normal ∪ ofList [v])
  | .moduleCompound v e, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (Fx e s .normal ∪ ofList [v])
  | .fieldCompound v e, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (Fx e s .normal ∪ ofList [v])
  | .destructuringAssignmentStmt vs e, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (Fx e s .normal ∪ ofList vs)
  | .ifElseStmt e thenBlock elseBlock, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s)
        (failureSet thenBlock ((condOf e).onTrue (Fx e s .normal)) ∩
          failureSet elseBlock ((condOf e).onFalse (Fx e s .normal)))
  | .matchExhaustive e clauses, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (failureSet clauses (Fx e s .normal))
  | .matchNonExhaustive e clauses, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s) (failureSet clauses (Fx e s .normal) ∩ Fx e s .normal)
  | .matchClause vs guard body rest, s =>
      leaveScope vs s (firstOf (mayFail guard) (failureSet guard ((s \ ofList vs) ∪ ofList vs))
          (Fx guard ((s \ ofList vs) ∪ ofList vs))
          (failureSet body (Fx guard ((s \ ofList vs) ∪ ofList vs) .normal))) ∩
        firstOf (mayFail guard) (leaveScope vs s (failureSet guard ((s \ ofList vs) ∪ ofList vs)) ∩ s)
          ((Fs.bound vs s (Fx guard)).optional s)
          (failureSet rest ((Fs.bound vs s (Fx guard)).optional s .normal))
  | .noClause, _ => univ
  | .foreachStmt _ e _, s => failureSet e s
  | .foreachObject _ e _, s => failureSet e s
  | .whileStmt e body, s =>
      firstOf (mayFail e) (failureSet e s) (Fx e s)
        (failureSet body ((condOf e).onTrue (Fx e s .normal)) ∩
          Fs.loop (condOf e) (Fx e s) (Fx body ((condOf e).onTrue (Fx e s .normal))) .normal)
  | .breakStmt, _ => univ
  | .continueStmt, _ => univ
  | .panicStmt e, s => firstOf (mayFail e) (failureSet e s) (Fx e s) univ
  | .returnStmt e, s => firstOf (mayFail e) (failureSet e s) (Fx e s) univ
  | .returnErrorStmt e, s => firstOf (mayFail e) (failureSet e s) (Fx e s) univ
  | .failStmt e, s => failureSet e s
  | .retryStmt m _ body, s =>
      firstOf (mayFail m) (failureSet m s) (Fx m s) (failureSet body (Fx m s .normal))
  | .retryTransactionStmt m _ body, s =>
      firstOf (mayFail m) (failureSet m s) (Fx m s) (failureSet body (Fx m s .normal))
  | .stmtWithOnFail stmt vs handler, s =>
      Fx stmt s .normal ∩ leaveScope vs (failureSet stmt s)
        (failureSet handler ((failureSet stmt s \ ofList vs) ∪ ofList vs))

end

/-- The set from which `shouldRetry` runs after a failed attempt of a `retry` with this body: the failure set of the
body. If the body cannot fail, `shouldRetry` never runs. -/
def attemptSet (body : C V) (n : VSet V) : VSet V := pick (mayFail body) (failureSet body n) (Fx body n .fail)

/-- **What code may read, by the kinds of the variables.** `κ` gives the kind of each variable, from its
declaration. Code of this module may read this module's variables and other modules' variables; code of an
imported module only variables of other modules, since imports have no cycles; a function value may hold either,
and a method called on an object may run either.
An annotation access through a typedesc value may read any annotation value of this module.

None of them reads a field of the object being built, because none has a reference to it before a bare `self`
gives one away: that is `.holder`, every field, which the construct `selfRef` reads. A closure that `init` makes
reads fields too, but those reads are `fieldRef`s in its body, a `deferred` construct, checked where it is made.
`Escape.lean` has the argument. -/
def rdOf (κ : V → VarKind) : Defined → VSet V
  | .here => fun v => κ v ≠ .local ∧ κ v ≠ .field
  | .imported => fun v => κ v = .external
  | .unknown => fun v => κ v ≠ .local ∧ κ v ≠ .field
  | .holder => fun v => κ v = .field
  | .annotation => fun v => κ v = .annotation

/-- The runtime behaviour for every way of leaving `c`. `G` is its value for leaving normally. `κ` is the
declaration table: it gives every variable its kind, and so `rdOf κ t`, the variables that code defined where `t`
says may read. A call, a method reference, a `start`, a `new`, a client action, or a record or an error's detail
record built with the defaults of this module may read any one of them. A reference to a function of this module
runs nothing where it appears, but the function is a value from then on, so its body may run at any later time, as
the body of an anonymous function may.

A bare `self` puts the object in someone's hands: a variable, a parameter, a collection, a function value. From then
on code may read any one field through it, now or later. Reading it now is the worst case, since a field that has a
value keeps one (`selfRef_later`), so `selfRef` reads any one field where it appears. -/
def Gx (κ : V → VarKind) : C V → VSet V → Gs V
  | .none, x => .leave .normal x
  | .sequence first rest, x => (Gx κ first x).bind .normal (Gx κ rest)
  | .unchanged p, x =>
      match p.target with
      | some t => Gs.later x (Gs.readsAny (rdOf κ t))
      | none => .leave .normal x
  | .localRef v, x => .read v x
  | .moduleRef v, x => .read v x
  | .fieldRef v, x => .read v x
  | .selfRef, x => Gs.readsAny (rdOf κ .holder) x
  | .externalRef v, x => .read v x
  | .configurableRef v, x => .read v x
  | .deferred _ vs body, x => .later x fun x' => .bound vs x' (Gx κ body)
  | .wrapper _ part, x => Gx κ part x
  | .operation p parts, x =>
      match p.target with
      | some t => ((Gx κ parts x).bind .normal (Gs.readsAny (rdOf κ t))).op
      | none => (Gx κ parts x).op
  | .letExpr vs value body, x =>
      ((Gx κ value (x \ ofList vs)).bind .normal fun y => Gx κ body (y ∪ ofList vs)).restore vs x
  | .logicalExpr a b, x => (Gx κ a x).bind .normal fun y => (Gx κ b y).optional y
  | .nilConditionalExpr a b, x => (Gx κ a x).bind .normal fun y => (Gx κ b y).optional y
  | .ternaryConditionalExpr c a b, x => (Gx κ c x).bind .normal fun y => (Gx κ a y).join (Gx κ b y)
  | .xmlStepExpr e extension, x => (Gx κ e x).bind .normal (.loop .any (.leave .normal) (Gx κ extension))
  | .checkExpr e, x => (Gx κ e x).check
  | .trapExpr e, x => (Gx κ e x).bind .panic (.leave .normal)
  | .neverExpr e, x => (Gx κ e x).never
  | .fromClause vs e rest, x => (Gx κ e x).bind .normal fun y => .each vs y (Gx κ rest)
  | .whereClause e rest, x => (Gx κ e x).bind .normal fun y => (Gx κ rest y).optional y
  | .letClause vs e rest, x =>
      ((Gx κ e (x \ ofList vs)).bind .normal fun y => Gx κ rest (y ∪ ofList vs)).restore vs x
  | .joinClause vs e r rest, x =>
      (Gx κ e x).bind .normal fun y =>
        .each vs y fun m =>
          (Gx κ r m).op.bind .normal fun p => (Gx κ rest p).optional p
  | .fromObject vs e rest, x => .overObject (rdOf κ .unknown) (Gx κ e x) vs (Gx κ rest)
  | .joinObject vs e r rest, x =>
      .overObject (rdOf κ .unknown) (Gx κ e x) vs fun m =>
        (Gx κ r m).op.bind .normal fun p => (Gx κ rest p).optional p
  | .groupByClause vs keys rest, x => (Gx κ keys x).op.bind .normal fun y => .bound vs y (Gx κ rest)
  | .localInitVarDeclStmt vs e rest, x =>
      ((Gx κ e (x \ ofList vs)).bind .normal fun y => Gx κ rest (y ∪ ofList vs)).restore vs x
  | .localNoInitVarDeclStmt v rest, x => (Gx κ rest (x \ ofList [v])).restore [v] x
  | .localAssign v e, x => (Gx κ e x).bind .normal fun y => .leave .normal (y ∪ ofList [v])
  | .moduleAssign v e, x => (Gx κ e x).bind .normal fun y => .leave .normal (y ∪ ofList [v])
  | .fieldAssign v e, x => (Gx κ e x).bind .normal fun y => .leave .normal (y ∪ ofList [v])
  | .localCompound v e, x =>
      ((Gs.read v x).bind .normal (Gx κ e)).op.bind .normal fun y => .leave .normal (y ∪ ofList [v])
  | .moduleCompound v e, x =>
      ((Gs.read v x).bind .normal (Gx κ e)).op.bind .normal fun y => .leave .normal (y ∪ ofList [v])
  | .fieldCompound v e, x =>
      ((Gs.read v x).bind .normal (Gx κ e)).op.bind .normal fun y => .leave .normal (y ∪ ofList [v])
  | .destructuringAssignmentStmt vs e, x => (Gx κ e x).bind .normal fun y => .leave .normal (y ∪ ofList vs)
  | .ifElseStmt e thenBlock elseBlock, x =>
      (Gx κ e x).bind .normal fun y =>
        ((Gx κ thenBlock y).guard (runCond e ≠ .ff)).join ((Gx κ elseBlock y).guard (runCond e ≠ .tt))
  | .matchExhaustive e clauses, x => (Gx κ e x).bind .normal (Gx κ clauses)
  | .matchNonExhaustive e clauses, x => (Gx κ e x).bind .normal fun y => (Gx κ clauses y).optional y
  | .matchClause vs guard body rest, x =>
      (Gs.bound vs x fun y => (Gx κ guard y).bind .normal (Gx κ body)).join
        (((Gs.bound vs x (Gx κ guard)).optional x).bind .normal (Gx κ rest))
  | .noClause, _ => fun _ _ => False
  | .foreachStmt vs e body, x => (Gx κ e x).bind .normal fun y => .each vs y (Gx κ body)
  | .foreachObject vs e body, x => .overObject (rdOf κ .unknown) (Gx κ e x) vs (Gx κ body)
  | .whileStmt e body, x => .loop (runCond e) (Gx κ e) (Gx κ body) x
  | .breakStmt, x => .leave .brk x
  | .continueStmt, x => .leave .cont x
  | .panicStmt e, x => (Gx κ e x).bind .normal (.leave .panic)
  | .returnStmt e, x => (Gx κ e x).bind .normal .returns
  | .returnErrorStmt e, x => (Gx κ e x).bind .normal (.leave .errRet)
  | .failStmt e, x => (Gx κ e x).bind .normal (.leave .fail)
  | .retryStmt m q body, x =>
      (Gx κ m x).bind .normal (.retry fun y =>
        (Gx κ body y).bind .fail fun f => (Gx κ q f).bind .normal (.leave .fail))
  | .retryTransactionStmt m q body, x =>
      (Gx κ m x).bind .normal (.retry fun y =>
        (Gx κ body y).bind .fail fun f => (Gx κ q f).bind .normal (.leave .fail))
  | .stmtWithOnFail stmt vs handler, x => (Gx κ stmt x).bind .fail fun f => .bound vs f (Gx κ handler)

/-- **F.** The set of variables definitely assigned at the end of `c`, when the variables in `s` are definitely
assigned before it. It is the universal set when `c` never reaches its end. -/
def F (c : C V) (s : VSet V) : VSet V :=
  Fx c s .normal

/-- **G.** The possible sets of variables that have a value at the end of `c`, when exactly the variables in `x`
have a value before it. `G c x y` says that `y` is one of them. There is none when `c` never reaches its end. -/
def G (κ : V → VarKind) (c : C V) (x : VSet V) : VSet V → Prop :=
  Gx κ c x .normal

end DA
