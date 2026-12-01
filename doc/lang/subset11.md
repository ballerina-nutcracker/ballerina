# Supported language features (subset 11)

**Supported Ballerina code:** see [corpus/bal](../../corpus/bal)—the [corpus/bal/subset11](../../corpus/bal/subset11) directory contains the tests and examples that define what is supported in this subset.

## Module-level declarations

- [Import declarations](https://ballerina.io/spec/lang/2024R1/#import-decl)
- [Function definition](https://ballerina.io/spec/lang/2024R1/#function-defn)
  - Supports [`required-params`](https://ballerina.io/spec/lang/2024R1/#required-params), [`defaultable-params`](https://ballerina.io/spec/lang/2024R1/#defaultable-params), [`included-record-param`](https://ballerina.io/spec/lang/2024R1/#included-record-param) and [`rest-param`](https://ballerina.io/spec/lang/2024R1/#rest-param) in the signature
  - Supports the [`isolated`](https://ballerina.io/spec/lang/2024R1/#isolated-qual) function qualifier (see [isolated functions](https://ballerina.io/spec/lang/2024R1/#isolated_functions))
  - Supports dependently-typed functions using `typedesc` parameters with the [`<>` inferred default](https://ballerina.io/spec/lang/2024R1/#inferred-typedesc-default)
- [Constant declarations](https://ballerina.io/spec/lang/2024R1/#module-const-decl)
- [Annotation declarations and attachments](https://ballerina.io/spec/lang/2024R1/#section_9.1)
  - Supports source-only, runtime, marker and repeated annotations
  - Supports annotation values evaluated from constant and runtime expressions
  - Supports `service remote function` annotations on remote methods of service classes and service declarations, including `object function` annotation compatibility
  - Supports attachments on local variable declarations, on the parameters and return type of anonymous functions, and on the fields of record and object type descriptors wherever they appear
  - Currently annotations on a let variable declaration, a type-cast expression, a start action and the parameters of a function type descriptor are not supported, and annotations on an anonymous function expression itself and on tuple member type descriptors are not checked
- [Module variable declarations](https://ballerina.io/spec/lang/2024R1/#module-var-decl)
  - The runtime does not support configurable variables yet: initializing a configurable variable panics
  - Currently references to a variable declared without an initializer are not checked for definite assignment in functions that `init` calls ([#1637](https://github.com/ballerina-nutcracker/ballerina/issues/1637)) or in other module variables' initializers ([#1636](https://github.com/ballerina-nutcracker/ballerina/issues/1636))
- [Module listener declarations](https://ballerina.io/spec/lang/2024R1/#section_8.3.1)
- [Service declarations](https://ballerina.io/spec/lang/2024R1/#section_8.3.2)
- [Type definition](https://ballerina.io/spec/lang/2024R1/#module-type-defn)
- [Enum declarations](https://ballerina.io/spec/lang/2024R1/#module-enum-decl)
- [Class definition](https://ballerina.io/spec/lang/2024R1/#section_8.6)
  - Supports `client`, `service`, `isolated`, `readonly` and `distinct` [`class-type-quals`](https://ballerina.io/spec/lang/2024R1/#class-type-quals)
  - Supports `object-field`, `method-defn` and `object-type-inclusion` members
  - A function call, method call, `new` expression or template expression is an [isolated expression](https://ballerina.io/spec/lang/2024R1/#isolated_expressions) only when its static type is a subtype of `readonly` or `isolated object {}`; a call to `clone` is always isolated
  - Field initializers of an `isolated` class are not required to be isolated expressions
  - Currently the `init` method a class gets when it declares none is not isolated, so a `new` expression in an isolated function, or in any other context that must be isolated, may not construct such a class ([#1076](https://github.com/ballerina-nutcracker/ballerina/issues/1076))
  - Supports [`remote-method-defn`](https://ballerina.io/spec/lang/2024R1/#remote-method-defn) for client classes and `resource-method-defn` for service classes
  - `self` is implicitly final in methods and service declarations; assigning to it is a compile-time error

## Statements

- [Assignment](https://ballerina.io/spec/lang/2024R1/#assignment-stmt)
  - See supported [`lvexpr`](#expressions)
- [Destructuring assignment statement](https://ballerina.io/spec/lang/2024R1/#destructuring-assignment-stmt)
  - Only supports [`wildcard-binding-pattern`](https://ballerina.io/spec/lang/2024R1/#wildcard-binding-pattern)
- [Compound Assignment](https://ballerina.io/spec/lang/2024R1/#compound-assignment-stmt)
  - See supported [binary operators](#operators)
- [Break](https://ballerina.io/spec/lang/2024R1/#break-stmt)
- [Continue](https://ballerina.io/spec/lang/2024R1/#continue-stmt)
- [Lock statement](https://ballerina.io/spec/lang/2024R1/#lock-stmt)
- [Call](https://ballerina.io/spec/lang/2024R1/#call-stmt)
- [If/else](https://ballerina.io/spec/lang/2024R1/#section_7.18)
  - A branch made unreachable by a constant condition (e.g. the false branch of `if true`) does not contribute to narrowing where the branches merge ([spec#1029](https://github.com/ballerina-platform/ballerina-spec/issues/1029)).
- [While](https://ballerina.io/spec/lang/2024R1/#while-stmt)
- [Local variable declarations](https://ballerina.io/spec/lang/2024R1/#local-var-decl-stmt)
- [Return](https://ballerina.io/spec/lang/2024R1/#return-stmt)
- [Panic](https://ballerina.io/spec/lang/2024R1/#panic-stmt)
- [Foreach](https://ballerina.io/spec/lang/2024R1/#section_7.21.1)
  - Currently only supports range, list, map, string and XML subtypes, and [iterable objects](https://ballerina.io/spec/lang/2024R1/#section_5.7.2)
- [Match statement](https://ballerina.io/spec/lang/2024R1/#match-stmt)
  - Currently only supports [const-pattern](https://ballerina.io/spec/lang/2024R1/#const-pattern) and [wildcard-match-pattern](https://ballerina.io/spec/lang/2024R1/#wildcard-match-pattern)
- [Named workers](https://ballerina.io/spec/lang/2024R1/#section_7.3.2) ([`named-worker-decl`](https://ballerina.io/spec/lang/2024R1/#named-worker-decl))
  - Declarations directly in a `block-function-body` or in a [`fork` statement](https://ballerina.io/spec/lang/2024R1/#section_7.5) are supported, with optional annotations and return type
  - [`wait`](https://ballerina.io/spec/lang/2024R1/#wait-action) on a worker name has the worker's return type as its eventual type
  - `transactional` workers and `on fail` are not supported; see Worker message passing under [Expressions](#expressions)
- [Fork statement](https://ballerina.io/spec/lang/2024R1/#fork-stmt)
  - A non-final local variable captured by any fork worker cannot be narrowed inside the fork's workers or after the fork. This applies even if the capture is read-only or no worker can run between a type test and the use of the variable.

## Expressions

- [Literal](https://ballerina.io/spec/lang/2024R1/#literal)
  - Currently support `nil-literal`, `boolean-literal`, `numeric-literal` and `string-literal` only
- [lvexpr](https://ballerina.io/spec/lang/2024R1/#lvexpr)
- [`Call`](https://ballerina.io/spec/lang/2024R1/#call-expr)
- [Method call](https://ballerina.io/spec/lang/2024R1/#method-call-expr)
- [Client remote method call action](https://ballerina.io/spec/lang/2024R1/#client-remote-method-call-action)
- [Client resource access action](https://ballerina.io/spec/lang/2024R1/#client-resource-access-action)
- [Start action](https://ballerina.io/spec/lang/2024R1/#start-action)
- [Wait action](https://ballerina.io/spec/lang/2024R1/#wait-action)
- [Worker message passing](https://ballerina.io/spec/lang/2024R1/#section_7.8)
  - Message actions are not supported inside nested statement blocks or after an `if` without `else` in the same block.
    - When a function body's or `fork`'s worker group contains message actions, `wait` actions referring directly to workers in that group are also unsupported in those positions, including references enclosed in parentheses.
  - Message actions are not supported in query expressions or as compound-assignment operands.
  - Send actions are not supported under `trap`.
  - A multiple receive with more than one receive field and a possible error result is supported only as the operand of `check`, `checkpanic` or `return`. A multiple receive with more than one receive field is not supported under `trap`.
  - Message actions are not supported in anonymous functions in module variable initializers, parameter default expressions, or object or record field initializers.
  - The corresponding receive's contextually expected type is not used to type the expression being sent.
  - The failure type of a receive, sync send or flush is the error part of the peer's whole return type, not only the failures that can happen before the matching action, so some valid programs are rejected ([#1056](https://github.com/ballerina-nutcracker/ballerina/issues/1056)).
  - A worker must execute all its sends before it terminates successfully; a send that may be skipped, whose receive would then get `error:NoMessage`, is rejected ([#1931](https://github.com/ballerina-nutcracker/ballerina/issues/1931)).
  - As section 7.8.1 specifies, a worker that is about to terminate normally while a message it sent has not been received terminates abnormally (panics) with the receiving worker's termination value. This also applies when the receiving worker returned an error and a `flush` has already returned that error to the sending worker.
  - The alternate receive action (`<- a | b`) is not supported ([#1932](https://github.com/ballerina-nutcracker/ballerina/issues/1932)).
- [Error constructor](https://ballerina.io/spec/lang/2024R1/#error-constructor-expr)
  - Detail fields that are not given as named arguments take the default values of the detail record type, with the following restrictions:
    - When the contextually expected type is a union of error types, named arguments are not used to select a member, so defaults are applied only when the detail type has a single mapping alternative.
    - When the detail type is an intersection of record types, only one of them may supply defaults for the omitted fields. The specification does not define how defaults combine across an intersection.
    - A default is not applied to a field whose type another intersected record narrows, even when the default value belongs to the narrowed type.
- [Checking expression](https://ballerina.io/spec/lang/2024R1/#checking-expr) (`check` and `checkpanic`)
  - Currently `check` is not supported in [defaultable parameter expressions](https://ballerina.io/spec/lang/2024R1/#defaultable-param), [record field default expressions](https://ballerina.io/spec/lang/2024R1/#record-type-descriptor) or the default values of [configurable variables](https://ballerina.io/spec/lang/2024R1/#module-var-decl), even when the operand cannot produce an error.
- [Trap expression](https://ballerina.io/spec/lang/2024R1/#trap-expr)
- [Type cast expression](https://ballerina.io/spec/lang/2024R1/#type-cast-expr)
  - The cast type is not passed to the operand as its contextually expected type, so `<float>99999999999999999999` reports `int literal out of range`.
- [New expression](https://ballerina.io/spec/lang/2024R1/#section_6.8.2)
  - When selecting among multiple candidate object types, resolving the arguments has the following restrictions:
    - An explicitly typed [anonymous function](https://ballerina.io/spec/lang/2024R1/#anonymous-function-expr) nested inside an [anonymous function with inferred parameter types](https://ballerina.io/spec/lang/2024R1/#infer-anonymous-function-expr) is checked from its signature only during candidate selection, so errors in its body that depend on the candidate don't rule that candidate out.
- [List constructor](https://ballerina.io/spec/lang/2024R1/#list-constructor-expr)
  - When selecting among multiple candidate inherent types, resolving the members has the same restrictions as resolving the arguments of a new expression that selects among candidate object types (see New expression above).
- [Mapping constructor](https://ballerina.io/spec/lang/2024R1/#mapping-constructor-expr)
  - When selecting among multiple candidate inherent types, resolving the field values has the same restrictions as resolving the arguments of a new expression that selects among candidate object types (see New expression above).
  - [spread-field](https://ballerina.io/spec/lang/2024R1/#spread-field) is supported
  - Currently a spread-field operand whose static type is not a single mapping type (e.g. a union of mapping types such as `A|B`, or a type narrowed by a negative type test such as `!is`) is not supported
  - XML templates are not supported in a constant expression; a record field default that uses one is evaluated at runtime
  - A record field default that is a constant expression but fails to evaluate, such as `int x = 1 / 0`, is a compile error even if every use supplies the field
    - The compile-time evaluation stops at the first part that is not constant, such as an omitted field whose default is evaluated at runtime, or a spread operand that turns out not to supply a field; a failure or a default cycle after that part is not reported at compile time
  - A record field default or a non-const annotation value that is a constant expression and has a computed key naming a field already supplied, such as `map<int> m = {"a": 1, ["a"]: 2}`, is a compile error (duplicate key), even if every use supplies the field
    - When folding the mapping encounters a field expression or an omitted field default that requires runtime evaluation, the value is evaluated at runtime and the later computed field wins
  - A record field default that is a constant expression and constructs a record whose defaults lead back to it without supplying the field, such as `R? next = {}` in `R`, is a compile error even if every construction supplies the field
- [XML template expression](https://ballerina.io/spec/lang/2024R1/#xml-template-expr)
  - Supports interpolation in XML content and attributes
  - XML sequence interpolation from a query result is not supported
- [String template expression](https://ballerina.io/spec/lang/2024R1/#string-template-expr)
- [XML navigation expression](https://ballerina.io/spec/lang/2024R1/#xml-navigate-expr)
- [Annotation access expression](https://ballerina.io/spec/lang/2024R1/#annot-access-expr)
- [Anonymous function expression](https://ballerina.io/spec/lang/2024R1/#anonymous-function-expr)
- [Variable reference](https://ballerina.io/spec/lang/2024R1/#variable-reference-expr)
  - Currently `xml-qualified-names` not supported
- [Field access expression](https://ballerina.io/spec/lang/2024R1/#section_6.10)
- [Optional field access expression](https://ballerina.io/spec/lang/2024R1/#optional-field-access-expr)
- [Member access expression](https://ballerina.io/spec/lang/2024R1/#member-access-expr)
- [Unary logical expression](https://ballerina.io/spec/lang/2024R1/#unary-logical-expr)
- [Nil lifted expression](https://ballerina.io/spec/lang/2024R1/#nil-lifted-expr)
- [Relational expression](https://ballerina.io/spec/lang/2024R1/#relational-expr)
- [Equality expression](https://ballerina.io/spec/lang/2024R1/#equality-expr)
- [Logical expression](https://ballerina.io/spec/lang/2024R1/#logical-expr)
- [Conditional expression](https://ballerina.io/spec/lang/2024R1/#conditional-expr)
- Nested expressions (`(expression)`)
- Nested actions (`(action)`)
- [Shift expression](https://ballerina.io/spec/lang/2024R1/#section_6.25)
- [Type test expression](https://ballerina.io/spec/lang/2024R1/#section_6.28)
- [Range expression](https://ballerina.io/spec/lang/2024R1/#section_6.26)
- [Query expressions](https://ballerina.io/spec/lang/2024R1/#query-expr)
  - Supports `from`, `where`, `let`, `join` (including outer join), `order by`, `limit`, `on conflict` and `select` clauses
  - Supports `group by` and `collect` clauses
  - Supports `list` and `map` as `query-constructor-type`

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

- [Implicit `new` expressions](https://ballerina.io/spec/lang/2024R1/#section_6.8.2) accept an applicable contextually expected type that is a union of object types.
  - For each member of the union, we check whether the `init` method of that member's class accepts the passed-in arguments.
  - If exactly one member does, that member is selected as the contextually expected type.
  - The following argument expressions are currently unsupported when the applicable contextually expected type is a union of class types:
    - Calls to dependently-typed functions, including nested calls
    - Query expressions with multiple `from` clauses
    - Query expressions over collections other than lists or mappings
    - Optional XML attribute access
    - Calls with named arguments when the callee's parameter signature is unavailable
    - Anonymous functions containing client resource access actions with non-atomic receivers or ambiguous dispatch
- In a mapping constructor that is a constant expression, a computed key that names a field already supplied by a specific field, a spread field or an earlier computed key is a compile error (duplicate key); the spec describes it as a modification of that field.

- A [range expression](https://ballerina.io/spec/lang/2024R1/#section_6.26) is not a [constant expression](https://ballerina.io/spec/lang/2024R1/#section_6.4), although the `const-expr` grammar lists `range-expr`. A range expression evaluates to an object, and object values are not created at compile time.

## Deviations from jBallerina

- Implicit `new` expressions reject an applicable contextually expected type containing both `stream` and `object` subtypes; jBallerina can select an applicable class from such a type.
- A [lock statement](https://ballerina.io/spec/lang/2024R1/#lock-stmt) must have exactly one restricted variable (spec allows for none).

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
    - `cloneWithType`
    - `fromJsonWithType`
    - `toString`
    - `toBalString`
  - `ballerina/lang.object`
    - `Iterable`
    - `RawTemplate`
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

- Langlib functions whose type depends on their arguments (for example `value:clone` and `map:remove`) can only be called; they cannot be used as function values.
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
  - `value:clone`
  - `value:cloneWithType`
  - `value:fromJsonWithType`
  - `value:toString` and `value:toBalString`
  - `xml:iterator`, `xml:length`, `xml:getName`, `xml:setName`, `xml:getAttributes`, `xml:getChildren`, `xml:setChildren`, `xml:getDescendants`, `xml:data`, `xml:getTarget`, `xml:getContent`, `xml:strip`, `xml:elements`, `xml:children`, `xml:elementChildren`, `xml:text`, `xml:get`, `xml:slice`, `xml:map`, `xml:forEach` and `xml:filter`

## Object/class definitions

- Only `client`, `service` and `isolated` `object-type-quals` are supported
- Supports `object-field-descriptor`, `method-decl`, `remote-method-decl`, `resource-method-decl` and `object-type-inclusion` members
  - Resource declarations are not registered for client resource access through object type descriptors. Implementing included resource declarations in classes and structural matching of resource paths are not yet supported
- Supports `included-record-param`, `rest-param` and `defaultable-param` in methods
