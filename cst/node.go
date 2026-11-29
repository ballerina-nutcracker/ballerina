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

//go:generate ../tree-gen -config ../st/nodes.json -type cst -template ../compiler-tools/tree-gen/templates/cst-accessors.go.tmpl -output accessors_gen.go

import (
	"iter"
	"math"
	"math/bits"
	"strings"
)

// entry is one token, node or list of a unit. Its fields mean, by class:
//
//	token: a holds the leading minutiae width in the high 20 bits and the trailing width in the
//	       low 12; start and end are its text range.
//	list:  a is the index of the first element; start is the strict start, end the element count.
//	node:  a is the index of the first present child; start and end are the strict range.
//
// The present children of a node, and the elements of a list, are adjacent entries in slot
// order. Every child precedes its parent, so the root is the last entry.
type entry struct {
	kind SyntaxKind
	bits uint16
	// a is, for a token, the leading minutiae width in the high 20 bits and the trailing width
	// in the low 12; for a list, the index of its first element; for a node, the index of its
	// first present child.
	a     uint32
	start uint32
	end   uint32
}

// Bits of entry.bits. Bits 0 to 10 depend on the class:
//
//	node:  the child-presence mask: bit i is set when slot i is present. It has 11 bits because
//	       the widest node, the service declaration, has 11 slots.
//	token: only bits 0 to 2 are used, for the three token flags below; bits 3 to 10 are spare.
//	list:  bits 0 to 10 are spare.
//
// Bits 11, 12, 13 and 15 apply to every class; bit 14 is free.
const (
	bitMissing  uint16 = 1 << 0 // token: inserted by the parser
	bitOverflow uint16 = 1 << 1 // token: a minutiae width does not fit a; see Unit.widths
	bitSkipped  uint16 = 1 << 2 // token: has skipped-token records
	// slotMask selects bits 0 to 10, the child-presence mask of a node.
	slotMask       uint16 = 1<<11 - 1
	bitZeroFull    uint16 = 1 << 11 // covers no source byte, minutiae included
	bitOwnDiag     uint16 = 1 << 12 // has diagnostics of its own
	bitSubtreeDiag uint16 = 1 << 13 // it or a descendant, skipped tokens included, has diagnostics
	bitValid       uint16 = 1 << 15 // set on every stored entry
)

const (
	trailingBits = 12
	maxTrailing  = 1<<trailingBits - 1
	maxLeading   = 1<<(32-trailingBits) - 1
)

func isTokenKind(kind SyntaxKind) bool {
	return kind <= INVALID_TOKEN || kind == EOF_TOKEN
}

// Node is an opaque handle to one entry of a Unit. The zero Node is an absent child.
// It caches what child access needs, so reading several children of one node does not
// reload the node's entry.
type Node struct {
	id uint32 // index of the entry in the unit
	// a is entry field a: a token's minutiae widths, a list's first element or a node's first
	// present child.
	a    uint32
	bits uint16 // entry field bits
	kind SyntaxKind
}

// Kind returns the kind of the node, or NONE for the zero Node.
func (n Node) Kind() SyntaxKind {
	if !n.IsPresent() {
		return NONE
	}
	return n.kind
}

// IsPresent reports whether n is a node of the tree rather than an absent child.
func (n Node) IsPresent() bool {
	return n.bits&bitValid != 0
}

// IsToken reports whether n is a token.
func (n Node) IsToken() bool {
	return n.IsPresent() && isTokenKind(n.kind)
}

// IsList reports whether n is a list.
func (n Node) IsList() bool {
	return n.IsPresent() && n.kind == LIST
}

// IsMissing reports whether n is a token the parser inserted.
func (n Node) IsMissing() bool {
	return n.IsToken() && n.bits&bitMissing != 0
}

// HasDiagnostics reports whether the node or a descendant, including skipped tokens, has a
// diagnostic.
func (n Node) HasDiagnostics() bool {
	return n.bits&bitSubtreeDiag != 0
}

func (n Node) isZeroFull() bool {
	return n.bits&bitZeroFull != 0
}

// TextRange is a range of byte offsets into the source of a unit.
type TextRange struct{ StartOffset, EndOffset int }

// Unit is the syntax tree of one source file. It is immutable once Builder.Finish returns
// and is safe for concurrent readers.
type Unit struct {
	fileName string
	source   string
	entries  []entry
	// widths holds the minutiae widths of tokens whose widths do not fit entry.a.
	widths      map[uint32]tokenWidths
	diags       []Diagnostic
	diagRuns    map[uint32]span
	skipped     []skippedToken
	skippedRuns map[uint32]span
}

type tokenWidths struct{ leading, trailing uint32 }

// span is a run of a side table.
type span struct{ start, len uint32 }

// skippedToken is a token the parser skipped, recorded on the token it was attached to.
type skippedToken struct {
	kind       SyntaxKind
	trailing   bool // in the host's trailing minutiae; leading otherwise
	start, end uint32
	// fullStart and fullEnd extend the text range by the token's own minutiae, which the host's
	// minutiae hold around it.
	fullStart, fullEnd uint32
	// flagged is set when the token had diagnostics before it was skipped (see pendingSkipped).
	flagged bool
	diags   span
}

func (u *Unit) node(id uint32) Node {
	e := &u.entries[id]
	return Node{id: id, a: e.a, bits: e.bits, kind: e.kind}
}

// Root returns the MODULE_PART node of the unit.
func (u *Unit) Root() Node {
	return u.node(tableIndex(len(u.entries) - 1))
}

// FileName returns the name the file is registered under in the DiagnosticEnv.
func (u *Unit) FileName() string {
	return u.fileName
}

// Source returns the source text the unit was parsed from.
func (u *Unit) Source() string {
	return u.source
}

// Text returns the text of a token: its kind's fixed text for a keyword, a punctuation token or
// a missing token, otherwise its text in the source.
func (u *Unit) Text(token Node) string {
	if !token.IsPresent() {
		return ""
	}
	if fixed := token.kind.StrValue(); fixed != "" || token.bits&bitMissing != 0 {
		return fixed
	}
	e := &u.entries[token.id]
	return u.source[e.start:e.end]
}

// TextRange returns the range of n without its surrounding minutiae.
func (u *Unit) TextRange(n Node) TextRange {
	if !n.IsPresent() {
		return TextRange{}
	}
	e := &u.entries[n.id]
	start := int(e.start)
	if n.kind != LIST {
		return TextRange{StartOffset: start, EndOffset: int(e.end)}
	}
	if n.isZeroFull() {
		return TextRange{StartOffset: start, EndOffset: start}
	}
	last := u.lastNonZeroFull(n.a, e.end)
	return TextRange{StartOffset: start, EndOffset: u.TextRange(last).EndOffset}
}

// TextRangeWithMinutiae returns the range of n with the leading minutiae of its first token and
// the trailing minutiae of its last token.
func (u *Unit) TextRangeWithMinutiae(n Node) TextRange {
	if !n.IsPresent() {
		return TextRange{}
	}
	if n.isZeroFull() {
		start := int(u.entries[n.id].start)
		return TextRange{StartOffset: start, EndOffset: start}
	}
	return TextRange{StartOffset: u.fullStart(n), EndOffset: u.fullEnd(n)}
}

// Position returns TextRangeWithMinutiae(n).StartOffset.
func (u *Unit) Position(n Node) int {
	return u.TextRangeWithMinutiae(n).StartOffset
}

// fullStart returns the full start of a node that is not zero-full: that of its first token
// that is not zero-full.
func (u *Unit) fullStart(n Node) int {
	for !isTokenKind(n.kind) {
		n = u.firstNonZeroFull(n.a, u.childCount(n))
	}
	leading, _ := u.minutiaeWidths(n)
	return int(u.entries[n.id].start) - int(leading)
}

// fullEnd returns the full end of a node that is not zero-full: that of its last token that is
// not zero-full.
func (u *Unit) fullEnd(n Node) int {
	for !isTokenKind(n.kind) {
		n = u.lastNonZeroFull(n.a, u.childCount(n))
	}
	_, trailing := u.minutiaeWidths(n)
	return int(u.entries[n.id].end) + int(trailing)
}

// childCount returns the number of stored children of a node or list.
func (u *Unit) childCount(n Node) uint32 {
	if n.kind == LIST {
		return u.entries[n.id].end
	}
	return slotCount(n.bits & slotMask)
}

func (u *Unit) firstNonZeroFull(first, count uint32) Node {
	for id := first; id < first+count; id++ {
		if bits := u.entries[id].bits; bits&bitValid != 0 && bits&bitZeroFull == 0 {
			return u.node(id)
		}
	}
	panic("cst: no child covers a source byte") //nolint:forbidigo // unreachable: called only for an entry that covers a source byte, so one of its children does
}

func (u *Unit) lastNonZeroFull(first, count uint32) Node {
	for id := first + count; id > first; id-- {
		if bits := u.entries[id-1].bits; bits&bitValid != 0 && bits&bitZeroFull == 0 {
			return u.node(id - 1)
		}
	}
	panic("cst: no child covers a source byte") //nolint:forbidigo // unreachable: called only for an entry that covers a source byte, so one of its children does
}

func (u *Unit) minutiaeWidths(token Node) (leading, trailing uint32) {
	if token.bits&bitOverflow != 0 {
		w := u.widths[token.id]
		return w.leading, w.trailing
	}
	return token.a >> trailingBits, token.a & maxTrailing
}

// SourceText returns the leading minutiae, text and trailing minutiae of every token under n.
func (u *Unit) SourceText(n Node) string {
	var sb strings.Builder
	u.writeSource(n, &sb)
	return sb.String()
}

func (u *Unit) writeSource(n Node, sb *strings.Builder) {
	if !n.IsPresent() {
		return
	}
	if !isTokenKind(n.kind) {
		first, count := n.a, u.childCount(n)
		for id := first; id < first+count; id++ {
			u.writeSource(u.node(id), sb)
		}
		return
	}
	e := &u.entries[n.id]
	leading, trailing := u.minutiaeWidths(n)
	sb.WriteString(u.source[e.start-leading : e.start])
	sb.WriteString(u.Text(n))
	sb.WriteString(u.source[e.end : e.end+trailing])
}

// Len returns the number of elements of a list, separators included.
func (u *Unit) Len(list Node) int {
	if !list.IsList() {
		return 0
	}
	return int(u.entries[list.id].end)
}

// At returns element i of a list.
func (u *Unit) At(list Node, i int) Node {
	return u.node(list.a + tableIndex(i))
}

// Elements yields every element of a list, separators included.
func (u *Unit) Elements(list Node) iter.Seq[Node] {
	return func(yield func(Node) bool) {
		for i := range u.Len(list) {
			if !yield(u.At(list, i)) {
				return
			}
		}
	}
}

// Separated yields the elements of a list at even indices, each with the element after it, the
// separator, which is absent for the last element.
func (u *Unit) Separated(list Node) iter.Seq2[Node, Node] {
	return func(yield func(Node, Node) bool) {
		n := u.Len(list)
		for i := 0; i < n; i += 2 {
			var separator Node
			if i+1 < n {
				separator = u.At(list, i+1)
			}
			if !yield(u.At(list, i), separator) {
				return
			}
		}
	}
}

// Slots yields every child slot of a non-list node in slot order, absent slots as the zero Node.
func (u *Unit) Slots(n Node) iter.Seq[Node] {
	return func(yield func(Node) bool) {
		if !n.IsPresent() {
			return
		}
		for i := range int(slotCounts[n.kind]) {
			if !yield(u.child(n, i)) {
				return
			}
		}
	}
}

// child returns slot i of node n.
func (u *Unit) child(n Node, i int) Node {
	bit := uint16(1) << i
	if n.bits&bit == 0 {
		return Node{}
	}
	return u.node(n.a + slotCount(n.bits&(bit-1)))
}

// slotCount returns the number of bits set in mask: at most 16, so the conversion cannot overflow.
func slotCount(mask uint16) uint32 {
	return uint32(bits.OnesCount16(mask)) //nolint:gosec // OnesCount16 returns at most 16
}

// sourceOffset converts an offset into, or a width within, the source of a builder, which
// NewBuilder keeps below 4 GiB.
func sourceOffset(i int) uint32 {
	return uint32(i) //nolint:gosec // bounded by the source length, which NewBuilder checks against 4 GiB
}

// tableIndex converts the length of, or an index into, one of the tables of a builder or a unit. A
// table cannot reach 2^32 records: each record stands for a token, a node or an edit of the
// parser over a source below 4 GiB, and the records would need far more memory than the process has.
func tableIndex(i int) uint32 {
	if i < 0 || i > math.MaxUint32 {
		panic("cst: table index out of the 32-bit range") //nolint:forbidigo // unreachable: see the comment above
	}
	return uint32(i)
}

// recordRef converts the length of a pending-record table into a record reference, one more than
// the record's index. The tables are bounded as tableIndex explains, here below 2^31.
func recordRef(n int) int32 {
	if n <= 0 || n > math.MaxInt32 {
		panic("cst: record reference out of the 31-bit range") //nolint:forbidigo // unreachable: see tableIndex
	}
	return int32(n)
}
