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
// KIND, either express or implied. See the License for the
// specific language governing permissions and limitations
// under the License.

package compile

import (
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// bindUnresolvedSymbols supplies private stand-ins only for node kinds that
// can safely reach type resolution. It reports whether publishable diagnostics
// must stop at symbol resolution. An unresolved variable reference alone does
// not require that cutoff. It also returns the declarations whose written type
// contains an undefined type name, or nil if there is none.
func bindUnresolvedSymbols(ctx *context.CompilerContext, pkg *ast.BLangPackage) (bool, map[model.SymbolRef]bool) {
	binder := &unresolvedSymbolBinder{ctx: ctx, pkgID: *pkg.PackageID}
	ast.Walk(binder, pkg)
	if binder.typeRef.IsEmpty() {
		return binder.limitDiagnostics, nil
	}
	return binder.limitDiagnostics, undefinedTypeDeclarations(pkg, binder.typeRef)
}

type unresolvedSymbolBinder struct {
	ctx     *context.CompilerContext
	pkgID   model.PackageID
	space   *model.SymbolSpace
	varRef  model.SymbolRef
	typeRef model.SymbolRef

	limitDiagnostics bool
}

func (b *unresolvedSymbolBinder) Visit(node ast.BLangNode) ast.Visitor {
	if node == nil {
		return nil
	}
	// Declaration stand-ins are distinct: the resolver can update their types.
	loc := diagnostics.NewBuiltinLocation()
	switch n := node.(type) {
	case ast.BLangBadNode:
		return nil
	case *ast.BLangVarRef:
		if !ast.SymbolIsSet(n) {
			if b.varRef.IsEmpty() {
				b.varRef = b.variable(semtypes.Never)
			}
			n.SetSymbol(b.varRef)
		}
	case *ast.BLangUserDefinedType:
		if !ast.SymbolIsSet(n) || !validTypeNameKind(b.ctx.SymbolKind(n.Symbol())) {
			if b.typeRef.IsEmpty() {
				sym := model.NewTypeSymbol("", false, loc)
				b.typeRef = b.add(&sym, semtypes.Any)
			}
			n.SetSymbol(b.typeRef)
			b.limitDiagnostics = true
		}
	case *ast.BLangVariable:
		if !ast.SymbolIsSet(n) {
			n.SetSymbol(b.variable(semtypes.Any))
			b.limitDiagnostics = true
		}
	case *ast.BLangFunctionTypeParam:
		if !ast.SymbolIsSet(n) {
			if n.Name != nil {
				n.SymbolRef = b.variable(semtypes.Any)
			}
			// An unnamed parameter needs no binding but keeps the symbol-stage diagnostic cutoff.
			b.limitDiagnostics = true
		}
	case *ast.BLangFunction:
		if !ast.SymbolIsSet(n) {
			n.SetSymbol(b.function())
			b.limitDiagnostics = true
		}
	case *ast.BLangTypeDefinition:
		if !ast.SymbolIsSet(n) {
			sym := model.NewTypeSymbol("", false, loc)
			n.SetSymbol(b.add(&sym, semtypes.Any))
			b.limitDiagnostics = true
		}
	case *ast.BLangXMLNS:
		if !ast.SymbolIsSet(n) {
			n.SetSymbol(b.add(model.NewXMLNSSymbol("", "", loc), semtypes.String))
			b.limitDiagnostics = true
		}
	case *ast.BLangInvocation:
		if n.RawSymbol == nil {
			// The type resolver accepts an absent callee; don't invent a signature.
			b.limitDiagnostics = true
		}
	}
	return b
}

func (b *unresolvedSymbolBinder) VisitTypeData(*ast.TypeData) ast.Visitor { return b }

func validTypeNameKind(kind model.SymbolKind) bool {
	return kind == model.SymbolKindType || kind == model.SymbolKindConstant || kind == model.SymbolKindParemeter
}

func (b *unresolvedSymbolBinder) add(symbol model.Symbol, ty semtypes.SemType) model.SymbolRef {
	if b.space == nil {
		b.space = b.ctx.NewSymbolSpace(b.pkgID)
	}
	ref := b.space.RefAt(b.space.AppendSymbol(symbol))
	b.ctx.SetSymbolType(ref, ty)
	return ref
}

func (b *unresolvedSymbolBinder) variable(ty semtypes.SemType) model.SymbolRef {
	symbol := model.NewVariableSymbol("", false, false, false, diagnostics.NewBuiltinLocation())
	return b.add(&symbol, ty)
}

func (b *unresolvedSymbolBinder) function() model.SymbolRef {
	env := b.ctx.GetTypeEnv()
	params := semtypes.NewListDefinition()
	paramList := params.Define(env, nil, semtypes.ListRest(semtypes.Any), semtypes.ListMutability(semtypes.CellMutabilityNone))
	definition := semtypes.NewFunctionDefinition()
	ty := definition.Define(env, paramList, semtypes.Never, semtypes.FunctionQualifiersFrom(env, false, false))
	sig := model.TypedFunctionSignature{RestParamType: semtypes.Any, ReturnType: semtypes.Never}
	return b.add(model.NewFunctionSymbol("", sig, false, diagnostics.NewBuiltinLocation()), ty)
}

// undefinedTypeDeclarations records each variable, parameter, function, type
// definition, and class whose written types name typeStandIn or a recorded type
// definition or class. A recorded class also records its self.
func undefinedTypeDeclarations(pkg *ast.BLangPackage, typeStandIn model.SymbolRef) map[model.SymbolRef]bool {
	recorder := &undefinedTypeRecorder{recorded: map[model.SymbolRef]bool{typeStandIn: true}}
	// A type definition or class can follow its uses, so walk until nothing new is recorded.
	for recorded := 0; recorded != len(recorder.recorded); {
		recorded = len(recorder.recorded)
		ast.Walk(recorder, pkg)
	}
	return recorder.recorded
}

type undefinedTypeRecorder struct {
	recorded map[model.SymbolRef]bool
}

func (r *undefinedTypeRecorder) Visit(node ast.BLangNode) ast.Visitor {
	switch n := node.(type) {
	case nil, ast.BLangBadNode:
		return nil
	case *ast.BLangVariable:
		if r.namesUndefinedType(n.TypeNode()) {
			r.recorded[n.Symbol()] = true
		}
	case *ast.BLangTypeDefinition:
		if r.namesUndefinedType(n.GetTypeData().TypeDescriptor) {
			r.recorded[n.Symbol()] = true
		}
	case *ast.BLangFunction:
		if r.signatureNamesUndefinedType(n.RequiredParams, n.RestParam, n.ReturnTypeDescriptorNode()) {
			r.recorded[n.Symbol()] = true
		}
	case *ast.BLangClassDefinition:
		if r.classNamesUndefinedType(n) {
			r.recorded[n.Symbol()] = true
			if self, ok := n.Scope().GetSymbol("self"); ok {
				r.recorded[self] = true
			}
		}
	}
	return r
}

func (r *undefinedTypeRecorder) VisitTypeData(*ast.TypeData) ast.Visitor { return r }

// classNamesUndefinedType reports whether the type of a field or of a method
// signature of class names an undefined type.
func (r *undefinedTypeRecorder) classNamesUndefinedType(class *ast.BLangClassDefinition) bool {
	for _, field := range class.Fields {
		if r.namesUndefinedType(field.TypeNode()) {
			return true
		}
	}
	if init := class.InitFunction; init != nil &&
		r.signatureNamesUndefinedType(init.RequiredParams, init.RestParam, init.ReturnTypeDescriptorNode()) {
		return true
	}
	for _, method := range class.Methods {
		if r.signatureNamesUndefinedType(method.RequiredParams, method.RestParam, method.ReturnTypeDescriptorNode()) {
			return true
		}
	}
	for _, method := range class.ResourceMethods {
		if r.signatureNamesUndefinedType(method.RequiredParams, method.RestParam, method.ReturnTypeDescriptorNode()) {
			return true
		}
		for i := range method.ResourcePath {
			if r.namesUndefinedType(method.ResourcePath[i].ParamType) {
				return true
			}
		}
	}
	return false
}

func (r *undefinedTypeRecorder) signatureNamesUndefinedType(params []ast.BLangVariable, rest *ast.BLangVariable, result *ast.BLangReturnTypeDescriptor) bool {
	for i := range params {
		if r.namesUndefinedType(params[i].TypeNode()) {
			return true
		}
	}
	if rest != nil && r.namesUndefinedType(rest.TypeNode()) {
		return true
	}
	return result != nil && r.namesUndefinedType(result.TypeDescriptor)
}

// namesUndefinedType reports whether written contains a recorded type name.
// written is nil when the declaration has no written type.
func (r *undefinedTypeRecorder) namesUndefinedType(written any) bool {
	node, ok := written.(ast.BLangNode)
	if !ok {
		return false
	}
	finder := &typeNameFinder{names: r.recorded}
	ast.Walk(finder, node)
	return finder.found
}

type typeNameFinder struct {
	names map[model.SymbolRef]bool
	found bool
}

func (f *typeNameFinder) Visit(node ast.BLangNode) ast.Visitor {
	if f.found || node == nil {
		return nil
	}
	if name, ok := node.(*ast.BLangUserDefinedType); ok && f.names[name.Symbol()] {
		f.found = true
		return nil
	}
	return f
}

func (f *typeNameFinder) VisitTypeData(*ast.TypeData) ast.Visitor { return f }

// hasUnresolvedSymbols checks for unresolved symbol-bearing nodes outside
// bad subtrees.
func hasUnresolvedSymbols(pkg *ast.BLangPackage) bool {
	finder := &unresolvedSymbolFinder{}
	ast.Walk(finder, pkg)
	return finder.found
}

type unresolvedSymbolFinder struct {
	found bool
}

func (f *unresolvedSymbolFinder) Visit(node ast.BLangNode) ast.Visitor {
	if f.found || node == nil {
		return nil
	}
	if _, ok := node.(ast.BLangBadNode); ok {
		return nil
	}
	if symbolUnresolved(node) {
		f.found = true
		return nil
	}
	return f
}

func (f *unresolvedSymbolFinder) VisitTypeData(*ast.TypeData) ast.Visitor { return f }

func symbolUnresolved(node ast.BLangNode) bool {
	switch n := node.(type) {
	case *ast.BLangInvocation:
		// A missing callee or a deferred method is safe, but an empty reference isn't.
		ref, ok := n.RawSymbol.(*model.SymbolRef)
		return ok && ref.IsEmpty()
	case *ast.BLangFunctionTypeParam:
		// An unnamed parameter has no binding to resolve.
		return n.Name != nil && !ast.SymbolIsSet(n)
	default:
		withSymbol, ok := node.(ast.NodeWithSymbol)
		return ok && !ast.SymbolIsSet(withSymbol)
	}
}
