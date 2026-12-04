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

package build

import (
	"iter"
	"slices"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
)

// Scratch returns an empty slice with reusable capacity, for accumulating the elements of a
// list. Return it with Release once the list is built.
func (b *Builder) Scratch() []TransientNode {
	if len(b.free) == 0 {
		return nil
	}
	s := b.free[len(b.free)-1]
	b.free = b.free[:len(b.free)-1]
	return s
}

// Release returns a slice obtained from Scratch, so that a later Scratch can reuse its capacity.
// The caller must not use s afterwards.
func (b *Builder) Release(s []TransientNode) {
	if cap(s) == 0 {
		return
	}
	b.free = append(b.free, s[:0])
}

// ListLen returns the number of elements of a transient list, separators included.
func (b *Builder) ListLen(list TransientNode) int {
	return int(list.count)
}

// ListAt returns element i of a transient list.
func (b *Builder) ListAt(list TransientNode, i int) TransientNode {
	return b.nodeAt(list.a + raw.TableIndex(i))
}

// child returns slot i of a transient node.
func (b *Builder) child(n TransientNode, i int) TransientNode {
	bit := uint16(1) << i
	if n.bits&bit == 0 {
		return TransientNode{}
	}
	return b.nodeAt(n.a + raw.SlotCount(n.bits&(bit-1)))
}

// nodeAt rebuilds the value of stored entry id.
func (b *Builder) nodeAt(id uint32) TransientNode {
	e := b.entries[id]
	if e.Bits&raw.BitValid == 0 {
		return TransientNode{}
	}
	n := TransientNode{kind: cst.SyntaxKind(e.Kind), bits: e.Bits, id: id + 1, start: e.Start, end: e.End}
	n.diags = rowHead(b.storedDiags, id)
	switch {
	case raw.IsTokenKind(e.Kind):
		n.leading, n.trailing = b.minutiaeWidths(id)
		n.skipped = rowHead(b.storedSkipped, id)
		n.fullStart, n.fullEnd = n.start-n.leading, n.end+n.trailing
		return n
	case cst.SyntaxKind(e.Kind) == cst.LIST:
		n.a, n.count = e.A, e.End
	default:
		n.a = e.A
	}
	if n.isZeroFull() {
		n.end, n.fullStart, n.fullEnd = n.start, n.start, n.start
		return n
	}
	x := b.extents[id]
	n.fullStart, n.fullEnd = x.fullStart, x.fullEnd
	if cst.SyntaxKind(e.Kind) == cst.LIST {
		n.end = b.listEnd(id)
	}
	return n
}

// listEnd returns the text end of stored list id, which covers a source byte: the stored text
// end of its last element that covers one.
func (b *Builder) listEnd(id uint32) uint32 {
	e := &b.entries[id]
	for element := e.A + e.End; element > e.A; element-- {
		c := &b.entries[element-1]
		if c.Bits&raw.BitValid == 0 || c.Bits&raw.BitZeroFull != 0 {
			continue
		}
		if cst.SyntaxKind(c.Kind) == cst.LIST {
			return b.listEnd(element - 1)
		}
		return c.End
	}
	panic("cst: no element covers a source byte") //nolint:forbidigo // unreachable: called only for a list that covers a source byte, so one of its elements does
}

func (b *Builder) minutiaeWidths(id uint32) (leading, trailing uint32) {
	e := &b.entries[id]
	if e.Bits&raw.BitOverflow != 0 {
		w := b.widths[id]
		return w.Leading, w.Trailing
	}
	return e.A >> raw.TrailingBits, e.A & raw.MaxTrailing
}

// storedChildren returns the block of stored children of entry id.
func (b *Builder) storedChildren(id uint32) (first, count uint32) {
	e := &b.entries[id]
	if cst.SyntaxKind(e.Kind) == cst.LIST {
		return e.A, e.End
	}
	return e.A, raw.SlotCount(e.Bits & raw.SlotMask)
}

// rowHead returns the head of the side row of entry id, or 0 when it has none.
func rowHead(rows []storedRow, id uint32) int32 {
	i, found := slices.BinarySearchFunc(rows, id, func(row storedRow, id uint32) int {
		return int(int64(row.id) - int64(id))
	})
	if !found {
		return 0
	}
	return rows[i].head
}

// Text returns the text of a transient token: its kind's fixed text for a keyword, a punctuation token,
// a merged token or a missing token, otherwise its text in the source.
func (b *Builder) Text(token TransientNode) string {
	if !token.IsPresent() {
		return ""
	}
	if fixed := token.kind.StrValue(); fixed != "" || token.bits&raw.BitMissing != 0 {
		return fixed
	}
	if token.isZeroFull() {
		return ""
	}
	return b.source[token.start:token.end]
}

// TextRange returns the range of a transient node without its surrounding minutiae. A node that covers
// no source byte has an empty range at its position, or at 0 while it is not yet positioned.
func (b *Builder) TextRange(n TransientNode) cst.TextRange {
	if !n.IsPresent() || n.isZeroFull() {
		return cst.TextRange{StartOffset: int(n.start), EndOffset: int(n.start)}
	}
	return cst.TextRange{StartOffset: int(n.start), EndOffset: int(n.end)}
}

// SourceText returns the leading minutiae, text and trailing minutiae of every token under a
// transient node, as cst.Unit.SourceText does.
func (b *Builder) SourceText(n TransientNode) string {
	var sb strings.Builder
	b.writeSource(n, &sb)
	return sb.String()
}

func (b *Builder) writeSource(n TransientNode, sb *strings.Builder) {
	if !n.IsPresent() {
		return
	}
	if !raw.IsTokenKind(n.kind) {
		for id := n.a; id < n.a+n.childCount(); id++ {
			b.writeSource(b.nodeAt(id), sb)
		}
		return
	}
	if n.isZeroFull() {
		sb.WriteString(b.Text(n))
		return
	}
	sb.WriteString(b.source[n.fullStart:n.start])
	sb.WriteString(b.Text(n))
	sb.WriteString(b.source[n.end:n.fullEnd])
}

// firstToken returns the first token of a transient node, or the node itself when it is a token:
// absent slots and empty lists are passed over, a missing token is not.
func (b *Builder) firstToken(n TransientNode) TransientNode {
	return b.edgeToken(n, false)
}

// LastToken returns the last token of a transient node, or the node itself when it is a token, as
// firstToken does from the end.
func (b *Builder) LastToken(n TransientNode) TransientNode {
	return b.edgeToken(n, true)
}

func (b *Builder) edgeToken(n TransientNode, fromEnd bool) TransientNode {
	if !n.IsPresent() || raw.IsTokenKind(n.kind) {
		return n
	}
	count := n.childCount()
	for i := range count {
		id := n.a + i
		if fromEnd {
			id = n.a + count - 1 - i
		}
		child := b.nodeAt(id)
		if !child.IsPresent() || (child.kind == cst.LIST && child.count == 0) {
			continue
		}
		if token := b.edgeToken(child, fromEnd); token.IsPresent() {
			return token
		}
	}
	panic("cst: failed to find an edge token") //nolint:forbidigo // unreachable: every node the parser builds holds a token, a missing token included
}

// Slots yields every child slot of a transient node that is not a list, in slot order, absent slots
// as the zero TransientNode.
func (b *Builder) Slots(n TransientNode) iter.Seq[TransientNode] {
	return func(yield func(TransientNode) bool) {
		if !n.IsPresent() || raw.IsTokenKind(n.kind) || n.kind == cst.LIST {
			return
		}
		for i := range int(slotCounts[n.kind]) {
			if !yield(b.child(n, i)) {
				return
			}
		}
	}
}
