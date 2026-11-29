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

package parser

import (
	"slices"

	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/st"
)

// ConvertLegacySyntaxTree converts a pointer-based syntax tree into a flat one. Token offsets
// are the running sum of the legacy widths, so every position equals the legacy one, drift
// included; source-text tokens keep their legacy text.
//
//funcusage:test-hook the comparison test parses through the legacy path until slice 4
//shallow:allow the exported entry for tests; production code calls the unexported implementation
func ConvertLegacySyntaxTree(tree *st.SyntaxTree) *cst.Unit {
	return convertLegacySyntaxTree(tree)
}

func convertLegacySyntaxTree(tree *st.SyntaxTree) *cst.Unit {
	c := legacyConverter{b: cst.NewBuilder(tree.FilePath(), tree.TextDocument().String())}
	return c.b.Finish(c.convert(tree.RootNode.InternalNode()))
}

type legacyConverter struct {
	b *cst.Builder
	// offset is the full end of the last converted token.
	offset int
}

func (c *legacyConverter) convert(n st.STNode) cst.TransientNode {
	if n == nil {
		return cst.TransientNode{}
	}
	if token, ok := n.(st.STToken); ok {
		return c.token(token)
	}
	position := c.offset
	var converted cst.TransientNode
	if list, ok := n.(*st.STNodeList); ok {
		if list.Size() == 0 {
			converted = c.b.EmptyList()
		} else {
			elements := make([]cst.TransientNode, list.Size())
			for i := range elements {
				elements[i] = c.convert(list.Get(i))
			}
			converted = c.b.List(elements)
		}
	} else {
		var slots [legacyMaxSlots]cst.TransientNode
		for i := range n.BucketCount() {
			slots[i] = c.convert(n.ChildInBucket(i))
		}
		var ok bool
		if converted, ok = createLegacyNode(c.b, n.Kind(), &slots); !ok {
			// Only a node the parser built after reporting an internal error has a kind with no
			// node type; it becomes an absent child.
			return cst.TransientNode{}
		}
	}
	return c.addDiagnostics(converted, n, position)
}

// token converts a token. Skipped tokens in its minutiae become skipped-token records; the
// rest of its minutiae becomes its minutiae widths.
func (c *legacyConverter) token(t st.STToken) cst.TransientNode {
	position := c.offset
	leading, leadingSkipped := c.minutiae(t.LeadingMinutiae())
	start := c.offset
	c.offset += int(t.Width())
	end := c.offset
	trailing, trailingSkipped := c.minutiae(t.TrailingMinutiae())
	token := c.b.LegacyToken(t.Kind(), t.Text(), t.IsMissing(), start, end,
		leading-skippedWidth(leadingSkipped), trailing-skippedWidth(trailingSkipped))
	token = c.addDiagnostics(token, t, position)
	for _, skipped := range slices.Backward(leadingSkipped) {
		token = c.b.WithLeadingSkipped(token, c.skippedToken(skipped), nil)
	}
	for _, skipped := range trailingSkipped {
		token = c.b.WithTrailingSkipped(token, c.skippedToken(skipped), nil)
	}
	return token
}

// legacySkipped is a token held by an invalid-node minutia, at its source offset.
type legacySkipped struct {
	token  st.STToken
	offset int
}

func skippedWidth(skipped []legacySkipped) int {
	width := 0
	for _, s := range skipped {
		width += int(s.token.Width())
	}
	return width
}

// minutiae advances over a minutiae list and returns its width and its skipped tokens.
func (c *legacyConverter) minutiae(list st.STNode) (int, []legacySkipped) {
	start := c.offset
	var skipped []legacySkipped
	minutiae := list.(*st.STNodeList)
	for i := range minutiae.Size() {
		minutia := minutiae.Get(i)
		if invalid, ok := minutia.(*st.STInvalidNodeMinutiae); ok {
			// An invalid-node minutia holds one skipped token without minutiae.
			token := invalid.InvalidNode().ChildInBucket(0).(st.STToken)
			skipped = append(skipped, legacySkipped{token: token, offset: c.offset})
		}
		c.offset += int(minutia.Width())
	}
	return c.offset - start, skipped
}

func (c *legacyConverter) skippedToken(s legacySkipped) cst.TransientNode {
	end := s.offset + int(s.token.Width())
	token := c.b.LegacyToken(s.token.Kind(), s.token.Text(), s.token.IsMissing(), s.offset, end, 0, 0)
	return c.addDiagnostics(token, s.token, s.offset)
}

// addDiagnostics copies the own diagnostics of legacy node n, whose full start is position, to
// converted. A node argument found under n becomes the diagnostic's range, as
// st.STNodeDiagnostic.TextRange finds it; other node arguments are dropped.
func (c *legacyConverter) addDiagnostics(converted cst.TransientNode, n st.STNode, position int) cst.TransientNode {
	for _, diagnostic := range n.Diagnostics() {
		var args []any
		hasRange := false
		for _, arg := range diagnostic.Args() {
			target, isNode := arg.(st.STNode)
			if !isNode {
				args = append(args, arg)
				continue
			}
			if hasRange {
				continue
			}
			if targetPosition, found := findLegacyNode(n, position, target); found {
				start := targetPosition + int(target.WidthWithLeadingMinutiae()) - int(target.Width())
				args = append(args, c.b.Token(target.Kind(), start, start+int(target.Width()), 0, 0))
				hasRange = true
			}
		}
		converted = c.b.AddDiagnostic(converted, diagnostic.DiagnosticCode(), args...)
	}
	return converted
}

// findLegacyNode returns the full start of target under node, whose full start is position,
// visiting minutiae and skipped nodes as st.STNodeDiagnostic.TextRange does.
func findLegacyNode(node st.STNode, position int, target st.STNode) (int, bool) {
	if node == nil {
		return 0, false
	}
	if node == target {
		return position, true
	}
	if token, ok := node.(st.STToken); ok {
		if found, ok := findLegacyNode(token.LeadingMinutiae(), position, target); ok {
			return found, true
		}
		return findLegacyNode(token.TrailingMinutiae(), position+int(token.WidthWithLeadingMinutiae()), target)
	}
	var children []st.STNode
	switch n := node.(type) {
	case *st.STNodeList:
		children = n.ChildBuckets()
	case *st.STInvalidNodeMinutiae:
		children = []st.STNode{n.InvalidNode()}
	case *st.STMinutiae:
		return 0, false
	default:
		children = n.ChildBuckets()
	}
	for _, child := range children {
		if child == nil {
			continue
		}
		if found, ok := findLegacyNode(child, position, target); ok {
			return found, true
		}
		position += int(child.WidthWithMinutiae())
	}
	return 0, false
}
