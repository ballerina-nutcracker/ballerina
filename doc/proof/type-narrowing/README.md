# Conditional type narrowing: the rules and the soundness proof

The Ballerina specification narrows the type of a variable after a type test, an equality test and their
combinations ([section 7.12](https://ballerina.io/spec/lang/master/#conditional_variable_type_narrowing)). This directory states those
rules, extends them where the specification has no rule, and proves the result sound in
[Lean 4](https://lean-lang.org): at every program point, every value a variable can hold at runtime belongs to the
type narrowing gives it there.

[doc/lang/type-narrowing.md](../../lang/type-narrowing.md) states the rules construct by construct, with examples.

The proof is self-contained. It assumes nothing about definite assignment: a variable with no value yet satisfies
the claim trivially, and a read of such a variable has no run in the model.

## The specification and the rules here

The base rules are the specification's. Where it has no rule the rules here extend it, and each extension is
covered by the same theorem.

| Rule | Specification | Here |
|---|---|---|
| `x is T`, true | `Tx ∩ T` | The same (`narrowT`) |
| `x is T`, false | The read-only difference `Tx −ro T` | `narrowF`, with the difference a parameter that has the two facts the specification gives for `−ro`: it has every value of `Tx` outside `T`, and it is a subtype of `Tx`. The plain difference, which the compiler uses, has both as well |
| `x == c`, `x != c` | As `x is T` with the singleton type of `c` | `isTest` with that type |
| `!`, `&&`, `\|\|`, any other expression | 7.12 | The same |
| `if-else`, `?:`, statement block | Each branch from the outcome of the condition, then the union of the branches that complete normally | The same |
| Assignment | A narrowing ends where the variable may have been assigned | `setD`, and `narrowing_lasts`: without a possible assignment, no rule widens a type |
| Loop | An assignment to a variable narrowed outside a loop must not reach the end of the body or a `continue` | The same (`loopOk`) |
| After a loop | The type before the loop | The union of the false outcome of the condition, the `break` paths and the end of the body, as the compiler computes it. For a variable not assigned in the loop this is at least as narrow as the type before the loop (`narrowing_lasts`) |
| Condition of a singleton boolean type | No rule | **Extension**: `known`, the other outcome is unreachable |
| Call, closure | No rule beyond "may have been assigned" | **Extension**: a captured variable that is not stable has its declared type from where the closure is created, and in the closure body |
| `check`, `on fail` | No rule beyond "may have been assigned" | **Extension**: the clause starts from the union of the states at the points that can fail |
| `match` | The clause narrows the matched variable to `T &ro L` (7.21.2) | The clause narrows the matched variable to the intersection with the type of the pattern, and the following clauses to the difference, when a value matches the pattern exactly when it belongs to that type. That holds for a constant of a simple type and for the wildcard. Any other pattern narrows nothing. See Limits |
| `where` clause of a query | Narrows the following clauses | Not modelled |

## Definitions

| | Definition |
|---|---|
| Type | A set of values, `Ty Val := Val → Prop`. `Val` is a parameter of the proof |
| Declarations `κ` | The declared type `κ.D x` of each variable, the stable variables `κ.stable` (parameters and `final` variables, which are never assigned once they have a value), and the read-only difference `κ.rodiff` |
| Runtime state `RS` | A store `σ`, which gives each variable its value if it has one, and the set `K` of variables that a closure created so far refers to |
| Static state `St` | The narrowed type `nar x` of each variable, the set `cap` of variables that a closure created on some path to this point may refer to, and the set `asg` of variables that may have been assigned since the start of the function or of the innermost enclosing loop |
| `S.eff κ x` | The type a reference to `x` has: `nar x`, widened to the declared type when `x` is captured and not stable |
| `Agree κ s S` | `K ⊆ cap`, and for each `x`: its value is in `S.eff κ x`, or it has no value and `S.eff κ x` has every value of `κ.D x` |

`Run κ c s t s'` is the runtime rule set: a run of the construct `c` from the state `s` can leave by the exit `t` in
the state `s'`. The exits are `tt` and `ff` for an expression, which as a condition evaluated to true or false,
`done` for a statement, `brk`, `cont`, `ret`, `fail`, `panic`, and `wrong`: a variable reference read a value
outside its static type.

`Nx κ c S t` is the static rule set: the static state at the exit `t` of `c` when `S` is the static state before
it. `Checked κ c S` is what the compiler has to enforce.

## What the model takes from the language

These are built into `Run`, one rule each, and are the facts the proof rests on.

- `x is U` is true exactly when the value of `x` belongs to `U`. For a mutable value this means membership is
  decided by its inherent type and does not change when the value is mutated. `x == c` is the same test with the
  singleton type of `c`.
- An assignment to `x` stores a value of `κ.D x`.
- A call runs code that is not known. It can assign any captured variable that is not stable, with a value of its
  declared type, and changes no other variable.
- A stable variable is assigned only while it has no value.
- An expression whose static type is a boolean singleton evaluates to that value (`known`).

## Runtime rules

| Construct | Runs |
|---|---|
| `ref x T` | Completes when the value of `x` is in `T`, the static type of the reference. Otherwise leaves by `wrong` |
| `isTest x U` | `tt` when the value of `x` is in `U`, `ff` otherwise |
| `lit b`, `known b e` | The outcome `b` only |
| `other`, `value e` | Either outcome. `value e` evaluates `e` first and can panic |
| `not`, `and`, `or`, `ifElse` | Short-circuit evaluation |
| `seq a b` | `a`, then `b` when `a` completed |
| `assign x e` | `e`, then any value of `κ.D x` is stored in `x` |
| `whileStmt caps e b` | No iteration, or one iteration and then the loop again |
| `call e` | `e`, then any change to captured variables that are not stable. Can panic |
| `lambda caps L body` | Adds `caps` to `K`. The body does not run here |
| `check e` | The outcome of `e`, or `fail` |
| `onFail b h` | `b`, and `h` from the state of a `fail` that leaves `b` |

## Static rules

`⊔` is the union of two static states, and `bot` the state of a point no run reaches.

| Construct | `Nx` |
|---|---|
| `isTest x U` | `tt`: `nar x ∩ U`. `ff`: `nar x −ro U` |
| `not a` | The outcomes of `a` swapped |
| `and a b` | `tt`: the true outcome of `b` from the true outcome of `a`. `ff`: the false outcome of `a` `⊔` the false outcome of `b` |
| `or a b` | Dual |
| `known b e` | `bot` for the outcome that is not `b` |
| `ifElse c a b` | `a` from the true outcome of `c` `⊔` `b` from the false outcome |
| `assign x e` | After `e`, with `nar x := κ.D x` and `x` added to `asg` |
| `whileStmt caps e b` | With `S₀ := addCaps caps S` and `asg` empty: the false outcome of `e` from `S₀` `⊔` the `brk` exit of `b` `⊔` the `done` exit of `b`, with the `asg` of `S` added back |
| `lambda caps L body` | `addCaps caps S` |
| `call e` | The state after `e`. Captured variables already have their declared type in `eff` |
| `check e` | `fail`: the state after `e` |
| `onFail b h` | The exits of `b` but `fail` `⊔` the exits of `h` from the `fail` exit of `b` |

`Checked` requires:

- at `ref x T`: `S.eff κ x ⊆ T`;
- at a loop (`loopOk`): in the static states at the end of the body and at each `continue`, every variable in
  `asg` has its declared type as `S₀.eff`, so it was not narrowed outside the loop or is captured and not
  stable, and every variable in `cap` is in
  the `cap` of `S₀`;
- at `lambda caps L body`: the body is checked from `bodyStart κ L S`, where a stable variable of an enclosing
  function keeps its type and every other variable has its declared type.

`foreach` and `match` are built from these constructs in `Derived.lean`. A match clause is
`ifElse (and p g) b rest`, with `p` its pattern, `g` its guard, `b` its body and `rest` the following clauses.
The pattern is `isTest x P` when the matched expression is the variable `x` and a value matches the pattern
exactly when it belongs to the pattern's type `P`. Otherwise it is `other` and narrows nothing.

## Theorems

```lean
theorem N_sound (S : St V Val) (ha : Agree κ s S) (hd : InD κ s.σ) (hc : Checked κ c S)
    (h : Run κ c s t s') : Agree κ s' (Nx κ c S t)

theorem no_ill_typed_read (S : St V Val) (ha : Agree κ s S) (hd : InD κ s.σ) (hc : Checked κ c S) :
    ¬ Run κ c s .wrong s'

theorem narrowing_lasts (h : (Nx κ c S t).nar x v) (hx : ¬ (Nx κ c S t).asg x) : S.nar x v

theorem closure_body_safe (ha : Agree κ s₀ S) (hd : InD κ s₁.σ)
    (hst : ∀ x v, κ.stable x → ¬ L x → s₀.σ x = some v → s₁.σ x = some v) (hK : ∀ x, s₁.K x → ¬ L x)
    (hc : Checked κ body (bodyStart κ L S)) : ¬ Run κ body s₁ .wrong s'
```

- `N_sound`: after any run of a checked construct, the store agrees with the static state the rules give for the
  exit the run took.
- `no_ill_typed_read`: no run of a checked construct reads a value outside the static type of a reference.
- `narrowing_lasts`: a variable that has not possibly been assigned in a construct is at least as narrow after it
  as before. The loop rule rests on this: a variable the loop rule allows is either not assigned in the body, and
  so as narrow at the end of the body as at the top, or not narrowed at the top.
- `closure_body_safe`: a closure body is safe whenever it runs later, from any state in which the stable variables
  of the enclosing functions still have their values. `Run.keeps_stable` proves that a run keeps them.

`sound` proves the first two together by induction on the run, so they hold for every construct. For a function
body the starting state is `start κ`, where every variable has its declared type (`agree_start`). The proofs use no
`sorry` and only Lean's three standard axioms.

## Examples

| Theorem | What it proves |
|---|---|
| `loop_reads_wrong`, `loop_not_checked` | `if x is int { while c { int y = x; x = foo(); if x is int { return; } } }` reads a string as an `int` on the second iteration, and the check rejects it. |
| `loop_passes_without_loop_rule` | Without the loop rule, every other requirement holds for that program. |
| `loop_renarrow_not_checked` | With `if x !is int { return; }` instead, no run reads `x` outside `int`, but the check still rejects it: the loop rule is about assignments, not types. |
| `loop_break_checked`, `loop_break_safe` | `while c { int y = x; if c { x = foo(); break; } }` is accepted: the assignment does not reach the end of the body. |
| `loop_break_then_ref_not_checked` | After that loop `x` has its declared type again. |
| `capture_reads_wrong`, `capture_not_checked` | After a closure that assigns `x` is created and a call is made, a reference to `x` as an `int` reads a string. The check rejects it. |
| `before_capture_checked` | A reference before the closure is created keeps the narrowed type. |
| `final_capture_checked` | With `x` final, the closure body and the code after a call read `x` at its narrowed type. |
| `mutable_capture_not_checked`, `body_reads_wrong` | With `x` not final, a closure body that reads `x` at its narrowed type is rejected, and has a run that reads a string. |
| `onFail_reads_wrong`, `onFail_not_checked` | `do { x = foo(); check f(); } on fail { int y = x; }` reads a string as an `int`, and the check rejects it. |
| `onFail_first_checked` | With the `check` before the assignment, the check accepts it. |
| `known_checked`, `known_safe` | The else branch of a condition known to be true is checked from the unreachable state, and no run reaches it. |
| `unknown_reads_wrong`, `unknown_not_checked` | With a condition that is not known, the same branch runs. Classifying it as known would be unsound. |
| `match_body_narrowed`, `match_guard_narrowed`, `match_rest_narrowed` | For a pattern that matches exactly the values of its type, the guard and body of the clause are checked with the matched variable narrowed to that type, and the following clauses with that type taken out. |
| `match_body_not_narrowed` | For any other pattern, the body is checked from the state before the clauses. |
| `narrowF_le` | The state before a clause is wider than the false outcome of its pattern. After a clause with a guard the compiler uses that state for the pattern, joined with the false outcome of the guard as the rules do, so what it starts the following clauses from is wider than what the rules give. |

## Mutation test

`mutation_test.py` makes one rule wrong in a temporary copy of the project and runs the build. It covers 39 wrong
rules, in the type test, `!`, `&&`, `||`, `if-else`, sequences, known conditions, assignment, loops, `return`,
closures, `check`, `on fail`, references and the merge of two paths, and the build rejects all of them. A failed
build shows that the proof does not go through for the wrong rule; it is weaker evidence than the counterexamples
above.

```bash
python3 mutation_test.py
```

## Files

| File | Contents |
|---|---|
| [Basic.lean](TypeNarrowing/Basic.lean) | Types, exits, stores, static states and `Agree`. |
| [Constructs.lean](TypeNarrowing/Constructs.lean) | The constructs `C`, `Run`, `Nx` and `Checked`. |
| [Sound.lean](TypeNarrowing/Sound.lean) | `Nx_frame`, `sound`, `N_sound`, `no_ill_typed_read` and `closure_body_safe`. |
| [Derived.lean](TypeNarrowing/Derived.lean) | `foreach` and `match`. |
| [Example.lean](TypeNarrowing/Example.lean) | The variables and values of the examples. |
| [Loop.lean](TypeNarrowing/Loop.lean) | The loop rule. |
| [Capture.lean](TypeNarrowing/Capture.lean) | Closures. |
| [Failure.lean](TypeNarrowing/Failure.lean) | `on fail` and known conditions. |

## Limits

- The theorems relate `Nx` and `Checked` to `Run`. That `Run` describes what a Ballerina program does is argued
  by reading its rules; Lean has no model of the Ballerina runtime or of semtypes.
- It is not proved that the compiler's type resolver computes `Nx` or enforces `Checked`. The resolver was
  compared with the rules by reading it, and changed where it differed: the loop rule missed an assignment
  followed by another narrowing (`loop_not_checked`), and the body of an expression-bodied function was not
  checked against the return type, so a closure could return a captured variable at its narrowed type
  (`mutable_capture_not_checked`). A loop's `on fail` clause was resolved from the state at loop entry
  (`onFail_not_checked`); it now starts from the points that can fail, but `on fail` is rejected before type
  resolution, so no test reaches that code yet. The effects of a match guard that was false, such as a closure
  it creates, did not reach the following clauses; they now do.
- Code that cannot run is treated differently. Here the outcome a known condition cannot have is `bot`, where
  every type is `never`. The compiler marks that outcome as unreachable but keeps the types from before the
  condition for the code in it, and drops what that code does when paths merge. So for code no run reaches, the
  compiler rejects some references these rules accept, and accepts a closure or a loop assignment these rules
  count. No run is affected.
- A match pattern narrows only when a value matches it exactly when it belongs to its type. The compiler narrows
  by every constant pattern. For a constant of a structured type that is not sound: matching is `==`, which
  compares the members, so a mutable list can match the constant `[1, 2]` while its inherent type is `int[]`.
  The compiler then gives the variable the type `[1, 2]`, and the list can still grow (upstream issue 1393).
  The specification avoids this with the read-only intersection, which does not narrow the mutable part.
- The difference used for the false outcome of a test is a parameter with two stated facts. The compiler uses
  the plain difference, which has both. This is sound because `x is T` on a mutable value tests its inherent
  type, not its current members, so a value for which the test is false does not belong to `T`.
- A closure body is not run by `call`. Its effect on the variables of the enclosing function is the rule of
  `call`, and its own reads are covered by `closure_body_safe`. That a body assigns no variable of an enclosing
  function outside `caps` is taken from symbol resolution.
- There is one variable per declaration, so the variables a body declares do not get a fresh copy per call, and
  a variable a loop body declares is the same variable in every iteration. The rules therefore treat a closure
  created in a loop as capturing such a variable for the whole loop. The compiler does not: each iteration has
  its own variable, which a closure of an earlier iteration cannot assign.
  `closure_body_safe` holds for every starting value of those variables.
- Not modelled: query expressions, workers and `fork`, `lock`, `retry`, transactions, and narrowing of anything
  but a local variable or parameter.

## Checking the proof

Install Lean with [elan](https://github.com/leanprover/elan); the `lean-toolchain` file selects the version. Then:

```bash
lake build
```

A successful build means every theorem has been checked.
