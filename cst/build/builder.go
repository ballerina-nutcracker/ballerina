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

// Package build builds the cst.Unit of a source file. Only the parser imports it: a depguard
// rule in every lint configuration denies it to other packages, and the storage format it writes
// is in cst/internal/raw, which only packages under cst can import. Every other package reads a
// finished cst.Unit through package cst.
package build

//go:generate ../../tree-gen -config ../nodes.json -template ../../compiler-tools/tree-gen/templates/cst-builder.go.tmpl -output accessors_gen.go

import (
	"fmt"
	"math"
	"slices"

	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
)

// TransientNode is a token, node or list that the lexer and parser hold while they build the
// tree. Its children are already stored in the builder's entry array; the value itself is written
// there when its parent is created. A value read back from a stored entry, through a Builder
// getter or ListAt, is a TransientNode too. The zero TransientNode is an absent slot.
type TransientNode struct {
	kind cst.SyntaxKind
	bits uint16
	// a is, for a node, the index of its first present child; for a list, the index of its first
	// element. A token does not use it: its widths are leading and trailing.
	a     uint32
	count uint32 // list: number of elements
	// start and end are the strict range; fullStart and fullEnd the range with minutiae. All
	// four are unset while the node is zero-full: its position comes from its neighbours.
	start, end         uint32
	fullStart, fullEnd uint32
	leading, trailing  uint32 // token: minutiae widths, skipped tokens included
	diags              int32  // newest of the own pending diagnostics, plus one; 0 when none
	skipped            int32  // token: index of its skippedLists, plus one; 0 when none
	// id is one more than the index of the stored entry this value was read back from. It is 0
	// for a value that is not a copy of a stored entry: one just built (Token, Create*), or one
	// modified after it was read (AddDiagnostic, Rekind, WithLeadingSkipped, ...). Replace
	// finds its target by it.
	id uint32
}

// Kind returns the kind of a transient node, or NONE for the zero TransientNode.
func (n TransientNode) Kind() cst.SyntaxKind {
	if !n.IsPresent() {
		return cst.NONE
	}
	return n.kind
}

// IsPresent reports whether n is a node rather than an absent slot.
func (n TransientNode) IsPresent() bool {
	return n.bits&raw.BitValid != 0
}

// IsToken reports whether n is a token.
func (n TransientNode) IsToken() bool {
	return n.IsPresent() && raw.IsTokenKind(n.kind)
}

// IsMissing reports whether n is a token the parser inserted.
func (n TransientNode) IsMissing() bool {
	return n.IsToken() && n.bits&raw.BitMissing != 0
}

// HasDiagnostics reports whether n or a descendant, skipped tokens included, has a diagnostic.
func (n TransientNode) HasDiagnostics() bool {
	return n.bits&raw.BitSubtreeDiag != 0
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
	return n.bits&raw.BitZeroFull != 0
}

// pendingDiagnostic is a diagnostic of a node that may not be stored yet, in a list per node. A
// list is its newest record, and each record links to the one added before it: appending adds one
// record, and lists share their older records, which never change.
type pendingDiagnostic struct {
	diagnostic raw.Diagnostic
	prev       int32
}

// pendingSkipped is a skipped token in a list of the token it is attached to.
type pendingSkipped struct {
	kind       cst.SyntaxKind
	trailing   bool
	start, end uint32
	// fullStart and fullEnd extend the text range by the token's own minutiae.
	fullStart, fullEnd uint32
	// flagged is set when the token had diagnostics before it was skipped, its own or those of
	// the skipped tokens in its minutiae, which become records of their own.
	flagged bool
	diags   int32
	// next links the record to the one after it in a leading list, or to the one before it in a
	// trailing list.
	next int32
}

// skippedLists holds the pending skipped tokens of a token: lead links its leading records oldest
// first and trail its trailing records newest first, so that adding records on either side adds
// only them. Lists share their records, which never change once linked.
type skippedLists struct{ lead, trail int32 }

// Builder builds the cst.Unit of one source file.
type Builder struct {
	fileName string
	source   string
	entries  []raw.Entry
	// widths stays nil until a token's minutiae widths overflow its entry, which few files have,
	// so a typical unit does not allocate the map.
	widths map[uint32]raw.TokenWidths

	pendingDiags   []pendingDiagnostic
	pendingSkipped []pendingSkipped
	skippedSets    []skippedLists

	// The side rows of stored entries, by entry index, in the order they were stored.
	storedDiags   []storedRow
	storedSkipped []storedRow
	// extents holds, by entry index, the full range of each stored node or list that covers a
	// source byte, so that a read of the entry does not descend to its first and last tokens.
	// Other indexes hold zero values. The unit does not keep it.
	extents []extent

	// free holds the slices returned by Release, for Scratch to hand out again.
	free [][]TransientNode
}

// extent is the full range of a stored node or list.
type extent struct{ fullStart, fullEnd uint32 }

// storedRow is a side row of a stored entry. Each table is sorted by id, with one row per id.
type storedRow struct {
	id   uint32
	head int32
}

// NewBuilder returns a builder for the syntax tree of source, registered as fileName.
func NewBuilder(fileName, source string) *Builder {
	if len(source) > math.MaxUint32 {
		panic(fmt.Sprintf("cst: %s is 4 GiB or larger; offsets are 32-bit", fileName)) //nolint:forbidigo // a precondition: 32-bit offsets cannot address such a source, and no caller can recover
	}
	return &Builder{fileName: fileName, source: source}
}

// Token returns a token whose text range is [start, end), with the given minutiae widths.
func (b *Builder) Token(kind cst.SyntaxKind, start, end, leadingWidth, trailingWidth int) TransientNode {
	n := TransientNode{
		kind:      kind,
		bits:      raw.BitValid,
		start:     sourceOffset(start),
		end:       sourceOffset(end),
		fullStart: sourceOffset(start - leadingWidth),
		fullEnd:   sourceOffset(end + trailingWidth),
		leading:   sourceOffset(leadingWidth),
		trailing:  sourceOffset(trailingWidth),
	}
	if n.fullStart == n.fullEnd {
		n.bits |= raw.BitZeroFull
	}
	return n
}

// MissingToken returns a token the parser inserted. It covers no source byte.
func (b *Builder) MissingToken(kind cst.SyntaxKind) TransientNode {
	return TransientNode{kind: kind, bits: raw.BitValid | raw.BitMissing | raw.BitZeroFull}
}

// List returns a list of elements. It copies them; the caller may reuse the slice.
func (b *Builder) List(elements []TransientNode) TransientNode {
	n := TransientNode{kind: cst.LIST, bits: raw.BitValid, a: raw.TableIndex(len(b.entries)), count: raw.TableIndex(len(elements))}
	b.storeBlock(&n, elements)
	return n
}

// EmptyList returns a list with no elements.
func (b *Builder) EmptyList() TransientNode {
	return TransientNode{kind: cst.LIST, bits: raw.BitValid | raw.BitZeroFull, a: raw.TableIndex(len(b.entries))}
}

// node returns a node of kind with the given slots; slots past the end are absent.
func (b *Builder) node(kind cst.SyntaxKind, typ cst.NodeType, slots ...TransientNode) TransientNode {
	assertKind(kind, typ)
	n := TransientNode{kind: kind, bits: raw.BitValid, a: raw.TableIndex(len(b.entries))}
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
		parent.bits |= raw.BitZeroFull
	} else {
		parent.start, parent.end = block[first].start, block[last].end
		parent.fullStart, parent.fullEnd = block[first].fullStart, block[last].fullEnd
		position = block[first].fullStart
	}
	for _, member := range block {
		switch {
		case !member.IsPresent():
			if parent.kind == cst.LIST {
				b.entries = append(b.entries, raw.Entry{Kind: uint16(cst.NONE)})
			}
			continue
		case !member.isZeroFull():
			position = member.fullEnd
		case first >= 0:
			// Otherwise the whole block is zero-full and is placed with its parent.
			b.position(&member, position)
		}
		if member.bits&raw.BitSubtreeDiag != 0 {
			parent.bits |= raw.BitSubtreeDiag
		}
		b.store(member)
	}
}

// position places a zero-full node and its stored descendants, which are zero-full too, at
// offset.
func (b *Builder) position(n *TransientNode, offset uint32) {
	n.start, n.end, n.fullStart, n.fullEnd = offset, offset, offset, offset
	if !raw.IsTokenKind(n.kind) {
		b.positionStored(n.a, n.childCount(), offset)
	}
}

func (n *TransientNode) childCount() uint32 {
	if n.kind == cst.LIST {
		return n.count
	}
	return raw.SlotCount(n.bits & raw.SlotMask)
}

func (b *Builder) positionStored(first, count, offset uint32) {
	for id := first; id < first+count; id++ {
		e := &b.entries[id]
		if e.Bits&raw.BitValid == 0 {
			continue
		}
		e.Start = offset
		switch {
		case cst.SyntaxKind(e.Kind) == cst.LIST:
			b.positionStored(e.A, e.End, offset)
		case raw.IsTokenKind(e.Kind):
			e.End = offset
		default:
			e.End = offset
			b.positionStored(e.A, raw.SlotCount(e.Bits&raw.SlotMask), offset)
		}
	}
}

// store appends n as an entry and records its side rows under its index.
func (b *Builder) store(n TransientNode) {
	b.entries = append(b.entries, raw.Entry{})
	b.storeAt(raw.TableIndex(len(b.entries)-1), n)
}

// storeAt writes n as entry id and records its side rows under id.
func (b *Builder) storeAt(id uint32, n TransientNode) {
	e := raw.Entry{Kind: uint16(n.kind), Bits: n.bits, A: n.a, Start: n.start, End: n.end}
	switch {
	case n.kind == cst.LIST:
		e.End = n.count
	case raw.IsTokenKind(n.kind):
		if n.leading > raw.MaxLeading || n.trailing > raw.MaxTrailing {
			e.Bits |= raw.BitOverflow
			if b.widths == nil {
				b.widths = map[uint32]raw.TokenWidths{}
			}
			b.widths[id] = raw.TokenWidths{Leading: n.leading, Trailing: n.trailing}
		} else {
			delete(b.widths, id)
			e.A = n.leading<<raw.TrailingBits | n.trailing
		}
	}
	b.entries[id] = e
	if !raw.IsTokenKind(n.kind) && !n.isZeroFull() {
		for len(b.extents) <= int(id) {
			b.extents = append(b.extents, extent{})
		}
		b.extents[id] = extent{fullStart: n.fullStart, fullEnd: n.fullEnd}
	}
	b.setRows(id, n)
}

// Finish stores root and returns the unit, whose tables are trimmed to their lengths. The builder
// must not be used afterwards.
func (b *Builder) Finish(root TransientNode) *cst.Unit {
	t := b.finishTables(root)
	return cst.NewUnit(&t)
}

// finishTables stores root and returns the tables of the unit, with the entry and skipped-token
// tables trimmed to their lengths; cst.NewUnit copies the diagnostics into a table of their exact
// length. It resets the builder.
func (b *Builder) finishTables(root TransientNode) raw.Tables {
	if root.isZeroFull() {
		b.position(&root, 0)
	}
	b.store(root)
	t := raw.Tables{
		FileName: b.fileName,
		Source:   b.source,
		Entries:  exactCopy(b.entries),
		Widths:   b.widths,
	}
	if len(b.storedDiags) != 0 {
		t.DiagRuns = make(map[uint32]raw.Span, len(b.storedDiags))
		for _, row := range b.storedDiags {
			t.DiagRuns[row.id] = b.compactDiagnostics(&t, row.head)
		}
	}
	if len(b.storedSkipped) != 0 {
		t.SkippedRuns = make(map[uint32]raw.Span, len(b.storedSkipped))
		for _, row := range b.storedSkipped {
			start := raw.TableIndex(len(t.Skipped))
			b.eachSkipped(row.head, true, true, func(r int32) {
				p := b.pendingSkipped[r-1]
				t.Skipped = append(t.Skipped, raw.SkippedToken{
					Kind: uint16(p.kind), Trailing: p.trailing, Start: p.start, End: p.end,
					FullStart: p.fullStart, FullEnd: p.fullEnd, Flagged: p.flagged, Diags: b.compactDiagnostics(&t, p.diags),
				})
			})
			t.SkippedRuns[row.id] = raw.Span{Start: start, Len: raw.TableIndex(len(t.Skipped)) - start}
		}
	}
	t.Skipped = exactCopy(t.Skipped)
	*b = Builder{}
	return t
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

// compactDiagnostics copies a pending list into one run of the diagnostic table of t, oldest
// first.
func (b *Builder) compactDiagnostics(t *raw.Tables, newest int32) raw.Span {
	start := raw.TableIndex(len(t.Diags))
	for d := newest; d != 0; d = b.pendingDiags[d-1].prev {
		t.Diags = append(t.Diags, b.pendingDiags[d-1].diagnostic)
	}
	slices.Reverse(t.Diags[start:])
	return raw.Span{Start: start, Len: raw.TableIndex(len(t.Diags)) - start}
}

// sourceOffset converts an offset into, or a width within, the source of a builder, which
// NewBuilder keeps below 4 GiB.
func sourceOffset(i int) uint32 {
	return uint32(i) //nolint:gosec // bounded by the source length, which NewBuilder checks against 4 GiB
}

// recordRef converts the length of a pending-record table into a record reference, one more than
// the record's index. The tables are bounded as raw.TableIndex explains, here below 2^31.
func recordRef(n int) int32 {
	if n <= 0 || n > math.MaxInt32 {
		panic("cst: record reference out of the 31-bit range") //nolint:forbidigo // unreachable: see raw.TableIndex
	}
	return int32(n)
}
