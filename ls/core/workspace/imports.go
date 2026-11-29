// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
// WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the
// License for the specific language governing permissions and limitations
// under the License.

package workspace

import (
	"strings"

	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

type importKey struct {
	org    string
	module string
}

func parseImportSet(content string) (map[importKey]struct{}, bool) {
	env := context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff)
	tree, err := parser.GetSyntaxTree(context.NewCompilerContext(env), "import-set", content)
	if err != nil || tree == nil {
		return nil, false
	}
	return importSet(tree), true
}

func importSet(unit *cst.Unit) map[importKey]struct{} {
	set := make(map[importKey]struct{})
	imports := cst.GetModulePartImports(unit, unit.Root())
	for decl := range unit.Elements(imports) {
		if decl.HasDiagnostics() {
			continue
		}
		set[importKeyOf(unit, decl)] = struct{}{}
	}
	return set
}

func importKeyOf(unit *cst.Unit, decl cst.Node) importKey {
	var key importKey
	if org := cst.GetImportDeclarationOrgName(unit, decl); org.IsPresent() {
		if orgName := cst.GetImportOrgNameOrgName(unit, org); orgName.IsPresent() {
			key.org = unquoted(unit.Text(orgName))
		}
	}
	var parts []string
	for ident := range unit.Elements(cst.GetImportDeclarationModuleName(unit, decl)) {
		// The dots between the identifiers are elements of the list too.
		if ident.Kind() == cst.IDENTIFIER_TOKEN {
			parts = append(parts, unquoted(unit.Text(ident)))
		}
	}
	key.module = strings.Join(parts, ".")
	return key
}

func unquoted(text string) string {
	return strings.TrimPrefix(text, "'")
}

func sameImportSet(a, b map[importKey]struct{}) bool {
	if len(a) != len(b) {
		return false
	}
	for key := range a {
		if _, ok := b[key]; !ok {
			return false
		}
	}
	return true
}
