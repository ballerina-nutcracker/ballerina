# Tree Gen

A code generation tool that generates the syntax tree's node types and accessors
(`cst/accessors_gen.go`) and the builder's constructors and getters (`cst/build/accessors_gen.go`)
from `cst/nodes.json`.

## Building

```bash
cd compiler-tools/tree-gen && go build -o ../../tree-gen
```

## Usage

The tool is invoked via the `//go:generate` directives in `cst/node.go` and `cst/build/builder.go`
and accepts the following flags, all required:

- `-config`: Path to the JSON node definitions
- `-template`: Path to the Go template file
- `-output`: Output file path

There are two templates. `templates/cst-accessors.go.tmpl` generates the node types, `TypeOf` and the
`Get*` accessors of package `cst`. `templates/cst-builder.go.tmpl` generates the Builder
constructors and getters of package `cst/build`, with its own copy of the slot-count table. The
generator rejects a kind claimed by two nodes, other than the shared kind of the two
field binding pattern shapes. The output is formatted with gofmt.

A node marked `"parserOnly": true` in `nodes.json` is one the parser builds but that never reaches a
finished tree. The generator emits its node type, constructor and Builder getters, but no `Get*`
accessors.

## Configuration Format

`nodes.json` is an array of node definitions:

```json
[
  {
    "name": "IfElseStatementNode",
    "base": "StatementNode",
    "kind": "IF_ELSE_STATEMENT",
    "attributes": [
      {"name": "ifKeyword", "type": "Token"},
      {"name": "condition", "type": "ExpressionNode"},
      {"name": "ifBody", "type": "BlockStatementNode"},
      {"name": "elseBody", "type": "Node", "isOptional": true}
    ]
  }
]
```

A node whose kind is a constructor argument lists its kinds in `kinds` instead of `kind`, and
`constructor` names its Builder constructor when that is not "Create" followed by the node name.

## Running Code Generation

```bash
./init.sh
go generate ./cst ./cst/build
```

## Example

```bash
cd cst && ../tree-gen \
  -config nodes.json \
  -template ../compiler-tools/tree-gen/templates/cst-accessors.go.tmpl \
  -output accessors_gen.go
cd build && ../../tree-gen \
  -config ../nodes.json \
  -template ../../compiler-tools/tree-gen/templates/cst-builder.go.tmpl \
  -output accessors_gen.go
```
