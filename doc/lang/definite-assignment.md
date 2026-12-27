# Definite assignment rules

The language specification requires a variable to be definitely assigned at each point where it is referenced, but
gives no rules for deciding it, and the language semantics on their own do not guarantee it. Nutcracker therefore
enforces the following additional restrictions to ensure definite assignment.

The restrictions are defined and proved sound in Lean 4 in
[doc/proof/definite-assignment](../proof/definite-assignment/README.md). Each rule names the Lean definitions and
theorems it restates. Where this document and the Lean source disagree, the Lean source is right.

## 1. What is defined

If a variable x is **definitely assigned** at a point in the code, then x has a value every time execution reaches
that point.

For each kind of expression or statement S, the rules say where x is definitely assigned:

- **before** each part of S: may that part read x?
- **after** S: may the code that follows S read x?

```ballerina
int x;
if c {          // x is not definitely assigned before this block
    x = 1;
} else {        // x is not definitely assigned before this block
    x = 2;
}
_ = x;          // OK: both blocks assign x, so x is definitely assigned after the if
```

**Compile-time error.** It is an error if x is not definitely assigned before

- a variable reference that refers to x, or
- a compound assignment `x op= E`.

If S never completes normally, as with `return`, then x is definitely assigned after S, because the code that
follows S is not reached from S.

Lean: `F` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean); `univ` in
[Basic.lean](../proof/definite-assignment/DefiniteAssignment/Basic.lean); `Checked` in
[References.lean](../proof/definite-assignment/DefiniteAssignment/References.lean); `F_sound` in
[Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean).

The rules use these letters:

- `x` is the variable the rule is about.
- `E` is an expression. `E1`, `E2`, … are the smaller expressions inside it. For example, `a + b` has `E1` = `a` and
  `E2` = `b`.
- `S` is a statement. `S1`, `S2`, … are the statements inside it.
- `B` is a block, `{ … }`. `B1` and `B2` are two blocks of the same statement.
- `T` is a type, and `P` is the variable name or binding pattern being declared. In `int i = 1;`, `T` is `int` and
  `P` is `i`.

## 2. Expressions and actions

### If E has the form `x`

- x is definitely assigned after E iff x is definitely assigned before E. A reference assigns nothing.

Lean: `localRef`, `moduleRef`, `fieldRef` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

```ballerina
int x;
_ = x;          // error
x = 1;
_ = x;          // OK
```

### If E is an expression in parentheses, `(E1)`

- x is definitely assigned before E1 iff x is definitely assigned before E.
- x is definitely assigned after E iff x is definitely assigned after E1.

Lean: `wrapper` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

```ballerina
int x;
_ = (x);        // error, the same as _ = x
```

### If E has the form `E1 && E2`, `E1 || E2`, `E1 ?: E2`

- x is definitely assigned before E1 iff x is definitely assigned before E.
- x is definitely assigned before E2 iff x is definitely assigned after E1.
- x is definitely assigned after E iff x is definitely assigned after E1. (E2 may not be evaluated.)

Lean: `logicalExpr`, `nilConditionalExpr` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### If E has the form `E1 ? E2 : E3`

- x is definitely assigned before E1 iff x is definitely assigned before E.
- x is definitely assigned before both E2 and E3 iff x is definitely assigned after E1.
- x is definitely assigned after E iff x is definitely assigned after both E2 and E3.

Lean: `ternaryConditionalExpr` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### If E has the form `check E1`

- x is definitely assigned before E1 iff x is definitely assigned before E.
- x is definitely assigned after E iff x is definitely assigned after E1.

Lean: `checkExpr` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### If E has the form `trap E1`

- x is definitely assigned before E1 iff x is definitely assigned before E.
- x is definitely assigned after E iff x is definitely assigned before E.

Nothing that E1 assigns counts. Only a statement assigns a variable, and the statements inside an expression are in
the body of an anonymous function or method, or in a `do` clause. That code may not run.

Lean: `trapExpr` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean); `F_trap` in
[FailureSet.lean](../proof/definite-assignment/DefiniteAssignment/FailureSet.lean); `trapped_not_checked` in
[Never.lean](../proof/definite-assignment/DefiniteAssignment/Never.lean).

```ballerina
int x;
error e = trap fatal(); // fatal returns never
_ = x;          // error: trap completes
                // when fatal() panics
```

### If E has the form `let T P = E1 in E2`

- A variable declared by P is not definitely assigned before E1, and is definitely assigned before E2.
- Any other x is definitely assigned before E1 iff x is definitely assigned before E.
- Any other x is definitely assigned before E2 iff x is definitely assigned after E1.
- x is definitely assigned after E iff x is definitely assigned after E2.

Several declarations are treated as nested `let` expressions.

Lean: `letExpr` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### If the static type of E is `never`

- x is definitely assigned after E, since E cannot complete normally.
- The parts of E follow the rule for the form of E.

Lean: `neverExpr` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`stopCheck_checked` in [Never.lean](../proof/definite-assignment/DefiniteAssignment/Never.lean).

```ballerina
int x;
if c {
    x = 1;
} else {
    check error("stop"); // type never
}
_ = x;          // OK
```

### If E is an anonymous function, or a named worker with body B

- x is definitely assigned before B iff x is a parameter of the function or x is definitely assigned before E.
- x is definitely assigned after E iff x is definitely assigned before E. Nothing that B assigns counts.
- A `return`, `fail` or `panic` in B does not leave E.

The same rule applies to a method of an object constructor, and to a query that constructs a `stream`.

Lean: `deferred` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`deferred_never_returns` in [ErrorReturn.lean](../proof/definite-assignment/DefiniteAssignment/ErrorReturn.lean).

```ballerina
int x;
var f = function () returns int
    => x;       // error
x = 1;          // too late for f
```

### If E is an XML step with an extension, `E1/*[E2]` or `E1/*.m(E2, …, En)`

- x is definitely assigned before E1 iff x is definitely assigned before E.
- x is definitely assigned before E2 iff x is definitely assigned after E1, and before Ei iff x is definitely assigned
  after Ei-1, for i in 3, …, n.
- x is definitely assigned after E iff x is definitely assigned after E1. (E2, …, En are evaluated for each item that E1
  gives, and there may be none.)

The same rule applies to the steps `/<n>` and `/**/<n>`, and to a step with several extensions, whose operands are
evaluated in order.

Lean: `xmlStepExpr` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`stepped_not_checked` in [Never.lean](../proof/definite-assignment/DefiniteAssignment/Never.lean).

```ballerina
int x;
xml r = items/*.get(fatal()); // fatal returns never
_ = x;          // error: items may be empty
```

### If E has any other form with operands E1, …, En

- x is definitely assigned before E1 iff x is definitely assigned before E.
- x is definitely assigned before Ei iff x is definitely assigned after Ei-1, for i in 2, …, n.
- x is definitely assigned after E iff x is definitely assigned after En. With no operands, iff x is definitely
  assigned before E.

This covers list, mapping, table, object and error constructors, templates, member and field access, calls, `new`,
method references, type casts, `typeof`, `is`, `checkpanic`, the arithmetic, bitwise, shift, range, relational,
equality and unary operators, XML filters, XML steps without an extension, `start`, `wait`, send, receive, `flush` and `commit`.

The operands of `start f(E1, …, En)` are those of the call, not the call itself. The call runs on another strand, so
that its static type is `never` does not matter.

Lean: `operation`, `sequence` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### 2.1 Query expressions and query actions

Let Q be a query. Its clauses run in order, and those after a `from` or `join` run once for each member, possibly
zero times. The expressions of `limit` and `collect` clauses are the exception: they run once.

#### If Q has the form `from T P in E1 …`

- x is definitely assigned before E1 iff x is definitely assigned before the `from` clause.
- x is definitely assigned before the next clause iff x is declared by P or x is definitely assigned after E1.
- x is definitely assigned after Q iff x is definitely assigned after E1, or after a `limit` or `collect` clause of
  Q. Nothing that another clause assigns counts.

Lean: `fromClause` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

```ballerina
int x;
check from int i in xs
    do { x = i; };
_ = x;          // error: xs may be empty
```

#### If a clause has the form `where E1`

- x is definitely assigned before E1 iff x is definitely assigned before the clause.
- x is definitely assigned before the next clause iff x is definitely assigned after E1.

Lean: `whereClause` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

#### If a clause has the form `let T P = E1`

- A variable declared by P is not definitely assigned before E1, and is definitely assigned before the next clause.
- Any other x is definitely assigned before E1 iff x is definitely assigned before the clause.
- Any other x is definitely assigned before the next clause iff x is definitely assigned after E1.

Lean: `letClause` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

#### If a clause has the form `join T P in E1 on E2 equals E3`

The compiler evaluates E2 before E1.

- x is definitely assigned before E2 iff x is definitely assigned before the clause.
- x is definitely assigned before E1 iff x is definitely assigned after E2.
- x is definitely assigned before E3 iff x is declared by P or x is definitely assigned after E1.
- x is definitely assigned before the next clause iff x is definitely assigned after E3. For an `outer join`, iff x is
  definitely assigned before E3, since E3 is not evaluated when E1 has no member, and the next clause still runs.

Lean: `joinClause` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`joinedOn_not_checked`, `joinedOuter_not_checked` in
[Never.lean](../proof/definite-assignment/DefiniteAssignment/Never.lean).

#### If a clause has the form `group by K`

- x is definitely assigned before K iff x is definitely assigned before the clause.
- x is definitely assigned before the next clause iff x is declared by K or x is definitely assigned after K.

Lean: `groupByClause` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

#### If a clause has the form `do B`

- x is definitely assigned before B iff x is definitely assigned before the clause.

Lean: `wrapper` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

#### If a clause has the form `limit E1` or `collect E1`

E1 is evaluated once, whatever the members, so what the clauses before it assign does not count.

- x is definitely assigned before E1 iff x is declared by a clause of Q before it, or x is definitely assigned after the
  collection of the first `from` clause of Q, or after an earlier `limit` clause of Q.

Lean: `limitClause`, `collectClause` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean); `collected_not_checked` in
[Never.lean](../proof/definite-assignment/DefiniteAssignment/Never.lean).

```ballerina
int x;
int[] ys = from int i in xs
    where check error("stop") // type never
    limit x     // error: evaluated even if xs is empty
    select i;
```

`order by`, `select` and `on conflict` follow the last rule of section 2: their expressions are evaluated in order.

## 3. Statements

### If S has the form `{ S1 S2 … Sn }`

- x is definitely assigned before S1 iff x is definitely assigned before S.
- x is definitely assigned before Si iff x is definitely assigned after Si-1, for i in 2, …, n.
- x is definitely assigned after S iff x is definitely assigned after Sn. If the block is empty, iff x is definitely
  assigned before S.

Lean: `sequence`, `none` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`F_sequence` in [Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean).

### If S declares local variables with an initializer: `T P = E;`

- A variable declared by P is not definitely assigned before E, and is definitely assigned after S.
- Any other x is definitely assigned before E iff x is definitely assigned before S.
- Any other x is definitely assigned after S iff x is definitely assigned after E.

For example, `int v = 1;`: T is the type `int`, P is `v`, and E is `1`.

Lean: `localInitVarDeclStmt` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### If S declares a local variable without an initializer: `T v;`

- v is not definitely assigned after S, even if it had a value on a previous iteration of a loop.
- Any other x is definitely assigned after S iff x is definitely assigned before S.

For example, `int v;`: T is the type `int`, and v is the variable that is declared.

Lean: `localNoInitVarDeclStmt` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean); `redeclared_not_checked` in
[References.lean](../proof/definite-assignment/DefiniteAssignment/References.lean).

```ballerina
while c {
    int v;
    _ = v;      // error, on every iteration
    v = 1;
}
```

### If S has the form `v = E;`

- x is definitely assigned before E iff x is definitely assigned before S.
- v is definitely assigned after S.
- Any other x is definitely assigned after S iff x is definitely assigned after E.

v is a local variable, a module variable, or a field written `self.v`. A destructuring assignment `P = E;` is the
same, for every variable of P.

Lean: `localAssign`, `moduleAssign`, `fieldAssign` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

```ballerina
int x;
x = x + 1;      // error: x is not definitely assigned before E
```

### If S has the form `v op= E;`

- It is an error if v is not definitely assigned before S.
- x is definitely assigned before E iff x is definitely assigned before S.
- x is definitely assigned after S iff x is v or x is definitely assigned after E.

Lean: `localCompound` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`Checked` in [References.lean](../proof/definite-assignment/DefiniteAssignment/References.lean).

```ballerina
int x;
x += 1;         // error
```

### If S has the form `E1[E2] = E3;` or `E1.f = E3;`, where E1 is not `self`

- No variable is assigned. The operands follow the last rule of section 2, in the order E3, E1, E2, since the value is
  evaluated before the target. So a variable in E1 must be definitely assigned.

Lean: `memberAssignmentStmt` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

```ballerina
int[] a;
a[0] = 1;       // error: this refers to a
```

### If S has the form `if E B1 else B2`

- x is definitely assigned before E iff x is definitely assigned before S.
- x is definitely assigned before B1 iff x is definitely assigned after E, or E is the literal `false`.
- x is definitely assigned before B2 iff x is definitely assigned after E, or E is the literal `true`.
- x is definitely assigned after S iff x is definitely assigned after both B1 and B2.

An `if` without `else` has an empty block as its `else`, and `else if` is a nested `if`.

Lean: `ifElseStmt`, `condOf` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`F_ifElse` in [Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean).

```ballerina
int x;
if c {
    x = 1;
} else {
    return;     // cannot complete normally
}
_ = x;          // OK
```

### If S has the form `match E { C1 … Cn }` and S is exhaustive

- x is definitely assigned before E iff x is definitely assigned before S.
- For each clause `P if G => B`: x is definitely assigned before G iff x is declared by P or x is definitely
  assigned after E; x is definitely assigned before B iff x is definitely assigned after G. Without a guard, x is
  definitely assigned before B iff x is declared by P or x is definitely assigned after E.
- x is definitely assigned after S iff x is definitely assigned after the block B of **every** clause.

Whether S is exhaustive is defined in spec section 7.21.2.

Lean: `matchExhaustive`, `matchClause` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean); `F_matchClause`,
`F_exhaustive_bodies` in [Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean).

```ballerina
int x;
match v {
    1 => { x = 1; }
    _ => { x = 2; }
}
_ = x;          // OK
```

### If S has the form `match E { C1 … Cn }` and S is not exhaustive

- x is definitely assigned before E iff x is definitely assigned before S.
- The clauses follow the rule above.
- x is definitely assigned after S iff x is definitely assigned after E. The clause blocks do not count, because no
  clause may run.

Lean: `matchNonExhaustive` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`F_matchNonExhaustive` in [Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean).

```ballerina
int x;
match v {
    1 => { x = 1; }
}
_ = x;          // error
```

### If S has the form `while E B`

- x is definitely assigned before E iff x is definitely assigned before S.
- x is definitely assigned before B iff x is definitely assigned after E, or E is the literal `false`.
- If E is the literal `true`: x is definitely assigned after S iff x is definitely assigned before every `break`
  statement that exits S.
- Otherwise: x is definitely assigned after S iff x is definitely assigned after E. B may not run, so nothing that
  it assigns counts.

Lean: `whileStmt` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`F_while_true`, `F_while_other` in [Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean).

```ballerina
int x;
while true {
    x = 1;
    break;
}
_ = x;          // OK

int y;
while c { y = 1; }
_ = y;          // error
```

### If S has the form `foreach T P in E B`

- x is definitely assigned before E iff x is definitely assigned before S.
- x is definitely assigned before B iff x is declared by P or x is definitely assigned after E.
- x is definitely assigned after S iff x is definitely assigned after E. B may not run, so nothing that it assigns
  counts.

Lean: `foreachStmt` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean); `step` in
[Basic.lean](../proof/definite-assignment/DefiniteAssignment/Basic.lean); `F_foreach` in
[Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean).

```ballerina
int x;
foreach int i in xs { x = i; }
_ = x;          // error
```

### If S has the form `break;`, `continue;`, `return E;`, `panic E;`, `fail E;`

- x is definitely assigned before E iff x is definitely assigned before S.
- x is definitely assigned after S, since S cannot complete normally.

Lean: `breakStmt`, `continueStmt`, `returnStmt`, `panicStmt`, `failStmt` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### If S has the form `do B`, `lock B`, `transaction B`

- x is definitely assigned before B iff x is definitely assigned before S.
- x is definitely assigned after S iff x is definitely assigned after B.

An action, call or checking statement follows its expression in the same way. In `fork { … }`, each worker follows
the rule for a named worker, so nothing that a worker assigns counts after the `fork`. `rollback` follows the last
rule of section 2.

Lean: `wrapper` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

## 4. Failure: check, fail, on fail and retry

If a `check` or a `fail` in S1 fails, `S1 on fail H` jumps to H. Any `check` in S1 may be the one that fails. So H
may read only what is definitely assigned at the first `check`: this is the **failure set** of S1.

**Failure set of S:** the variables that are definitely assigned in S at the first `check` or `fail`, or at the end
of S if it has none. Where control flow branches, take the intersection of the branches.

A variable that is assigned stays assigned, so at every later `check` at least these variables are assigned.

### If S has the form `S1 on fail T P H`

- x is definitely assigned before S1 iff x is definitely assigned before S.
- x is definitely assigned before H iff x is declared by P or x is in the failure set of S1.
- x is definitely assigned after S iff x is definitely assigned after both S1 and H.

Lean: `stmtWithOnFail` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`nested_x_checked`, `nested_y_not_checked` in
[FailureSet.lean](../proof/definite-assignment/DefiniteAssignment/FailureSet.lean).

```ballerina
int x;
int y;
do {
    if c {
        x = 1;
        y = 1;
        check f();  // first check: x, y
    } else {
        x = 1;
        check g();  // first check: x
        y = 1;
    }               // both branches: x
    check h();
} on fail {
    _ = x;          // OK
    _ = y;          // error
}
```

### If S has the form `retry<T>(E1, …, En) B`

- The manager `new T(E1, …, En)` is evaluated first: x is definitely assigned before it iff x is definitely assigned
  before S. x is definitely assigned before B iff x is definitely assigned after it.
- x is definitely assigned after S iff x is definitely assigned after B.

`retry transaction B` is the same.

Lean: `retryStmt`, `retryTransactionStmt` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean).

### The failure set of each construct

In this table, “has a check” means that the construct contains a `check`, a `fail`, a `foreach`, a `from` or a
`join`. The last three count because fetching the next member can fail.

| Construct | Failure set |
|---|---|
| no check in it | the variables that are definitely assigned after it |
| `check E`, `fail E` | the failure set of E |
| parts evaluated in order, such as `S1 S2 … Sn`, `T P = E;`, or a call with its arguments | the failure set of the first part that has a check |
| `if E B1 else B2`, and `E ? E2 : E3` | if E has a check, the failure set of E. Otherwise, the intersection of the failure sets of the two branches |
| `match E { … }` | if E has a check, the failure set of E. Otherwise, the intersection of the failure sets of all clauses, each being its guard followed by its block. If the match is not exhaustive, also intersect with the variables that are definitely assigned after E |
| `while E B` | if E has a check, the failure set of E. Otherwise, the intersection of the failure set of B and the variables that are definitely assigned after the loop |
| `foreach … in E B`, `from … in E`, `join … in E` | the failure set of E |
| `E1 && E2`, `E1 \|\| E2`, `E1 ?: E2`, and `where E1` | the failure set of E1 |
| `S1 on fail H` | a failure in S1 goes to H, so S1 has no check that counts. If H has a check: the intersection of the failure set of H and the variables that are definitely assigned after S1 |
| `retry<T>(…) B` | if the manager has a check, its failure set. Otherwise, the failure set of B |
| `trap E` | the variables that are definitely assigned before it |
| an anonymous function or a named worker | its checks do not count: a failure there does not leave it |

A branch that cannot complete normally and has no check, such as `{ return; }`, takes nothing out of an
intersection.

`checkpanic` does not count. It panics, and a panic does not go to `on fail`.

Lean: `failureSet`, `mayFail` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`failureSet_under`, `failureSet_sound` in [Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean);
`failureSet_sequence_first`, `checkpanic_not_counted` in
[FailureSet.lean](../proof/definite-assignment/DefiniteAssignment/FailureSet.lean).

### Why the loop rule includes what is definitely assigned after the loop

The loop can end by `break` before the first `check` in its body. Then a later `check` can fail while y has no
value.

Lean: `loop_lacks_y`, `loop_then_check_fails_without_y` in
[FailureSet.lean](../proof/definite-assignment/DefiniteAssignment/FailureSet.lean).

```ballerina
do {
    while true {
        if c { break; }
        y = 1;
        check f();
    }
    check g();
} on fail {
    _ = y;          // error
}
```

### The rule rejects some safe programs

Here H runs only after x = 1. The rule still gives an error, because the empty `else` has no `check` and counts with
its end, where x is not definitely assigned.

Lean: `onlyBranch_not_checked`, `onlyBranch_safe` in
[FailureSet.lean](../proof/definite-assignment/DefiniteAssignment/FailureSet.lean).

```ballerina
do {
    if c {
        x = 1;
        check f();
    }
} on fail {
    _ = x;          // error, though it is safe
}
```

## 5. Special cases

Sections 2 to 4 say how “definitely assigned before” flows through a body. They do not say which variables are
definitely assigned where a body **starts**. That depends on what the body is:

| Body | Its parameters | Variables of other modules | Variables of this module | Fields of `self` |
|---|---|---|---|---|
| Function or method | all | all | all | all |
| Default of parameter i | those before i | all | as for the function’s body | as for the function’s body |
| Module-level initializer E | none | all | those that have an initializer and are named in E | none |
| Module `init` | none | all | those that have an initializer | none |
| Field initializer | none | all | all | none |
| Class `init` | all | all | all | those that have an initializer |
| Service: field initializer | none | all | those that have an initializer | none |
| Service: `init` | none | all | those that have an initializer | those that have an initializer |
| Service: method that is neither remote nor resource | all | all | those that have an initializer | all |
| Service: `on` expression | none | all | those that have an initializer | none |
| Service: remote or resource method | all | all | all | all |

“Variables of this module” includes `configurable` variables, `listener` variables, and annotation values that are
not constant.

Lean: `bodyStart` in [References.lean](../proof/definite-assignment/DefiniteAssignment/References.lean); `CheckedFn`
in [Defaults.lean](../proof/definite-assignment/DefiniteAssignment/Defaults.lean); `stage1Set`, `stage2Set` in
[Init.lean](../proof/definite-assignment/DefiniteAssignment/Init.lean); `fieldStart`, `fieldStage2` in
[Class.lean](../proof/definite-assignment/DefiniteAssignment/Class.lean); `CheckedService`,
`request_safe_after_init` in [Service.lean](../proof/definite-assignment/DefiniteAssignment/Service.lean).

### 5.1 Constructs that run other code

In a function or method body, every variable of this module and every field is definitely assigned from the start,
so this section never gives an error there. It matters during initialization, where a call can reach code that reads
a variable that has no value yet.

It is a compile-time error if a construct in the first column is at a point where a variable in the second column is
not definitely assigned. The point is after the construct’s operands are evaluated. For `shouldRetry`, the variables
must be in the failure set of the `retry` body. If the body has no check, `shouldRetry` never runs.

| If the construct is | then these must be definitely assigned |
|---|---|
| a call or `start` of a function of this module | every variable of this module |
| a method call on an object or a stream, a client remote method call or a client resource access, or a `start` of one | every variable of this module |
| `new` of a class of this module, or an object constructor | every variable of this module |
| a mapping or error constructor that leaves out, or has a spread that may leave out, a field whose default is defined in this module and is not a constant expression | every variable of this module |
| `foreach`, `from` or `join` over an object or a stream, other than a range expression (it calls methods such as `iterator` and `next`) | every variable of this module |
| `retry<T>` where T is a class of this module (it calls `init` and `shouldRetry`) | every variable of this module |
| a call or `start` of a function value | every variable of this module |
| a function of this module used as a value, such as `f` in `xs.map(f)`, or a method of any object used as a value | every variable of this module |
| `self` used for anything other than `self.x`, such as `f(self)`, `self.m()` or `return self` | every field of the object |
| `t.@a` where t is a typedesc value, not the name of a type | every annotation value of this module that is not constant |
| a call or `start` of an imported function, `new` of an imported class, or a default defined in an imported module | nothing more: imported code reads only variables of other modules, which are always definitely assigned |

The rule for a method call does not depend on the static type of the object. That type says which methods the object has,
not which class it is of, and a method of an imported class can run code of this module: `start` of a listener runs the
methods of the services attached to it. It is the same for a function value, which can be any function. A method call on
any other value, such as `xs.map(f)` where `xs` is a list, calls a function of the language library, so it is a call of
an imported function.

A call that is not on `self` does not require the fields to be definitely assigned, because the called code has no
reference to the object.

Lean: `rdOf`, `Operation.target`, `Unchanged.target` in
[Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean); `Checked` in
[References.lean](../proof/definite-assignment/DefiniteAssignment/References.lean); `methodsImported_unsound`,
`viaMethod_not_checked`, `viaValue_not_checked` in
[Init.lean](../proof/definite-assignment/DefiniteAssignment/Init.lean); `no_field_read_without_escape` in
[Escape.lean](../proof/definite-assignment/DefiniteAssignment/Escape.lean).

### 5.2 Default expressions

#### If a function has the form `function f(T1 p1 = E1, …, Tn pn = En) B`

- A parameter pj is definitely assigned before Ei iff j < i.
- Every parameter is definitely assigned before B.
- Any other x is definitely assigned before Ei iff it is definitely assigned at the start of B by the table in
  section 5.

A parameter without a default is definitely assigned before the defaults that follow it.

Lean: `paramsRun`, `CheckedFn`, `later_not_checked` in
[Defaults.lean](../proof/definite-assignment/DefiniteAssignment/Defaults.lean).

```ballerina
function f(int a, int b = a) {}      // OK
function g(int b = a, int a = 1) {}  // error
```

#### If a default is held in a type descriptor: `record {| T f = E; |}` or `function (T p = E)`

- If the type descriptor is written inside a body: x is definitely assigned before E iff x is definitely assigned
  before the type descriptor, or x is an earlier parameter of the same function type. This is the rule for an
  anonymous function.
- If it is written at module level: E is checked as a function body. The construct that runs the default carries the
  requirement in 5.1.

Lean: `Deferred` in [Constructs.lean](../proof/definite-assignment/DefiniteAssignment/Constructs.lean);
`early_not_checked`, `assigned_checked` in
[Implicit.lean](../proof/definite-assignment/DefiniteAssignment/Implicit.lean).

```ballerina
int x;
record {| int a = x; |} r = {};  // error

int y = 1;
record {| int a = y; |} s = {};  // OK
```

### 5.3 Module initialization

The module-level initializers run first, then the service declarations, then the module’s `init` function.

#### If a declaration has the form `T v = E;` at module level

- A variable x of this module is definitely assigned before E iff x has an initializer and x is named in E.
- A variable of another module is definitely assigned before E.
- Section 5.1 applies in E.

The compiler runs the initializers of the variables named in E before E, so written order does not matter, and a
cycle is an error. “Named” includes names inside an anonymous function in E. It does not include g in a call `g()`
through a function value held in the module variable g, because the compiler’s sort does not count that name. The
rule is the same for a `listener`, for the default of a `configurable` variable, and for an annotation value that is
not constant. `T.@a`, where T is the name of a type, names the variable that holds that annotation value.
`configurable T v = ?;` counts as having an initializer and runs no code.

Lean: `TwoStage`, `stage1Set`, `SortEdge`, `forward_twoStage`, `lamPending_not_twoStage` in
[Init.lean](../proof/definite-assignment/DefiniteAssignment/Init.lean).

```ballerina
int b;               // assigned in init
int a = b;           // error: no initializer

int c = d;           // OK: d runs first
int d = 1;

var g = function () returns int
    => d;            // OK: d is named
```

**Consequence.** A module-level initializer cannot run code of this module, use one of its functions as a value, or
call a function value or a method of an object. By 5.1, that requires every variable of this module to be definitely assigned,
including v itself. v is never definitely assigned before its own initializer: naming v in E is a cycle.

```ballerina
int a = f();                 // error, f of this module
final C c = new;             // error, C of this module
int[] n = [1].map(f);        // error, f of this module
int o = obj.size();          // error, a method call
int k = m:f();               // OK, m is imported
int[] q = [1].map(function (int i) returns int => i);  // OK
```

This follows from the definitions of `TwoStage`, `rdOf` and `stage1Set`, and from `ownEdge_no_order`. The proof has
no theorem that states it in general.

#### If the module has `function init() B` at module level

- A variable x of this module is definitely assigned before B iff x has an initializer.
- Section 5.1 applies in B: until every variable of this module is definitely assigned, B cannot run code of this
  module, call a function value or call a method of an object.
- It is an error if a variable of this module is not definitely assigned after B, or not definitely assigned after E
  in a `return E;` whose static type is not a subtype of `error`.
- Nothing is required at a `return E;` whose static type is a subtype of `error`, at a failed `check` that leaves B,
  or at a `panic`: initialization fails there.

A `return e;` where e has type `error?` is not exempt, since e may be `()`. A module without `init` is treated as if
it had an empty one.

Lean: `TwoStage`, `twoStage_sound` in [Init.lean](../proof/definite-assignment/DefiniteAssignment/Init.lean);
`module_twoStage`, `nullable_not_checked` in
[ErrorReturn.lean](../proof/definite-assignment/DefiniteAssignment/ErrorReturn.lean).

```ballerina
int b;
function init() returns error? {
    helper();         // error: b is not definitely assigned
    if c {
        return error("no");  // OK
    }
    b = 1;
    helper();         // OK
}
```

### 5.4 Object initialization

#### If a declaration has the form `T v = E;` as a field of a class

- No field is definitely assigned before E, and no parameter of `init` is definitely assigned before E.
- Every variable that is neither local nor a field is definitely assigned before E. So E can call functions of this
  module.

Lean: `TwoStageClass`, `fieldStart` in [Class.lean](../proof/definite-assignment/DefiniteAssignment/Class.lean);
`fieldCalls_twoStage` in [Escape.lean](../proof/definite-assignment/DefiniteAssignment/Escape.lean).

```ballerina
class A {
    int x = helper();  // OK
}
```

#### If a class has `function init(params) B`

- The field `self.v` is definitely assigned before B iff v has an initializer.
- `self.v` is assigned by `self.v = E;`, and a reference `self.v` is an error where v is not definitely assigned.
- Any other use of `self` is an error where some field is not definitely assigned (5.1).
- It is an error if a field is not definitely assigned after B, or not definitely assigned after E in a `return E;`
  whose static type is not a subtype of `error`. The exemptions are those of the module’s `init`.

Lean: `TwoStageClass`, `twoStageClass_sound`, `registerFirst_rejected` in
[Class.lean](../proof/definite-assignment/DefiniteAssignment/Class.lean); `callsHelper_checked` in
[Escape.lean](../proof/definite-assignment/DefiniteAssignment/Escape.lean); `class_twoStage` in
[ErrorReturn.lean](../proof/definite-assignment/DefiniteAssignment/ErrorReturn.lean).

```ballerina
class C {
    int x;
    int y;
    function init() {
        self.x = helper(); // OK
        self.show();       // error: y
        self.y = self.x;   // OK
        self.show();       // OK
    }
}
```

### 5.5 Service declarations

A service is built and attached before the module’s `init` runs. A variable of this module that only `init` assigns
therefore has no value there.

- In the service’s field initializers, its `init`, its `on` expressions, and its methods that are neither remote nor
  resource methods, a variable x of this module is definitely assigned at the start iff x has an initializer.
  Section 5.1 applies.
- The service’s own fields follow 5.4.
- A remote or resource method is checked as a method body, with every variable of this module definitely assigned.
  This assumes that no request arrives before the module’s `init` ends.

```ballerina
int port;                        // assigned in init
int size = 10;
service on new m:Listener() {
    int p = port;                // error
    int q = size;                // OK
    function show() { _ = port; }          // error
    remote function get() { _ = port; }    // OK
}
```

Lean: `TwoStageModule`, `CheckedService`, `twoStageModule_sound`, `fieldRead_not_checked`, `methodRead_not_checked`
in [Service.lean](../proof/definite-assignment/DefiniteAssignment/Service.lean).

## 6. What the proof says about these rules

| Theorem | Statement |
|---|---|
| `F_sound` | If every variable that is definitely assigned before S has a value, and x is definitely assigned after S, then x has a value in every execution of S that completes normally. |
| `failureSet_sound` | If every variable that is definitely assigned before S has a value, then every variable in the failure set of S has a value wherever a failure leaves S, and where S completes normally. |
| `no_unassigned_read` | If a construct has no error under these rules, and every variable that is definitely assigned before it has a value, no execution of it reads a variable that has no value. |
| `fn_no_unassigned_read` | The same for a function together with its parameter defaults. |
| `twoStageModule_sound` | The same for module initialization with services, in every order of the initializers that the compiler’s sort may give. Every module variable has a value when `init` completes, or returns a value that need not be an error. |
| `twoStageClass_sound` | The same for object initialization and its fields. |

Lean: `F_sound`, `failureSet_sound` in [Sound.lean](../proof/definite-assignment/DefiniteAssignment/Sound.lean);
`no_unassigned_read` in [References.lean](../proof/definite-assignment/DefiniteAssignment/References.lean);
`fn_no_unassigned_read` in [Defaults.lean](../proof/definite-assignment/DefiniteAssignment/Defaults.lean);
`twoStageModule_sound` in [Service.lean](../proof/definite-assignment/DefiniteAssignment/Service.lean);
`twoStageClass_sound` in [Class.lean](../proof/definite-assignment/DefiniteAssignment/Class.lean).

### What it does not prove

- **The compiler.** The theorems relate the rules to a model of execution written in Lean. They do not show that the
  model matches the interpreter, or that the compiler computes these rules.
- **Evaluation order bugs in the compiler.** The rules assume that operands are evaluated in the order they give. See
  [below](#evaluation-order-bugs-in-the-compiler) for the cases where the compiler uses another order.
- **Constant conditions.** `if` and `while` treat only the literals `true` and `false` specially. A condition such
  as `(true)`, or a constant whose type is the singleton `true`, is an ordinary condition in the proof.
- **Facts from the type checker.** The proof takes as given that a match is exhaustive, that an expression has type
  `never`, that a returned value is always an error, and which module the code run by a construct is defined in.
- **Services in written order.** The Lean check of a service runs its field initializers in written order, so a
  later one starts with the earlier fields definitely assigned. The class rule starts every field initializer with
  no field definitely assigned. This document states the class rule for both.
- **`final` variables** are treated as ordinary variables.
- **Module-level type descriptors.** The rule that a default there is checked as a function body is stated in the
  proof’s README. It has no Lean definition of its own. `Defaults.lean` also has a stricter rule for record
  defaults, marked as a proposal, which is not used here.
- **Typedesc values given to imported code.** Imported code can run a default, or read an annotation value, of this
  module through one. The model does not cover this.
- **Starting a listener inside `init`.** Calling the listener's `start` is a method call, so it needs every variable of
  this module. An imported function that starts a listener is not covered.

#### Evaluation order bugs in the compiler

An operand that can complete has no effect here: x must be definitely assigned in both operands, whichever runs first.
The order matters only when an operand has type `never`. Everything is definitely assigned after it, since nothing after
it runs, but the compiler evaluates some operands in the wrong order, so one of them does run:

| Form | Evaluated first, by mistake | Issue |
|---|---|---|
| `E1[E2]`, read | the key E2 | [#1634](https://github.com/ballerina-nutcracker/ballerina/issues/1634) |
| `E1.m(E2)` or `E1->m(E2)` that omits a defaultable argument | the argument E2 | [#2083](https://github.com/ballerina-nutcracker/ballerina/issues/2083) |

```ballerina
import ballerina/io;

function stop() returns never {
    panic error("stop");
}

function list(boolean b) returns int[] => [b ? 1 : 2];

function show(int v) returns int {
    io:println("x is [", v, "]");
    return 0;
}

public function main() {
    int x;
    // The check accepts x, since list(stop() is int) never completes. Because of #1634, show(x) runs before it and
    // prints "x is []".
    int y = list(stop() is int)[show(x)];
    io:println(y);
}
```

The rules for these forms are right, and need no change when the issues are fixed.

Nested assignment targets, such as `a[E1][E2] = E3`, are different. The specification evaluates the last key E2 first
([member access lvexpr](https://ballerina.io/spec/lang/master/#section_7.15.1)), while the compiler evaluates `a[E1]`
first ([#1789](https://github.com/ballerina-nutcracker/ballerina/issues/1789)). The rule in section 3 follows the
compiler for the last key. The fix of #1789 has to change the rule to the order E3, E2, E1 too. In a deeper target,
such as `a[E1][E2][0] = E3`, the compiler already evaluates E2 before E1, so the example above applies to it as well.

How the wording was checked: Lean 4.20.0 builds the proof, without `sorry`. The rules of sections 2 to 4 and the
requirements of 5.1 were coded as worded here and compared with a hand transcription of the Lean rules on random
programs: 200,000 for all rules before the failure set was added, and 100,000 with the failure set and the present
`trap` rule. There were no differences. That comparison was made before the rule for method calls stopped depending on
the class of the object. The starting points in section 5 were compared with the Lean definitions by
reading.
