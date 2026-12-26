# Definite assignment: F, G and the soundness proof

The Ballerina specification requires a local variable to be definitely assigned at each reference, but gives no
rules for deciding it. This directory defines the rules for every Ballerina construct and proves them sound in
[Lean 4](https://lean-lang.org).

## Definitions

For a Ballerina construct `c`:

- `F c s` is the set of variables definitely assigned at the end of `c`, when the variables in `s` are definitely
  assigned before it.
- `G c x` is the possible sets of variables that have a value at the end of `c` at runtime, when exactly the
  variables in `x` have a value before it.

`C` is the type of constructs. It has one constructor for each production of the expression, action and statement
grammar in the language specification, and it is defined recursively, as the grammar is. `F` and `G` are defined
by recursion on `C`, one equation per construct.

A construct that never reaches its end, such as `break` or `return`, has the universal set as `F` and no set in
`G`. To give the rule for a loop, an `on fail` clause or a `trap`, the same two questions are also answered at
each `break`, `continue`, `fail`, `return` and panic that leaves a construct. In Lean these are `Fx` and `Gx`, and
`F` and `G` are their values at the end of the construct.

## References

A variable reference reads a variable. It assigns nothing, so `F c s = s` and `G c x = [x]`. `G` also records
the read when the variable has no value: that is an unassigned read, and nothing catches it.

There are six kinds of reference, each its own construct, by what is referred to. Assignments and
compound assignments are split the same way.

| Construct | Reference | Where its value comes from |
|---|---|---|
| `localRef v` | `x` | Declared by a construct that encloses the reference. The declaration removes it from the set; an initializer or an assignment (`localAssign`) adds it. |
| `moduleRef v` | `x` | A variable of this module. In a function body it is in the starting set; in module initialization it is not. `moduleAssign` assigns it. |
| `fieldRef v` | `self.x` | A field of the object a method runs on, in the starting set of a method. `fieldAssign` assigns it. |
| `selfRef` | `self` | The object itself, used for anything but `self.x`: an argument, a value, and the receiver of `self.m()`, `start self.m()` and `self.m`. It gives the object away, so it needs every field. |
| `externalRef v` | `m:x` | A variable of another module, initialized before this one, so in every starting set. |
| `configurableRef v` | `x` | A `configurable` variable of this module. It gets its value among the module's initializers: the configured value, or its default. So it is in the starting set of a function body and not in that of module initialization, and its default is checked as an initializer. |

A declaration table `κ : V → VarKind` gives the kind of every variable. It decides the starting sets
(`bodyStart`, and `initStart` in module initialization) and what code may read at a call (`rdOf κ`): code of this
module may read every variable that is neither local nor a field, imported code only other modules' variables. Only
`selfRef` reads fields for other code, all of them (`rdOf κ .holder`). The kind `annotation`
is for the variable the compiler makes for an annotation value that is not a constant: `T.@a` is a `moduleRef` of it.

A read assigns nothing whatever its kind, so `F` and `G` treat them alike; each has its own equation in the
check, so a wrong rule for one kind can be written and is caught.
A field access on anything other than `self` is not a variable reference: it is an operation on a value.

`self` itself, without a field, is `selfRef`: the initializer in `C c = self;`, an argument, the operand of `return`,
the collection of a `foreach`, and the receiver of `self.m()`, `self->m()`, `start self.m()` and the method reference
`self.m`. Whoever gets the object may read any of its fields, now or later, whichever module their code is in, so `G`
models it as code that may read `rdOf κ .holder`, every field, and the check needs every field in the set there. In a
method every field is in the starting set, so it costs nothing (`selfRef_checked_in_method`); in a class `init` it
means that `self` may be used as a value only after the last field is assigned.

A call of a named function, a `start` of one and a `new` say where their target is defined: in this module (`here`)
or in an imported one (`imported`). The target of a call through a function value, `functionValueCallExpr`, is
`unknown`: the function it runs is not known where it is called. So is the target of every method call,
`methodCallExpr`, whatever the static type of the object, and of a method reference, a client action and a `start` of a
method or a function value. `G` does not run the target's body. It models the call as code that may read any one variable of `rdOf κ t`, where `t` is where the target is
defined, the same way a read is modelled: for each such variable that has no value, there is a run that reads it.
`G` takes the declaration table `κ`, not a free parameter, so what code may read at runtime is fixed by the
declarations. The check requires every variable of `rdOf κ t` to be in the set where the call runs. For a function
body, `rdOf κ .here` is every variable that is neither local nor a field and `rdOf κ .imported` is other modules'
variables, so the requirement holds.

An object type says which methods an object has, not which class it is of, and a method of an imported class can still
run code of this module: the `start` of a listener runs the methods of the services attached to it. Before this change a
method call was classified by the class of the static type, with target `imported` for an imported class. With only
`G` changed, `F_sound` still held and `checked_safe` failed, at a method call and at iteration over an object. The
check now asks for the variables of `rdOf κ .unknown` there too. The two calls of a method that the compiler makes itself
keep a known target: `attach` of a service declaration and `shouldRetry` of a `retry`. A `method-call-expr` on a value
that is not an object or a stream, such as `[1].map(f)`, calls a function of the language library, so it is a
`functionCallImported`.

| Theorem | What it proves |
|---|---|
| `methodsImported_unsound` | The check that takes a method call to run only imported code accepts `int b; int a = m:obj().m(); function init() { b = 1; }`, which has a run that reads `b` with no value. |
| `viaMethod_not_checked` | The check rejects that module. |
| `methodLast_checked` | `b = 1; a = 1; m:obj().m();` as the body of `init` passes: once every module variable is assigned, any method may be called. |
| `viaValue_not_checked`, `viaStartValue_not_checked` | The check rejects the module with `m:pick()()`, a call of a function value, or `start m:pick()()` in place of the method call. |

A `mapping-constructor-expr` that builds a record is classified by the defaults that run: those of the fields it
leaves out. A spread leaves out a field when its static type has no such field, or has it as an optional one, whether
or not the value has the field when the program runs.

| Construct | Defaults of the fields left out | Modelled as |
|---|---|---|
| `recordHereWithDefaults` | at least one is defined in this module and is not a constant expression | a call of this module |
| `recordImported` | otherwise, at least one is defined in an imported module and is not a constant expression | a call of an imported module |
| `recordConstDefaults` | all are constant expressions | no code |
| `recordHereAllGiven` | none: every field is given | no code |

A constant default, `int a = 5` or `Inner inner = {}` where the defaults of `Inner` are constant too, refers to no
variable and calls nothing: `readsNothing_safe` proves that such an expression never reads a variable with no
value, from any set. So `int b; R r = {}; function init() { b = 1; }` passes when the defaults of `R` are constant
(`viaConstRecord_checked`, and `viaConstRecord_twoStage`), and is rejected when one of them reads `b`
(`viaRecord_not_checked`). A reference to a `final` module variable is not a constant expression.

A function whose body is `external` is a function of this module like any other, `functionCallHere`. It has no
Ballerina body, but its native code can look up a function of this module by name and call it, and leaving out a
parameter runs the parameter's default. Both have a run that reads a module variable with no value.

A reference to a function of this module, `functionReferenceHere`, runs no code where it appears, but from then on
the function is a value: it can be stored in a variable, a list or an object, or handed to imported code such as
`map`, and whatever holds it may call it. So `G` lets its body run at any later time, as it does for an anonymous
function, except that the body is not in the construct, so it may read any one variable of `rdOf κ .here`. The check
requires every one of them to be assigned at the reference, wherever the value goes after it. A variable that has a
value keeps it (`Gx_keeps`), so that covers every later call. A method reference is as strict (`later_reads_iff`).
An anonymous function is not restricted this way, since its body is there to be checked. A reference to a function
of an imported module, `functionReferenceImported`, asks for nothing: it reads no variable of this module.

| Program, with `f` a function of this module and `m:apply` imported | Check | Theorem |
|---|---|---|
| `m:apply(f)` with `b` unassigned | rejects | `handed_reads_unassigned`, `handOver_not_checked` |
| `function () g = f; m:apply(g);` with `b` unassigned | rejects, at `g = f` | `handedThroughVariable_reads_unassigned`, `handOver_not_checked` |
| `m:apply(function () returns function () { return f; })` with `b` unassigned | rejects | `handedInside_reads_unassigned`, `handOver_not_checked` |
| `m:onStop(f); return error("no");` with `b` unassigned: `f` can run after `init` fails | rejects | `handedThenStops_reads_unassigned`, `handedThenStops_not_checked` |
| `b = 1; m:apply(f);`, and `m:apply(f)` in a function body | accepts | `handed_after_assignment_checked`, `handed_in_body_checked` |
| `m:apply(function (int x) returns int { return x; })` with `b` unassigned | accepts | `handedLiteral_checked` |
| `int b; function () g = f; function init() { b = 1; }` | rejects | `viaFnRef_reads_unassigned`, `viaFnRef_not_checked` |
| `int b; int[] a = [1].map(f); function init() { b = 1; }` | rejects | `viaHandOver_reads_unassigned`, `viaHandOver_not_checked` |
| the same with an anonymous function that reads no module variable | accepts | `viaLiteral_importsOnly` |

Before this change a function reference read nothing, for ever, and the check accepted all of these. `G` has only
the set of variables that have a value, not which functions a variable holds, so the rule is at the reference and
not at the call that hands the function over.

An `error-constructor-expr` builds the detail record of its error type, and runs the default of every field that its
named arguments leave out. It is one of three operations, by where the defaults it runs are defined:
`errorDefaultsHere` when at least one is defined in this module, `errorDefaultsImported` when all are defined in
imported modules, and `errorConstructorExpr` when it runs none, because the detail type has no default or every field
that has one is given. The first two have a target and are modelled as a call is. What counts is where each default is
defined, not where the detail type is: a record of this module that only includes an imported record has imported
defaults.

`Checked c s` is the rule the compiler enforces: every reference in `c` is at a point where the variable is in the
set `F` gives for that point. It is defined by recursion on `c`. A body that runs later (an anonymous function, a
method, a worker) is checked from the set where it appears, with its parameters added. `v += e` reads `v`, so it
is checked like a reference.

## Declarations

`int v;` takes away any value `v` had: in a loop the declaration runs again on each iteration, while `v` still holds
the previous iteration's value. `redeclared_reads_unassigned` proves that `int v; use(v);` reads `v` with no value
even where `v` had one, and `redeclared_not_checked` that the check rejects it. Before these examples, a `G` that kept
the old value at a declaration passed every theorem once two proof steps were reworded, so nothing tested the rule.

## Objects

An `object-constructor-expr` runs code of this module: its field initializers are its parts, and building the
object runs its `init`, so it is code with target `here`. `foreach` over an iterable object calls the object's
`iterator()` method and then the iterator's `next()` before each iteration. It is a construct of its own,
`foreachObject`, and both calls are modelled as method calls, code that may read `rdOf κ .unknown`. Iterating a stream
calls the `next()` of the object that generates it, so it is a `foreachObject` too. `iter_reads_unassigned` shows that
`foreach` over an object has a run that reads a module variable with no value, and `iter_not_checked` that the check
rejects it. `from` and `join` clauses over an iterable object or a stream are modelled the same way, as `fromObject` and
`joinObject`; `from_reads_unassigned` and `join_reads_unassigned` show the read. In module init, `viaFromObject_reads_unassigned` shows such a read before
`init` assigns `b`, and the imports-only rule rejects `from` and `join` over an object (`viaFromObject_not_importsOnly`, `viaJoinObject_not_importsOnly`). Before this change both passed it.

In module init, `viaObject_reads_unassigned` and `viaIter_reads_unassigned` show that an object constructor whose
`init` reads `b`, and `foreach` over an object whose `iterator()` reads `b`, each have a run that
reads `b` before `init` assigns it; the imports-only rule rejects both. Before this change both modules passed the
imports-only rule, because `G` ran no code for either.

## Error constructors

In module init, `viaError_reads_unassigned` shows that `error<D> a = error("x")`, where `D` has a field whose default
reads `b`, has a run that reads `b` before `init` assigns it. The check, the two-stage rule and the imports-only rule
reject it (`viaError_not_checked`, `viaError_not_twoStage`, `viaError_not_importsOnly`). `viaErrorAllGiven_accepted`
and `viaErrorImported_accepted` show that both the check and the imports-only rule accept the constructor that gives
the field and the one whose defaults are imported, and `viaErrorAfter_checked` that the check accepts the first
constructor after `b = 1;`. Before this change `errorConstructorExpr` was one operation with no target, and all three
rules accepted the first module.

## Retry

`retry<T>(args) { body }` builds its retry manager first, as `new T(args)`, which runs the `init` of `T`. After each
attempt that fails it calls the manager's `shouldRetry`, and then runs the body again or fails. Both are
constructs of their own in `retryStmt manager shouldRetry body`, so they are calls with a target like any other:
`newHere` and `shouldRetryHere` when `T` is a class of this module, the imported ones otherwise. The check checks
`shouldRetry` from the failure set of the body.

In module init, `viaRetry_reads_unassigned` shows that `int b; int a = 1; function init() { retry<R> () { b = 1; } }`,
with `R` a class of this module, has a run that reads `b` while `R` is built, and `viaRetry_not_importsOnly` shows
the imports-only rule rejects it. With `R` imported, `viaRetryImported_importsOnly` accepts it. Before this change
`retry` had no construct for its manager, and the imports-only rule accepted the first module.

## Conditions

`if` and `while` carry no tag. Which branches `G` runs is read from the condition's construct, by `runCond`: the
literal `true` always evaluates to true, the literal `false` to false, and any other construct can evaluate to
either, so `G` joins both branches. `F` and the check use `condOf`, what the compiler knows from the condition's
static type, and `condOf_eq_runCond` proves the two agree.

| Theorem | What it proves |
|---|---|
| `literal_cond_reads` | `if 1 { } else { use(v); }` has a run that takes the else branch and reads `v` with no value. |
| `literal_cond_not_checked` | So the check rejects it. |
| `true_cond_checked` | `if true { } else { use(v); }` passes: the else branch never runs. |

Before this change `if` carried a tag that both `F` and `G` trusted, so the same condition tagged "always true"
was proved safe while tagged "true or false" it read `v` with no value.

## Failure

An `on fail` clause runs after any `check` or `fail` in its statement, and which one failed is not known. It starts from
the failure set of the statement, `failureSet c s`: the variables definitely assigned at the first `check` or `fail` in
`c`, or at the end of `c` if it has none. Where control flow branches, it is the intersection over the branches. An
assigned variable stays assigned, so every later failure has at least these variables.

- An iteration counts as a `check`, because fetching the next member can fail. `checkpanic` does not count: it panics,
  and a panic does not reach an `on fail` clause.
- The failure set of a `while` is intersected with what is assigned after the loop, because a `break` can end the loop
  before the first `check` of its body.
- `shouldRetry` of a `retry` starts from the failure set of the body. If the body cannot fail, it never runs.

This is stricter than the set of variables assigned at every failure, `Fx c s .fail`, which `F` used before: a branch
without a `check` counts with its end. The simpler definition is the reason for the choice.

After `trap e`, exactly what was assigned before it is assigned (`F_trap`). Nothing that `e` assigns counts: only a
statement assigns, and the statements inside an expression are in the body of an anonymous function or method, or in a
`do` clause, which may not run.

| Theorem | What it proves |
|---|---|
| `failureSet_under` | The failure set is within what is assigned at every failure and at the end of the construct. |
| `failureSet_sound` | At runtime, each of its variables has a value wherever a failure leaves the construct, and where it completes. |
| `failureSet_sequence_first` | The first part of a sequence that can fail decides the failure set of the sequence. |
| `branch_not_checked` | `do { if c { x = 1; check f(); } check g(); } on fail { use(x); }` is rejected. |
| `nested_x_checked`, `nested_y_not_checked` | With `x = 1; y = 1; check f();` in one branch and `x = 1; check g(); y = 1;` in the other, the clause may use `x` and not `y`. |
| `onlyBranch_not_checked`, `onlyBranch_safe` | The first program without `check g()` is rejected too, though no run of it reads `x` with no value. |
| `loop_lacks_y`, `loop_then_check_fails_without_y` | `while true { if c { break; } y = 1; check f(); } check g();` can fail while `y` has no value, and its failure set does not have `y`. |
| `checkpanic_not_counted` | A `checkpanic` before `x = 1; check f();` does not take `x` out of the failure set. |

## Expressions that never complete

A call of a function that returns `never`, and a `check` or `checkpanic` whose operand is always an error, have the
static type `never`. `neverExpr e` is such an expression, and `e` its own construct:

```
F (neverExpr e) s = the universal set        G (neverExpr e) x = no set
```

Every other way of leaving is that of `e`, so `trap fatal()` still completes, when `fatal()` panics. In
`int x; if c { x = 1; } else { check error("stop"); } return x;` only the first branch reaches `return x`.

| Theorem | What it proves |
|---|---|
| `stopCheck_safe`, `stopCall_safe` | No run of that program, with `check error("stop")` or `fatal()`, reads `x` with no value. Proved from `G` alone. |
| `stopCheck_checked`, `stopCall_checked` | The check accepts both. |
| `mayStop_reads_unassigned`, `mayStop_not_checked` | With `check g()`, where `g` returns `error?`, the program reads `x` with no value, and the check rejects it. |
| `trapped_reads_unassigned`, `trapped_not_checked` | `int x; error e = trap fatal(); return x;` reads `x` with no value, and the check rejects it. |
| `stepped_reads_unassigned`, `stepped_not_checked` | `int x; xml r = items/*.get(fatal()); return x;` reads `x` with no value when `items` is empty, since the argument runs once for each item, and the check rejects it. |
| `collected_reads_unassigned`, `collected_not_checked` | `int x; from var _ in items where fatal() collect x;` reads `x` with no value when `items` is empty, since a `collect` clause runs once whatever the members, and the check rejects it. |
| `joinedOn_not_checked` | The check rejects `int x; from var _ in items join var _ in fatal() on x equals 1`, since the compiler evaluates `x` before the collection. |
| `joinedOuter_not_checked` | It also rejects `int x; from var _ in items outer join var _ in items on 1 equals fatal() select x`, since `select` runs even if no member is joined and `fatal()` never runs. |
| `Gx_never_check`, `Fx_never_check` | An always-failing `check e` is `fail e`, at runtime and in the rule. |
| `Gx_never_checkpanic`, `Fx_never_checkpanic` | An always-failing `checkpanic e` is `panic e`. |
| `neverExpr_exact` | If `e` has no run that completes, `neverExpr e` has exactly its runs. |
| `neverRule_unsound` | The rule is unsound for an expression that completes, so the classification must be right. |
| `viaStop_checked`, `viaStop_completes`, `classStop_checked` | `int b; function init() returns error? { if c { b = 1; } else { check error("i"); } }` passes, has a run that completes with `b` assigned, and the same `init` of a class passes. |
| `neverStarts_checked`, `neverStarts_never_ends` | An `init` that assigns nothing and always fails passes. It never completes or returns, so the module does not start. |
| `viaFatal_reads_unassigned`, `viaFatal_not_checked` | With `fatal()` of this module in place of the `check`, `fatal` may read `b` before it panics, and the check rejects it. |

Before this change a call and a `check` always had a run that completes, so the check rejected the first program,
which is safe.

## Match

A `match` is one of two constructs, by whether its clauses cover every value of the matched expression:
`matchExhaustive e clauses` or `matchNonExhaustive e clauses`. For clauses `P₁ => { b₁ } ... Pₙ => { bₙ }` that
have no guard and declare no variable:

```
F (matchExhaustive e clauses) s     =  F b₁ (F e s) ∩ ... ∩ F bₙ (F e s)
F (matchNonExhaustive e clauses) s  =  F e s

G (matchExhaustive e clauses) x     =  the sets of G b₁ y, ..., G bₙ y           for each y in G e x
G (matchNonExhaustive e clauses) x  =  the sets of G b₁ y, ..., G bₙ y, and y    for each y in G e x
```

The `y` in the last line is the run where no clause matches. A `return`, `panic`, `fail`, `break` or `continue` in a
clause leaves both constructs with the clause's set, as it leaves an `if-else`. In the clause list, `matchClause` is
one clause and the clauses after it, and `noClause` is the empty list: `F` is the universal set and `G` has no set,
the intersection and the union of nothing. A clause with a guard contributes the guard then the body, and the
clauses after it can still run.

| Theorem | What it proves |
|---|---|
| `F_exhaustive_bodies`, `G_exhaustive_bodies` | The equations of `matchExhaustive` above. |
| `F_matchNonExhaustive`, `G_nonExhaustive_bodies` | The equations of `matchNonExhaustive` above. `F_matchNonExhaustive` holds for every clause list. |
| `F_matchClause` | `F` of a clause list, with guards and declared variables, is the first clause's set intersected with `F` of the rest, both from the same set. |
| `exhaustive_checked` | `int x; match e { P₁ => { x = 1; } P₂ => { x = 1; } } use(x);` passes when the match is exhaustive. |
| `nonExhaustive_x` | With the rule for a non-exhaustive match, `x` is not in the set after it. |
| `nonExhaustive_reads_unassigned`, `nonExhaustive_not_checked` | With a non-exhaustive match, the program has a run that reads `x` with no value, and the check rejects it. |
| `exhaustiveRule_unsound` | The rule for an exhaustive match is unsound for a non-exhaustive one. |
| `guarded_reads_unassigned`, `guarded_not_checked` | `P₁ if g => { }` before those two clauses has a run that reads `x` with no value, and the check rejects it. |
| `viaMatch_checked` | In module init, a match whose clauses assign the module variable, with a `_` clause that panics, passes. The corpus test `init-panic-match-module-var-v.bal` has this shape. |

Before this change there was one construct, and its clause list ended in an empty list that passed on the set before
the clauses. So `F` always had the path where no clause matches, and the check rejected the first program and the
module, both of which are safe.

## Theorems

```lean
theorem F_sound (c : C V) (s x : VSet V) (h : s ⊆ x) :
    ∀ y, G κ c x y → ∀ v, v ∈ F c s → v ∈ y

theorem no_unassigned_read (c : C V) (s x : VSet V) (h : s ⊆ x) (hc : Checked (rdOf κ) c s) :
    ¬ ReadsUnassigned κ c x
```

- `F_sound`: for every construct `c` and every declaration table `κ`, any variable in the result of `F` is in all
  the sets of `G`.
- `no_unassigned_read`: if `c` passes the check starting from `s`, and every variable in `s` has a value when `c`
  starts, then no execution of `c` reads a variable that has no value. For a function body, `s` holds its
  parameters, the module variables, the fields of `self` in a method, and the variables of other modules.

`ignoring_calls_unsound` shows that the requirement on calls is needed: the check that takes every call to read
nothing accepts `f()` from a set where a variable that `f` may read has no value, and `G` has a run that reads it.

Before this change `G` and the check shared a free parameter `rd` for what code may read, so `no_unassigned_read`
taken at an `rd` that gives nothing certified `f()` from a set where the module's variable has no value. Now `G`
reads it from the declaration table, and the check must use `rdOf κ` for the theorem to apply.

Both proofs are by induction on `c`, so they hold for every construct the grammar can build. They use no `sorry`
and only Lean's three standard axioms.

`Sound.lean` also proves that the rules agree with these forms:

| Theorem | Statement |
|---|---|
| `F_while` | `F: while s = F: cond s`, for a condition that can be true or false |
| `F_ifElse` | `F: if-else s = F: cond s \| (F: if-true (F: cond s) & F: if-false (F: cond s))`, for such a condition |
| `F_foreach` | `F: foreach s = F: collection s` |
| `F_sequence` | `F: (a then b) s = F: b (F: a s)` |
| `F_assignment` | `F: (v = e) s = F: e s \| {v}` |
| `F_break`, `G_break` | `F: break s` is the universal set, and `G: break x` has no set |
| `G_sequence` | `G: (a then b) x` is the sets of `G: b y` for each `y` in `G: a x` |
| `G_ifElse` | `G: if-else x` is the sets of `G: if-true y` and `G: if-false y` for each `y` in `G: cond x` |
| `F_matchExhaustive`, `G_matchExhaustive` | `F: match s = F: clauses (F: e s)`, and `G` likewise, for an exhaustive match |
| `F_matchNonExhaustive`, `G_matchNonExhaustive` | `F: match s = F: e s`, and `G: match x` is the sets of `G: clauses y` and `y` for each `y` in `G: e x`, for a non-exhaustive match |
| `G_while_zero`, `G_while_next` | `G: while x` has the sets for every number of iterations |

## Returning an error from `init`

`return` is one of two constructs, by the static type of its expression. `returnErrorStmt` has a type that is a
subtype of `error`, so its value is always an error, and it leaves by the exit `errRet`. `returnStmt` is every other
`return`, `return e` with `e` of type `error?` among them; its value may be an error or not, so it leaves by `ret`
or by `errRet`. The checks for `init` require every variable where `init` completes and at `ret`, not at `errRet`:
a module whose `init` returned an error does not run `main`, and a class whose `init` returned one gives no object.
`errRet` is not `fail`, because no `on fail` catches a returned error. The error of a failed `check` leaves by `fail`,
where nothing is required either.

Some code of the module still runs after its `init` failed: the `gracefulStop` of its listeners, and the handlers
given to `runtime:onGracefulStop`. `handed_out_safe` covers the code that a `new`, an object constructor or another
construct with a target in this module handed out: it could be handed out only where every variable it may read had a
value, and a run never takes a value away.

| Theorem | What it proves |
|---|---|
| `module_checked`, `module_twoStage`, `class_checked`, `class_twoStage` | `if c { return error("no"); } x = 1;` as the body of `init` passes each check, for a module variable and for a field (#1223, #1656). |
| `module_x_assigned`, `class_x_assigned` | Where that `init` completes or returns something other than an error, `x` has a value. |
| `required_at_error_rejects` | A rule that required every variable at `errRet` too would reject both. |
| `returnError_sub_return` | Every run of a `return` of an error is a run of an ordinary `return`, so taking one for an ordinary `return` is safe. |
| `nullable_returns`, `nullable_not_checked` | With `return e` of type `error?` instead, a run returns with `x` unassigned, and both checks reject it. |
| `nullable_as_error_unsound` | Classifying that `return` as a return of an error is unsound: `main` then reads `x` with no value. |
| `viaCheck_exits` | A failed `check` in `init` is exempt in the same way. |
| `deferred_never_returns` | A `return` in an anonymous function, method or worker does not leave the `init` that contains it. |
| `handed_out_safe` | Code of this module that initialization handed out is safe after every way of leaving, a returned error and a panic among them. |
| `listener_stop_reads_unassigned`, `listener_not_checked` | `int x; listener L l = new;` with an `init` that returns an error: `gracefulStop` of `L` reads `x` with no value. The check rejects the `new`. |

## Module initialization

`Init.lean` covers module initialization: the module's variable initializers, in the order of the declarations,
followed by its `init` function. Class initialization is in `Class.lean`, below.

`F` and `G` are those above. The module runs as a construct: each initializer as an assignment of its variable,
then the `init` body. The difference from a function body is the starting set, `initStart κ`: only the variables
of other modules, by the declaration table, so no variable of this module has a value at the start, whether or not
a declaration lists it. A configurable variable is a declaration like the others: `configurableInit e` is the
initializer of `configurable T x = e;`, and a literal that of `= ?;`. `late_reads_unassigned` shows that
`int a = c; configurable int c = ?;` run in that order reads `c` unassigned, and `late_twoStage` that the two-stage
rule accepts it, since a direct read puts `c` first. `init` must assign every variable of the module, `moduleVars κ`, on every path, and code
of this module may run only where every one has a value.

| Theorem | Statement |
|---|---|
| `init_no_unassigned_read` | If the module passes `CheckedInit`, no execution of its initializers and `init` reads a variable that has no value. |
| `init_assigns_all` | When `init` completes or returns, every module variable has a value. |
| `kindMiss_not_checked` | `int a = c;` is rejected when `c` is a module variable, though no declaration lists it: the kinds decide the starting set. |
| `body_safe_after_init` | A function body checked with the module variables in its starting set reads no variable that has no value after initialization. |
| `checked_of_importsOnly` | Where no code of this module runs or is referred to, the check that takes such code to read nothing is the real check. |
| `importsOnly_sound` | The imports-only rule gives no unassigned read and every module variable assigned, for every declaration table. Its proof uses the rule, through `checked_of_importsOnly`. |
| `ignoring_here_unsound` | A check that takes code of this module to read nothing accepts `int a = f();` and `R a = {};`, and each has a run that reads `b` with no value. |
| `weakInit_unsound` | The weak rule, which counts every variable with an initializer as assigned, accepts a module that reads `b` with no value. |

The imports-only rule: no call, function reference, `start` or `new` has a target in this module, there is no method
call, method reference, client action or call through a function value, and no record and no error's detail record runs
a default of this module that is not a constant expression. Under it, the module passes the
check that takes code of this module to read nothing.

| Module | Weak rule | Ignoring this module's code | Real check | Imports-only | At runtime |
|---|---|---|---|---|---|
| `int b; int a = b; function init() { b = 1; }` | accepts | | rejects | rejects | reads `b` with no value |
| `int b; int a = f(); function init() { b = 1; }`, `f` of this module | accepts | accepts | rejects | rejects | a run of `f` reads `b` |
| `int b; type R record {\| int x = b; \|}; R a = {}; function init() { b = 1; }` | | accepts | rejects | rejects | a run of the default reads `b` |
| `int b; R a = {x: 1}; function init() { b = 1; }` | | | accepts | accepts | |
| `int b; type D record { int d = b; }; error<D> a = error("x"); function init() { b = 1; }` | | | rejects | rejects | a run of the default reads `b` |
| the same with `error("x", d = 1)`, or with a detail type whose defaults are imported | | | accepts | accepts | |
| `int b; int a = 1; function init() { b = 1; error<D> _ = error("x"); }` | | | accepts | rejects | |
| `int b; type R record {\| int x = 5; \|}; R a = {}; function init() { b = 1; }` | | | accepts | accepts | |
| `int b; int a = m:f(); function init() { b = 1; }`, `m:f` imported | | | accepts | accepts | |
| `int b; int a = m:pick()(); function init() { b = 1; }`, a call through a function value | | accepts | rejects | rejects | a run of the value's function reads `b` |
| `int b; int a = m:obj().m(); function init() { b = 1; }`, a method call | | accepts | rejects | rejects | a run of the method reads `b` |

## Two stages and the order of the initializers

The initializers run in an order the compiler's sort picks (`ValidOrder`): any order in which each comes after every
initialized variable that its expression names. `SortEdge` says what counts as naming, and it is what
`toplogicallySortInits` and `symbolDeps` do: any reference to the variable, in a body that runs later too, except the
name `g` in a call `g()` through a function value (issue #1322). The sort does not look into the functions that an
initializer calls. An order always exists, since a cycle is rejected before this analysis. `twoStage_sound` holds for
every valid order.

`TwoStage` checks module initialization in two stages. Stage one checks each initializer from the variables of
other modules and the initialized variables it names (`SortEdge`). Stage two checks `init` as a function body that
starts from the variables of other modules and the module variables that have an initializer, and requires every
module variable to be assigned when `init` completes or returns.

| Theorem | Statement |
|---|---|
| `twoStage_sound` | Under `TwoStage`, for every valid order, no unassigned read, and every module variable assigned at the end. |
| `orderMod_twoStage`, `orderMod_safe` | `TwoStage` accepts `int a = 1; var g = function () { return a; };`, and no valid order reads `a` with no value. |
| `bodyEdge_needed` | That depends on the edge into the body: the order with `g` first would read `a` with no value, and the sort never gives it. |
| `forward_twoStage`, `forward_not_checked` | `TwoStage` accepts `int a = b; int b = 1;`, which the check in written order rejects. |
| `lamPending_not_twoStage` | `TwoStage` rejects `int a; var g = function () { return a; };` with `init` assigning `a`: the function may be called first. |
| `selfApply_reads_unassigned`, `selfApply_not_twoStage` | `F f = f();` has an order, since a call gives no edge, and it reads `f` with no value. `TwoStage` rejects it. Before this change it accepted it. |
| `ownCall_not_twoStage` | The same for `g = function () { return g(); }`. |
| `ownEdge_no_order` | An initializer that names its own variable has no valid order: the module is rejected as a cycle. |
| `asLocals_checked` | Declaring the variables without an initializer as locals of `init` gives the same check of reads. |
| `asLocals_drops` | But a local leaves its scope when `init` ends, so `F` at init's exits never has it: that each is assigned there has to be required of the body itself. |

## Class initialization

`Class.lean` covers building an object: the field initializers, as `self.x = e`, then the call of `init`, which
binds its parameters for its body. The field initializers run before `init` is called, so they start from
`fieldStart`: every variable that is neither local nor a field, with no parameter of `init` and no field. `init`
must assign every field, `fieldVars κ`, where it completes or returns.

Other code reads a field only through a reference to the object, and `init` gives none away before a bare `self`.
So `selfRef` needs every field, and a call that is not on `self` needs none: `rdOf κ .here` and `rdOf κ .unknown`
are `fieldStart κ` (`call_reads_only_fieldStart`), which every field initializer and `init` start from. The
receiver of a method call is one of its parts, so `self.m()` has a `selfRef` in it. An anonymous function that
reads `self.x` also gives `x` away; its body is checked where it is made. The model has one variable per field
and not one per object, so `Escape.lean` states the argument over the events of one object:
`no_field_read_without_escape` proves that if other code reads a field with no value, then a bare `self` or an
anonymous function gave that field away while it had none, which is where `G` has the read.

The imports-only rule for class init, which forbids all code of this module and calls through a function value, is
still sound but no longer needed: the check itself accepts more. Module initialization is different. There
`rdOf κ .here` has the module's variables, which code of this module reads by name, so a call still needs them.

The fields in `κ` are those of one object. An object constructor inside `init` is a class of its own: `self` in its
methods is the new object, and they are checked as a `ClassUnit` with its own table. jBallerina resolves `self`
in its field initializers to the outer object, so there it is a `fieldRef` or `selfRef` of the outer one.

The compiler runs the field initializers in the order of the declarations and does not sort them. `self` is not in
scope in a field initializer, so none can name a field, in an anonymous function neither. The two-stage rule,
`TwoStageClass`, checks each initializer from `fieldStart`, with no field assigned, and the call of `init` from
`fieldStart` plus every initialized field. `twoStageClass_sound` proves it for every order.

| Theorem | What it proves |
|---|---|
| `paramRead_reads_unassigned`, `paramRead_not_checked`, `paramRead_not_twoStage` | `int x = p;` with `p` a parameter of `init` reads `p` with no value, and both checks reject it. Before this change the check started the initializers with the parameters of `init` and accepted it. |
| `laterField_reads_unassigned`, `laterField_not_twoStage` | If a field initializer could name `self`, `int x = self.f; int f = 1;` would read `f` with no value. The two-stage rule rejects it. Before this change it accepted it. |
| `twoStageClass_sound` | The two-stage rule gives no unassigned read and every field assigned, for every order. |
| `readFirst_passes_from_method_start` | `self.y = self.x; self.x = 1;` passes when `init` is checked from a method's starting set, which has every field. |
| `readFirst_reads_unassigned`, `readFirst_not_checked` | It reads `self.x` with no value, and the check from `fieldStart` rejects it. |
| `aliasFirst_reads_unassigned`, `registerFirst_reads_unassigned`, `lambdaFirst_reads_unassigned` | After `self.x = 1;` and before `self.y = 1;`, each of `C c = self; int n = c.y;`, `m:register(self);` and a lambda that returns `self` has a run that reads `y` with no value. |
| `aliasFirst_rejected`, `registerFirst_rejected`, `lambdaFirst_not_checked` | The check rejects them. For the first two, so do the two-stage and the imports-only rule. |
| `ignoring_self_unsound` | A check with no rule for `selfRef` accepts the first two. Before this change there was no such construct, so nothing rejected them. |
| `registerLast_accepted` | `m:register(self);` after both assignments passes all three. |
| `selfRef_reads_iff` | `selfRef` has an unassigned read exactly where a field has no value. So in a checked class, `self` is never evaluated as a value before every field has one. |
| `selfRef_later` | Reading the fields later, when more of them may have a value, is no worse than reading at once. |
| `callsMethod_passes_ignoring_self` | `self.x = 1; self.m(); self.y = 1;` passes the check that takes a bare `self` to be harmless. |
| `callsMethod_reads_unassigned`, `callsMethod_not_checked`, `callsMethod_not_importsOnly` | `self.m()` has a run that reads `self.y` with no value, and the check and the imports-only rule reject it. |
| `callsMethodLast_checked` | With `self.m()` after every field is assigned, the check accepts it. |
| `callsHelper_checked`, `callsHelper_safe` | `self.x = helper(); self.y = 2;` passes, and no run of it reads a field with no value, shown on `G` without the check. |
| `callsHelper_rejected_with_fields` | The check that takes code of this module to read fields rejects it. |
| `fieldCalls_twoStage` | The field initializers `int x = helper(); C y = new C();` pass. |
| `callsFieldValue_checked` | `self.x = 1; self.g = function () returns int { return self.x; }; self.y = self.g();` passes (#2087). |
| `handsClosureOn_checked` | `self.x = 1; self.y = run(function () returns int { return self.x; });` passes: `run` holds a closure over the object, which reads only `x`. |
| `callsFieldValueEarly_reads_unassigned`, `callsFieldValueEarly_not_checked` | With the function made before `x` is assigned, a run reads `x` with no value, and the check rejects it where the function is made. |
| `callsImported_importsOnly` | With a call of an imported function instead, the rule accepts it. |
| `importsOnlyClass_sound` | The imports-only rule gives no unassigned read and every field assigned. Its proof uses the rule. |
| `method_safe_after_init` | A method body checked from a method's starting set is safe after `init`. |

## Service declarations

`Service.lean` adds `service` declarations to module initialization. The compiler builds them after the module
variable initializers and before the user's `init` body, so a module variable without an initializer has no value
there. `ModuleUnit.run` is the initializers in any valid order, then for each service its construction, as a class
whose `init` has no parameters, and its `on` expressions with the calls of `attach`, then the `init` body. For a
module without services it is the run of `Init.lean` (`run_no_services`).

`attach` gives the service to the listener, which can call its ordinary methods at any later point: in `attach`, or
in `gracefulStop`, which nutcracker runs even when `init` fails. So they are bodies that run later, as an anonymous
function's is. Remote and resource methods are not called by Ballerina code. The model takes it that no request
arrives before the module's `init` ends, unless `init` starts the listener.

The rule, `TwoStageModule`: `TwoStage` for the initializers and `init`, and each service's field initializers,
`init`, ordinary methods and `on` expressions are checked from `stage2Set`, which has, of this module's variables,
only those with an initializer. The service's own fields are handled as in class initialization. Code of this module
that they run may read any module variable, so it needs every module variable to have an initializer.

| Theorem | What it proves |
|---|---|
| `twoStageModule_sound` | Under the rule, in every valid order, no unassigned read, early runs of a service's methods included, and every module variable assigned when `init` ends. |
| `request_safe_after_init` | A remote or resource method, checked as an ordinary method body, is safe once the module has initialized. |
| `servicesAfterInit_unsound` | Checking services with every module variable assigned accepts `int port; service on .. { int p = port; }` with `port` assigned in `init`, which reads `port` with no value. |
| `fieldRead_not_checked`, `onRead_not_checked` | The rule rejects that read in a field and in an `on` expression. |
| `initializedRead_checked` | It accepts a service that reads a module variable with an initializer, while another has none. |
| `viaHelper_reads_unassigned`, `viaHelper_not_checked` | `int p = helper();` refers to no variable, yet a run of `helper` reads `port`; the rule rejects it. |
| `methods_matter`, `methodRead_not_checked` | Restricting only the fields, `init` and `on` is unsound: an ordinary method that reads `port` can run early. |
| `hereListener_not_checked` | A listener class of this module needs an initializer on every module variable. |
| `startsEarly_imported_passes`, `startsEarly_not_checked` | A call of a listener's `start` in `init`, taken as a call of imported code, passes, and a request then reads `port` with no value. As the method call it is, it is rejected. |

## Parameter defaults

`Defaults.lean` checks a function's parameter defaults with its body. The parameters run in order: one without a
default is assigned by the caller, and one with a default is assigned by the caller or by the default, as the two
branches of an `if-else`. So a default can read the parameters before it and not those after it
(`later_not_checked`). `fn_no_unassigned_read` proves that no call reads an unassigned variable. The file also
states a rule for record field defaults, `RecordDefaultOk`, as a proposal only: the default calls only what
imported modules define, and passes the check that takes code of this module to read nothing. `recordDefault_safe`
proves it safe and uses the restriction; `readsNothing_safe` is the case of a constant default, which needs no set; `recordDefault_needs_importsOnly` shows that without it the default `f()`,
with `f` of this module, passes that check and reads a module variable with no value.

## Type descriptors, annotation values and configurable defaults

`Implicit.lean` covers expressions that run without being written in a function body or a variable initializer.

A default in a type descriptor written in a body, `record {| int a = x; |} r = {};` or
`function (int p = x) returns int g = h;`, is the deferred construct `typeDescriptorDefault`, placed before the
initializer of the variable. It is checked where the descriptor appears, as an anonymous function is. A default of a
descriptor at module level is checked as a function body, and the construct that runs it, a record built with its
defaults or a call through a function value, has a target.

An annotation value that is not a constant is a declaration of the module, of the kind `annotation`, and stage one
checks it as an initializer. `t.@a` through a typedesc value, `annotAccessValueExpr`, reads an annotation value that
is not known, so it needs every one: `rdOf κ .annotation`.

| Program | Check | At runtime |
|---|---|---|
| `int x; record {\| int a = x; \|} r = {};` | rejects (`early_not_checked`) | the default reads `x` |
| the same with `x = 1;` before the descriptor | accepts (`assigned_checked`) | |
| `int x; function (int p = x) returns int r = h; x = 1;`, `r` called only later | rejects (`calledLater_not_checked`) | no unassigned read |
| `configurable int a = f(); configurable int b = 5;`, `f` returns `b` | rejects (`cfgCall_not_twoStage`) | `f` reads `b` |
| `int b = 1; @info {code: f()} type T ...;`, `f` returns `b` | rejects (`annCall_not_twoStage`) | `f` reads `b` |
| `int b = 1; @info {code: b} type T ...; int a = T.@info...;` | accepts (`annDirect_twoStage`) | |

`annotationsLast_sound` is an alternative that needs another evaluation order: with the annotation values run after
every initializer, and a read of one not counted, they start from `stage2Set`, and `annLast_twoStage` accepts
`f()` as an annotation value when every module variable has an initializer.

## Files

| File | Contents |
|---|---|
| [Basic.lean](DefiniteAssignment/Basic.lean) | Sets of variables, and the operations the rules are written with, each proved sound once. |
| [Constructs.lean](DefiniteAssignment/Constructs.lean) | The constructs `C`, and `F` and `G`. |
| [Sound.lean](DefiniteAssignment/Sound.lean) | `F_sound` and the theorems above. |
| [References.lean](DefiniteAssignment/References.lean) | `Checked`, `ReadsUnassigned` and `no_unassigned_read`. |
| [FailureSet.lean](DefiniteAssignment/FailureSet.lean) | The failure set worked out on small programs, what it costs, and why a loop needs its extra intersection. |
| [Match.lean](DefiniteAssignment/Match.lean) | Examples for the two match constructs, and the exhaustive rule on a non-exhaustive match, proved unsound. |
| [Never.lean](DefiniteAssignment/Never.lean) | Examples for `neverExpr`, and its rule on an expression that completes, proved unsound. |
| [Mutation.lean](DefiniteAssignment/Mutation.lean) | The relaxed `if-else` rule, proved unsound. |
| [Init.lean](DefiniteAssignment/Init.lean) | Module initialization, the imports-only rule, and the weak rule and the check that ignores this module's code, proved unsound. |
| [Defaults.lean](DefiniteAssignment/Defaults.lean) | Parameter defaults, run in order with the body. |
| [Implicit.lean](DefiniteAssignment/Implicit.lean) | Defaults in type descriptors, annotation values and configurable defaults. |
| [Class.lean](DefiniteAssignment/Class.lean) | Class initialization and its imports-only rule. |
| [ErrorReturn.lean](DefiniteAssignment/ErrorReturn.lean) | An `init` that returns an error, for a module and for a class. |
| [Escape.lean](DefiniteAssignment/Escape.lean) | Why a call reads no field of an object being built, and examples of class init that runs code of this module. |
| [Service.lean](DefiniteAssignment/Service.lean) | Module initialization with `service` declarations, and the rules that miss them, proved unsound. |
| [mutation_test.py](mutation_test.py) | Makes each rule wrong in turn and expects the build to fail. |

## Constructs with a shared rule

Most productions use one of four shared rules.

| Rule | `F` and `G` | Productions |
|---|---|---|
| Unchanged | `F c s = s`, `G c x = [x]` | literals, `transactional`, `xmlns` and `client` declarations, and function references, whose body may run later |
| Deferred | `F c s = s`, `G c x = [x]` | anonymous functions, method definitions, named workers, stream queries, defaults in a type descriptor of a body: the body runs later, from a set that has at least `x` and its parameters |
| Wrapper | `F c s = F part s`, `G c x = G part x` | parenthesized expressions, action, call and checking statements, `do`, `lock`, `transaction`, `fork`, a query and its `do` clause |
| Operation | `F c s = F parts s`, `G c x = G parts x`, and it can panic after its parts | every other expression and action that only evaluates its parts in order |

Every other construct has its own equation in `Constructs.lean`.

## Mutation test

To show the theorems are not empty, a rule is made wrong and the proof must fail.

`Mutation.lean` relaxes the `if-else` rule so that a variable counts as assigned if either branch assigns it, and
proves this about the program `int v; if cond { v = 1; } else { } use(v);`:

| Theorem | Statement |
|---|---|
| `relaxedIfElse_unsound` | There is an execution where the relaxed rule gives a variable that has no value at the end of the `if-else`. |
| `relaxed_says_v_assigned` | The relaxed rule says `v` is assigned after the `if-else`, so it would accept `use(v)`. |
| `program_reads_unassigned` | The program reads `v` when it has no value. |
| `program_not_checked` | The real check rejects the program. |
| `fixedProgram_checked` | With `v = 1` on every path, the real check accepts it. |

`mutation_test.py` makes one rule wrong in a temporary copy of the project and runs the build. It covers 107 wrong
rules, in `if-else`, conditions, declarations, both match constructs, expressions that never complete, `while`,
`foreach`, XML steps, `trap`, the failure set, `on fail`, `return`, scope exit, each kind of reference, a bare `self`, compound
assignment, calls, function references, module initialization, services, record and error defaults, annotation values,
configurable defaults, the imports-only rule and parameter defaults, and the build rejects all of them. Dropping a
restriction from the imports-only rule breaks `importsOnly_sound` or `checked_of_importsOnly` itself. A failed build
shows that the proof does not go through for the wrong rule; it is weaker evidence than the counterexample in
`Mutation.lean`.

```bash
python3 mutation_test.py
```

## Limits

- The theorems relate `F` and the check to `G`. That `G` describes what a Ballerina program really does is argued
  by reading its equations; Lean has no model of the Ballerina runtime to check it against.
- That the compiler gives only orders in `ValidOrder` is argued by reading its sort; it needs `SortEdge` to match the
  references the sort visits, and a cycle to be rejected first.
- That variables of other modules have a value before a module initializes is taken as given. That a module's
  variables have one before a function body runs follows from `CheckedInit`, by `body_safe_after_init`, and that
  fields have one before a method runs follows from `CheckedClass`, by `method_safe_after_init`. `final` variables
  are treated as ordinary variables.
- That a listener dispatches no request before the module's `init` ends is taken as given for remote and resource
  methods. The runtime starts listeners after every module has initialized. A call of `start` in `init` is a method call,
  so it needs every module variable, but an imported function that starts a listener is not covered.
- `CheckedInit` and the imports-only rule do not cover `service` declarations; only the two-stage rule does.
- During module initialization the imports-only rule forbids `new` of a class of this module and an
  `object-constructor-expr`, so no `init` of this module's classes runs then.
- That one clause of a `matchExhaustive` always runs is taken from the type checker, which sets `IsExhaustive` on the
  match statement. Lean has no patterns or types, so it does not check it.
- That the value of a `returnErrorStmt` is an error is taken from the type checker: the static type of its expression
  is a subtype of `error`.
- `handed_out_safe` is for constructs with a target. A function reference has its own rule: it needs every variable
  that the function may read where it is taken, so `runtime:onGracefulStop(f)` is rejected while one is unassigned
  (`handedThenStops_not_checked`). `self_handed_out_safe` is the same statement for an object given away by a bare
  `self`.
- That a `neverExpr` never completes is taken from the type checker, as its static type is `never`. `neverRule_unsound`
  shows what goes wrong if it does complete.
- In `matchNonExhaustive`, the run where no clause matches has the set after the matched expression, whatever guards
  ran before. A guard is an expression, and no expression assigns a variable that is declared outside it.
- Imported code is taken to run code of this module only through a function value, a method value or an object. A
  `typedesc` value is a third way that is not modelled: `j.cloneWithType(R)` runs the defaults of `R` in jBallerina,
  and imported code given a typedesc can read an annotation value of this module before it is evaluated.
- The construct used for a reference or a call, and the declaration table, are taken to agree with the program.
- A variable is identified by its declaration, so a local variable is never the same variable as a module
  variable. It is not proved that a reference to a variable in the starting set always passes the check.
- It is not proved that the compiler's analysis in `semantics/internal/assignment` computes `F`.

## Checking the proof

Install Lean with [elan](https://github.com/leanprover/elan); the `lean-toolchain` file selects the version. Then:

```bash
lake build
```

A successful build means every theorem has been checked.
