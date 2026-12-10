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

package main

import (
	"slices"
	"strings"
	"testing"
)

func attrs(names ...string) []Attribute {
	var result []Attribute
	for _, name := range names {
		result = append(result, Attribute{Name: name})
	}
	return result
}

// TestCSTNodes checks the node table cstNodes derives for the cst template.
// It is a Go test because tree-gen is developer tooling that no Ballerina program reaches.
func TestCSTNodes(t *testing.T) {
	t.Parallel()
	nodes := []NodeDef{
		{Name: "Expr", IsAbstract: true},
		{Name: "IfNode", Kind: "IF", Attributes: attrs("keyword", "type")},
		{Name: "Literal", Kinds: []string{"A", "B"}, Constructor: "CreateLiteralNode", Attributes: attrs("token")},
		{Name: "FieldBindingPatternFullNode", Kind: "FIELD_BINDING_PATTERN", Attributes: attrs("name", "colon", "pattern")},
		{Name: "FieldBindingPatternVarnameNode", Kind: "FIELD_BINDING_PATTERN", Attributes: attrs("name")},
		{Name: "AmbiguousNode", Kinds: []string{"C"}, ParserOnly: true, Attributes: attrs("start")},
	}
	got, err := cstNodes(nodes)
	if err != nil {
		t.Fatal(err)
	}
	if len(got) != 5 {
		t.Fatalf("got %d nodes, want 5 (abstract nodes are left out)", len(got))
	}
	if !got[4].ParserOnly || got[0].ParserOnly {
		t.Errorf("parserOnly is not carried to the node table: %+v %+v", got[0], got[4])
	}
	ifNode := got[0]
	if ifNode.Short != "If" || ifNode.TypeConst != "TypeIfNode" || ifNode.Constructor != "CreateIfNode" ||
		!slices.Equal(ifNode.Kinds, []string{"IF"}) || ifNode.Params[1].Name != "typeNode" || ifNode.Attributes[1].Name != "Type" {
		t.Errorf("IfNode = %+v", ifNode)
	}
	literal := got[1]
	if literal.Kind != "" || literal.Constructor != "CreateLiteralNode" || !slices.Equal(literal.Kinds, []string{"A", "B"}) {
		t.Errorf("Literal = %+v", literal)
	}
	varname := got[3]
	if varname.OwnType || varname.TypeConst != "TypeFieldBindingPatternFullNode" {
		t.Errorf("the short field binding pattern must use the full node's type: %+v", varname)
	}
}

// TestCSTNodesRejects checks that cstNodes rejects node definitions the flat tree cannot encode.
// It is a Go test because tree-gen is developer tooling that no Ballerina program reaches.
func TestCSTNodesRejects(t *testing.T) {
	t.Parallel()
	tests := []struct {
		name  string
		nodes []NodeDef
		want  string
	}{
		{"kind claimed twice", []NodeDef{{Name: "A", Kind: "K"}, {Name: "B", Kinds: []string{"K"}}}, "claimed by A and B"},
		{"no kind", []NodeDef{{Name: "A"}}, "no kind"},
		{"kind and kinds", []NodeDef{{Name: "A", Kind: "K", Kinds: []string{"K"}}}, "both kind and kinds"},
		{"too many slots", []NodeDef{{Name: "A", Kind: "K", Attributes: attrs("a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l")}}, "12 slots"},
		{"short form not a prefix", []NodeDef{
			{Name: "FieldBindingPatternFullNode", Kind: "FIELD_BINDING_PATTERN", Attributes: attrs("name", "colon")},
			{Name: "FieldBindingPatternVarnameNode", Kind: "FIELD_BINDING_PATTERN", Attributes: attrs("other")},
		}, "leading slots"},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			_, err := cstNodes(tc.nodes)
			if err == nil || !strings.Contains(err.Error(), tc.want) {
				t.Fatalf("error %v does not contain %q", err, tc.want)
			}
		})
	}
}

// TestCSTCLI runs tree-gen on cst templates.
// It is a Go test because tree-gen is developer tooling that no Ballerina program reaches.
func TestCSTCLI(t *testing.T) {
	t.Parallel()
	cli := newTreeGenCLI(t, moduleDir(t))
	tests := []cliCase{
		{
			name: "cst output is formatted",
			files: map[string]string{
				"nodes.json":  `[{"name":"IfNode","kind":"IF","attributes":[{"name":"keyword"}]}]`,
				"t.tmpl":      "package p\n{{range .CSTNodes}}const   {{.TypeConst}}={{len .Attributes}}{{end}}\n",
				"want/gen.go": "package p\n\nconst TypeIfNode = 1\n",
			},
			args:      []string{"-config", "@nodes.json", "-template", "@t.tmpl", "-output", "@gen.go"},
			wantFiles: map[string]string{"gen.go": "@want/gen.go"},
		},
		{
			name: "cst output that is not Go fails",
			files: map[string]string{
				"nodes.json": `[]`,
				"t.tmpl":     "not go",
			},
			args:            []string{"-config", "@nodes.json", "-template", "@t.tmpl", "-output", "@gen.go"},
			wantErrContains: "formatting output",
		},
		{
			name: "cst rejects a kind claimed twice",
			files: map[string]string{
				"nodes.json": `[{"name":"A","kind":"K"},{"name":"B","kind":"K"}]`,
				"t.tmpl":     "package p",
			},
			args:            []string{"-config", "@nodes.json", "-template", "@t.tmpl", "-output", "@gen.go"},
			wantErrContains: "claimed by A and B",
		},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			runCLICase(t, cli, tc)
		})
	}
}
