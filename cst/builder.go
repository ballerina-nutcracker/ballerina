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
	"slices"
)

// TransientNode is a token, node or list that the lexer and parser hold while they build the
// tree. Its children are already stored in the builder's entry array; the value itself is written
// there when its parent is created. A value read back from a stored entry, through a Builder
// getter or ListAt, is a TransientNode too. The zero TransientNode is an absent slot.
type TransientNode struct {
	kind SyntaxKind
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

// pendingDiagnostic is a diagnostic of a node that may not be stored yet, in a list per node. A
// list is its newest record, and each record links to the one added before it: appending adds one
// record, and lists share their older records, which never change.
type pendingDiagnostic struct {
	diagnostic Diagnostic
	prev       int32
}

// pendingSkipped is a skipped token in a list of the token it is attached to.
type pendingSkipped struct {
	kind       SyntaxKind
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
func (b *Builder) Token(kind SyntaxKind, start, end, leadingWidth, trailingWidth int) TransientNode {
	n := TransientNode{
		kind:      kind,
		bits:      bitValid,
		start:     sourceOffset(start),
		end:       sourceOffset(end),
		fullStart: sourceOffset(start - leadingWidth),
		fullEnd:   sourceOffset(end + trailingWidth),
		leading:   sourceOffset(leadingWidth),
		trailing:  sourceOffset(trailingWidth),
	}
	if n.fullStart == n.fullEnd {
		n.bits |= bitZeroFull
	}
	return n
}

// MissingToken returns a token the parser inserted. It covers no source byte.
func (b *Builder) MissingToken(kind SyntaxKind) TransientNode {
	return TransientNode{kind: kind, bits: bitValid | bitMissing | bitZeroFull}
}

// List returns a list of elements. It copies them; the caller may reuse the slice.
func (b *Builder) List(elements []TransientNode) TransientNode {
	n := TransientNode{kind: LIST, bits: bitValid, a: tableIndex(len(b.entries)), count: tableIndex(len(elements))}
	b.storeBlock(&n, elements)
	return n
}

// EmptyList returns a list with no elements.
func (b *Builder) EmptyList() TransientNode {
	return TransientNode{kind: LIST, bits: bitValid | bitZeroFull, a: tableIndex(len(b.entries))}
}

// node returns a node of kind with the given slots; slots past the end are absent.
func (b *Builder) node(kind SyntaxKind, typ NodeType, slots ...TransientNode) TransientNode {
	assertKind(kind, typ)
	n := TransientNode{kind: kind, bits: bitValid, a: tableIndex(len(b.entries))}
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
	return slotCount(n.bits & slotMask)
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
			b.positionStored(e.a, slotCount(e.bits&slotMask), offset)
		}
	}
}

// store appends n as an entry and records its side rows under its index.
func (b *Builder) store(n TransientNode) {
	b.entries = append(b.entries, entry{})
	b.storeAt(tableIndex(len(b.entries)-1), n)
}

// storeAt writes n as entry id and records its side rows under id.
func (b *Builder) storeAt(id uint32, n TransientNode) {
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
			delete(b.widths, id)
			e.a = n.leading<<trailingBits | n.trailing
		}
	}
	b.entries[id] = e
	if !isTokenKind(n.kind) && !n.isZeroFull() {
		for len(b.extents) <= int(id) {
			b.extents = append(b.extents, extent{})
		}
		b.extents[id] = extent{fullStart: n.fullStart, fullEnd: n.fullEnd}
	}
	b.setRows(id, n)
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
	if len(b.storedDiags) != 0 {
		u.diagRuns = make(map[uint32]span, len(b.storedDiags))
		for _, row := range b.storedDiags {
			u.diagRuns[row.id] = b.compactDiagnostics(u, row.head)
		}
	}
	if len(b.storedSkipped) != 0 {
		u.skippedRuns = make(map[uint32]span, len(b.storedSkipped))
		for _, row := range b.storedSkipped {
			start := tableIndex(len(u.skipped))
			b.eachSkipped(row.head, true, true, func(r int32) {
				p := b.pendingSkipped[r-1]
				u.skipped = append(u.skipped, skippedToken{
					kind: p.kind, trailing: p.trailing, start: p.start, end: p.end,
					fullStart: p.fullStart, fullEnd: p.fullEnd, flagged: p.flagged, diags: b.compactDiagnostics(u, p.diags),
				})
			})
			u.skippedRuns[row.id] = span{start: start, len: tableIndex(len(u.skipped)) - start}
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

// compactDiagnostics copies a pending list into one run of the unit's diagnostic table, oldest
// first.
func (b *Builder) compactDiagnostics(u *Unit, newest int32) span {
	start := tableIndex(len(u.diags))
	for d := newest; d != 0; d = b.pendingDiags[d-1].prev {
		u.diags = append(u.diags, b.pendingDiags[d-1].diagnostic)
	}
	slices.Reverse(u.diags[start:])
	return span{start: start, len: tableIndex(len(u.diags)) - start}
}
