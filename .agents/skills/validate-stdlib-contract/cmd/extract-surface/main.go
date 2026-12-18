// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
//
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

// extract-surface dumps every public declaration of a Ballerina .bal source
// tree as a sorted, stable text listing of caller-observable signatures.
// It is a helper for the validate-stdlib-contract skill: run it on a
// jBallerina package's ballerina/ directory and on the matching
// lib/stdlibs/ballerina/<name>/0.0.1/go1.27/ directory, then diff the dumps.
//
// Usage: go run ./.agents/skills/validate-stdlib-contract/cmd/extract-surface <dir>
package main

import (
	"fmt"
	"io/fs"
	"os"
	"path/filepath"
	"sort"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

var skipDirs = map[string]bool{"tests": true, "build": true, "target": true}

type symbol struct {
	kind string
	name string
	body []string
}

// extractor holds the current file's syntax tree and source, so node source text can be recovered
// by TextRange slicing.
type extractor struct {
	u   *cst.Unit
	src string
}

func main() {
	if len(os.Args) != 2 {
		fmt.Fprintln(os.Stderr, "usage: extract-surface <dir-with-bal-files>")
		os.Exit(2)
	}
	files, err := collectBalFiles(os.Args[1])
	if err != nil {
		fmt.Fprintln(os.Stderr, "error:", err)
		os.Exit(2)
	}
	env := context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff)
	var syms []symbol
	failed := 0
	for _, f := range files {
		fileSyms, ok := extractFile(env, f)
		if !ok {
			failed++
		}
		syms = append(syms, fileSyms...)
	}
	printSorted(syms)
	if failed > 0 {
		fmt.Fprintf(os.Stderr, "warning: %d file(s) failed to parse — review them by hand\n", failed)
		os.Exit(1)
	}
}

func collectBalFiles(root string) ([]string, error) {
	var files []string
	err := filepath.WalkDir(root, func(p string, d fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if d.IsDir() {
			name := d.Name()
			if p != root && (skipDirs[name] || strings.HasPrefix(name, ".")) {
				return filepath.SkipDir
			}
			return nil
		}
		if filepath.Ext(p) == ".bal" {
			files = append(files, p)
		}
		return nil
	})
	sort.Strings(files)
	return files, err
}

func extractFile(env *context.CompilerEnvironment, path string) ([]symbol, bool) {
	content, err := os.ReadFile(path)
	if err != nil {
		fmt.Fprintf(os.Stderr, "warning: %s: %v\n", path, err)
		return nil, false
	}
	cx := context.NewCompilerContext(env)
	unit, err := parser.GetSyntaxTree(cx, path, string(content))
	if err != nil || unit == nil {
		fmt.Fprintf(os.Stderr, "warning: %s: parse failed: %v\n", path, err)
		return nil, false
	}
	if cx.HasErrors() {
		fmt.Fprintf(os.Stderr, "warning: %s: has syntax diagnostics; extraction may be incomplete\n", path)
	}
	ex := &extractor{u: unit, src: string(content)}
	var syms []symbol
	for m := range unit.Elements(cst.GetModulePartMembers(unit, unit.Root())) {
		if s, found := ex.member(m); found {
			syms = append(syms, s)
		}
	}
	return syms, !cx.HasErrors()
}

func (ex *extractor) text(n cst.Node) string {
	if !n.IsPresent() {
		return ""
	}
	r := ex.u.TextRange(n)
	if r.StartOffset < 0 || r.EndOffset > len(ex.src) || r.StartOffset > r.EndOffset {
		return ""
	}
	return norm(ex.src[r.StartOffset:r.EndOffset])
}

func (ex *extractor) member(m cst.Node) (symbol, bool) {
	switch d := m; cst.TypeOf(d.Kind()) {
	case cst.TypeFunctionDefinition:
		quals := ex.qualTexts(cst.GetFunctionDefinitionQualifierList(ex.u, d))
		if !contains(quals, "public") {
			return symbol{}, false
		}
		name := ex.u.Text(cst.GetFunctionDefinitionFunctionName(ex.u, d))
		return symbol{"function", name, []string{ex.fnLine(quals, name, ex.resourcePath(cst.GetFunctionDefinitionRelativeResourcePath(ex.u, d)), cst.GetFunctionDefinitionFunctionSignature(ex.u, d))}}, true
	case cst.TypeTypeDefinitionNode:
		if !isPublicToken(cst.GetTypeDefinitionVisibilityQualifier(ex.u, d)) {
			return symbol{}, false
		}
		name := ex.u.Text(cst.GetTypeDefinitionTypeName(ex.u, d))
		return symbol{"type", name, ex.typeBody(name, cst.GetTypeDefinitionTypeDescriptor(ex.u, d))}, true
	case cst.TypeClassDefinitionNode:
		if !isPublicToken(cst.GetClassDefinitionVisibilityQualifier(ex.u, d)) {
			return symbol{}, false
		}
		name := ex.u.Text(cst.GetClassDefinitionClassName(ex.u, d))
		header := strings.Join(append(ex.qualTexts(cst.GetClassDefinitionClassTypeQualifiers(ex.u, d)), "class", name), " ")
		return symbol{"class", name, append([]string{header}, ex.objectMemberLines(cst.GetClassDefinitionMembers(ex.u, d))...)}, true
	case cst.TypeConstantDeclarationNode:
		if !isPublicToken(cst.GetConstantDeclarationVisibilityQualifier(ex.u, d)) {
			return symbol{}, false
		}
		name := ex.u.Text(cst.GetConstantDeclarationVariableName(ex.u, d))
		line := "const"
		if td := cst.GetConstantDeclarationTypeDescriptor(ex.u, d); td.IsPresent() {
			line += " " + ex.text(td)
		}
		line += " " + name + " = " + ex.text(cst.GetConstantDeclarationInitializer(ex.u, d))
		return symbol{"const", name, []string{line}}, true
	case cst.TypeEnumDeclarationNode:
		if !isPublicToken(cst.GetEnumDeclarationQualifier(ex.u, d)) {
			return symbol{}, false
		}
		name := ex.u.Text(cst.GetEnumDeclarationIdentifier(ex.u, d))
		var members []string
		for em := range ex.u.Elements(cst.GetEnumDeclarationEnumMemberList(ex.u, d)) {
			if e, ok := em, cst.TypeOf(em.Kind()) == cst.TypeEnumMemberNode; ok {
				line := "member " + ex.u.Text(cst.GetEnumMemberIdentifier(ex.u, e))
				if expr := cst.GetEnumMemberConstExprNode(ex.u, e); expr.IsPresent() {
					line += " = " + ex.text(expr)
				}
				members = append(members, line)
			}
		}
		sort.Strings(members)
		return symbol{"enum", name, append([]string{"enum " + name}, members...)}, true
	case cst.TypeAnnotationDeclarationNode:
		if !isPublicToken(cst.GetAnnotationDeclarationVisibilityQualifier(ex.u, d)) {
			return symbol{}, false
		}
		name := ex.u.Text(cst.GetAnnotationDeclarationAnnotationTag(ex.u, d))
		line := "annotation"
		if cst.GetAnnotationDeclarationConstKeyword(ex.u, d).IsPresent() {
			line += " const"
		}
		if td := cst.GetAnnotationDeclarationTypeDescriptor(ex.u, d); td.IsPresent() {
			line += " " + ex.text(td)
		}
		line += " " + name
		var points []string
		for ap := range ex.u.Elements(cst.GetAnnotationDeclarationAttachPoints(ex.u, d)) {
			points = append(points, ex.text(ap))
		}
		if len(points) > 0 {
			sort.Strings(points)
			line += " on " + strings.Join(points, ", ")
		}
		return symbol{"annotation", name, []string{line}}, true
	case cst.TypeListenerDeclarationNode:
		if !isPublicToken(cst.GetListenerDeclarationVisibilityQualifier(ex.u, d)) {
			return symbol{}, false
		}
		name := ex.u.Text(cst.GetListenerDeclarationVariableName(ex.u, d))
		return symbol{"listener", name, []string{"listener " + ex.text(cst.GetListenerDeclarationTypeDescriptor(ex.u, d)) + " " + name}}, true
	case cst.TypeModuleVariableDeclarationNode:
		if !isPublicToken(cst.GetModuleVariableDeclarationVisibilityQualifier(ex.u, d)) {
			return symbol{}, false
		}
		binding := ex.text(cst.GetModuleVariableDeclarationTypedBindingPattern(ex.u, d))
		quals := ex.qualTexts(cst.GetModuleVariableDeclarationQualifiers(ex.u, d))
		line := strings.Join(append(quals, "var", binding), " ")
		return symbol{"var", binding, []string{line}}, true
	}
	return symbol{}, false
}

func (ex *extractor) typeBody(name string, descriptor cst.Node) []string {
	switch td := descriptor; cst.TypeOf(td.Kind()) {
	case cst.TypeRecordTypeDescriptorNode:
		openness := "open"
		if ex.u.Text(cst.GetRecordTypeDescriptorBodyStartDelimiter(ex.u, td)) == "{|" {
			openness = "closed"
		}
		lines := []string{"type " + name + " record (" + openness + ")"}
		var fields []string
		for f := range ex.u.Elements(cst.GetRecordTypeDescriptorFields(ex.u, td)) {
			fields = append(fields, ex.recordFieldLine(f))
		}
		if rest := cst.GetRecordTypeDescriptorRecordRestDescriptor(ex.u, td); rest.IsPresent() {
			fields = append(fields, "rest "+ex.text(cst.GetRecordRestDescriptorTypeName(ex.u, rest)))
		}
		sort.Strings(fields)
		return append(lines, fields...)
	case cst.TypeObjectTypeDescriptorNode:
		header := strings.Join(append(ex.qualTexts(cst.GetObjectTypeDescriptorObjectTypeQualifiers(ex.u, td)), "object"), " ")
		return append([]string{"type " + name + " " + header}, ex.objectMemberLines(cst.GetObjectTypeDescriptorMembers(ex.u, td))...)
	default:
		return []string{"type " + name + " = " + ex.text(descriptor)}
	}
}

func (ex *extractor) recordFieldLine(f cst.Node) string {
	switch fd := f; cst.TypeOf(fd.Kind()) {
	case cst.TypeRecordFieldNode:
		line := "field " + ex.u.Text(cst.GetRecordFieldFieldName(ex.u, fd)) + " " + ex.text(cst.GetRecordFieldTypeName(ex.u, fd))
		if cst.GetRecordFieldReadonlyKeyword(ex.u, fd).IsPresent() {
			line += " readonly"
		}
		if cst.GetRecordFieldQuestionMarkToken(ex.u, fd).IsPresent() {
			line += " optional"
		}
		return line
	case cst.TypeRecordFieldWithDefaultValueNode:
		line := "field " + ex.u.Text(cst.GetRecordFieldWithDefaultValueFieldName(ex.u, fd)) + " " + ex.text(cst.GetRecordFieldWithDefaultValueTypeName(ex.u, fd))
		if cst.GetRecordFieldWithDefaultValueReadonlyKeyword(ex.u, fd).IsPresent() {
			line += " readonly"
		}
		return line + " = " + ex.text(cst.GetRecordFieldWithDefaultValueExpression(ex.u, fd))
	case cst.TypeTypeReferenceNode:
		return "include *" + ex.text(cst.GetTypeReferenceTypeName(ex.u, fd))
	default:
		return "field? " + ex.text(f)
	}
}

func (ex *extractor) objectMemberLines(members cst.Node) []string {
	var lines []string
	for m := range ex.u.Elements(members) {
		switch md := m; cst.TypeOf(md.Kind()) {
		case cst.TypeObjectFieldNode:
			if !isPublicToken(cst.GetObjectFieldVisibilityQualifier(ex.u, md)) {
				continue
			}
			line := "field " + ex.u.Text(cst.GetObjectFieldFieldName(ex.u, md)) + " " + ex.text(cst.GetObjectFieldTypeName(ex.u, md))
			if extra := ex.qualTexts(cst.GetObjectFieldQualifierList(ex.u, md)); len(extra) > 0 {
				line += " " + strings.Join(extra, " ")
			}
			if expr := cst.GetObjectFieldExpression(ex.u, md); expr.IsPresent() {
				line += " = " + ex.text(expr)
			}
			lines = append(lines, line)
		case cst.TypeFunctionDefinition:
			quals := ex.qualTexts(cst.GetFunctionDefinitionQualifierList(ex.u, md))
			if !callerVisibleMethod(quals, ex.u.Text(cst.GetFunctionDefinitionFunctionName(ex.u, md))) {
				continue
			}
			lines = append(lines, "method "+ex.fnLine(quals, ex.u.Text(cst.GetFunctionDefinitionFunctionName(ex.u, md)), ex.resourcePath(cst.GetFunctionDefinitionRelativeResourcePath(ex.u, md)), cst.GetFunctionDefinitionFunctionSignature(ex.u, md)))
		case cst.TypeMethodDeclarationNode:
			quals := ex.qualTexts(cst.GetMethodDeclarationQualifierList(ex.u, md))
			if !callerVisibleMethod(quals, ex.u.Text(cst.GetMethodDeclarationMethodName(ex.u, md))) {
				continue
			}
			lines = append(lines, "method "+ex.fnLine(quals, ex.u.Text(cst.GetMethodDeclarationMethodName(ex.u, md)), ex.resourcePath(cst.GetMethodDeclarationRelativeResourcePath(ex.u, md)), cst.GetMethodDeclarationMethodSignature(ex.u, md)))
		case cst.TypeTypeReferenceNode:
			lines = append(lines, "include *"+ex.text(cst.GetTypeReferenceTypeName(ex.u, md)))
		}
	}
	sort.Strings(lines)
	return lines
}

// A class/object method is part of the caller-facing contract when it is
// public, remote, or resource; `init` is included because callers invoke it
// via `new` even when it carries no visibility qualifier.
func callerVisibleMethod(quals []string, name string) bool {
	return contains(quals, "public") || contains(quals, "remote") || contains(quals, "resource") || name == "init"
}

func (ex *extractor) fnLine(quals []string, name string, resPath string, sig cst.Node) string {
	var params []string
	for p := range ex.u.Separated(cst.GetFunctionSignatureParameters(ex.u, sig)) {
		params = append(params, ex.paramString(p))
	}
	line := strings.Join(append(quals, "function", name), " ")
	if resPath != "" {
		line += " " + resPath
	}
	line += "(" + strings.Join(params, ", ") + ")"
	if ret := cst.GetFunctionSignatureReturnTypeDesc(ex.u, sig); ret.IsPresent() {
		line += " returns " + ex.text(cst.GetReturnTypeDescriptorType(ex.u, ret))
	}
	return line
}

func (ex *extractor) paramString(p cst.Node) string {
	switch pd := p; cst.TypeOf(pd.Kind()) {
	case cst.TypeRequiredParameterNode:
		return ex.text(cst.GetRequiredParameterTypeName(ex.u, pd)) + " " + ex.tokenText(cst.GetRequiredParameterParamName(ex.u, pd))
	case cst.TypeDefaultableParameterNode:
		return ex.text(cst.GetDefaultableParameterTypeName(ex.u, pd)) + " " + ex.tokenText(cst.GetDefaultableParameterParamName(ex.u, pd)) + " = " + ex.text(cst.GetDefaultableParameterExpression(ex.u, pd))
	case cst.TypeRestParameterNode:
		return ex.text(cst.GetRestParameterTypeName(ex.u, pd)) + "... " + ex.tokenText(cst.GetRestParameterParamName(ex.u, pd))
	default:
		return ex.text(p)
	}
}

func (ex *extractor) resourcePath(path cst.Node) string {
	var parts []string
	for p := range ex.u.Elements(path) {
		parts = append(parts, ex.text(p))
	}
	return strings.Join(parts, "")
}

func (ex *extractor) qualTexts(quals cst.Node) []string {
	var out []string
	for q := range ex.u.Elements(quals) {
		out = append(out, ex.u.Text(q))
	}
	sort.Strings(out)
	return out
}

func isPublicToken(t cst.Node) bool {
	return t.IsPresent() && t.Kind() == cst.PUBLIC_KEYWORD
}

func (ex *extractor) tokenText(t cst.Node) string {
	if !t.IsPresent() {
		return ""
	}
	return ex.u.Text(t)
}

func contains(list []string, s string) bool {
	for _, v := range list {
		if v == s {
			return true
		}
	}
	return false
}

func norm(s string) string {
	return strings.Join(strings.Fields(s), " ")
}

func printSorted(syms []symbol) {
	sort.Slice(syms, func(i, j int) bool {
		if syms[i].kind != syms[j].kind {
			return syms[i].kind < syms[j].kind
		}
		return syms[i].name < syms[j].name
	})
	for _, s := range syms {
		fmt.Printf("%s %s\n", s.kind, s.name)
		for _, l := range s.body {
			fmt.Println("  " + l)
		}
		fmt.Println()
	}
}
