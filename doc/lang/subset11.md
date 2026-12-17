# Supported language features (subset 11)

**Supported Ballerina code:** see [corpus/bal](../../corpus/bal)—the [corpus/bal/subset11](../../corpus/bal/subset11) directory contains the tests and examples that define what is supported in this subset.

## Module-level declarations

- [Import declarations](https://ballerina.io/spec/lang/master/#import-decl)
- [Function definition](https://ballerina.io/spec/lang/master/#function-defn)
  - Supports [`required-params`](https://ballerina.io/spec/lang/master/#required-params), [`defaultable-params`](https://ballerina.io/spec/lang/master/#defaultable-params), [`included-record-param`](https://ballerina.io/spec/lang/master/#included-record-param) and [`rest-param`](https://ballerina.io/spec/lang/master/#rest-param) in the signature
  - Supports the [`isolated`](https://ballerina.io/spec/lang/master/#isolated-qual) function qualifier (see [isolated functions](https://ballerina.io/spec/lang/master/#isolated_functions))
  - Supports dependently-typed functions using `typedesc` parameters with the [`<>` inferred default](https://ballerina.io/spec/lang/master/#inferred-typedesc-default)
- [Constant declarations](https://ballerina.io/spec/lang/master/#module-const-decl)
- [Annotation declarations and attachments](https://ballerina.io/spec/lang/master/#section_9.1)
  - Supports source-only, runtime, marker and repeated annotations
  - Supports annotation values evaluated from constant and runtime expressions
  - Supports `service remote function` annotations on remote methods of service classes and service declarations, including `object function` annotation compatibility
  - Supports attachments on local variable declarations, on the parameters and return type of anonymous functions, and on the fields of record and object type descriptors wherever they appear
  - Currently annotations on a let variable declaration, a type-cast expression, a start action and the parameters of a function type descriptor are not supported, and annotations on an anonymous function expression itself and on tuple member type descriptors are not checked
- [Module variable declarations](https://ballerina.io/spec/lang/master/#module-var-decl)
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) has the same restrictions as in [local variable declarations](#statements)
  - Configurable variables take their values from `BAL_CONFIG_VAR_*` environment variables, then from `-Ckey=value` program arguments (after `--` in `bal run`), then from TOML: the files listed in `BAL_CONFIG_FILES`, else the content of `BAL_CONFIG_DATA`, else `./Config.toml`. An environment variable or a `-C` argument gives only a boolean, int, float, decimal, string or xml value
  - `bal test` reads TOML only from the tested module's `tests/Config.toml` (`modules/<name>/tests/Config.toml` for a module other than the default module), and still reads `BAL_CONFIG_VAR_*` environment variables
  - A configuration error, or a missing value for a required configurable variable, makes the declaring module's initialization fail, after the modules initialized before it have run
  - A value from one source that is not valid for the variable's type makes initialization fail, even when a later source gives a valid value
  - Configuration keys that name no configurable variable are ignored
  - A configurable variable is named by `org.module.name`, where `module` is the full module name. The org may be left out only for a module of the root package, and both the org and the module only for the root module, so a variable of any other package, including one with the root package's org, is configured only under its org-qualified key
  - A root-module configurable variable whose name is that of a module of the root package (for example `db` and the module `modname.db`) shares its module-qualified key (`[modname.db]`) with that module's variables: both read the same table, so a variable whose type admits a mapping takes the module's table as its value, and initialization fails if the table does not belong to that type
  - A TOML float for a type that admits both `float` and `decimal`, such as `anydata` or `json`, is rejected as ambiguous
  - A configured record value must give every field of the record, including fields that have a default value
  - A configured list value must give exactly as many members as a fixed-length list type has, and at least as many as the required members of a list type with a rest type; a shorter TOML array is rejected rather than filled with filler values
  - In the module's `init` function, while a variable declared without an initializer may not be initialized, calls that could run code of this module are rejected conservatively; see [Deviations from jBallerina](#deviations-from-jballerina)
  - Currently a read of a variable declared without an initializer, before the module's `init` function assigns it, is rejected only in a module variable's initializer or an annotation value evaluated at run time; see [Deviations from jBallerina](#deviations-from-jballerina)
- [Module listener declarations](https://ballerina.io/spec/lang/master/#section_8.3.1)
- [Service declarations](https://ballerina.io/spec/lang/master/#section_8.3.2)
- [Type definition](https://ballerina.io/spec/lang/master/#module-type-defn)
- [Enum declarations](https://ballerina.io/spec/lang/master/#module-enum-decl)
- [Class definition](https://ballerina.io/spec/lang/master/#section_8.6)
  - Supports `client`, `service`, `isolated`, `readonly` and `distinct` [`class-type-quals`](https://ballerina.io/spec/lang/master/#class-type-quals)
  - Supports `object-field`, `method-defn` and `object-type-inclusion` members
  - Currently a field from an `object-type-inclusion` that the class never initializes is not reported ([#1729](https://github.com/ballerina-nutcracker/ballerina/issues/1729))
  - A function call, method call, `new` expression or template expression is an [isolated expression](https://ballerina.io/spec/lang/master/#isolated_expressions) only when its static type is a subtype of `readonly` or `isolated object {}`; a call to `clone` or `cloneReadOnly` is always isolated
  - Field initializers of an `isolated` class are not required to be isolated expressions
  - Currently the `init` method a class gets when it declares none is not isolated, so a `new` expression in an isolated function, or in any other context that must be isolated, may not construct such a class ([#1076](https://github.com/ballerina-nutcracker/ballerina/issues/1076))
  - Supports [`remote-method-defn`](https://ballerina.io/spec/lang/master/#remote-method-defn) for client classes and `resource-method-defn` for service classes

## Statements

- [Assignment](https://ballerina.io/spec/lang/master/#assignment-stmt)
  - See supported [`lvexpr`](#expressions)
- [Destructuring assignment statement](https://ballerina.io/spec/lang/master/#destructuring-assignment-stmt)
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) in an [`error-binding-pattern`](https://ballerina.io/spec/lang/master/#error-binding-pattern) is not supported when the mapping part of the declared type of the variable it assigns is not a single mapping type, such as `map<int>|map<string>` or `readonly & map<int>`
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) in a [`mapping-binding-pattern`](https://ballerina.io/spec/lang/master/#mapping-binding-pattern) is not supported when the mapping part of the declared type of the variable it assigns is not a single mapping type, such as `map<int>|map<string>` or `readonly & map<int>`
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) in a [`list-binding-pattern`](https://ballerina.io/spec/lang/master/#list-binding-pattern) is not supported when the list part of the declared type of the variable it assigns is not a single list type, such as `int[]|string[]` or `readonly & int[]`
- [Compound Assignment](https://ballerina.io/spec/lang/master/#compound-assignment-stmt)
  - See supported [binary operators](#operators)
- [Break](https://ballerina.io/spec/lang/master/#break-stmt)
- [Continue](https://ballerina.io/spec/lang/master/#continue-stmt)
- [Lock statement](https://ballerina.io/spec/lang/master/#lock-stmt)
- [Call](https://ballerina.io/spec/lang/master/#call-stmt)
- [If/else](https://ballerina.io/spec/lang/master/#section_7.18)
  - A branch made unreachable by a constant condition (e.g. the false branch of `if true`) does not contribute to narrowing where the branches merge ([spec#1029](https://github.com/ballerina-platform/ballerina-spec/issues/1029)).
- [While](https://ballerina.io/spec/lang/master/#while-stmt)
- [Local variable declarations](https://ballerina.io/spec/lang/master/#local-var-decl-stmt)
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) in an [`error-binding-pattern`](https://ballerina.io/spec/lang/master/#error-binding-pattern) is not supported when the detail type of the static type of the value it matches (for a nested pattern, the type projected from the enclosing pattern's type) is not a single mapping type; for example, a union of error types such as `error<record {| int code; int extra; |}>|error<record {| int code; string note; |}>`, including error types whose detail records are written separately even when they are identical, and a type narrowed by a type test, such as `error<record {| int code; int extra; |}>|error<record {| int code; string note; |}>` narrowed by `!is error<record {| int code; string note; |}>`, are not supported
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) in a [`mapping-binding-pattern`](https://ballerina.io/spec/lang/master/#mapping-binding-pattern) is not supported when the mapping part of the static type of the value it matches (for a nested pattern, the type projected from the enclosing pattern's type) is not a single mapping type; for example, a union of mapping types such as `record {| int x; int y; |}|record {| int x; string z; |}`, including mapping types written separately even when they are identical, such as the type of `c ? r : {a: 5, b: 6}` where `r` has type `record {| int a; int b; |}`, or a projection from one, an intersection of mapping types such as `record {| int a; int...; |} & map<int>`, a `readonly &` mapping type such as `readonly & map<int>` (including the type of a mapping constant), and a type narrowed by a type test, such as `map<int>` narrowed by `is record {| int a; int...; |}` or `record {| int a; int b; |}|map<string>` narrowed by `!is map<string>`, are not supported
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) in a [`list-binding-pattern`](https://ballerina.io/spec/lang/master/#list-binding-pattern) is not supported when the list part of the static type of the value it matches (for a nested pattern, the type projected from the enclosing pattern's type) is not a single list type; for example, a union of list types such as `[int, int]|[string, string]`, including list types written separately even when they are identical, such as the type of `c ? [1, 2] : [3, 4]`, or a projection from one, an intersection of list types such as `[int, int...] & [any, int]`, a `readonly &` list type such as `readonly & [int, int...]` (including the type of a list constant), and a type narrowed by a type test, such as `[int|string, int...]` narrowed by `is [int, int...]` or `[int, int...]` narrowed by `!is [int]`, are not supported
  - A [`field-binding-pattern`](https://ballerina.io/spec/lang/master/#field-binding-pattern) in a [`mapping-binding-pattern`](https://ballerina.io/spec/lang/master/#mapping-binding-pattern) whose binding pattern can match nil, such as a variable or `_`, is not supported when it binds an optional field of the matched mapping type, `T f?;` where `T` does not contain nil, such as `city` in `var {name, city} = p;` where `p` has type `record {| string name; string city?; |}`; the specification binds nil to the variable when the field is absent
- [Return](https://ballerina.io/spec/lang/master/#return-stmt)
- [Panic](https://ballerina.io/spec/lang/master/#panic-stmt)
- [Foreach](https://ballerina.io/spec/lang/master/#section_7.21.1)
  - Currently only supports range, list, map, table, string and XML subtypes, and [iterable objects](https://ballerina.io/spec/lang/master/#section_5.8.2)
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) has the same restrictions as in [local variable declarations](#statements)
- [Match statement](https://ballerina.io/spec/lang/master/#match-stmt)
  - Currently only supports [const-pattern](https://ballerina.io/spec/lang/master/#const-pattern) and [wildcard-match-pattern](https://ballerina.io/spec/lang/master/#wildcard-match-pattern)
- [Named workers](https://ballerina.io/spec/lang/master/#section_7.3.2) ([`named-worker-decl`](https://ballerina.io/spec/lang/master/#named-worker-decl))
  - Only in a `block-function-body`, with optional annotations and return type
  - [`wait`](https://ballerina.io/spec/lang/master/#wait-action) on a worker name has the worker's return type as its eventual type
  - Message passing (send, receive, flush), `fork`, `transactional` workers and `on fail` are not supported

## Expressions

- [Literal](https://ballerina.io/spec/lang/master/#literal)
  - A `byte-array-literal` in a `const-expr` takes the singleton `readonly` type only when its contextually expected type is a subtype of `readonly`; otherwise it is typed `byte[N]`, so ``const [171] C = base16 `AB`;`` is rejected ([#2046](https://github.com/ballerina-nutcracker/ballerina/issues/2046))
- [lvexpr](https://ballerina.io/spec/lang/master/#lvexpr)
- [`Call`](https://ballerina.io/spec/lang/master/#call-expr)
- [Method call](https://ballerina.io/spec/lang/master/#method-call-expr)
- [Client remote method call action](https://ballerina.io/spec/lang/master/#client-remote-method-call-action)
- [Client resource access action](https://ballerina.io/spec/lang/master/#client-resource-access-action)
- [Start action](https://ballerina.io/spec/lang/master/#start-action)
- [Wait action](https://ballerina.io/spec/lang/master/#wait-action)
- [Error constructor](https://ballerina.io/spec/lang/master/#error-constructor-expr)
  - Detail fields that are not given as named arguments take the default values of the detail record type, with the following restrictions:
    - When the contextually expected type is a union of error types, named arguments are not used to select a member, so defaults are applied only when the detail type has a single mapping alternative.
    - When the detail type is an intersection of record types, only one of them may supply defaults for the omitted fields. The specification does not define how defaults combine across an intersection.
    - A default is not applied to a field whose type another intersected record narrows, even when the default value belongs to the narrowed type.
- [Checking expression](https://ballerina.io/spec/lang/master/#checking-expr) (`check` and `checkpanic`)
  - Currently `check` is not supported in [defaultable parameter expressions](https://ballerina.io/spec/lang/master/#defaultable-param), [record field default expressions](https://ballerina.io/spec/lang/master/#record-type-descriptor) or the default values of [configurable variables](https://ballerina.io/spec/lang/master/#module-var-decl), even when the operand cannot produce an error.
- [Trap expression](https://ballerina.io/spec/lang/master/#trap-expr)
- [Type cast expression](https://ballerina.io/spec/lang/master/#type-cast-expr)
  - The cast type is not passed to the operand as its contextually expected type, so `<float>99999999999999999999` reports `int literal out of range`.
- [New expression](https://ballerina.io/spec/lang/master/#section_6.8.2)
  - When selecting among multiple candidate object types, resolving the arguments has the following restrictions:
    - An explicitly typed [anonymous function](https://ballerina.io/spec/lang/master/#anonymous-function-expr) nested inside an [anonymous function with inferred parameter types](https://ballerina.io/spec/lang/master/#infer-anonymous-function-expr) is checked from its signature only during candidate selection, so errors in its body that depend on the candidate don't rule that candidate out.
    - The [default expressions](https://ballerina.io/spec/lang/master/#defaultable-param) of parameters, and the [default expressions of record fields](https://ballerina.io/spec/lang/master/#record-type-descriptor), in inline type descriptors are not resolved during candidate selection, so an error in them doesn't rule a candidate out. They are resolved against the selected candidate, and their errors are reported then.
- [List constructor](https://ballerina.io/spec/lang/master/#list-constructor-expr)
  - When selecting among multiple candidate inherent types, resolving the members has the same restrictions as resolving the arguments of a new expression that selects among candidate object types (see New expression above).
- [Mapping constructor](https://ballerina.io/spec/lang/master/#mapping-constructor-expr)
  - When selecting among multiple candidate inherent types, resolving the field values has the same restrictions as resolving the arguments of a new expression that selects among candidate object types (see New expression above).
  - [spread-field](https://ballerina.io/spec/lang/master/#spread-field) is supported
  - Currently a spread-field operand whose static type is not a single mapping type (e.g. a union of mapping types such as `A|B`, or a type narrowed by a negative type test such as `!is`) is not supported
  - XML templates are not supported in a constant expression; a record field default that uses one is evaluated at runtime
  - A record field default that is a constant expression but fails to evaluate, such as `int x = 1 / 0`, is a compile error even if every use supplies the field
    - The compile-time evaluation stops at the first part that is not constant, such as an omitted field whose default is evaluated at runtime, or a spread operand that turns out not to supply a field; a failure or a default cycle after that part is not reported at compile time
  - A record field default or a non-const annotation value that is a constant expression and has a computed key naming a field already supplied, such as `map<int> m = {"a": 1, ["a"]: 2}`, is a compile error (duplicate key), even if every use supplies the field
    - When folding the mapping encounters a field expression or an omitted field default that requires runtime evaluation, the value is evaluated at runtime and the later computed field wins
  - A record field default that is a constant expression and constructs a record whose defaults lead back to it without supplying the field, such as `R? next = {}` in `R`, is a compile error even if every construction supplies the field
- [Table constructor](https://ballerina.io/spec/lang/master/#table-constructor-expr)
  - See [Tables](#tables) for restrictions
- [XML template expression](https://ballerina.io/spec/lang/master/#xml-template-expr)
  - Supports interpolation in XML content and attributes
  - XML sequence interpolation from a query result is not supported
- [String template expression](https://ballerina.io/spec/lang/master/#string-template-expr)
- [XML navigation expression](https://ballerina.io/spec/lang/master/#xml-navigate-expr)
- [Annotation access expression](https://ballerina.io/spec/lang/master/#annot-access-expr)
- [Anonymous function expression](https://ballerina.io/spec/lang/master/#anonymous-function-expr)
- [Variable reference](https://ballerina.io/spec/lang/master/#variable-reference-expr)
  - Currently `xml-qualified-names` not supported
- [Field access expression](https://ballerina.io/spec/lang/master/#section_6.10)
- [Optional field access expression](https://ballerina.io/spec/lang/master/#optional-field-access-expr)
- [Member access expression](https://ballerina.io/spec/lang/master/#member-access-expr)
  - For ordinary member reads of lists, mappings, strings, XML and tables, instructions that compute the key run before the receiver. If the key is a direct variable operand, the load reads its value after the receiver has been evaluated ([#1634](https://github.com/ballerina-nutcracker/ballerina/issues/1634), [#1951](https://github.com/ballerina-nutcracker/ballerina/issues/1951))
- [Unary logical expression](https://ballerina.io/spec/lang/master/#unary-logical-expr)
- [Nil lifted expression](https://ballerina.io/spec/lang/master/#nil-lifted-expr)
- [Relational expression](https://ballerina.io/spec/lang/master/#relational-expr)
- [Equality expression](https://ballerina.io/spec/lang/master/#equality-expr)
- [Logical expression](https://ballerina.io/spec/lang/master/#logical-expr)
- [Conditional expression](https://ballerina.io/spec/lang/master/#conditional-expr)
- Nested expressions (`(expression)`)
- Nested actions (`(action)`)
- [Shift expression](https://ballerina.io/spec/lang/master/#section_6.25)
- [Type test expression](https://ballerina.io/spec/lang/master/#section_6.28)
- [Range expression](https://ballerina.io/spec/lang/master/#section_6.26)
- [Query expressions](https://ballerina.io/spec/lang/master/#query-expr)
  - Supports `from`, `where`, `let`, `join` (including outer join), `order by`, `limit`, `on conflict` and `select` clauses
  - Supports `group by` and `collect` clauses
  - Supports `list` and `map` as `query-constructor-type`
  - A [`rest-binding-pattern`](https://ballerina.io/spec/lang/master/#rest-binding-pattern) in a `from`, `join` or `let` clause has the same restrictions as in [local variable declarations](#statements)

## Operators

- Binary operators
  - Equality ops `==`, `!=`, `===`, `!==`
  - Multiplicative ops `*`, `%`, `/`
  - Bitwise ops `&`, `|`, `^`
  - Relational ops `<`, `<=`, `>`, `>=`
  - Additive ops `+`, `-`
  - Shift ops `<<`, `>>`, `>>>`
  - Logical ops `&&`, `||`
- Unary operators
  - logical `!`
  - numeric ops `+`, `-`
  - bitwise complement `~`


# Spec deviations

These are intentional departures from the [language specification](https://ballerina.io/spec/lang/2024R1/) that we intend to retain, unlike temporary subset restrictions. Comparisons below were validated with jBallerina 2201.13.4.

## Matching jBallerina

- [Implicit `new` expressions](https://ballerina.io/spec/lang/master/#section_6.8.2) accept an applicable contextually expected type that is a union of object types.
  - For each member of the union, we check whether the `init` method of that member's class accepts the passed-in arguments.
  - If exactly one member does, that member is selected as the contextually expected type.
  - The following argument expressions are currently unsupported when the applicable contextually expected type is a union of class types:
    - Query expressions with multiple `from` clauses
    - Query expressions over collections other than lists or mappings
    - Optional XML attribute access
    - Calls with named arguments when the callee's parameter signature is unavailable
    - Anonymous functions containing client resource access actions with non-atomic receivers or ambiguous dispatch
- In a mapping constructor that is a constant expression, a computed key that names a field already supplied by a specific field, a spread field or an earlier computed key is a compile error (duplicate key); the spec describes it as a modification of that field.

- A [range expression](https://ballerina.io/spec/lang/master/#section_6.26) is not a [constant expression](https://ballerina.io/spec/lang/master/#section_6.4), although the `const-expr` grammar lists `range-expr`. A range expression evaluates to an object, and object values are not created at compile time.

- [Member access](https://ballerina.io/spec/lang/master/#member-access-expr) is a compile-time error on a table whose static type has no key specifier or key constraint, such as `table<R>`. The specification does not settle the key constraint of such a table; Nutcracker follows the stricter reading.

- A union of [table types](https://ballerina.io/spec/lang/master/#table-type-descriptor), none of which contains the others, has no [filler value](https://ballerina.io/spec/lang/master/#FillMember) when any of them has a key specifier or key constraint, even when their key sequences agree. The specification does not settle which empty table fills such a union; Nutcracker follows the stricter reading.

- Resource path parameter types (`[T x]` and `[T... x]`) must be subtypes of `int|string|float|boolean|decimal` and must not be `never`, although the specification allows any `anydata` type (§5.6.3.5).

- A [table constructor](https://ballerina.io/spec/lang/master/#table-constructor-expr) with no contextually expected type makes the key fields of its inferred row type readonly.

## Deviations from jBallerina

- A [query expression](https://ballerina.io/spec/lang/master/#query-expr) with a `select` clause and no `query-construct-type` whose contextually expected type is `readonly` constructs a read-only list, whatever the select values are. Narrowing `readonly` leaves list, table, string and xml as possible basic types, and the specification neither picks one nor makes that an error. jBallerina reports a compile-time error.
- Implicit `new` expressions reject an applicable contextually expected type containing both `stream` and `object` subtypes; jBallerina can select an applicable class from such a type.
- A [table constructor](https://ballerina.io/spec/lang/master/#table-constructor-expr) with no contextually expected type keeps a field readonly in its inferred row type when every row declares that field readonly, since the row type is the smallest record type covering the rows; jBallerina makes such a field mutable.
- A [lock statement](https://ballerina.io/spec/lang/master/#lock-stmt) must have exactly one restricted variable (spec allows for none).
- A [type definition](https://ballerina.io/spec/lang/master/#module-type-defn) that refers to itself through an [`xml`](https://ballerina.io/spec/lang/master/#xml-type-descriptor) or [`typedesc`](https://ballerina.io/spec/lang/master/#typedesc-type-descriptor) type parameter, without an intervening list, mapping, function, object, stream or future type, is a compile-time error (invalid cycle), although the specification allows it, for example `type Y xml:Element|xml<Y>;`. jBallerina accepts `type Y xml:Element|xml<Y>;` but rejects `type Y xml<Y>;` and `type T typedesc<T>;`.
- A module variable declared without an initializer "must be definitely assigned at each point that the variable is referenced" ([§8.7](https://ballerina.io/spec/lang/master/#module-var-decl)), but the specification does not say how this applies to code that the module's `init` function runs indirectly, such as a function that reads the variable. Nutcracker rejects conservatively, at the use in `init`, while any such variable may not be initialized:
  - a call to a function of this module, or a reference to one as a function value
  - a reference to a module variable whose type can hold a function value at any depth, since it can hold a function of this module: one of function type, an object, future or stream type, a list, mapping or table type with such members, an error type (whose detail or cause can hold one), or a type such as `any` or `readonly`. Such a variable is rejected even when it holds no function. A stream counts, since a function of another module that reads it calls its generator
  - a `new` expression that constructs an object of a class of this module, since its field initializers and `init` method run
  - a call to a stream's `next` or `close` method, since it calls the stream generator's `next` method
  - a method call, remote method call, client resource access action or method value on any object, and a `foreach` statement over an object other than a range expression, whatever module defines the object's type, since a module variable whose declared type is from another module can hold an object of a class of this module
  - any of these inside an anonymous function or named worker defined at that point, even when it runs only after the variable is assigned

  A mapping constructor that fills in a field default of a record type of this module is not rejected yet ([#2042](https://github.com/ballerina-nutcracker/ballerina/issues/2042)).

  **Difference from jBallerina** (validated with 2201.14.2): jBallerina rejects only calls to functions and methods it resolves to this module, including a call through a module variable of function type ("cannot call a function or method in the same module before all module-level variables are initialized"). It accepts `new` expressions, function values, function values held in lists, mappings or `any`, method values, method calls through an object type from another module, stream `next` calls, `foreach` over an object, and anonymous functions, each of which can read the uninitialized variable ([ballerina-lang#35821](https://github.com/ballerina-platform/ballerina-lang/issues/35821) for `new`, [ballerina-lang#45010](https://github.com/ballerina-platform/ballerina-lang/issues/45010) for the rest). It also accepts reading a module variable of a type such as `any` or `readonly` that holds no function.
- A module variable's initializer, or an annotation value evaluated at run time, may not read a module variable declared without an initializer, since [§8.2](https://ballerina.io/spec/lang/master/#section_8.2) runs the module's `init` function last. This includes anonymous functions in it. Other reads before `init` assigns the variable are not rejected yet: in a service's `on` expressions, field initializers and `init` method, in a default in a module variable's inline record type, and indirectly, such as through a called function. They see the zero value of the type, or fail at run time if the type has none.

  **Difference from jBallerina** (validated with 2201.14.2): jBallerina accepts the read in an initializer declared before the variable and in an annotation value ([ballerina-lang#45016](https://github.com/ballerina-platform/ballerina-lang/issues/45016) for the annotation).
- In a class's `init` method, taking a method value `self.m` while a field may not be initialized is an error, since [§6.8.1.5](https://ballerina.io/spec/lang/master/#section_6.8.1.5) forbids any use of `self` other than to access or modify a field until every field is initialized. **Difference from jBallerina** (validated with 2201.14.2): jBallerina accepts it, although it rejects calling a method on `self` or passing `self` there ([ballerina-lang#45011](https://github.com/ballerina-platform/ballerina-lang/issues/45011)).
- A [table type descriptor](https://ballerina.io/spec/lang/master/#table-type-descriptor) `table<R> key<K>` takes `K` as the key type, as §5.4.3 defines it, so `key<[T]>` differs from `key<T>` and does not contain a table with a single key field of type `T`; jBallerina treats `key<[T]>` as `key<T>` and `key<[]>` as having no key constraint.
- A [`list-binding-pattern`](https://ballerina.io/spec/lang/master/#list-binding-pattern), [`mapping-binding-pattern`](https://ballerina.io/spec/lang/master/#mapping-binding-pattern) or [`error-binding-pattern`](https://ballerina.io/spec/lang/master/#error-binding-pattern) that binds a value of type `never` compiles, such as `never [_, ...r] = stop();`, `var {a: _} = stop();` or `var error(m) = stop();` where `stop()` returns `never`, although the specification makes a `never` type descriptor in a [typed binding pattern](https://ballerina.io/spec/lang/master/#typed-binding-pattern) an error, and an expression of static type `never` an error outside the contexts that allow it; jBallerina reports a compile-time error. This is temporary, until these declarations are rejected together with `never _ = expr` ([#1781](https://github.com/ballerina-nutcracker/ballerina/issues/1781)).

# Subset restrictions

## Import declarations

- Only following lang libraries with given methods/types are supported
  - `ballerina/lang.array`
    - `length`
    - `push`
    - `map`
    - `indexOf`
    - `remove`
    - `removeAll`
    - `toStream`
    - `toBase64`
    - `toBase16`
    - `fromBase64`
    - `fromBase16`
  - `ballerina/lang.boolean`
    - `fromString`
  - `ballerina/lang.decimal`
    - `sum`
    - `max`
    - `min`
    - `abs`
    - `round`
    - `quantize`
    - `floor`
    - `ceiling`
    - `fromString`
  - `ballerina/lang.float`
    - `PI`
    - `E`
    - `NaN`
    - `Infinity`
    - `isFinite`
    - `isInfinite`
    - `isNaN`
    - `sum`
    - `max`
    - `min`
    - `avg`
    - `abs`
    - `round`
    - `floor`
    - `ceiling`
    - `sqrt`
    - `cbrt`
    - `pow`
    - `log`
    - `log10`
    - `exp`
    - `sin`
    - `cos`
    - `tan`
    - `asin`
    - `acos`
    - `atan`
    - `atan2`
    - `sinh`
    - `cosh`
    - `tanh`
    - `fromString`
    - `toHexString`
    - `fromHexString`
    - `toBitsInt`
    - `fromBitsInt`
    - `toFixedString`
    - `toExpString`
  - `ballerina/lang.int`
    - `Signed8`
    - `Signed16`
    - `Signed32`
    - `Unsigned8`
    - `Unsigned16`
    - `Unsigned32`
    - `toHexString`
    - `fromString`
    - `fromHexString`
  - `ballerina/lang.map`
    - `length`
    - `keys`
    - `hasKey`
    - `get`
    - `remove`
  - `ballerina/lang.string`
    - `Char`
    - `length`
    - `indexOf`
    - `includes`
    - `substring`
    - `equalsIgnoreCaseAscii`
    - `toLowerAscii`
    - `toUpperAscii`
    - `trim`
    - `toBytes`
    - `fromBytes`
  - `ballerina/lang.error`
    - `message`
    - `cause`
  - `ballerina/lang.value`
    - `clone`
    - `cloneReadOnly`
    - `cloneWithType`
    - `fromJsonWithType`
    - `toString`
    - `toBalString`
  - `ballerina/lang.object`
    - `Iterable`
    - `RawTemplate`
  - `ballerina/lang.table`
    - `toArray`
  - `ballerina/lang.xml`
    - `Element`
    - `Text`
    - `Comment`
    - `ProcessingInstruction`
    - `XML_NAMESPACE_URI`
    - `XMLNS_NAMESPACE_URI`
    - `space`
    - `lang`
    - `base`
    - `iterator`
    - `length`
    - `concat`
    - `getName`
    - `setName`
    - `getAttributes`
    - `getChildren`
    - `setChildren`
    - `getDescendants`
    - `data`
    - `getTarget`
    - `getContent`
    - `createElement`
    - `createProcessingInstruction`
    - `createComment`
    - `createText`
    - `strip`
    - `elements`
    - `children`
    - `elementChildren`
    - `text`
    - `fromString`
    - `get`
    - `slice`
    - `map`
    - `forEach`
    - `filter`
  - `ballerina/lang.runtime`
    - `sleep`
    - `onGracefulStop`
    - `StopHandler`

## Invocations

### Named and default arguments

- Named arguments and omitted defaultable arguments are supported for function calls when the callee has an atomic function type with a known parameter signature.
  - For a variable declared with `var`, the signature is retained only when its initializer exposes a known atomic function signature. Supported initializers include anonymous function expressions, function/method/remote-method calls that return an atomic function type, references to variables whose signatures are already known, and grouped forms of these expressions. An explicit conversion to an atomic function type also supplies the converted type's signature.
  - Other expressions that merely evaluate to a compatible function value do not retain the parameter names and defaults required for named and default arguments.
- Named arguments and omitted defaultable arguments are supported for method calls and client remote method call actions only when the receiver type has one positive object atom. The receiver may also be `readonly & T`, where `T` has one positive object atom.
  - Type narrowing does not necessarily produce such a receiver type; for example, a receiver that still has multiple object alternatives is unsupported for named and default arguments.

### Other invocation restrictions

- Functions whose type depends on their arguments can only be called; a reference to one cannot be used as a function value. This covers dependently-typed functions, which have a `typedesc` parameter referred to by the return type, and langlib functions such as `value:clone` and `map:remove`. Method values of dependently-typed methods are not affected.
- Client resource access actions require an atomic client receiver. Dispatch is not supported when more than one resource method matches the access path.
- Method call syntax can be used for calling the following langlib functions:
  - `array:length`
  - `array:push`
  - `array:map`
  - `array:indexOf`
  - `array:remove`
  - `array:removeAll`
  - `array:toStream`
  - `array:toBase64`
  - `array:toBase16`
  - `decimal:sum`, `decimal:max`, `decimal:min`, `decimal:abs`, `decimal:round`, `decimal:quantize`, `decimal:floor` and `decimal:ceiling`
  - `float:isFinite`, `float:isInfinite`, `float:isNaN`, `float:sum`, `float:max`, `float:min` and `float:avg`
  - `float:abs`, `float:round`, `float:floor`, `float:ceiling`, `float:sqrt`, `float:cbrt`, `float:pow`, `float:log`, `float:log10` and `float:exp`
  - `float:sin`, `float:cos`, `float:tan`, `float:asin`, `float:acos`, `float:atan`, `float:atan2`, `float:sinh`, `float:cosh` and `float:tanh`
  - `float:toHexString`, `float:toBitsInt`, `float:toFixedString` and `float:toExpString`
  - `int:toHexString`
  - `map:length`
  - `map:keys`
  - `map:hasKey`
  - `map:get`
  - `map:remove`
  - `error:message`
  - `error:cause`
  - `string:length`
  - `string:indexOf`, `string:includes`, `string:substring` and `string:equalsIgnoreCaseAscii`
  - `string:toLowerAscii`, `string:toUpperAscii` and `string:trim`
  - `string:toBytes`
  - `table:toArray`
  - `value:clone`
  - `value:cloneReadOnly`
  - `value:cloneWithType`
  - `value:fromJsonWithType`
  - `value:toString` and `value:toBalString`
  - `xml:iterator`, `xml:length`, `xml:getName`, `xml:setName`, `xml:getAttributes`, `xml:getChildren`, `xml:setChildren`, `xml:getDescendants`, `xml:data`, `xml:getTarget`, `xml:getContent`, `xml:strip`, `xml:elements`, `xml:children`, `xml:elementChildren`, `xml:text`, `xml:get`, `xml:slice`, `xml:map`, `xml:forEach` and `xml:filter`

## Tables

- Query expressions that construct or iterate tables are not supported
- Constants of table type, and table constructors in constant expressions, are not supported
- A key specifier `key(...)` on a table whose row type is defined recursively through that table type is not supported

## Object/class definitions

- Only `client`, `service` and `isolated` `object-type-quals` are supported
- Supports `object-field-descriptor`, `method-decl`, `remote-method-decl`, `resource-method-decl` and `object-type-inclusion` members
- Supports `included-record-param`, `rest-param` and `defaultable-param` in methods
- The specification does not say how resource methods take part in object subtyping and inclusion (§5.6.3.7, §5.6.3.8). A resource is identified by its method name, its literal segments and its path parameter types up to type equality. An object type is a subtype of another only if it has a resource with exactly the same identity for each of the other's resources, so `get [int x]` does not provide `get [byte x]` and `get [string s]` does not provide `get foo`. jBallerina accepts the first, since it treats path parameter types contravariantly
