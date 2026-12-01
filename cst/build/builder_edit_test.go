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
	"testing"

	"github.com/ballerina-nutcracker/ballerina/cst"
)

// The tests in this file drive the Builder directly. They are Go tests because each checks one
// Builder operation in isolation; corpus tests reach these operations only through the parser,
// where a defect in one would show up as an unrelated AST difference.

func TestScratchReusesReleasedCapacity(t *testing.T) {
	t.Parallel()
	b := NewBuilder("scratch.bal", "a")
	s := b.Scratch()
	s = append(s, tok(b, 0, 1), tok(b, 0, 1))
	list := b.List(s)
	b.Release(s)
	again := b.Scratch()
	if len(again) != 0 || cap(again) < 2 {
		t.Fatalf("Scratch after Release: len %d cap %d, want an empty slice with capacity", len(again), cap(again))
	}
	if other := b.Scratch(); cap(other) != 0 {
		t.Errorf("a slice still in use was handed out again")
	}
	again = append(again, tok(b, 2, 3))
	if b.ListLen(list) != 2 || b.TextRange(b.ListAt(list, 0)) != textRange(0, 1) {
		t.Errorf("reusing the scratch slice changed the list built from it")
	}
	b.Release(again)
}

func TestGettersReadHeldNodes(t *testing.T) {
	t.Parallel()
	source := "x = y;"
	b := NewBuilder("getters.bal", source)
	lhs := b.CreateSimpleNameReferenceNode(b.Token(cst.IDENTIFIER_TOKEN, 0, 1, 0, 1))
	eq := b.Token(cst.EQUAL_TOKEN, 2, 3, 0, 1)
	rhs := b.CreateSimpleNameReferenceNode(tok(b, 4, 5))
	semi := b.Token(cst.SEMICOLON_TOKEN, 5, 6, 0, 0)
	stmt := b.CreateAssignmentStatementNode(lhs, eq, rhs, semi)

	gotLHS := b.AssignmentStatementVarRef(stmt)
	if gotLHS.Kind() != cst.SIMPLE_NAME_REFERENCE || b.TextRange(gotLHS) != textRange(0, 1) {
		t.Errorf("var ref: %s %v", gotLHS.Kind(), b.TextRange(gotLHS))
	}
	name := b.SimpleNameReferenceName(gotLHS)
	if b.Text(name) != "x" || name.TrailingWidth() != 1 {
		t.Errorf("name: %q trailing %d", b.Text(name), name.TrailingWidth())
	}
	if b.Text(b.AssignmentStatementEqualsToken(stmt)) != "=" {
		t.Errorf("equals token text: %q", b.Text(b.AssignmentStatementEqualsToken(stmt)))
	}
	list := b.List([]TransientNode{lhs, eq, rhs})
	if b.ListLen(list) != 3 || b.ListAt(list, 1).Kind() != cst.EQUAL_TOKEN || b.TextRange(b.ListAt(list, 2)) != textRange(4, 5) {
		t.Errorf("list: len %d, [1] %s, [2] %v", b.ListLen(list), b.ListAt(list, 1).Kind(), b.TextRange(b.ListAt(list, 2)))
	}
	if b.TextRange(stmt) != textRange(0, 6) {
		t.Errorf("statement range %v", b.TextRange(stmt))
	}
	missing := b.MissingToken(cst.IDENTIFIER_TOKEN)
	if b.Text(missing) != "" || b.Text(b.MissingToken(cst.SEMICOLON_TOKEN)) != ";" {
		t.Errorf("missing token texts: %q %q", b.Text(missing), b.Text(b.MissingToken(cst.SEMICOLON_TOKEN)))
	}
}

func TestFirstAndLastTokenPassOverAbsentSlotsAndEmptyLists(t *testing.T) {
	t.Parallel()
	b := NewBuilder("edges.bal", "a b")
	first := tok(b, 0, 1)
	last := tok(b, 2, 3)
	inner := b.CreateListConstructorExpressionNode(b.MissingToken(cst.OPEN_BRACKET_TOKEN), b.EmptyList(), last)
	outer := b.CreateMetadataNode(TransientNode{}, b.List([]TransientNode{first, b.CreateListConstructorExpressionNode(TransientNode{}, b.EmptyList(), TransientNode{}), inner}))
	_ = outer
	n := b.CreateBracedExpressionNode(cst.BRACED_EXPRESSION, TransientNode{}, b.List([]TransientNode{first, inner}), TransientNode{})
	if got := b.firstToken(n); b.TextRange(got) != textRange(0, 1) {
		t.Errorf("first token at %v", b.TextRange(got))
	}
	if got := b.LastToken(n); b.TextRange(got) != textRange(2, 3) {
		t.Errorf("last token at %v", b.TextRange(got))
	}
	if got := b.firstToken(inner); !got.IsMissing() {
		t.Errorf("the first token of a node that starts with a missing token is %s, missing=%v", got.Kind(), got.IsMissing())
	}
	if got := b.firstToken(first); got != first {
		t.Errorf("firstToken of a token is not the token")
	}
}

func TestSourceTextOfHeldNode(t *testing.T) {
	t.Parallel()
	source := " a /*c*/ b\n"
	b := NewBuilder("source.bal", source)
	a := b.Token(cst.IDENTIFIER_TOKEN, 1, 2, 1, 1)
	bb := b.Token(cst.IDENTIFIER_TOKEN, 9, 10, 6, 1)
	n := b.List([]TransientNode{a, b.MissingToken(cst.SEMICOLON_TOKEN), bb})
	if got := b.SourceText(n); got != " a ;/*c*/ b\n" {
		t.Errorf("SourceText = %q", got)
	}
}

func TestRekindKeepsMinutiaeSkippedTokensAndDiagnostics(t *testing.T) {
	t.Parallel()
	source := "$ map x"
	b := NewBuilder("rekind.bal", source)
	keyword := b.Token(cst.MAP_KEYWORD, 2, 5, 0, 1)
	keyword = b.WithLeadingSkipped(keyword, b.Token(cst.INVALID_TOKEN, 0, 1, 0, 1), testCode{})
	keyword = b.AddDiagnostic(keyword, testCode{})
	ident := b.Rekind(keyword, cst.IDENTIFIER_TOKEN)
	plain := b.WithoutDiagnostics(ident)
	u := finish(b, ident, plain)
	got := members(u)
	for i, n := range got {
		if n.Kind() != cst.IDENTIFIER_TOKEN || u.Text(n) != "map" || u.TextRangeWithMinutiae(n) != textRange(0, 6) {
			t.Errorf("member %d: %s %q %v", i, n.Kind(), u.Text(n), u.TextRangeWithMinutiae(n))
		}
	}
	if c := diagnosticCount(u, got[0]); c != 2 {
		t.Errorf("Rekind: %d diagnostics, want the token's and its skipped token's", c)
	}
	if c := diagnosticCount(u, got[1]); c != 1 || len(u.Diagnostics(got[1])) != 0 {
		t.Errorf("WithoutDiagnostics: %d diagnostics, own %d; want only the skipped token's", c, len(u.Diagnostics(got[1])))
	}
}

func TestMergeSpansThePartsAndKeepsOuterMinutiae(t *testing.T) {
	t.Parallel()
	source := "$ > > x"
	b := NewBuilder("merge.bal", source)
	first := b.WithLeadingSkipped(b.Token(cst.GT_TOKEN, 2, 3, 0, 1), b.Token(cst.INVALID_TOKEN, 0, 1, 0, 1), testCode{})
	first = b.AddDiagnostic(first, testCode{})
	last := b.Token(cst.GT_TOKEN, 4, 5, 0, 1)
	merged := b.Merge(cst.DOUBLE_GT_TOKEN, first, last)
	if b.TextRange(merged) != textRange(2, 5) || merged.LeadingWidth() != 2 || merged.TrailingWidth() != 1 {
		t.Errorf("merged: %v leading %d trailing %d", b.TextRange(merged), merged.LeadingWidth(), merged.TrailingWidth())
	}
	u := finish(b, merged)
	n := members(u)[0]
	if u.Text(n) != ">>" || len(u.Diagnostics(n)) != 0 || diagnosticCount(u, n) != 1 {
		t.Errorf("merged token %q own diagnostics %d, all %d; want no own diagnostics and the skipped token's",
			u.Text(n), len(u.Diagnostics(n)), diagnosticCount(u, n))
	}

	code := NewBuilder("code.bal", "a. b")
	content := code.Merge(cst.CODE_CONTENT, tok(code, 0, 1), tok(code, 3, 4))
	if code.Text(content) != "a. b" {
		t.Errorf("a merged token without fixed text has the text %q, want the source slice", code.Text(content))
	}
}

func TestWithLeadingOfMovesLeadingMinutiaeAndDiagnostics(t *testing.T) {
	t.Parallel()
	source := "$ # doc"
	b := NewBuilder("leading.bal", source)
	from := b.Token(cst.DOCUMENTATION_STRING, 2, 7, 0, 0)
	from = b.WithLeadingSkipped(from, b.Token(cst.INVALID_TOKEN, 0, 1, 0, 1), testCode{})
	from = b.AddDiagnostic(from, testCode{})
	hash := b.AddDiagnostic(b.Token(cst.HASH_TOKEN, 2, 3, 0, 1), testCode{})
	hash = b.WithLeadingOf(hash, from)
	if hash.LeadingWidth() != 2 {
		t.Errorf("leading width %d, want 2", hash.LeadingWidth())
	}
	u := finish(b, hash)
	n := members(u)[0]
	if u.TextRangeWithMinutiae(n) != textRange(0, 4) || len(u.Diagnostics(n)) != 2 || diagnosticCount(u, n) != 3 {
		t.Errorf("hash: range %v own %d all %d", u.TextRangeWithMinutiae(n), len(u.Diagnostics(n)), diagnosticCount(u, n))
	}
	first, _ := u.DeepestDiagnosticSite(n)
	if first.Kind != cst.INVALID_TOKEN {
		t.Errorf("first diagnostic site %s, want the moved skipped token", first.Kind)
	}
}

func TestReplaceUpdatesTheStoredDescendantAndThePath(t *testing.T) {
	t.Parallel()
	source := "[1] x y"
	b := NewBuilder("replace.bal", source)
	open := b.Token(cst.OPEN_BRACKET_TOKEN, 0, 1, 0, 0)
	length := b.CreateBasicLiteralNode(cst.NUMERIC_LITERAL, b.Token(cst.DECIMAL_INTEGER_LITERAL_TOKEN, 1, 2, 0, 0))
	closeBracket := b.Token(cst.CLOSE_BRACKET_TOKEN, 2, 3, 0, 1)
	desc := b.CreateArrayTypeDescriptorNode(b.CreateSimpleNameReferenceNode(TransientNode{}), b.List([]TransientNode{
		b.CreateArrayDimensionNode(open, length, closeBracket),
	}))
	dims := b.ArrayTypeDescriptorDimensions(desc)
	target := b.ArrayDimensionCloseBracket(b.ListAt(dims, 0))
	extended := b.WithTrailingSkipped(target, tok(b, 4, 5), testCode{})
	updated := b.Replace(desc, target, extended)
	if updated.TrailingWidth() != 0 || b.TextRange(updated) != textRange(0, 3) {
		t.Errorf("updated range %v", b.TextRange(updated))
	}
	if !updated.HasDiagnostics() {
		t.Errorf("the replacement's diagnostic flag did not reach the root")
	}
	if got := b.Replace(desc, tok(b, 6, 7), extended); got != desc {
		t.Errorf("Replace with a target outside the root changed the root")
	}
	if got := b.Replace(desc, desc, extended); got != extended {
		t.Errorf("Replace of the root itself did not return the replacement")
	}
	u := finish(b, updated)
	n := members(u)[0]
	if u.TextRangeWithMinutiae(n) != textRange(0, 5) || diagnosticCount(u, n) != 1 {
		t.Errorf("finished: full range %v, diagnostics %d", u.TextRangeWithMinutiae(n), diagnosticCount(u, n))
	}
}

func TestSkippedNodeOnNodeHost(t *testing.T) {
	t.Parallel()
	source := "a b c"
	b := NewBuilder("skip.bal", source)
	host := b.CreateSimpleNameReferenceNode(b.Token(cst.IDENTIFIER_TOKEN, 0, 1, 0, 1))
	skipped := b.List([]TransientNode{
		b.MissingToken(cst.COMMA_TOKEN),
		b.Token(cst.IDENTIFIER_TOKEN, 2, 3, 0, 1),
		b.AddDiagnostic(b.Token(cst.IDENTIFIER_TOKEN, 4, 5, 0, 0), testCode{}),
	})
	host = b.WithTrailingSkipped(host, skipped, testCode{})
	u := finish(b, host)
	n := members(u)[0]
	if u.TextRangeWithMinutiae(n) != textRange(0, 5) || u.TextRange(n) != textRange(0, 1) {
		t.Errorf("host ranges %v %v", u.TextRange(n), u.TextRangeWithMinutiae(n))
	}
	var sites []cst.TextRange
	for site := range u.DiagnosticSites(n) {
		sites = append(sites, site.Range)
	}
	if !slices.Equal(sites, []cst.TextRange{textRange(2, 3), textRange(4, 5)}) {
		t.Errorf("diagnostic sites %v: the code goes on the first token that is not missing, the others keep theirs", sites)
	}
	leading := b2leading(t)
	if leading != textRange(0, 4) {
		t.Errorf("leading skipped node on a node host: full range %v", leading)
	}
}

// b2leading attaches a skipped node to the leading minutiae of a node and returns the host's
// full range in the finished unit.
func b2leading(t *testing.T) cst.TextRange {
	t.Helper()
	b := NewBuilder("lead.bal", "x y z")
	host := b.CreateSimpleNameReferenceNode(b.Token(cst.IDENTIFIER_TOKEN, 4, 5, 0, 0))
	host = b.WithLeadingSkipped(host, b.List([]TransientNode{b.Token(cst.IDENTIFIER_TOKEN, 0, 1, 0, 1), b.Token(cst.IDENTIFIER_TOKEN, 2, 3, 0, 1)}), nil)
	u := finish(b, host)
	r := u.TextRangeWithMinutiae(members(u)[0])
	return cst.TextRange{StartOffset: r.StartOffset, EndOffset: r.EndOffset - 1}
}

func TestEditsDoNotChangeEarlierValues(t *testing.T) {
	t.Parallel()
	b := NewBuilder("cow.bal", "a b")
	token := b.AddDiagnostic(b.Token(cst.IDENTIFIER_TOKEN, 2, 3, 0, 0), testCode{})
	withSkipped := b.WithLeadingSkipped(token, b.Token(cst.INVALID_TOKEN, 0, 1, 0, 1), nil)
	twice := b.AddDiagnostic(token, testCode{})
	trailing := b.WithTrailingSkipped(withSkipped, b.MissingToken(cst.COMMA_TOKEN), nil)
	u := finish(b, token, withSkipped, twice, trailing)
	got := members(u)
	want := []int{1, 1, 2, 1}
	for i, n := range got {
		if len(u.Diagnostics(n)) != want[i] {
			t.Errorf("member %d: %d own diagnostics, want %d", i, len(u.Diagnostics(n)), want[i])
		}
	}
	if u.TextRangeWithMinutiae(got[0]) != textRange(2, 3) || u.TextRangeWithMinutiae(got[1]) != textRange(0, 3) {
		t.Errorf("ranges %v %v", u.TextRangeWithMinutiae(got[0]), u.TextRangeWithMinutiae(got[1]))
	}
}

func TestSlotsYieldsEverySlotOfAHeldNode(t *testing.T) {
	t.Parallel()
	b := NewBuilder("slots.bal", "[a]")
	open := b.Token(cst.OPEN_BRACKET_TOKEN, 0, 1, 0, 0)
	closeBracket := b.Token(cst.CLOSE_BRACKET_TOKEN, 2, 3, 0, 0)
	list := b.CreateListConstructorExpressionNode(open, b.List([]TransientNode{tok(b, 1, 2)}), closeBracket)
	var kinds []cst.SyntaxKind
	for slot := range b.Slots(list) {
		kinds = append(kinds, slot.Kind())
	}
	if !slices.Equal(kinds, []cst.SyntaxKind{cst.OPEN_BRACKET_TOKEN, cst.LIST, cst.CLOSE_BRACKET_TOKEN}) {
		t.Errorf("slots of a list constructor: %v", kinds)
	}
	kinds = nil
	for slot := range b.Slots(b.CreateMetadataNode(TransientNode{}, b.EmptyList())) {
		kinds = append(kinds, slot.Kind())
	}
	if !slices.Equal(kinds, []cst.SyntaxKind{cst.NONE, cst.LIST}) {
		t.Errorf("an absent slot must be yielded as the zero TransientNode: %v", kinds)
	}
	for range b.Slots(open) {
		t.Errorf("a token has no slots")
	}
	for range b.Slots(b.List([]TransientNode{open})) {
		t.Errorf("a list has no slots; ListAt reads its elements")
	}
}

// TestReplaceUpdatesEveryHolderOfASharedEntry checks Replace on a node the parser placed in two
// slots, which shares its stored descendants between both: each holder must take the replacement's
// ranges, or placing the root later moves the shared descendant.
func TestReplaceUpdatesEveryHolderOfASharedEntry(t *testing.T) {
	t.Parallel()
	source := "a b"
	b := NewBuilder("shared.bal", source)
	nameRef := b.CreateSimpleNameReferenceNode(b.MissingToken(cst.IDENTIFIER_TOKEN))
	arg := b.CreateNamedArgumentNode(nameRef, b.MissingToken(cst.EQUAL_TOKEN), nameRef)
	arg = b.WithTrailingSkipped(arg, b.Token(cst.IDENTIFIER_TOKEN, 2, 3, 1, 0), nil)
	u := finish(b, tok(b, 0, 1), arg)
	n := members(u)[1]
	if got := u.TextRangeWithMinutiae(n); got != textRange(1, 3) {
		t.Errorf("named argument full range %v, want {1 3}", got)
	}
	for slot := range u.Slots(n) {
		if slot.Kind() != cst.SIMPLE_NAME_REFERENCE {
			continue
		}
		if name := cst.GetSimpleNameReferenceName(u, slot); u.TextRange(name) != textRange(1, 1) {
			t.Errorf("shared identifier at %v, want {1 1}", u.TextRange(name))
		}
	}
	if _, err := cst.GenerateJSON(u, func(kind cst.SyntaxKind) string { return kind.String() }); err != nil {
		t.Fatal(err)
	}
}
