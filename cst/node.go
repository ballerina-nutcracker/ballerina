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

//go:generate ../tree-gen -config nodes.json -template ../compiler-tools/tree-gen/templates/cst-accessors.go.tmpl -output accessors_gen.go

import (
	"iter"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
)

// raw stores a kind as a number, since it cannot import cst. Each constant below overflows, and
// the package fails to compile, when raw's bound of the token kinds differs from the kind.
const (
	_ = raw.InvalidTokenKind - uint16(INVALID_TOKEN)
	_ = uint16(INVALID_TOKEN) - raw.InvalidTokenKind
	_ = raw.EOFTokenKind - uint16(EOF_TOKEN)
	_ = uint16(EOF_TOKEN) - raw.EOFTokenKind
)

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
	return n.bits&raw.BitValid != 0
}

// IsToken reports whether n is a token.
func (n Node) IsToken() bool {
	return n.IsPresent() && raw.IsTokenKind(n.kind)
}

// IsList reports whether n is a list.
func (n Node) IsList() bool {
	return n.IsPresent() && n.kind == LIST
}

// IsMissing reports whether n is a token the parser inserted.
func (n Node) IsMissing() bool {
	return n.IsToken() && n.bits&raw.BitMissing != 0
}

// HasDiagnostics reports whether the node or a descendant, including skipped tokens, has a
// diagnostic.
func (n Node) HasDiagnostics() bool {
	return n.bits&raw.BitSubtreeDiag != 0
}

func (n Node) isZeroFull() bool {
	return n.bits&raw.BitZeroFull != 0
}

// TextRange is a range of byte offsets into the source of a unit.
type TextRange struct{ StartOffset, EndOffset int }

// Unit is the syntax tree of one source file. It is immutable once NewUnit returns it and is
// safe for concurrent readers.
type Unit struct {
	fileName string
	source   string
	entries  []raw.Entry
	// widths holds the minutiae widths of tokens whose widths do not fit raw.Entry.A.
	widths      map[uint32]raw.TokenWidths
	diags       []Diagnostic
	diagRuns    map[uint32]raw.Span
	skipped     []raw.SkippedToken
	skippedRuns map[uint32]raw.Span
}

// NewUnit returns the unit made of t, which it takes over: the caller must not use t's slices and
// maps afterwards. It copies the diagnostics into an array of their exact length. Only package
// cst/build, which the parser finishes a parse with, can fill a raw.Tables, so no other package can
// make a unit. NewUnit panics when t is nil or its last entry, the root, is not a MODULE_PART node.
func NewUnit(t *raw.Tables) *Unit {
	if t == nil || len(t.Entries) == 0 ||
		t.Entries[len(t.Entries)-1].Bits&raw.BitValid == 0 || SyntaxKind(t.Entries[len(t.Entries)-1].Kind) != MODULE_PART {
		panic("cst: NewUnit needs the tables of a finished parse, whose last entry is the MODULE_PART root") //nolint:forbidigo // a precondition: only cst/build fills raw.Tables and always ends them with the root, so other tables are a defect no caller can recover from
	}
	var diags []Diagnostic
	if len(t.Diags) != 0 {
		diags = make([]Diagnostic, len(t.Diags))
		for i, d := range t.Diags {
			diags[i] = Diagnostic{code: d.Code, rng: TextRange{StartOffset: d.Start, EndOffset: d.End}}
		}
	}
	return &Unit{
		fileName:    t.FileName,
		source:      t.Source,
		entries:     t.Entries,
		widths:      t.Widths,
		diags:       diags,
		diagRuns:    t.DiagRuns,
		skipped:     t.Skipped,
		skippedRuns: t.SkippedRuns,
	}
}

func (u *Unit) node(id uint32) Node {
	e := &u.entries[id]
	return Node{id: id, a: e.A, bits: e.Bits, kind: SyntaxKind(e.Kind)}
}

// Root returns the MODULE_PART node of the unit.
func (u *Unit) Root() Node {
	return u.node(raw.TableIndex(len(u.entries) - 1))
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
	if fixed := token.kind.StrValue(); fixed != "" || token.bits&raw.BitMissing != 0 {
		return fixed
	}
	e := &u.entries[token.id]
	return u.source[e.Start:e.End]
}

// TextRange returns the range of n without its surrounding minutiae.
func (u *Unit) TextRange(n Node) TextRange {
	if !n.IsPresent() {
		return TextRange{}
	}
	e := &u.entries[n.id]
	start := int(e.Start)
	if n.kind != LIST {
		return TextRange{StartOffset: start, EndOffset: int(e.End)}
	}
	if n.isZeroFull() {
		return TextRange{StartOffset: start, EndOffset: start}
	}
	last := u.lastNonZeroFull(n.a, e.End)
	return TextRange{StartOffset: start, EndOffset: u.TextRange(last).EndOffset}
}

// TextRangeWithMinutiae returns the range of n with the leading minutiae of its first token and
// the trailing minutiae of its last token.
func (u *Unit) TextRangeWithMinutiae(n Node) TextRange {
	if !n.IsPresent() {
		return TextRange{}
	}
	if n.isZeroFull() {
		start := int(u.entries[n.id].Start)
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
	for !raw.IsTokenKind(n.kind) {
		n = u.firstNonZeroFull(n.a, u.childCount(n))
	}
	leading, _ := u.minutiaeWidths(n)
	return int(u.entries[n.id].Start) - int(leading)
}

// fullEnd returns the full end of a node that is not zero-full: that of its last token that is
// not zero-full.
func (u *Unit) fullEnd(n Node) int {
	for !raw.IsTokenKind(n.kind) {
		n = u.lastNonZeroFull(n.a, u.childCount(n))
	}
	_, trailing := u.minutiaeWidths(n)
	return int(u.entries[n.id].End) + int(trailing)
}

// childCount returns the number of stored children of a node or list.
func (u *Unit) childCount(n Node) uint32 {
	if n.kind == LIST {
		return u.entries[n.id].End
	}
	return raw.SlotCount(n.bits & raw.SlotMask)
}

func (u *Unit) firstNonZeroFull(first, count uint32) Node {
	for id := first; id < first+count; id++ {
		if bits := u.entries[id].Bits; bits&raw.BitValid != 0 && bits&raw.BitZeroFull == 0 {
			return u.node(id)
		}
	}
	panic("cst: no child covers a source byte") //nolint:forbidigo // unreachable: called only for an entry that covers a source byte, so one of its children does
}

func (u *Unit) lastNonZeroFull(first, count uint32) Node {
	for id := first + count; id > first; id-- {
		if bits := u.entries[id-1].Bits; bits&raw.BitValid != 0 && bits&raw.BitZeroFull == 0 {
			return u.node(id - 1)
		}
	}
	panic("cst: no child covers a source byte") //nolint:forbidigo // unreachable: called only for an entry that covers a source byte, so one of its children does
}

func (u *Unit) minutiaeWidths(token Node) (leading, trailing uint32) {
	if token.bits&raw.BitOverflow != 0 {
		w := u.widths[token.id]
		return w.Leading, w.Trailing
	}
	return token.a >> raw.TrailingBits, token.a & raw.MaxTrailing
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
	if !raw.IsTokenKind(n.kind) {
		first, count := n.a, u.childCount(n)
		for id := first; id < first+count; id++ {
			u.writeSource(u.node(id), sb)
		}
		return
	}
	e := &u.entries[n.id]
	leading, trailing := u.minutiaeWidths(n)
	sb.WriteString(u.source[e.Start-leading : e.Start])
	sb.WriteString(u.Text(n))
	sb.WriteString(u.source[e.End : e.End+trailing])
}

// Len returns the number of elements of a list, separators included.
func (u *Unit) Len(list Node) int {
	if !list.IsList() {
		return 0
	}
	return int(u.entries[list.id].End)
}

// At returns element i of a list.
func (u *Unit) At(list Node, i int) Node {
	return u.node(list.a + raw.TableIndex(i))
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
	return u.node(n.a + raw.SlotCount(n.bits&(bit-1)))
}
