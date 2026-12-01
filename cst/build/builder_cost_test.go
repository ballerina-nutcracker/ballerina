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
	"strings"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
)

// The tests in this file bound the work of Builder edits the parser repeats on one node, by the
// records they create rather than by time: the lexer adds one diagnostic per invalid character to
// the next token, error recovery attaches skipped tokens to one token one at a time, and the
// parser reads and replaces down the left spine of a union of n members (D17).

// TestDiagnosticsAddedToOneTokenCostOneRecordEach checks that each AddDiagnostic adds one pending
// record, however many the node has, and that a value held before the additions keeps only its own.
func TestDiagnosticsAddedToOneTokenCostOneRecordEach(t *testing.T) {
	t.Parallel()
	for _, n := range []int{500, 1000} {
		b := NewBuilder("diags.bal", "a")
		token := b.AddDiagnostic(b.Token(cst.IDENTIFIER_TOKEN, 0, 1, 0, 0), testCode{})
		held := token
		for range n - 1 {
			token = b.AddDiagnostic(token, testCode{})
		}
		if got := len(b.pendingDiags); got != n {
			t.Errorf("%d diagnostics on one token made %d pending records, want %d", n, got, n)
		}
		u := finish(b, held, token)
		got := members(u)
		if len(u.Diagnostics(got[0])) != 1 || len(u.Diagnostics(got[1])) != n {
			t.Errorf("held value has %d diagnostics, want 1; final value has %d, want %d",
				len(u.Diagnostics(got[0])), len(u.Diagnostics(got[1])), n)
		}
	}
}

// skippedRecords attaches n skipped tokens to one token, one at a time, on the leading or the
// trailing side. It checks that the finished token's source text is the whole source, in order,
// and returns the pending records the attachments took and the source text of the value held
// after the first attachment.
func skippedRecords(t *testing.T, n int, trailing bool) (records int, heldText string) {
	t.Helper()
	var source string
	var b *Builder
	var host, held TransientNode
	if trailing {
		source = "h " + strings.Repeat("a ", n)
		b = NewBuilder("trailing.bal", source)
		host = b.Token(cst.IDENTIFIER_TOKEN, 0, 1, 0, 1)
		for i := range n {
			host = b.WithTrailingSkipped(host, b.Token(cst.IDENTIFIER_TOKEN, 2+2*i, 3+2*i, 0, 1), nil)
			if i == 0 {
				held = host
			}
		}
	} else {
		source = strings.Repeat("a ", n) + "h"
		b = NewBuilder("leading.bal", source)
		host = b.Token(cst.IDENTIFIER_TOKEN, 2*n, 2*n+1, 0, 0)
		for i := n - 1; i >= 0; i-- {
			host = b.WithLeadingSkipped(host, b.Token(cst.IDENTIFIER_TOKEN, 2*i, 2*i+1, 0, 1), nil)
			if i == n-1 {
				held = host
			}
		}
	}
	records = len(b.pendingSkipped)
	u := finish(b, held, host)
	got := members(u)
	if text := u.SourceText(got[1]); text != source {
		t.Errorf("trailing=%v: source text of the token with its skipped tokens %q, want %q", trailing, text, source)
	}
	return records, u.SourceText(got[0])
}

// TestSkippedTokensAttachedToOneTokenGrowLinearly checks that attaching skipped tokens to one
// side of a token one at a time takes records in proportion to their number, that the result
// keeps them in source order, and that a value held after the first attachment keeps only it.
func TestSkippedTokensAttachedToOneTokenGrowLinearly(t *testing.T) {
	t.Parallel()
	for _, trailing := range []bool{false, true} {
		small, heldText := skippedRecords(t, 500, trailing)
		large, _ := skippedRecords(t, 1000, trailing)
		if large > 2*small {
			t.Errorf("trailing=%v: 500 attachments took %d records and 1000 took %d, more than twice as many",
				trailing, small, large)
		}
		want := "h a "
		if !trailing {
			want = "a h"
		}
		if heldText != want {
			t.Errorf("trailing=%v: value held after the first attachment has source text %q, want %q", trailing, heldText, want)
		}
	}
}

// leftSpine builds a left-deep chain of depth binary expressions over the tokens of source, one
// identifier at every even offset, and returns it.
func leftSpine(b *Builder, depth int) TransientNode {
	n := tok(b, 0, 1)
	for i := 1; i <= depth; i++ {
		n = b.CreateBinaryExpressionNode(cst.BINARY_EXPRESSION, n, b.MissingToken(cst.PIPE_TOKEN), tok(b, 2*i, 2*i+1))
	}
	return n
}

// TestReadingAStoredNodeDoesNotDescendToItsTokens checks that a read of a stored node takes its
// full range from what was stored with it: a read that descended to the first and last tokens
// would make each read on the left spine of a union of n members cost O(n). The test changes
// the stored minutiae of the spine's first token behind the builder's back, which a read that
// descends would see.
func TestReadingAStoredNodeDoesNotDescendToItsTokens(t *testing.T) {
	t.Parallel()
	const depth = 50
	b := NewBuilder("spine.bal", strings.Repeat("a ", depth+1))
	root := leftSpine(b, depth)
	lhs := b.BinaryExpressionLhsExpr(root)
	first := b.firstToken(root)
	b.entries[first.id-1].A = 7 << raw.TrailingBits
	if got := b.BinaryExpressionLhsExpr(root); got.fullStart != lhs.fullStart {
		t.Errorf("a read of the stored left operand descended to its first token: full start %d, want %d",
			got.fullStart, lhs.fullStart)
	}
}

// TestReplaceDeepInASpineUpdatesEveryHolder checks that the full ranges stored with the holders
// of a replaced token are updated, so that later reads see the replacement's minutiae.
func TestReplaceDeepInASpineUpdatesEveryHolder(t *testing.T) {
	t.Parallel()
	const depth = 20
	source := "  " + strings.Repeat("a ", depth+1)
	b := NewBuilder("spine.bal", source)
	n := b.Token(cst.IDENTIFIER_TOKEN, 2, 3, 0, 0)
	for i := 1; i <= depth; i++ {
		n = b.CreateBinaryExpressionNode(cst.BINARY_EXPRESSION, n, b.MissingToken(cst.PIPE_TOKEN), b.Token(cst.IDENTIFIER_TOKEN, 2+2*i, 3+2*i, 0, 0))
	}
	first := b.firstToken(n)
	n = b.Replace(n, first, b.Token(cst.IDENTIFIER_TOKEN, 2, 3, 2, 0))
	for held := n; held.kind == cst.BINARY_EXPRESSION; held = b.BinaryExpressionLhsExpr(held) {
		if held.fullStart != 0 || held.start != 2 {
			t.Fatalf("holder at depth: full start %d and start %d, want 0 and 2", held.fullStart, held.start)
		}
	}
	u := finish(b, n)
	if got := u.TextRangeWithMinutiae(members(u)[0]); got.StartOffset != 0 {
		t.Errorf("finished full range %v, want it to start at 0", got)
	}
}
