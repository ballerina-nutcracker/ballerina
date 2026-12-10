# Parser design

The parser builds a flat concrete syntax tree (package `cst`): one array of 16-byte entries per source file. It replaced the pointer-based tree of the former `st` package, in which every token, minutia and node was a heap object, and the node builder allocated a facade object for each node it visited.

The design rests on three ideas:

1. **Tokens are values.** The lexer returns a token as a fixed-size struct, and lookahead keeps tokens in a fixed ring inside the token reader. Lexing allocates nothing per token.
2. **One post-order array is the only long-lived structure.** A node's children are written before the node, so nothing is moved once written. Entries are overwritten in place only to position zero-width nodes and when the parser [changes its mind](#when-the-parser-changes-its-mind). The array contains no pointers, so the garbage collector never scans it.
3. **Unfinished subtrees are held as transient values.** While the parser builds a subtree, it holds the roots of the finished parts as `build.TransientNode` values in its local variables. They are written to the array only when their parent is created.

[The last section](#how-a-node-is-represented) covers how an entry encodes a node, and how a reader goes from a node to its children, text and position.

## Prior art

- **Tokens as values: Go.** The Go scanners never create a token object. [`go/scanner`](https://go.dev/src/go/scanner/scanner.go) returns `(pos, tok, lit)` from `Scan`. The compiler's [`syntax` scanner](https://go.dev/src/cmd/compile/internal/syntax/scanner.go) keeps the current token in fields of the scanner. Both parsers use one token of lookahead and need no buffer. We added a fixed ring because the Ballerina parser peeks ahead by several tokens. Go builds literal text with `string(src[a:b])`, which copies, because its source is a `[]byte`. Our source is a `string`, so token text is a substring and nothing is copied.
- **The post-order array: Carbon.** The Carbon toolchain [stores its parse tree in post-order](https://github.com/carbon-language/carbon-lang/blob/trunk/toolchain/docs/parse.md) in one array. Its parser drives an explicit state stack and appends nodes to the array as it goes. A state records where its subtree starts, and placeholder nodes are overwritten in place when the parser learns what a construct is. Our design differs in three ways:
  - tokens are entries in the same array rather than indices into a separately lexed token buffer;
  - a node records where its children start, so any child slot is reached directly ([Finding a child](#finding-a-child));
  - the parser holds unfinished parts as transient values outside the array instead of appending them early. Carbon has no equivalent of the transient node. It is our deviation, and [Open questions](#open-questions) discusses removing it.

## The path of a file

```mermaid
flowchart LR
    src["source<br/>(one Go string)"] --> lexer
    lexer -- "TransientNode<br/>(token value)" --> ring["token ring<br/>20 slots"]
    ring -- "Read / Peek" --> parser
    parser -- "children<br/>(TransientNode values)" --> builder["build.Builder"]
    builder -- "parent<br/>(TransientNode value)" --> parser
    builder -- "Finish" --> unit["cst.Unit<br/>(immutable)"]
    unit -- "cst.Node handles" --> nb["nodebuilder"]
```

Only the builder writes memory that outlives the parse. The lexer, the ring and the parser pass values around. The builder appends children to its entry array, returns the parent as a value, and at `Finish` hands its tables to an immutable `Unit`.

Only the parser builds a `Unit`. The builder is package `cst/build`, and a depguard rule in every lint configuration denies that import to every package except the parser and `cst/build` itself. The storage format it writes (`raw.Entry`, its bits and the side tables, collected in `raw.Tables`) is in `cst/internal/raw`, which Go's `internal` rule lets only packages under `cst/` import. `Finish` passes the tables to `cst.NewUnit`, the one constructor of package `cst`; no other package can fill them. Every other package reads a finished `Unit` through package `cst`.

A token or node exists in up to three forms:

| | `build.TransientNode` | `raw.Entry` (internal) | `cst.Node` |
| --- | --- | --- | --- |
| Size | 48 bytes | 16 bytes | 12 bytes |
| Used by | Lexer, token reader, parser | Nobody directly; it is the storage | Node builder and other readers |
| Lives in | Local variables and the token ring | The entry array of the `Unit` | Local variables |
| Holds | Kind, flags, index of its first stored child, element count, text range, range with minutiae, minutiae widths, pending diagnostics and skipped tokens, and which entry it was read from | Kind, flags, one payload word `A`, `Start`, `End` | Entry index, plus a copy of the entry's kind, flags and `A` |
| Ends when | Its parent is created and it is written as an entry | Never changes after `Finish` | The reader drops it |

## Tokens are values

The parser reads tokens through `tokenReader` (`parser/tokenizer.go`):

- `Read()` takes the oldest token parked in the ring, or lexes one directly when the ring is empty.
- `Peek()` and `PeekN(n)` lex ahead and park the tokens in `tokens [20]build.TransientNode`, an array inside the reader. `PeekN(n)` with `n` of 20 or more is an internal error.

A token is a 48-byte `TransientNode`. Its text and minutiae are offsets into the source, so buffering a token copies a value into the array and allocates nothing. A parked token was lexed in the lexer mode active when it was peeked. The lexer itself switches mode at a template's backticks and interpolations. Where only the parser knows the mode (import declarations, `natural` expression prompts and regexp templates), it switches before peeking at the content. The XML and documentation sub-parsers each have their own `tokenReader`, created the first time the file needs it and reset between uses.

Measured by lexing three corpus inputs (`corpus/bal/subset8/08-nested/bdd1-v.bal`, and `lang-xml-api-v.bal` and `xml-step-expression-v.bal` in `corpus/bal/subset10/10-xml-navigation`) through a `tokenReader` (`PeekN(2)`, then `Read()`, until end of file):

| Input | Tokens | Allocations per token, old lexer | Allocations per token, new lexer |
| --- | --- | --- | --- |
| `bdd1-v.bal` | 1,034 | 4.31 | 0 |
| `lang-xml-api-v.bal` | 2,314 | 3.94 | 0 (1 for the file) |
| `xml-step-expression-v.bal` | 7,415 | 3.69 | 0 (1 for the file) |

The old lexer allocated each token, its leading and trailing minutiae lists, and each minutia. Setting up the builder, lexer and reader costs 4 allocations per file in both versions. The measurement lexes in the default mode only.

## One post-order array

The builder appends entries in the order the parser creates nodes. When the parser calls a `Create*` method with a node's children, the builder:

1. appends the present children next to each other, in slot order;
2. computes the parent's range and flags from them;
3. returns the parent as a `TransientNode` whose `a` is the index of its first child.

The parent itself is written when *its* parent is created, and the root when `Finish` is called. This gives three invariants:

- every child precedes its parent, except where `Replace` overwrote an entry with a node built later ([below](#when-the-parser-changes-its-mind)), and the root is always the last entry;
- the present children of a node, and the elements of a list, are adjacent;
- a subtree is not one contiguous range. Its children are adjacent, but their own subtrees were written earlier, wherever the parser happened to be.

Nothing is moved after it is written. This is why the array is in post-order: it is the order that results from building bottom-up without moving anything. It was not chosen for traversal speed. An earlier probe replayed the node builder's child reads against several layouts of the same tree. Post-order touched about as many cache lines as pre-order (179,863 for both) but made the most jumps (484,871 against 235,159).

### What the garbage collector sees

`raw.Entry` has no pointer fields, so `[]raw.Entry` is allocated in a no-scan span. The collector marks the slice and never reads its contents. A `Unit` holds eight pointer-bearing fields: the file name, the source, the entry array, and the side tables described [below](#where-the-rest-of-a-token-lives). The old tree was one object per node and token, plus a list object and an object per minutia, all reachable through pointers.

The following was measured with the syntax trees of all 1,809 valid `corpus/bal` files kept alive:

| | Old tree | New tree |
| --- | --- | --- |
| Live heap objects | 1,135,975 | 6,870 |
| Live heap | 67.9 MB | 10.9 MB |
| Full `runtime.GC()` (best of 15) | 7.37 ms | 0.23 ms |

Both counts include the test's own objects and the source strings. The old tree has 1,807 files because two of the inputs were added with the flat tree.

### Finish

`Builder.Finish(root)`:

- writes the root as the last entry, so `Unit.Root()` is `entries[len-1]`;
- copies the entry array and the skipped-token table into slices of exactly their length, and `cst.NewUnit` copies the diagnostic table into one, so the slack left by `append` growth is not retained;
- lays the diagnostics of each entry out as one contiguous run, so reading them returns a sub-slice;
- resets the builder.

The `Unit` is immutable from then on and safe for concurrent readers.

## Transient nodes hold the unfinished subtrees

Building bottom-up means the parser must hold every finished part of an unfinished construct until the construct is created. It holds them as `TransientNode` values in local variables of the recursive-descent functions. That is why a `TransientNode` is three times the size of an entry. It carries what its future parent needs to compute its own range without reading back stored entries (the range with minutiae and the minutiae widths). It also carries what has not yet been written to a side table (pending diagnostics and skipped tokens).

The animation below is a recording of the real parser on this file:

```ballerina
function add(int a, int b) returns int {
    int sum = a + b;
    return sum;
}

function main() {
    int n = add(1, 2);
    n = n + 1;
}
```

Each frame is one event: the lexer produced a token, the parser read one, or the builder created a node or list. The source panel shows how far each token has got. The ring shows tokens lexed but not yet read. "Held by the parser" lists the `TransientNode` values in the parser's local variables. The entry array is the future `Unit`, in creation order. A red outline marks what changed in that frame.

![The parser building the flat syntax tree of a two-function file, one event per frame, 160 frames](../img/syntax-tree-build.gif)

<details>
<summary>What to look for, by step</summary>

| Step | Event | What it shows |
| --- | --- | --- |
| 2, 4 | `function` and `add` are read | They are held as values from here on. |
| 35 | The first signature is built | The parameters of `add` are entries 0–10, written long before anything that contains them. |
| 46–47 | `sum` is written twice | The parser wraps `sum` in a name reference (writing the token as entry 20). It then decides `sum` is a variable being declared. It reads the token back from the name reference and builds a binding pattern, which writes the token again as entry 21. Entry 20 is left in the array, unreachable from the root. Steps 101–102 do the same for `n` (entries 53 and 54). |
| 79 | The first function definition is created | Its six children are written as entries 43–48, including `function` (44) and `add` (45), which the parser had held since steps 2 and 4. The definition itself stays a value. |
| 120 | The most values held at once | 16 values. At no step does the ring hold more than 2 tokens. |
| 158 | The module's member list is created | Both function definitions are written, as entries 95 and 96, almost 80 steps after the first was created. |
| 160 | `Finish` | The root (`MODULE_PART`) is written as entry 100, the last. |

Fourteen values are created and dropped without ever being written (dashed in the animation). Most are empty lists the parser builds speculatively. They cost nothing in the array.

</details>

### When the parser changes its mind

The parser was ported from the Java parser, which rewrites nodes it has already built. The builder supports the same operations:

- **Reading back.** Builder getters such as `b.builder.BinaryExpressionLhsExpr(x)` rebuild a `TransientNode` from a stored entry. The value remembers which entry it came from until it is modified.
- **Editing a held value.** `AddDiagnostic`, `Rekind`, `WithoutDiagnostics` and the like change only the value in hand. Nothing in the array moves.
- **Editing a stored descendant.** `Replace`, and attaching skipped tokens to a stored node, overwrite one stored descendant. They then recompute the ranges and flags of every entry above it. A replacement node takes over the index of the entry it overwrites, so its own children can come after it in the array.
- **Abandoned work.** When the parser builds a node and then converts it into another, the old entries stay in the array, unreachable from the root. On `corpus/bal` that is 1.6% of entries (11,642 of 726,663).

## How a node is represented

### The entry

```go
// package cst/internal/raw
type Entry struct {
	Kind  uint16 // a cst.SyntaxKind
	Bits  uint16
	A     uint32
	Start uint32
	End   uint32
}
```

| Class | `A` | `Start`, `End` |
| --- | --- | --- |
| Token | Leading minutiae width in the high 20 bits, trailing width in the low 12 | Text range |
| Node | Index of the first present child | Text range |
| List | Index of the first element | `Start` is the text start; `End` is the element count |

Bits 0–10 of `Bits` depend on the class. For a node they are the child-presence mask: bit *i* is set when slot *i* is present, which covers the 11 slots of the largest node, a service declaration. A token uses bit 0 (missing, inserted by the parser), bit 1 (minutiae width overflow) and bit 2 (has skipped tokens). Bits 11–15 apply to every class:

| Bit | Meaning |
| --- | --- |
| 11 | Covers no source byte, minutiae included (zero-width, such as a missing token or an empty list) |
| 12 | Has diagnostics of its own |
| 13 | It or a descendant, skipped tokens included, has diagnostics |
| 14 | Unused |
| 15 | Set on every stored entry; the zero value is an absent node |

### Offsets, not widths

Every range is an absolute byte offset into the file's source, which a `Unit` holds. A compilation unit is one file, so a 32-bit offset identifies a position completely; `NewBuilder` rejects sources of 4 GiB or more. Line and column are not stored. A diagnostic carries an offset, and the file's line table converts it when the diagnostic is printed.

The old tree stored widths in its internal nodes. Every facade node the node builder created carried a parent pointer, an absolute position, a line range, a text range and a text range with minutiae. Absolute offsets also fixed two position bugs in the old tree. One was after an XML attribute value (`corpus/bal/subset11/11-bug/xml-attr-quote-position-e.bal`). The other was after a construct of 64 KB or more (`large-file-position-e.bal` in the same directory).

The range with minutiae is not stored for nodes. `Unit.TextRangeWithMinutiae(n)` takes it from the first and last tokens of `n` that are not zero-width, using their packed widths. A zero-width node takes its offset from its neighbours when its parent is created. If the parent is zero-width too, both are positioned later, with the parent.

### Where the rest of a token lives

| What | Where it is kept |
| --- | --- |
| Text | Not copied. `Unit.Text` slices the source string. Keywords, punctuation and missing tokens return their kind's fixed text. |
| Whitespace and comments (minutiae) | Not stored as objects. A token entry keeps only the widths of its leading and trailing minutiae; the bytes are the source around the token. `Unit.SourceText(root)` gives a file without syntax errors back byte for byte. After error recovery it can differ, for example because a missing token contributes its kind's fixed text. |
| Very wide minutiae | A width that does not fit its packed field (more than 1,048,575 bytes leading or 4,095 trailing) sets bit 1 and goes into a map created only when the first such token appears. On `corpus/bal` no token needs it. |
| Diagnostics | A table, with a map from entry index to a run of it. Bits 12 and 13 answer "is there anything here?" without reading the map. |
| Skipped tokens | Tokens dropped during error recovery become records in a table, keyed by the token they were attached to. |

So the tree keeps all of its source text, but not the structure of the minutiae. There are no whitespace, newline or comment nodes; a reader that needs comments re-scans the bytes between tokens, as `cst.GenerateJSON` does. This assumes comments are rarely read, which is true of the current pipeline. Documentation comments (`# ...`) are not minutiae: they are parsed into `MARKDOWN_DOCUMENTATION` nodes and stay in the tree.

### The handle

Readers never see an entry. They get a `cst.Node`:

```go
type Node struct {
	id   uint32     // index of the entry in the unit
	a    uint32     // entry field A
	bits uint16     // entry field Bits
	kind SyntaxKind
}
```

A `Node` is opaque and meaningful only together with its `*Unit`. Every read goes through the unit, for example `cst.GetIfElseStatementCondition(u, n)` or `u.Text(token)`. The handle copies the three fields child access needs. Reading several children of one node therefore loads the child entries, not the parent's entry again. The zero `Node` is an absent child (`IsPresent()` is false). Reads never allocate, except `Unit.SourceText`, which builds a string. `cst/read_alloc_test.go` checks the read methods, the iterators and a sample of the generated accessors, which all go through `Unit.child`.

### Finding a child

A generated accessor knows the slot number of its child at compile time:

```go
func (u *Unit) child(n Node, i int) Node {
	bit := uint16(1) << i
	if n.bits&bit == 0 {
		return Node{} // absent: costs no entry
	}
	return u.node(n.a + raw.SlotCount(n.bits&(bit-1))) // bits.OnesCount16
}
```

The present children are adjacent, starting at `a`. Slot *i* is at `a` plus the number of present slots before it. That is one bit test and one population count, and an absent optional child takes no space. Element *i* of a list is entry `a + i`, and its length is the entry's `End`.

### Node builder cost

The node builder reads the flat tree through handles instead of allocating a facade per node. All 1,809 valid `corpus/bal` files, parsed beforehand, median of 5 runs:

| | Old tree | New tree |
| --- | --- | --- |
| Node builder time | 55.7 ms | 15.1 ms |
| Node builder allocations | 584,465 | 288,055 |
| Node builder bytes allocated | 54.7 MB | 24.9 MB |
| Parse time | 84.6 ms | 72.9 ms |
| Parse allocations | 1,780,005 | 150,602 |

The parse rows exclude the cost of creating a compiler context per file. Most of the node builder's gain comes from the allocations it no longer makes. These numbers do not separate any cache effect.

Measured on an Apple M3 Pro with Go 1.27.1. "Old" is the pointer-based tree, on the commit before the flat tree was introduced.

## Open questions

- **Removing transient nodes.** Carbon's parser appends each node as soon as it is complete and never holds a subtree aside. We could do the same by writing tokens and nodes in post-order as they complete, which would remove the 48-byte values and the second copies of abandoned work. The obstacle is the parser's habit of building a node and then rewriting it: the `sum` example above, `Replace`, and the getters that read stored nodes back. We have not yet worked out how to restructure those code paths.
- **Abandoned entries.** They cost 1.6% of entries on `corpus/bal` and would disappear with the above, or with fewer rewrites.
