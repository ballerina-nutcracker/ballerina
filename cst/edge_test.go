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
	"slices"
	"strings"
	"testing"
)

// The tests in this file check edges of the Unit and Builder contracts that the parser reaches
// rarely or not at all. They are Go tests because each is an API contract of the tree that no
// Ballerina program pins: a defect would show up, if at all, as an unrelated position difference.

// tok returns an identifier token for the word of source at [start, end), with no minutiae.
func tok(b *Builder, start, end int) TransientNode {
	return b.Token(IDENTIFIER_TOKEN, start, end, 0, 0)
}

// finish wraps members in a module part with a missing EOF token and finishes the unit.
func finish(b *Builder, members ...TransientNode) *Unit {
	return b.Finish(b.CreateModulePartNode(b.EmptyList(), b.List(members), b.MissingToken(EOF_TOKEN)))
}

func members(u *Unit) []Node {
	return slices.Collect(u.Elements(GetModulePartMembers(u, u.Root())))
}

func diagnosticCount(u *Unit, n Node) int {
	count := 0
	for site := range u.DiagnosticSites(n) {
		count += len(site.Diagnostics)
	}
	return count
}

// TestMinutiaeWidthsBeyondTheirFieldsAreKept checks that a token whose trailing minutiae do not fit
// the entry's 12-bit field keeps its full width, read back from the unit and from the builder.
func TestMinutiaeWidthsBeyondTheirFieldsAreKept(t *testing.T) {
	t.Parallel()
	const spaces = 5000
	source := "a" + strings.Repeat(" ", spaces) + "\nb"
	b := NewBuilder("wide.bal", source)
	a := b.Token(IDENTIFIER_TOKEN, 0, 1, 0, spaces+1)
	binary := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, a, b.MissingToken(PLUS_TOKEN), tok(b, spaces+2, spaces+3))
	if got := b.BinaryExpressionLhsExpr(binary).TrailingWidth(); got != spaces+1 {
		t.Errorf("held token: trailing width %d, want %d", got, spaces+1)
	}
	u := finish(b, binary)
	lhs := GetBinaryExpressionLhsExpr(u, members(u)[0])
	if got, want := u.TextRangeWithMinutiae(lhs), (TextRange{0, spaces + 2}); got != want {
		t.Errorf("TextRangeWithMinutiae = %v, want %v", got, want)
	}
	if got, want := u.SourceText(lhs), source[:spaces+2]; got != want {
		t.Errorf("SourceText has %d bytes, want %d", len(got), len(want))
	}
}

// TestHeldTokenWidthIsItsTextWidth checks TransientNode.Width: the width of the text, without minutiae,
// and 0 for a token that covers no source byte.
func TestHeldTokenWidthIsItsTextWidth(t *testing.T) {
	t.Parallel()
	b := NewBuilder("width.bal", "  abc ")
	if got := b.Token(IDENTIFIER_TOKEN, 2, 5, 2, 1).Width(); got != 3 {
		t.Errorf("Width = %d, want 3", got)
	}
	if got := b.MissingToken(IDENTIFIER_TOKEN).Width(); got != 0 {
		t.Errorf("missing token: Width = %d, want 0", got)
	}
}

// TestReadsOfAbsentNodesAreEmpty checks that every read of the zero Node or TransientNode returns the
// zero value: an absent child reads as nothing, not as entry 0.
func TestReadsOfAbsentNodesAreEmpty(t *testing.T) {
	t.Parallel()
	b := NewBuilder("absent.bal", "a")
	if got := b.Text(TransientNode{}); got != "" {
		t.Errorf("Builder.Text = %q", got)
	}
	if got := b.SourceText(TransientNode{}); got != "" {
		t.Errorf("Builder.SourceText = %q", got)
	}
	u := finish(b, tok(b, 0, 1))
	var absent Node
	if got := u.Text(absent); got != "" {
		t.Errorf("Text = %q", got)
	}
	if got := u.TextRange(absent); got != (TextRange{}) {
		t.Errorf("TextRange = %v", got)
	}
	if got := u.TextRangeWithMinutiae(absent); got != (TextRange{}) {
		t.Errorf("TextRangeWithMinutiae = %v", got)
	}
	if got := u.SourceText(absent); got != "" {
		t.Errorf("SourceText = %q", got)
	}
	if got := u.Len(absent); got != 0 {
		t.Errorf("Len = %d", got)
	}
	if got := slices.Collect(u.Slots(absent)); len(got) != 0 {
		t.Errorf("Slots yields %d nodes", len(got))
	}
	if _, ok := u.DeepestDiagnosticSite(absent); ok {
		t.Error("DeepestDiagnosticSite finds a site")
	}
}

// TestIteratorsStopWhenTheLoopBreaks checks that Slots and DiagnosticSites stop yielding once the
// range loop over them breaks.
func TestIteratorsStopWhenTheLoopBreaks(t *testing.T) {
	t.Parallel()
	source := "a+b c"
	b := NewBuilder("break.bal", source)
	lhs := b.AddDiagnostic(tok(b, 0, 1), testCode{})
	rhs := b.AddDiagnostic(tok(b, 2, 3), testCode{})
	binary := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, lhs, b.Token(PLUS_TOKEN, 1, 2, 0, 0), rhs)
	other := b.AddDiagnostic(tok(b, 4, 5), testCode{})
	u := finish(b, binary, other)
	for _, root := range []Node{members(u)[0], u.Root()} {
		visited := 0
		for range u.DiagnosticSites(root) {
			visited++
			break
		}
		if visited != 1 {
			t.Errorf("DiagnosticSites(%v) yielded %d sites after the break", root.Kind(), visited)
		}
	}
	host := b2skippedSites(t)
	visited := 0
	for range host.u.DiagnosticSites(host.n) {
		visited++
		break
	}
	if visited != 1 {
		t.Errorf("DiagnosticSites of a token yielded %d sites after the break", visited)
	}
	visited = 0
	for range u.Slots(members(u)[0]) {
		visited++
		break
	}
	if visited != 1 {
		t.Errorf("Slots yielded %d slots after the break", visited)
	}
}

// TestWithoutDiagnosticsOnANodeKeepsItsDescendants checks that dropping a node's own diagnostics
// keeps the diagnostic flag its descendants give it.
func TestWithoutDiagnosticsOnANodeKeepsItsDescendants(t *testing.T) {
	t.Parallel()
	b := NewBuilder("node.bal", "a+b")
	lhs := b.AddDiagnostic(tok(b, 0, 1), testCode{})
	binary := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, lhs, b.Token(PLUS_TOKEN, 1, 2, 0, 0), tok(b, 2, 3))
	binary = b.AddDiagnostic(binary, testCode{})
	binary = b.WithoutDiagnostics(binary)
	if !binary.HasDiagnostics() {
		t.Fatal("the node lost the diagnostic flag of its child")
	}
	u := finish(b, binary)
	if got := diagnosticCount(u, members(u)[0]); got != 1 {
		t.Errorf("%d diagnostics under the node, want only the child's", got)
	}
}

// TestReplaceOutsideRootReturnsRoot checks that Replace returns root unchanged when target is not
// one of its descendants.
func TestReplaceOutsideRootReturnsRoot(t *testing.T) {
	t.Parallel()
	b := NewBuilder("outside.bal", "a+b c")
	binary := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, tok(b, 0, 1), b.Token(PLUS_TOKEN, 1, 2, 0, 0), tok(b, 2, 3))
	other := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, tok(b, 4, 5), b.MissingToken(PLUS_TOKEN), b.MissingToken(IDENTIFIER_TOKEN))
	target := b.BinaryExpressionLhsExpr(other)
	if got := b.Replace(binary, target, b.MissingToken(IDENTIFIER_TOKEN)); got != binary {
		t.Errorf("Replace changed a root that does not hold the target")
	}
	u := finish(b, binary, other)
	if got := u.Text(GetBinaryExpressionLhsExpr(u, members(u)[1])); got != "c" {
		t.Errorf("the target outside root was overwritten: its text is %q", got)
	}
}

// TestReplaceByAMissingTokenEmptiesTheRange checks that replacing the only child that covers
// source bytes leaves the holder with an empty range at the position the child had, and that the
// holder keeps the diagnostic flag of the replaced child.
func TestReplaceByAMissingTokenEmptiesTheRange(t *testing.T) {
	t.Parallel()
	b := NewBuilder("empty.bal", "x a")
	lhs := b.AddDiagnostic(tok(b, 2, 3), testCode{})
	binary := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, lhs, b.MissingToken(PLUS_TOKEN), b.MissingToken(IDENTIFIER_TOKEN))
	binary = b.Replace(binary, b.BinaryExpressionLhsExpr(binary), b.MissingToken(IDENTIFIER_TOKEN))
	if got := b.TextRange(binary); got != (TextRange{}) {
		t.Errorf("held node: TextRange = %v, want empty", got)
	}
	u := finish(b, tok(b, 0, 1), binary)
	node := members(u)[1]
	if got, want := u.TextRange(node), (TextRange{1, 1}); got != want {
		t.Errorf("TextRange = %v, want %v", got, want)
	}
	if !node.HasDiagnostics() {
		t.Error("the holder lost the diagnostic flag of the replaced child")
	}
	if _, ok := u.DeepestDiagnosticSite(node); ok {
		t.Error("DeepestDiagnosticSite finds a site, but no diagnostic is left under the node")
	}
}

// TestWithLeadingOfGivesAMissingTokenAPosition checks that a missing token that takes the leading
// minutiae of a discarded token sits right after those minutiae.
func TestWithLeadingOfGivesAMissingTokenAPosition(t *testing.T) {
	t.Parallel()
	b := NewBuilder("seed.bal", "  `")
	from := b.Token(BACKTICK_TOKEN, 2, 3, 2, 0)
	token := b.WithLeadingOf(b.MissingToken(IDENTIFIER_TOKEN), from)
	if got := token.LeadingWidth(); got != 2 {
		t.Errorf("LeadingWidth = %d, want 2", got)
	}
	u := finish(b, token)
	if got, want := u.TextRangeWithMinutiae(members(u)[0]), (TextRange{0, 2}); got != want {
		t.Errorf("TextRangeWithMinutiae = %v, want %v", got, want)
	}
}

type unitNode struct {
	u *Unit
	n Node
}

// b2skippedSites returns a token without diagnostics of its own and two skipped tokens that have
// one each, so that DiagnosticSites yields two sites for the token alone, both skipped tokens.
func b2skippedSites(t *testing.T) unitNode {
	t.Helper()
	b := NewBuilder("skipped.bal", "$ % a")
	host := b.WithLeadingSkipped(tok(b, 4, 5), b.Token(INVALID_TOKEN, 2, 3, 0, 1), testCode{})
	host = b.WithLeadingSkipped(host, b.Token(INVALID_TOKEN, 0, 1, 0, 1), testCode{})
	u := finish(b, host)
	n := members(u)[0]
	if got := diagnosticCount(u, n); got != 2 {
		t.Fatalf("the token has %d diagnostics, want 2", got)
	}
	return unitNode{u, n}
}

// TestMergeOfMissingTokensCoversNothing checks that merging two missing tokens gives a token that
// covers no source byte, positioned where its parent puts it.
func TestMergeOfMissingTokensCoversNothing(t *testing.T) {
	t.Parallel()
	b := NewBuilder("merge.bal", "a")
	merged := b.Merge(DOUBLE_GT_TOKEN, b.MissingToken(GT_TOKEN), b.MissingToken(GT_TOKEN))
	if got := merged.Width(); got != 0 {
		t.Errorf("Width = %d, want 0", got)
	}
	u := finish(b, tok(b, 0, 1), merged)
	if got, want := u.TextRangeWithMinutiae(members(u)[1]), (TextRange{1, 1}); got != want {
		t.Errorf("TextRangeWithMinutiae = %v, want %v", got, want)
	}
}

// TestReplaceByANodeWithDiagnosticsKeepsThem checks that a replacement with its own diagnostic,
// stored at an entry before others that have diagnostics, keeps that diagnostic in the unit.
func TestReplaceByANodeWithDiagnosticsKeepsThem(t *testing.T) {
	t.Parallel()
	b := NewBuilder("rows.bal", "a+b c")
	binary := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, tok(b, 0, 1), b.Token(PLUS_TOKEN, 1, 2, 0, 0), tok(b, 2, 3))
	later := b.AddDiagnostic(tok(b, 4, 5), testCode{})
	later = b.CreateBinaryExpressionNode(BINARY_EXPRESSION, later, b.MissingToken(PLUS_TOKEN), b.MissingToken(IDENTIFIER_TOKEN))
	binary = b.Replace(binary, b.BinaryExpressionLhsExpr(binary), b.AddDiagnostic(tok(b, 0, 1), testCode{}))
	u := finish(b, binary, later)
	if got := diagnosticCount(u, members(u)[0]); got != 1 {
		t.Errorf("the replaced node has %d diagnostics, want 1", got)
	}
	if got := diagnosticCount(u, members(u)[1]); got != 1 {
		t.Errorf("the later node has %d diagnostics, want 1", got)
	}
}
