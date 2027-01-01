# Task

Convert the selected Java source into idiomatic Go **with minimal semantic drift**. Follow the [coding-style guide](../../doc/guides/CODING_STYLE.md).

- Map packages to directories and package names.
- Map classes and their fields/methods to Go **structs**, and abstract classes to an **interface** and an **unexported base struct**.
- Preserve logic while adapting to Go naming, encapsulation and error handling.
- Keep diffs focused: one Java file -> one Go file (small support code if strictly necessary).

## Inputs

- Java file(s) to convert.
- Any related types the file depends on.
- Package path target within the Go module.

## Outputs

- A new Go file with idiomatic code.

## Package & File Mapping

1. **One-to-one element mapping**
   - **Files**: Map each Java source file `<Name>.java` to one go file, named `lowercase_with_underscores.go` (e.g., `FooBar.java` -> `foo_bar.go`).
   - **Classes**: Map each Java class to a Go struct named after it, exported only if callers outside the package need it.
   - **Interfaces**: Map a Java interface to a Go interface when it has several implementations or serves a real boundary; otherwise use the concrete struct.
   - **Methods**: Map each Java method to a Go method or function. For overloads, pick distinct names (e.g., `Advance`, `AdvanceN`).

2. **Package structure**
   - Java: `package com.example.foo.something;`
   - Go: directory `foo/something` with `package something` in the file.

## Types & Encapsulation

### Classes -> Structs

- Define a struct named after the Java class, e.g. `Foo`, and a constructor `NewFoo(...) *Foo`.
- Prefer composition/embedding for reuse.

### Fields -> Struct Fields

- Private/encapsulated state lives in unexported struct fields (e.g., `bar int`).
- Provide getters/setters only if the Java API requires them to be public. Avoid exporting fields directly unless they are immutable configuration.

### Constructors

For each Java public constructor:

```go
func NewFoo(params) *Foo {
    return &Foo{/* initialize fields */}
}
```

- If multiple Java constructors exist, use either distinct names (`NewFooWithParams`) **or** the functional options pattern for optional params (avoid overloading).

### Methods & Receivers

- **Non-mutating** -> value receiver if the struct is small and the method is read-only.
- **Mutating** -> pointer receiver.
- Prefer returning `(T, error)` over panicking; translate Java exceptions to `error` values when they cross API boundaries.

### Abstract classes

```go
type Foo interface {
    // abstract methods + requires accessors
}

type fooBase struct {/* shared fields */}

func (b *fooBase) GetX() T { return b.x }

// one struct per concrete subclass
type BarFoo struct {
    fooBase
}

func NewBarFoo(params) *BarFoo {
    return &BarFoo{
        fooBase: fooBase{/* initialize shared fields */},
    }
}
```

### Method overloading

Java:

```java
void advance();
void advance(int n);
```

Go:

```go
func (r *Reader) Advance() {}
func (r *Reader) AdvanceN(n int) {}
```

### Equality / Hashing

- If Java only overrides `equals()`/`hashCode()`, in Go prefer:
  - Use direct `==` for comparable structs; or
  - Provide an explicit **lookup key**:

    ```go
    type FooLookupKey struct { Bar int; Baz string }
    func (f *Foo) FooLookupKey() FooLookupKey { return FooLookupKey{f.bar, f.baz} }
    ```

## Naming & Comments

- **Packages:** short, lowercase, single word (`something`).
- **Exports:** capitalize to export. Keep names concise and avoid stutter (prefer `something.Reader` with type name `Reader`).

## Error Handling

- Return `(T, error)` for fallible operations, and only when failure is possible. Don't use `panic` for normal control flow.
- In compiler stages, report errors in the Ballerina source and broken invariants as diagnostics through the compiler context (`SemanticError`, `InternalError`, etc. in `context/context.go`). Lint forbids `panic` in the modules listed in `NO_PANIC` in `.github/scripts/check_lint_configs.py`.
- Wrap lower-level errors with context using `fmt.Errorf("op: %w", err)` so callers can use `errors.Is/As`.
- Match errors with `errors.Is` (sentinels) or `errors.As` (typed errors with additional context).

### Java exceptions -> Go typed errors

- Define a typed error in the package that returns it, e.g. `projects/centralclient/errors.go`. `common/errors/errors.go` holds the shared `IndexOutOfBoundsError`.

## Generics

- Map Java generics to Go generics when needed.

## Guardrails & Non goals

- **Do not** copy the Java file header. Start each new Go file with the license header that `.githooks/commit-msg` checks.
- **Do not** introduce new public APIs unless required by the Java surface.
- **Do not** add comments the Java source lacks, unless the coding-style guide calls for them.
