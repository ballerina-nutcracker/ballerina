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
// the entry's 12-bit field keeps its full width.
func TestMinutiaeWidthsBeyondTheirFieldsAreKept(t *testing.T) {
	t.Parallel()
	const spaces = 5000
	source := "a" + strings.Repeat(" ", spaces) + "\nb"
	b := NewBuilder("wide.bal", source)
	a := b.Token(IDENTIFIER_TOKEN, 0, 1, 0, spaces+1)
	binary := b.CreateBinaryExpressionNode(BINARY_EXPRESSION, a, b.MissingToken(PLUS_TOKEN), tok(b, spaces+2, spaces+3))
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
