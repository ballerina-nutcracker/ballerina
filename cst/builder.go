// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

package cst

import (
	"fmt"
	"math"
	"math/bits"

	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// TransientNode is a token, node or list that the lexer and parser hold while they build the
// tree. Its children are already stored in the builder's entry array; the value itself is written
// there when its parent is created. A value read back from a stored entry, through a Builder
// getter or ListAt, is a TransientNode too. The zero TransientNode is an absent slot.
type TransientNode struct {
	kind  SyntaxKind
	bits  uint16
	a     uint32 // node or list: index of the first stored child
	count uint32 // list: number of elements
	// start and end are the strict range; fullStart and fullEnd the range with minutiae. All
	// four are unset while the node is zero-full: its position comes from its neighbours.
	start, end         uint32
	fullStart, fullEnd uint32
	leading, trailing  uint32 // token: minutiae widths, skipped tokens included
	diags              int32  // head of the own pending diagnostics, plus one; 0 when none
	skipped            int32  // token: head of the pending skipped tokens, plus one; 0 when none
	text               int32  // token: index of its explicit text in Builder.texts, plus one
}

// Kind returns the kind of a transient node, or NONE for the zero TransientNode.
func (n TransientNode) Kind() SyntaxKind {
	if !n.IsPresent() {
		return NONE
	}
	return n.kind
}

// IsPresent reports whether n is a node rather than an absent slot.
func (n TransientNode) IsPresent() bool {
	return n.bits&bitValid != 0
}

// IsToken reports whether n is a token.
func (n TransientNode) IsToken() bool {
	return n.IsPresent() && isTokenKind(n.kind)
}

// IsMissing reports whether n is a token the parser inserted.
func (n TransientNode) IsMissing() bool {
	return n.IsToken() && n.bits&bitMissing != 0
}

// HasDiagnostics reports whether n or a descendant, skipped tokens included, has a diagnostic.
func (n TransientNode) HasDiagnostics() bool {
	return n.bits&bitSubtreeDiag != 0
}

// Width returns the width of the text, without minutiae.
func (n TransientNode) Width() int {
	if n.isZeroFull() {
		return 0
	}
	return int(n.end - n.start)
}

// LeadingWidth returns, for a token, the bytes of its leading minutiae, skipped tokens included.
func (n TransientNode) LeadingWidth() int {
	return int(n.leading)
}

// TrailingWidth returns, for a token, the bytes of its trailing minutiae, skipped tokens
// included.
func (n TransientNode) TrailingWidth() int {
	return int(n.trailing)
}

func (n TransientNode) isZeroFull() bool {
	return n.bits&bitZeroFull != 0
}

// pendingDiagnostic is a diagnostic of a node that may not be stored yet, in a list per node.
type pendingDiagnostic struct {
	diagnostic Diagnostic
	next       int32
}

// pendingSkipped is a skipped token in the list of the token it is attached to.
type pendingSkipped struct {
	kind       SyntaxKind
	trailing   bool
	start, end uint32
	diags      int32
	next       int32
}

// Builder builds the Unit of one source file.
type Builder struct {
	fileName string
	source   string
	entries  []entry
	// widths stays nil until a token's minutiae widths overflow its entry, which few files have,
	// so a typical unit does not allocate the map.
	widths map[uint32]tokenWidths

	pendingDiags   []pendingDiagnostic
	pendingSkipped []pendingSkipped
	texts          []string

	// The side rows of stored entries, by entry index, in the order they were stored.
	storedDiags   []storedRow
	storedSkipped []storedRow
	storedTexts   []storedRow
}

type storedRow struct {
	id   uint32
	head int32
}

// NewBuilder returns a builder for the syntax tree of source, registered as fileName.
func NewBuilder(fileName, source string) *Builder {
	if len(source) > math.MaxUint32 {
		panic(fmt.Sprintf("cst: %s is 4 GiB or larger; offsets are 32-bit", fileName))
	}
	return &Builder{fileName: fileName, source: source}
}

// Token returns a token whose text range is [start, end), with the given minutiae widths.
func (b *Builder) Token(kind SyntaxKind, start, end, leadingWidth, trailingWidth int) TransientNode {
	n := TransientNode{
		kind:      kind,
		bits:      bitValid,
		start:     uint32(start),
		end:       uint32(end),
		fullStart: uint32(start - leadingWidth),
		fullEnd:   uint32(end + trailingWidth),
		leading:   uint32(leadingWidth),
		trailing:  uint32(trailingWidth),
	}
	if n.fullStart == n.fullEnd {
		n.bits |= bitZeroFull
	}
	return n
}

// LegacyToken is Token for parser.ConvertLegacySyntaxTree only, and is removed with it: a
// source-text token keeps text as its explicit text, because legacy offsets can drift from the
// source, and the token is missing when missing is set.
func (b *Builder) LegacyToken(kind SyntaxKind, text string, missing bool, start, end, leadingWidth, trailingWidth int) TransientNode {
	n := b.Token(kind, start, end, leadingWidth, trailingWidth)
	if missing {
		n.bits |= bitMissing
		return n
	}
	if kind.StrValue() == "" {
		b.texts = append(b.texts, text)
		n.text = int32(len(b.texts))
	}
	return n
}

// MissingToken returns a token the parser inserted. It covers no source byte.
func (b *Builder) MissingToken(kind SyntaxKind) TransientNode {
	return TransientNode{kind: kind, bits: bitValid | bitMissing | bitZeroFull}
}

// List returns a list of elements. It copies them; the caller may reuse the slice.
func (b *Builder) List(elements []TransientNode) TransientNode {
	n := TransientNode{kind: LIST, bits: bitValid, a: uint32(len(b.entries)), count: uint32(len(elements))}
	b.storeBlock(&n, elements)
	return n
}

// EmptyList returns a list with no elements.
func (b *Builder) EmptyList() TransientNode {
	return TransientNode{kind: LIST, bits: bitValid | bitZeroFull, a: uint32(len(b.entries))}
}

// node returns a node of kind with the given slots; slots past the end are absent.
func (b *Builder) node(kind SyntaxKind, typ NodeType, slots ...TransientNode) TransientNode {
	checkKind(kind, typ)
	n := TransientNode{kind: kind, bits: bitValid, a: uint32(len(b.entries))}
	for i, slot := range slots {
		if slot.IsPresent() {
			n.bits |= 1 << i
		}
	}
	b.storeBlock(&n, slots)
	return n
}

// storeBlock positions the zero-full members of a block, derives the ranges and flags of its
// parent from them, and appends the present members as adjacent entries.
func (b *Builder) storeBlock(parent *TransientNode, block []TransientNode) {
	first, last := -1, -1
	for i := range block {
		if block[i].IsPresent() && !block[i].isZeroFull() {
			if first < 0 {
				first = i
			}
			last = i
		}
	}
	position := uint32(0)
	if first < 0 {
		parent.bits |= bitZeroFull
	} else {
		parent.start, parent.end = block[first].start, block[last].end
		parent.fullStart, parent.fullEnd = block[first].fullStart, block[last].fullEnd
		position = block[first].fullStart
	}
	for _, member := range block {
		switch {
		case !member.IsPresent():
			if parent.kind == LIST {
				b.entries = append(b.entries, entry{kind: NONE})
			}
			continue
		case !member.isZeroFull():
			position = member.fullEnd
		case first >= 0:
			// Otherwise the whole block is zero-full and is placed with its parent.
			b.position(&member, position)
		}
		if member.bits&bitSubtreeDiag != 0 {
			parent.bits |= bitSubtreeDiag
		}
		b.store(member)
	}
}

// position places a zero-full node and its stored descendants, which are zero-full too, at
// offset.
func (b *Builder) position(n *TransientNode, offset uint32) {
	n.start, n.end, n.fullStart, n.fullEnd = offset, offset, offset, offset
	if !isTokenKind(n.kind) {
		b.positionStored(n.a, n.childCount(), offset)
	}
}

func (n *TransientNode) childCount() uint32 {
	if n.kind == LIST {
		return n.count
	}
	return uint32(bits.OnesCount16(n.bits & slotMask))
}

func (b *Builder) positionStored(first, count, offset uint32) {
	for id := first; id < first+count; id++ {
		e := &b.entries[id]
		if e.bits&bitValid == 0 {
			continue
		}
		e.start = offset
		switch {
		case e.kind == LIST:
			b.positionStored(e.a, e.end, offset)
		case isTokenKind(e.kind):
			e.end = offset
		default:
			e.end = offset
			b.positionStored(e.a, uint32(bits.OnesCount16(e.bits&slotMask)), offset)
		}
	}
}

// store appends n as an entry and records its side rows under its index.
func (b *Builder) store(n TransientNode) {
	id := uint32(len(b.entries))
	e := entry{kind: n.kind, bits: n.bits, a: n.a, start: n.start, end: n.end}
	switch {
	case n.kind == LIST:
		e.end = n.count
	case isTokenKind(n.kind):
		if n.leading > maxLeading || n.trailing > maxTrailing {
			e.bits |= bitOverflow
			if b.widths == nil {
				b.widths = map[uint32]tokenWidths{}
			}
			b.widths[id] = tokenWidths{leading: n.leading, trailing: n.trailing}
		} else {
			e.a = n.leading<<trailingBits | n.trailing
		}
		if n.skipped != 0 {
			b.storedSkipped = append(b.storedSkipped, storedRow{id: id, head: n.skipped})
		}
		if n.text != 0 {
			b.storedTexts = append(b.storedTexts, storedRow{id: id, head: n.text})
		}
	}
	if n.diags != 0 {
		b.storedDiags = append(b.storedDiags, storedRow{id: id, head: n.diags})
	}
	b.entries = append(b.entries, e)
}

// AddDiagnostic adds a diagnostic to a transient node and returns the updated node. An argument that
// is a TransientNode is the discarded token the diagnostic names: its text range becomes the
// diagnostic's Range instead of an argument.
func (b *Builder) AddDiagnostic(n TransientNode, code diagnostics.DiagnosticCode, args ...any) TransientNode {
	n.diags = b.appendDiagnostic(n.diags, newDiagnostic(code, args))
	n.bits |= bitOwnDiag | bitSubtreeDiag
	return n
}

func newDiagnostic(code diagnostics.DiagnosticCode, args []any) Diagnostic {
	d := Diagnostic{Code: code}
	for _, arg := range args {
		token, ok := arg.(TransientNode)
		if !ok {
			d.Args = append(d.Args, arg)
			continue
		}
		if !d.HasRange {
			d.Range = TextRange{StartOffset: int(token.start), EndOffset: int(token.end)}
			d.HasRange = true
		}
	}
	return d
}

// appendDiagnostic appends d to the pending list whose head is head and returns the head.
func (b *Builder) appendDiagnostic(head int32, d Diagnostic) int32 {
	b.pendingDiags = append(b.pendingDiags, pendingDiagnostic{diagnostic: d})
	added := int32(len(b.pendingDiags))
	if head == 0 {
		return added
	}
	tail := head
	for b.pendingDiags[tail-1].next != 0 {
		tail = b.pendingDiags[tail-1].next
	}
	b.pendingDiags[tail-1].next = added
	return head
}

// WithLeadingSkipped attaches the tokens of skipped, a node the parser discarded, to the
// leading minutiae of token n, before those already there: each token becomes a skipped-token
// record, missing tokens are dropped, and a diagnostic with code, when it is not nil, goes on
// the first record only. The width of skipped is added to the leading width of n.
func (b *Builder) WithLeadingSkipped(n, skipped TransientNode, code diagnostics.DiagnosticCode, args ...any) TransientNode {
	return b.withSkipped(n, skipped, false, code, args)
}

// WithTrailingSkipped is WithLeadingSkipped for the trailing minutiae, after the records
// already there.
func (b *Builder) WithTrailingSkipped(n, skipped TransientNode, code diagnostics.DiagnosticCode, args ...any) TransientNode {
	return b.withSkipped(n, skipped, true, code, args)
}

func (b *Builder) withSkipped(n, skipped TransientNode, trailing bool, code diagnostics.DiagnosticCode, args []any) TransientNode {
	if !n.IsToken() {
		panic(fmt.Sprintf("cst: attaching skipped tokens to a non-token host (%s) is not implemented yet", n.kind))
	}
	head, tail, own := b.skippedRecords(skipped, trailing)
	if own != 0 && code != nil {
		b.pendingSkipped[own-1].diags = b.appendDiagnostic(b.pendingSkipped[own-1].diags, newDiagnostic(code, args))
	}
	for r := head; r != 0; r = b.pendingSkipped[r-1].next {
		if b.pendingSkipped[r-1].diags != 0 {
			n.bits |= bitSubtreeDiag
		}
	}
	if head != 0 {
		n.bits |= bitSkipped
		if trailing {
			n.skipped = b.concatSkipped(n.skipped, head)
		} else {
			// Leading records come first, so new leading records go before every record.
			b.pendingSkipped[tail-1].next = n.skipped
			n.skipped = head
		}
	}
	width := uint32(0)
	if skipped.IsPresent() && !skipped.isZeroFull() {
		width = skipped.fullEnd - skipped.fullStart
	}
	if width == 0 {
		return n
	}
	if n.isZeroFull() {
		n.bits &^= bitZeroFull
		if trailing {
			n.start, n.end = skipped.fullStart, skipped.fullStart
		} else {
			n.start, n.end = skipped.fullEnd, skipped.fullEnd
		}
		n.fullStart, n.fullEnd = n.start, n.end
	}
	if trailing {
		n.trailing += width
		n.fullEnd += width
	} else {
		n.leading += width
		n.fullStart -= width
	}
	return n
}

// skippedRecords returns the list of records for the tokens of skipped, in source order, and
// the record of skipped itself, which is 0 when skipped is missing.
func (b *Builder) skippedRecords(skipped TransientNode, trailing bool) (head, tail, own int32) {
	if !skipped.IsPresent() {
		return 0, 0, 0
	}
	if !isTokenKind(skipped.kind) {
		panic(fmt.Sprintf("cst: skipping a non-token node (%s) is not implemented yet", skipped.kind))
	}
	// The token's own skipped tokens come along, around it, as minutiae of the host.
	var before, after int32
	for r := skipped.skipped; r != 0; {
		next := b.pendingSkipped[r-1].next
		b.pendingSkipped[r-1].next = 0
		b.pendingSkipped[r-1].trailing = trailing
		if b.pendingSkipped[r-1].start < skipped.start {
			before = b.concatSkipped(before, r)
		} else {
			after = b.concatSkipped(after, r)
		}
		r = next
	}
	head = before
	if !skipped.IsMissing() {
		b.pendingSkipped = append(b.pendingSkipped, pendingSkipped{
			kind: skipped.kind, trailing: trailing, start: skipped.start, end: skipped.end, diags: skipped.diags,
		})
		own = int32(len(b.pendingSkipped))
		head = b.concatSkipped(head, own)
	}
	head = b.concatSkipped(head, after)
	tail = head
	for tail != 0 && b.pendingSkipped[tail-1].next != 0 {
		tail = b.pendingSkipped[tail-1].next
	}
	return head, tail, own
}

// concatSkipped appends the list second to the list first and returns its head.
func (b *Builder) concatSkipped(first, second int32) int32 {
	if first == 0 {
		return second
	}
	tail := first
	for b.pendingSkipped[tail-1].next != 0 {
		tail = b.pendingSkipped[tail-1].next
	}
	b.pendingSkipped[tail-1].next = second
	return first
}

// Finish stores root and returns the unit, whose tables are trimmed to their lengths. The builder
// must not be used afterwards.
func (b *Builder) Finish(root TransientNode) *Unit {
	if root.isZeroFull() {
		b.position(&root, 0)
	}
	b.store(root)
	u := &Unit{
		fileName: b.fileName,
		source:   b.source,
		entries:  exactCopy(b.entries),
		widths:   b.widths,
	}
	if len(b.storedTexts) != 0 {
		u.texts = make([]string, len(b.entries))
		for _, row := range b.storedTexts {
			u.texts[row.id] = b.texts[row.head-1]
		}
	}
	if len(b.storedDiags) != 0 {
		u.diagRuns = make(map[uint32]span, len(b.storedDiags))
		for _, row := range b.storedDiags {
			u.diagRuns[row.id] = b.compactDiagnostics(u, row.head)
		}
	}
	if len(b.storedSkipped) != 0 {
		u.skippedRuns = make(map[uint32]span, len(b.storedSkipped))
		for _, row := range b.storedSkipped {
			start := uint32(len(u.skipped))
			for r := row.head; r != 0; r = b.pendingSkipped[r-1].next {
				p := b.pendingSkipped[r-1]
				u.skipped = append(u.skipped, skippedToken{
					kind: p.kind, trailing: p.trailing, start: p.start, end: p.end,
					diags: b.compactDiagnostics(u, p.diags),
				})
			}
			u.skippedRuns[row.id] = span{start: start, len: uint32(len(u.skipped)) - start}
		}
	}
	u.diags = exactCopy(u.diags)
	u.skipped = exactCopy(u.skipped)
	*b = Builder{}
	return u
}

// exactCopy returns s in a backing array of its own length, so that the slack left by growing s
// is not retained; it returns nil for an empty s.
func exactCopy[T any](s []T) []T {
	if len(s) == 0 {
		return nil
	}
	exact := make([]T, len(s))
	copy(exact, s)
	return exact
}

// compactDiagnostics copies a pending list into one run of the unit's diagnostic table.
func (b *Builder) compactDiagnostics(u *Unit, head int32) span {
	start := uint32(len(u.diags))
	for d := head; d != 0; d = b.pendingDiags[d-1].next {
		u.diags = append(u.diags, b.pendingDiags[d-1].diagnostic)
	}
	return span{start: start, len: uint32(len(u.diags)) - start}
}
