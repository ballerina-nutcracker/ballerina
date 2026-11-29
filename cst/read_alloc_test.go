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

package cst_test

import (
	"os"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// sourceWithSyntaxErrors has a leading comment, a missing operand and a character the lexer
// cannot tokenize, so its tree has diagnostics, a missing token and a skipped token.
const sourceWithSyntaxErrors = "// a comment\nfunction f() {\n    int x = 1 + ;\n    int y = 2 $ 3;\n}\n"

func parseForReading(t *testing.T, name, content string) *cst.Unit {
	t.Helper()
	env := context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff)
	unit, err := parser.GetSyntaxTree(context.NewCompilerContext(env), name, content)
	if err != nil {
		t.Fatal(err)
	}
	return unit
}

// readNode reads everything a consumer can ask of a node, then does the same for its children.
func readNode(u *cst.Unit, n cst.Node) int {
	sum := int(n.Kind()) + int(cst.TypeOf(n.Kind()))
	if !n.IsPresent() {
		return sum
	}
	strict := u.TextRange(n)
	full := u.TextRangeWithMinutiae(n)
	sum += strict.StartOffset + strict.EndOffset + full.StartOffset + full.EndOffset + u.Position(n)
	if n.HasDiagnostics() {
		for _, diagnostic := range u.Diagnostics(n) {
			if diagnostic.HasRange() {
				sum += diagnostic.Range().StartOffset
			}
		}
		if site, ok := u.DeepestDiagnosticSite(n); ok {
			sum += int(site.Kind) + len(site.Diagnostics)
		}
	}
	switch {
	case n.IsToken():
		if n.IsMissing() {
			sum++
		}
		sum += len(u.Text(n))
	case n.IsList():
		for i := range u.Len(n) {
			sum += readNode(u, u.At(n, i))
		}
		for element := range u.Elements(n) {
			sum += int(element.Kind())
		}
		for element, separator := range u.Separated(n) {
			sum += int(element.Kind()) + int(separator.Kind())
		}
	default:
		for child := range u.Slots(n) {
			sum += readNode(u, child)
		}
	}
	return sum
}

func readUnit(u *cst.Unit) int {
	root := u.Root()
	sum := len(u.FileName()) + len(u.Source()) + readNode(u, root)
	for site := range u.DiagnosticSites(root) {
		sum += site.Range.StartOffset + len(site.Diagnostics)
	}
	sum += int(cst.GetModulePartImports(u, root).Kind())
	members := cst.GetModulePartMembers(u, root)
	for i := range u.Len(members) {
		sum += int(u.At(members, i).Kind())
	}
	sum += len(u.Text(cst.GetModulePartEofToken(u, root)))
	return sum
}

// TestReadingTheTreeDoesNotAllocate checks that no read of a syntax tree allocates: handles,
// kinds, ranges, token text, diagnostics, list and slot iteration and generated accessors.
// Unit.SourceText is the one exception, because it builds a string.
func TestReadingTheTreeDoesNotAllocate(t *testing.T) {
	inputs := map[string]string{"syntax-errors.bal": sourceWithSyntaxErrors}
	for _, path := range []string{
		"../corpus/bal/subset8/08-nested/bdd1-v.bal",
		"../corpus/bal/subset10/10-xml-navigation/lang-xml-api-v.bal",
	} {
		source, err := os.ReadFile(path)
		if err != nil {
			t.Fatal(err)
		}
		inputs[path] = string(source)
	}
	sink := 0
	for name, content := range inputs {
		unit := parseForReading(t, name, content)
		if name == "syntax-errors.bal" && !unit.Root().HasDiagnostics() {
			t.Fatalf("%s has no diagnostics, so the test does not read any", name)
		}
		allocs := testing.AllocsPerRun(5, func() { sink += readUnit(unit) })
		if allocs != 0 {
			t.Errorf("reading the syntax tree of %s allocates %.0f times, want 0", name, allocs)
		}
	}
	_ = sink
}
