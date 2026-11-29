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

package nodebuilder

import (
	"testing"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

type recoveryPointCase struct {
	name    string
	source  string
	recover func(t *testing.T, n *nodeBuilder, root cst.Node) (ast.Node, cst.Node)
	check   func(ast.Node) bool
}

// TestRecoveryPointsProduceBadNodes checks recovery-point positions with strict ranges, which recovery corpus
// goldens do not expose. Bad identifier positions are absent from those goldens, so both ranges are checked for them.
func TestRecoveryPointsProduceBadNodes(t *testing.T) {
	t.Parallel()

	cases := []recoveryPointCase{
		{
			name:   "top-level",
			source: "// leading comment\nfunction f() returns int $ { return 1; }",
			recover: func(t *testing.T, n *nodeBuilder, root cst.Node) (ast.Node, cst.Node) {
				node := findNode(t, n.unit, root, cst.TypeFunctionDefinition)
				return n.transformTopLevel(node), node
			},
			check: func(node ast.Node) bool { _, ok := node.(*ast.BLangBadTopLevelNode); return ok },
		},
		{
			name:   "statement",
			source: "function f() {\n    break $;\n}",
			recover: func(t *testing.T, n *nodeBuilder, root cst.Node) (ast.Node, cst.Node) {
				node := findNode(t, n.unit, root, cst.TypeBreakStatementNode)
				return n.transformStatement(node), node
			},
			check: func(node ast.Node) bool { _, ok := node.(*ast.BLangBadStmt); return ok },
		},
		{
			name:   "expression",
			source: "function f() {\n    int x =\n        (1 + 2 $);\n}",
			recover: func(t *testing.T, n *nodeBuilder, root cst.Node) (ast.Node, cst.Node) {
				node := findNode(t, n.unit, root, cst.TypeBracedExpressionNode)
				return n.transformExpr(node), node
			},
			check: func(node ast.Node) bool { _, ok := node.(*ast.BLangBadExprOrAction); return ok },
		},
		{
			name:   "action or expression",
			source: "function f() {\n    int x =\n        (1 + 2 $);\n}",
			recover: func(t *testing.T, n *nodeBuilder, root cst.Node) (ast.Node, cst.Node) {
				node := findNode(t, n.unit, root, cst.TypeBracedExpressionNode)
				return n.transformActionOrExpr(node), node
			},
			check: func(node ast.Node) bool { _, ok := node.(*ast.BLangBadExprOrAction); return ok },
		},
		{
			name:   "type",
			source: "function f((int $) a) { }",
			recover: func(t *testing.T, n *nodeBuilder, root cst.Node) (ast.Node, cst.Node) {
				node := findNode(t, n.unit, root, cst.TypeParenthesisedTypeDescriptorNode)
				return n.transformType(node), node
			},
			check: func(node ast.Node) bool { _, ok := node.(*ast.BLangBadTypeNode); return ok },
		},
		{
			name:   "identifier",
			source: "function f() { int = 1; }",
			recover: func(t *testing.T, n *nodeBuilder, root cst.Node) (ast.Node, cst.Node) {
				token := cst.GetCaptureBindingPatternVariableName(n.unit, findNode(t, n.unit, root, cst.TypeCaptureBindingPatternNode))
				return n.transformIdentifier(token), token
			},
			check: func(node ast.Node) bool { _, ok := node.(*ast.BLangBadIdentifier); return ok },
		},
	}
	for _, testCase := range cases {
		ranges := map[string]bool{"strict": false}
		if testCase.name == "identifier" {
			ranges["recovered"] = true
		}
		for rangeName, withMinutiae := range ranges {
			t.Run(testCase.name+"/"+rangeName, func(t *testing.T) {
				t.Parallel()
				builder := newTestNodeBuilder(t, testCase.source, withMinutiae)
				bad, failing := testCase.recover(t, builder, builder.unit.Root())
				if bad == nil || !testCase.check(bad) {
					t.Fatalf("recovery point returned %T", bad)
				}
				if len(builder.cx.Diagnostics()) == 0 {
					t.Fatal("recovery point did not report the failure")
				}
				expected := builder.rangeOf(failing)
				assertLocationOffsets(t, bad.GetPosition(), expected.StartOffset, expected.EndOffset)
			})
		}
	}
}

func parseTestSourceWithContext(t *testing.T, source string) (*context.CompilerContext, *cst.Unit) {
	t.Helper()
	cx := context.NewCompilerContext(context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff))
	unit, err := parser.GetSyntaxTree(cx, "test.bal", source)
	if err != nil {
		t.Fatal(err)
	}
	return cx, unit
}

func newTestNodeBuilder(t *testing.T, source string, withMinutiae bool) *nodeBuilder {
	t.Helper()
	cx, unit := parseTestSourceWithContext(t, source)
	return newNodeBuilder(cx, cx.GetDefaultPackage(), unit, withMinutiae)
}

// findNode returns the first node of node type typ under root, in tree order.
func findNode(t *testing.T, u *cst.Unit, root cst.Node, typ cst.NodeType) cst.Node {
	t.Helper()
	found, ok := searchNode(u, root, typ)
	if !ok {
		t.Fatalf("no node of node type %d in the syntax tree", typ)
	}
	return found
}

func searchNode(u *cst.Unit, node cst.Node, typ cst.NodeType) (cst.Node, bool) {
	if !node.IsPresent() || node.IsToken() {
		return cst.Node{}, false
	}
	if cst.TypeOf(node.Kind()) == typ {
		return node, true
	}
	children := u.Slots(node)
	if node.IsList() {
		children = u.Elements(node)
	}
	for child := range children {
		if found, ok := searchNode(u, child, typ); ok {
			return found, true
		}
	}
	return cst.Node{}, false
}

func assertLocationOffsets(t *testing.T, location diagnostics.Location, start, end int) {
	t.Helper()
	if gotStart, gotEnd := location.StartOffset(), location.EndOffset(); gotStart != start || gotEnd != end {
		t.Fatalf("location = %d:%d, want %d:%d", gotStart, gotEnd, start, end)
	}
}
