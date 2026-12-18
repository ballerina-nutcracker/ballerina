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
	"slices"

	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// The pending diagnostic and skipped-token records are never relinked once linked into a list: an
// edit adds new records, so an earlier value of a node, or a stored entry that shares a list with
// a held value, keeps what it had.

// AddDiagnostic adds a diagnostic to a transient node and returns the updated node. When the
// diagnostic names a token the parser discarded, discarded is that token: its text range becomes
// the diagnostic's Range.
func (b *Builder) AddDiagnostic(n TransientNode, code diagnostics.DiagnosticCode, discarded ...TransientNode) TransientNode {
	n.diags = b.appendDiagnostic(n.diags, newDiagnostic(code, discarded))
	n.bits |= raw.BitOwnDiag | raw.BitSubtreeDiag
	n.id = 0
	return n
}

func newDiagnostic(code diagnostics.DiagnosticCode, discarded []TransientNode) raw.Diagnostic {
	if len(discarded) == 0 {
		return raw.Diagnostic{Code: code, Start: raw.NoRange, End: raw.NoRange}
	}
	return raw.Diagnostic{Code: code, Start: int(discarded[0].start), End: int(discarded[0].end)}
}

// appendDiagnostic returns the list holding the list list, then d.
func (b *Builder) appendDiagnostic(list int32, d raw.Diagnostic) int32 {
	b.pendingDiags = append(b.pendingDiags, pendingDiagnostic{diagnostic: d, prev: list})
	return recordRef(len(b.pendingDiags))
}

// appendDiagnostics returns the list holding the list list, then the diagnostics of the list more.
func (b *Builder) appendDiagnostics(list, more int32) int32 {
	if more == 0 {
		return list
	}
	r := b.pendingDiags[more-1]
	return b.appendDiagnostic(b.appendDiagnostics(list, r.prev), r.diagnostic)
}

// WithLeadingSkipped attaches the tokens of skipped, a node the parser discarded, to the leading
// minutiae of the first token of n, before those already there: each token becomes a
// skipped-token record, missing tokens are dropped, and a diagnostic with code, when it is not
// nil, goes on the first record of a token of skipped only. The width of skipped is added to the
// leading width of that token. On a node, the first token is found as firstToken finds it, and
// the node is updated as Replace updates it.
func (b *Builder) WithLeadingSkipped(n, skipped TransientNode, code diagnostics.DiagnosticCode, discarded ...TransientNode) TransientNode {
	if raw.IsTokenKind(n.kind) {
		return b.withSkipped(n, skipped, false, code, discarded)
	}
	first := b.firstToken(n)
	return b.Replace(n, first, b.withSkipped(first, skipped, false, code, discarded))
}

// WithTrailingSkipped is WithLeadingSkipped for the trailing minutiae of the last token of n,
// after the records already there.
func (b *Builder) WithTrailingSkipped(n, skipped TransientNode, code diagnostics.DiagnosticCode, discarded ...TransientNode) TransientNode {
	if raw.IsTokenKind(n.kind) {
		return b.withSkipped(n, skipped, true, code, discarded)
	}
	last := b.LastToken(n)
	return b.Replace(n, last, b.withSkipped(last, skipped, true, code, discarded))
}

func (b *Builder) withSkipped(n, skipped TransientNode, trailing bool, code diagnostics.DiagnosticCode, discarded []TransientNode) TransientNode {
	n.id = 0
	var added skippedList
	own := b.appendSkippedTokens(&added, skipped, trailing, code != nil)
	if own != 0 {
		b.pendingSkipped[own-1].diags = b.appendDiagnostic(b.pendingSkipped[own-1].diags, newDiagnostic(code, discarded))
	}
	if added.head != 0 {
		lists := b.skippedOf(n.skipped)
		if trailing {
			for r := added.head; r != 0; {
				record := b.pendingSkipped[r-1]
				r = record.next
				record.next = lists.trail
				b.pendingSkipped = append(b.pendingSkipped, record)
				lists.trail = recordRef(len(b.pendingSkipped))
			}
		} else {
			// The added records are new, so the leading list of n follows them unchanged.
			b.pendingSkipped[added.tail-1].next = lists.lead
			lists.lead = added.head
		}
		n.skipped = b.newSkipped(lists)
		n.bits |= raw.BitSkipped
		if b.skippedHaveDiagnostics(n.skipped) {
			n.bits |= raw.BitSubtreeDiag
		}
	}
	width := uint32(0)
	if skipped.IsPresent() && !skipped.isZeroFull() {
		width = skipped.fullEnd - skipped.fullStart
	}
	if width == 0 {
		return n
	}
	// Widths add up, as minutiae widths did in the pointer-based tree, also where the parser
	// attaches skipped tokens out of source order.
	switch {
	case n.isZeroFull():
		n.bits &^= raw.BitZeroFull
		n.fullStart, n.fullEnd = skipped.fullStart, skipped.fullEnd
		if trailing {
			n.start, n.end = skipped.fullStart, skipped.fullStart
		} else {
			n.start, n.end = skipped.fullEnd, skipped.fullEnd
		}
	case trailing:
		n.fullEnd += width
	case n.start == n.end && skipped.fullStart >= n.start:
		// A token without text, such as a missing token, follows all its leading minutiae.
		n.start += width
		n.end = n.start
		n.fullEnd += width
	default:
		n.fullStart -= width
	}
	n.leading, n.trailing = n.start-n.fullStart, n.fullEnd-n.end
	return n
}

// skippedOf returns the skipped-token lists of index list.
func (b *Builder) skippedOf(list int32) skippedLists {
	if list == 0 {
		return skippedLists{}
	}
	return b.skippedSets[list-1]
}

// newSkipped returns the index of lists, or 0 when both are empty.
func (b *Builder) newSkipped(lists skippedLists) int32 {
	if lists == (skippedLists{}) {
		return 0
	}
	b.skippedSets = append(b.skippedSets, lists)
	return recordRef(len(b.skippedSets))
}

// eachSkipped calls yield with each record of the skipped-token lists of index list, in source
// order: the leading records when leading is set, then the trailing records when trailing is set.
func (b *Builder) eachSkipped(list int32, leading, trailing bool, yield func(r int32)) {
	lists := b.skippedOf(list)
	if leading {
		for r := lists.lead; r != 0; r = b.pendingSkipped[r-1].next {
			yield(r)
		}
	}
	if trailing {
		b.eachTrailing(lists.trail, yield)
	}
}

// eachTrailing calls yield with each record of the trailing list whose newest record is newest,
// oldest first.
func (b *Builder) eachTrailing(newest int32, yield func(r int32)) {
	if newest == 0 {
		return
	}
	b.eachTrailing(b.pendingSkipped[newest-1].next, yield)
	yield(newest)
}

// skippedList is a pending skipped-token list under construction, oldest first.
type skippedList struct{ head, tail int32 }

// appendSkipped appends to l copies of the leading records of the lists of index list when
// leading is set, then of their trailing records when trailing is set.
func (b *Builder) appendSkipped(l *skippedList, list int32, leading, trailing bool) {
	b.eachSkipped(list, leading, trailing, func(r int32) {
		record := b.pendingSkipped[r-1]
		record.next = 0
		b.pushSkipped(l, record)
	})
}

func (b *Builder) pushSkipped(l *skippedList, record pendingSkipped) int32 {
	b.pendingSkipped = append(b.pendingSkipped, record)
	r := recordRef(len(b.pendingSkipped))
	if l.head == 0 {
		l.head = r
	} else {
		b.pendingSkipped[l.tail-1].next = r
	}
	l.tail = r
	return r
}

// appendSkippedTokens appends to l a record for each token of skipped, in source order, with the
// records of each token's own minutiae around it, all on the side given by trailing. It returns
// the record of the first token that is not missing when wantOwn is set, and 0 otherwise.
func (b *Builder) appendSkippedTokens(l *skippedList, skipped TransientNode, trailing, wantOwn bool) int32 {
	if !skipped.IsPresent() {
		return 0
	}
	if !raw.IsTokenKind(skipped.kind) {
		own := int32(0)
		for id := skipped.a; id < skipped.a+skipped.childCount(); id++ {
			child := b.nodeAt(id)
			if r := b.appendSkippedTokens(l, child, trailing, wantOwn && own == 0); own == 0 {
				own = r
			}
		}
		return own
	}
	before := l.tail
	b.appendSkipped(l, skipped.skipped, true, false)
	own := int32(0)
	if !skipped.IsMissing() {
		leadingRecords, trailingRecords := b.skippedWidths(skipped.skipped)
		own = b.pushSkipped(l, pendingSkipped{
			kind: skipped.kind, start: skipped.start, end: skipped.end,
			fullStart: skipped.start - (skipped.leading - leadingRecords),
			fullEnd:   skipped.end + (skipped.trailing - trailingRecords),
			flagged:   skipped.HasDiagnostics(),
			diags:     skipped.diags,
		})
	}
	b.appendSkipped(l, skipped.skipped, false, true)
	first := l.head
	if before != 0 {
		first = b.pendingSkipped[before-1].next
	}
	for r := first; r != 0; r = b.pendingSkipped[r-1].next {
		b.pendingSkipped[r-1].trailing = trailing
	}
	if !wantOwn {
		return 0
	}
	return own
}

// skippedWidths returns the widths, own minutiae included, of the leading and of the trailing
// records of the lists of index list.
func (b *Builder) skippedWidths(list int32) (leading, trailing uint32) {
	b.eachSkipped(list, true, true, func(r int32) {
		record := &b.pendingSkipped[r-1]
		if record.trailing {
			trailing += record.fullEnd - record.fullStart
		} else {
			leading += record.fullEnd - record.fullStart
		}
	})
	return leading, trailing
}

func (b *Builder) skippedHaveDiagnostics(list int32) bool {
	found := false
	b.eachSkipped(list, true, true, func(r int32) {
		found = found || b.pendingSkipped[r-1].diags != 0
	})
	return found
}

// Rekind returns a transient token with kind in place of its kind. Its range, minutiae widths, skipped
// tokens and diagnostics stay.
func (b *Builder) Rekind(token TransientNode, kind cst.SyntaxKind) TransientNode {
	token.kind = kind
	token.id = 0
	return token
}

// WithoutDiagnostics returns a transient node without its own diagnostics. The diagnostics of its
// skipped tokens and descendants stay.
func (b *Builder) WithoutDiagnostics(n TransientNode) TransientNode {
	if n.diags == 0 {
		return n
	}
	n.diags = 0
	n.id = 0
	n.bits &^= raw.BitOwnDiag | raw.BitSubtreeDiag
	if raw.IsTokenKind(n.kind) {
		if b.skippedHaveDiagnostics(n.skipped) {
			n.bits |= raw.BitSubtreeDiag
		}
		return n
	}
	for id := n.a; id < n.a+n.childCount(); id++ {
		if b.entries[id].Bits&raw.BitSubtreeDiag != 0 {
			n.bits |= raw.BitSubtreeDiag
		}
	}
	return n
}

// Merge returns one token of kind made of the tokens first to last: its text range runs from the
// start of first to the end of last, it has the leading minutiae and leading skipped tokens of
// first and the trailing minutiae and trailing skipped tokens of last, and no diagnostics.
// Minutiae and skipped tokens between the parts are dropped.
func (b *Builder) Merge(kind cst.SyntaxKind, first, last TransientNode) TransientNode {
	n := TransientNode{
		kind: kind, bits: raw.BitValid,
		start: first.start, end: last.end, fullStart: first.fullStart, fullEnd: last.fullEnd,
		leading: first.leading, trailing: last.trailing,
	}
	n.skipped = b.newSkipped(skippedLists{lead: b.skippedOf(first.skipped).lead, trail: b.skippedOf(last.skipped).trail})
	if n.skipped != 0 {
		n.bits |= raw.BitSkipped
		if b.skippedHaveDiagnostics(n.skipped) {
			n.bits |= raw.BitSubtreeDiag
		}
	}
	if n.fullStart == n.fullEnd {
		n.bits |= raw.BitZeroFull
	}
	return n
}

// WithLeadingOf returns a transient token with the leading minutiae of from, a token the parser
// discards, before its own: the leading width and leading skipped tokens of from come first, and
// the diagnostics of from go before the token's own.
func (b *Builder) WithLeadingOf(token, from TransientNode) TransientNode {
	token.id = 0
	var records skippedList
	b.appendSkipped(&records, from.skipped, true, false)
	if records.head != 0 {
		lists := b.skippedOf(token.skipped)
		b.pendingSkipped[records.tail-1].next = lists.lead
		lists.lead = records.head
		token.skipped = b.newSkipped(lists)
		token.bits |= raw.BitSkipped
		if b.skippedHaveDiagnostics(token.skipped) {
			token.bits |= raw.BitSubtreeDiag
		}
	}
	if from.diags != 0 {
		token.diags = b.appendDiagnostics(from.diags, token.diags)
		token.bits |= raw.BitOwnDiag | raw.BitSubtreeDiag
	}
	if from.leading != 0 {
		if token.isZeroFull() {
			token.bits &^= raw.BitZeroFull
			token.start, token.end, token.fullEnd = from.start, from.start, from.start
			token.fullStart = from.start
		}
		token.leading += from.leading
		token.fullStart -= from.leading
	}
	return token
}

// Replace returns root with its stored descendant target, a value read from the builder,
// overwritten by replacement, and the range and flag fields of every entry that holds target
// under root recomputed: an entry the parser placed in two slots is one stored descendant of
// both. It returns replacement when target is root, and root unchanged when target is not under
// root. A diagnostic flag set on an ancestor stays set.
func (b *Builder) Replace(root, target, replacement TransientNode) TransientNode {
	if root == target {
		return replacement
	}
	if target.id == 0 || !root.IsPresent() || raw.IsTokenKind(root.kind) {
		return root
	}
	holders := map[uint32]bool{}
	if !b.blockHolds(root.a, root.childCount(), target.id-1, holders) {
		return root
	}
	replacement.id = 0
	b.storeAt(target.id-1, replacement)
	recomputed := map[uint32]bool{}
	b.recomputeHolders(root.a, root.childCount(), holders, recomputed)
	b.recompute(&root)
	root.id = 0
	return root
}

// blockHolds reports whether entry target is in the block [first, first+count) or under one of
// its members, and records in holders, for each node entry under the block, whether it holds
// target.
func (b *Builder) blockHolds(first, count, target uint32, holders map[uint32]bool) bool {
	found := false
	for id := first; id < first+count; id++ {
		if id == target {
			found = true
			continue
		}
		e := &b.entries[id]
		if e.Bits&raw.BitValid == 0 || raw.IsTokenKind(e.Kind) {
			continue
		}
		holds, seen := holders[id]
		if !seen {
			holds = b.blockHolds(e.A, b.childCountOf(id), target, holders)
			holders[id] = holds
		}
		found = found || holds
	}
	return found
}

// recomputeHolders recomputes, children before parents, every stored entry under the block
// [first, first+count) that holds the replaced entry.
func (b *Builder) recomputeHolders(first, count uint32, holders, recomputed map[uint32]bool) {
	for id := first; id < first+count; id++ {
		if !holders[id] || recomputed[id] {
			continue
		}
		recomputed[id] = true
		b.recomputeHolders(b.entries[id].A, b.childCountOf(id), holders, recomputed)
		n := b.nodeAt(id)
		b.recompute(&n)
		b.storeAt(id, n)
	}
}

func (b *Builder) childCountOf(id uint32) uint32 {
	_, count := b.storedChildren(id)
	return count
}

// recompute derives the ranges and flags of a transient node from its stored block, as storeBlock does
// when the node is created, and positions the zero-full members of the block again.
func (b *Builder) recompute(n *TransientNode) {
	block := make([]TransientNode, 0, n.childCount())
	for id := n.a; id < n.a+n.childCount(); id++ {
		block = append(block, b.nodeAt(id))
	}
	first, last := -1, -1
	for i := range block {
		if block[i].IsPresent() && !block[i].isZeroFull() {
			if first < 0 {
				first = i
			}
			last = i
		}
	}
	if first < 0 {
		n.bits |= raw.BitZeroFull
		n.start, n.end, n.fullStart, n.fullEnd = 0, 0, 0, 0
	} else {
		n.bits &^= raw.BitZeroFull
		n.start, n.end = block[first].start, block[last].end
		n.fullStart, n.fullEnd = block[first].fullStart, block[last].fullEnd
	}
	position := n.fullStart
	for i, member := range block {
		switch {
		case !member.IsPresent():
			continue
		case !member.isZeroFull():
			position = member.fullEnd
		case first >= 0:
			b.position(&member, position)
			e := &b.entries[n.a+uint32(i)]
			e.Start = position
			if member.kind != cst.LIST {
				e.End = position
			}
		}
		if member.bits&raw.BitSubtreeDiag != 0 {
			n.bits |= raw.BitSubtreeDiag
		}
	}
}

// setRows records the side rows of n under entry id, replacing those id had.
func (b *Builder) setRows(id uint32, n TransientNode) {
	setRow(&b.storedDiags, id, n.diags)
	setRow(&b.storedSkipped, id, n.skipped)
}

// setRow sets the row of id in rows, which is sorted by id, to head, removing it when head is 0.
func setRow(rows *[]storedRow, id uint32, head int32) {
	n := len(*rows)
	if head != 0 && (n == 0 || (*rows)[n-1].id < id) {
		*rows = append(*rows, storedRow{id: id, head: head})
		return
	}
	i, found := slices.BinarySearchFunc(*rows, id, func(row storedRow, id uint32) int {
		return int(int64(row.id) - int64(id))
	})
	switch {
	case found && head != 0:
		(*rows)[i].head = head
	case found:
		*rows = slices.Delete(*rows, i, i+1)
	case head != 0:
		*rows = slices.Insert(*rows, i, storedRow{id: id, head: head})
	}
}
