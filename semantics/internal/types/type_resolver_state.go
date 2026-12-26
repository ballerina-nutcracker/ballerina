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

package types

import (
	"slices"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// The package resolver reads and writes resolver-owned values on the AST and on symbols. A function resolver forwards
// them to its parent.

type symbolNode interface {
	ast.BLangNode
	Symbol() model.SymbolRef
	SetSymbol(model.SymbolRef)
}

type methodSymbolNode interface {
	ast.BLangNode
	SetMethodSymbol(model.SymbolRef)
}

type typeDataNode interface {
	GetTypeData() ast.TypeData
	SetTypeData(ast.TypeData)
}

func (t *packageTypeResolver) nodeType(node ast.BLangActionOrExpression) semtypes.SemType {
	return node.Type()
}

func (t *packageTypeResolver) setNodeType(node ast.BLangActionOrExpression, ty semtypes.SemType) {
	ast.SetType(node, ty)
}

func (t *packageTypeResolver) patternType(p ast.BindingPatternNode) semtypes.SemType { return p.Type() }

func (t *packageTypeResolver) setPatternType(p ast.BindingPatternNode, ty semtypes.SemType) {
	p.SetType(ty)
}

func (t *packageTypeResolver) typeData(node typeDataNode) ast.TypeData { return node.GetTypeData() }

func (t *packageTypeResolver) setTypeData(node typeDataNode, data ast.TypeData) {
	node.SetTypeData(data)
}

func (t *packageTypeResolver) typeDataType(data *ast.TypeData) semtypes.SemType { return data.Type }

func (t *packageTypeResolver) setTypeDataType(data *ast.TypeData, ty semtypes.SemType) {
	data.Type = ty
}

func (t *packageTypeResolver) literalValue(node *ast.BLangLiteral) any { return node.Value }

func (t *packageTypeResolver) setLiteralValue(node *ast.BLangLiteral, value any) {
	node.SetValue(value)
}

func (t *packageTypeResolver) nodeSymbol(node symbolNode) model.SymbolRef { return node.Symbol() }

func (t *packageTypeResolver) setNodeSymbol(node symbolNode, ref model.SymbolRef) {
	node.SetSymbol(ref)
}

func (t *packageTypeResolver) setMethodSymbol(node methodSymbolNode, ref model.SymbolRef) {
	node.SetMethodSymbol(ref)
}

func (t *packageTypeResolver) invocationRawSymbol(inv invocable) model.Symbol {
	return inv.GetRawSymbol()
}

func (t *packageTypeResolver) setInvocationResolvedSymbol(inv invocable, ref model.SymbolRef) {
	inv.SetResolvedSymbol(ref)
}

func (t *packageTypeResolver) invocationCallArgs(inv invocable) []ast.BLangExpression {
	return inv.CallArgs()
}

func (t *packageTypeResolver) setInvocationCallArgs(inv invocable, args []ast.BLangExpression) {
	inv.SetCallArgs(args)
}

func (t *packageTypeResolver) moveLangLibReceiver(expr *ast.BLangInvocation, args []ast.BLangExpression, pkgAlias ast.BLangIdentifier) {
	expr.ArgExprs = args
	expr.Expr = nil
	expr.PkgAlias = &pkgAlias
}

func (t *packageTypeResolver) clearStreamOperationSymbol(expr *ast.BLangInvocation) {
	expr.RawSymbol = nil
}

func (t *packageTypeResolver) isLaxAccess(expr *ast.BLangFieldBaseAccess) bool { return expr.IsLax() }

func (t *packageTypeResolver) setLaxAccess(expr *ast.BLangFieldBaseAccess) { expr.SetLax() }

func (t *packageTypeResolver) newExpressionArgs(node *ast.BLangNewExpression) []ast.BLangExpression {
	return node.ArgsExprs
}

func (t *packageTypeResolver) setNewExpressionResult(node *ast.BLangNewExpression, args []ast.BLangExpression, classRef model.SymbolRef) {
	node.ArgsExprs = args
	node.ClassSymbol = classRef
}

func (t *packageTypeResolver) setErrorConstructorDefaults(node *ast.BLangErrorConstructorExpr, defaults []model.FieldDefault) {
	t.deferConstructorDefaults(defaults)
	node.FieldDefaults = defaults
}

func (t *packageTypeResolver) mappingConstructorInherentType(node *ast.BLangMappingConstructorExpr) semtypes.MappingAtomicType {
	return node.SelectedAtomicType
}

func (t *packageTypeResolver) mappingConstructorFieldDefaults(node *ast.BLangMappingConstructorExpr) []model.FieldDefault {
	return node.FieldDefaults
}

func (t *packageTypeResolver) setMappingConstructorInherentType(node *ast.BLangMappingConstructorExpr, atom semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	t.deferConstructorDefaults(defaults)
	node.SelectedAtomicType = atom
	node.FieldDefaults = defaults
}

func (t *packageTypeResolver) setTableConstructorKeySequence(node *ast.BLangTableConstructorExpr, keySequence []string) {
	node.KeySequence = keySequence
}

func (t *packageTypeResolver) setQueryConstructsReadonly(node *ast.BLangQueryExpr, constructsReadonly bool) {
	node.ConstructsReadonly = constructsReadonly
}

func (t *packageTypeResolver) listConstructorInherentType(node *ast.BLangListConstructorExpr) semtypes.ListAtomicType {
	return node.AtomicType
}

func (t *packageTypeResolver) listConstructorSpreadMembers(node *ast.BLangListConstructorExpr) []bool {
	return node.SpreadMembers
}

func (t *packageTypeResolver) setListConstructorInherentType(node *ast.BLangListConstructorExpr, atom semtypes.ListAtomicType, spreadMembers []bool) {
	node.AtomicType = atom
	node.SpreadMembers = spreadMembersIfAny(spreadMembers)
}

// spreadMembersIfAny returns spreadMembers if it marks a spread, and nil otherwise.
func spreadMembersIfAny(spreadMembers []bool) []bool {
	if slices.Contains(spreadMembers, true) {
		return spreadMembers
	}
	return nil
}

func (t *packageTypeResolver) functionTypedSignature(fn model.SymbolRef) model.TypedFunctionSignature {
	return t.getSymbol(fn).(model.FunctionSymbol).TypedSignature()
}

func (t *packageTypeResolver) setFunctionTypedSignature(fn model.SymbolRef, sig model.TypedFunctionSignature) {
	t.getSymbol(fn).(model.FunctionSymbol).SetTypedSignature(sig)
}

func (t *packageTypeResolver) typeDefinition(field *semtypes.Definition) semtypes.Definition {
	return *field
}

func (t *packageTypeResolver) setTypeDefinition(field *semtypes.Definition, defn semtypes.Definition) {
	*field = defn
}

func (t *packageTypeResolver) xmlStepLowering(expr *ast.BLangXMLStepExpression) ast.BLangExpression {
	return expr.LoweredExpression
}

func (t *packageTypeResolver) setXMLStepLowering(expr *ast.BLangXMLStepExpression, lowered ast.BLangExpression) {
	expr.LoweredExpression = lowered
}

func (t *packageTypeResolver) addScopeSymbol(scope model.Scope, name string, sym model.Symbol) (model.SymbolRef, bool) {
	scope.AddSymbol(name, sym)
	return scope.GetSymbol(name)
}

func (t *packageTypeResolver) inTrial() bool { return false }

func (f *functionTypeResolver) nodeType(node ast.BLangActionOrExpression) semtypes.SemType {
	return f.parentResolver.nodeType(node)
}

func (f *functionTypeResolver) setNodeType(node ast.BLangActionOrExpression, ty semtypes.SemType) {
	f.parentResolver.setNodeType(node, ty)
}

func (f *functionTypeResolver) patternType(p ast.BindingPatternNode) semtypes.SemType {
	return f.parentResolver.patternType(p)
}

func (f *functionTypeResolver) setPatternType(p ast.BindingPatternNode, ty semtypes.SemType) {
	f.parentResolver.setPatternType(p, ty)
}

func (f *functionTypeResolver) typeData(node typeDataNode) ast.TypeData {
	return f.parentResolver.typeData(node)
}

func (f *functionTypeResolver) setTypeData(node typeDataNode, data ast.TypeData) {
	f.parentResolver.setTypeData(node, data)
}

func (f *functionTypeResolver) typeDataType(data *ast.TypeData) semtypes.SemType {
	return f.parentResolver.typeDataType(data)
}

func (f *functionTypeResolver) setTypeDataType(data *ast.TypeData, ty semtypes.SemType) {
	f.parentResolver.setTypeDataType(data, ty)
}

func (f *functionTypeResolver) literalValue(node *ast.BLangLiteral) any {
	return f.parentResolver.literalValue(node)
}

func (f *functionTypeResolver) setLiteralValue(node *ast.BLangLiteral, value any) {
	f.parentResolver.setLiteralValue(node, value)
}

func (f *functionTypeResolver) nodeSymbol(node symbolNode) model.SymbolRef {
	return f.parentResolver.nodeSymbol(node)
}

func (f *functionTypeResolver) setNodeSymbol(node symbolNode, ref model.SymbolRef) {
	f.parentResolver.setNodeSymbol(node, ref)
}

func (f *functionTypeResolver) setMethodSymbol(node methodSymbolNode, ref model.SymbolRef) {
	f.parentResolver.setMethodSymbol(node, ref)
}

func (f *functionTypeResolver) invocationRawSymbol(inv invocable) model.Symbol {
	return f.parentResolver.invocationRawSymbol(inv)
}

func (f *functionTypeResolver) setInvocationResolvedSymbol(inv invocable, ref model.SymbolRef) {
	f.parentResolver.setInvocationResolvedSymbol(inv, ref)
}

func (f *functionTypeResolver) invocationCallArgs(inv invocable) []ast.BLangExpression {
	return f.parentResolver.invocationCallArgs(inv)
}

func (f *functionTypeResolver) setInvocationCallArgs(inv invocable, args []ast.BLangExpression) {
	f.parentResolver.setInvocationCallArgs(inv, args)
}

func (f *functionTypeResolver) moveLangLibReceiver(expr *ast.BLangInvocation, args []ast.BLangExpression, pkgAlias ast.BLangIdentifier) {
	f.parentResolver.moveLangLibReceiver(expr, args, pkgAlias)
}

func (f *functionTypeResolver) clearStreamOperationSymbol(expr *ast.BLangInvocation) {
	f.parentResolver.clearStreamOperationSymbol(expr)
}

func (f *functionTypeResolver) isLaxAccess(expr *ast.BLangFieldBaseAccess) bool {
	return f.parentResolver.isLaxAccess(expr)
}

func (f *functionTypeResolver) setLaxAccess(expr *ast.BLangFieldBaseAccess) {
	f.parentResolver.setLaxAccess(expr)
}

func (f *functionTypeResolver) newExpressionArgs(node *ast.BLangNewExpression) []ast.BLangExpression {
	return f.parentResolver.newExpressionArgs(node)
}

func (f *functionTypeResolver) setNewExpressionResult(node *ast.BLangNewExpression, args []ast.BLangExpression, classRef model.SymbolRef) {
	f.parentResolver.setNewExpressionResult(node, args, classRef)
}

func (f *functionTypeResolver) setErrorConstructorDefaults(node *ast.BLangErrorConstructorExpr, defaults []model.FieldDefault) {
	f.parentResolver.setErrorConstructorDefaults(node, defaults)
}

func (f *functionTypeResolver) mappingConstructorInherentType(node *ast.BLangMappingConstructorExpr) semtypes.MappingAtomicType {
	return f.parentResolver.mappingConstructorInherentType(node)
}

func (f *functionTypeResolver) mappingConstructorFieldDefaults(node *ast.BLangMappingConstructorExpr) []model.FieldDefault {
	return f.parentResolver.mappingConstructorFieldDefaults(node)
}

func (f *functionTypeResolver) setMappingConstructorInherentType(node *ast.BLangMappingConstructorExpr, atom semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	f.parentResolver.setMappingConstructorInherentType(node, atom, defaults)
}

func (f *functionTypeResolver) setTableConstructorKeySequence(node *ast.BLangTableConstructorExpr, keySequence []string) {
	f.parentResolver.setTableConstructorKeySequence(node, keySequence)
}

func (f *functionTypeResolver) setQueryConstructsReadonly(node *ast.BLangQueryExpr, constructsReadonly bool) {
	f.parentResolver.setQueryConstructsReadonly(node, constructsReadonly)
}

func (f *functionTypeResolver) listConstructorInherentType(node *ast.BLangListConstructorExpr) semtypes.ListAtomicType {
	return f.parentResolver.listConstructorInherentType(node)
}

func (f *functionTypeResolver) listConstructorSpreadMembers(node *ast.BLangListConstructorExpr) []bool {
	return f.parentResolver.listConstructorSpreadMembers(node)
}

func (f *functionTypeResolver) setListConstructorInherentType(node *ast.BLangListConstructorExpr, atom semtypes.ListAtomicType, spreadMembers []bool) {
	f.parentResolver.setListConstructorInherentType(node, atom, spreadMembers)
}

func (f *functionTypeResolver) functionTypedSignature(fn model.SymbolRef) model.TypedFunctionSignature {
	return f.parentResolver.functionTypedSignature(fn)
}

func (f *functionTypeResolver) setFunctionTypedSignature(fn model.SymbolRef, sig model.TypedFunctionSignature) {
	f.parentResolver.setFunctionTypedSignature(fn, sig)
}

func (f *functionTypeResolver) typeDefinition(field *semtypes.Definition) semtypes.Definition {
	return f.parentResolver.typeDefinition(field)
}

func (f *functionTypeResolver) setTypeDefinition(field *semtypes.Definition, defn semtypes.Definition) {
	f.parentResolver.setTypeDefinition(field, defn)
}

func (f *functionTypeResolver) xmlStepLowering(expr *ast.BLangXMLStepExpression) ast.BLangExpression {
	return f.parentResolver.xmlStepLowering(expr)
}

func (f *functionTypeResolver) setXMLStepLowering(expr *ast.BLangXMLStepExpression, lowered ast.BLangExpression) {
	f.parentResolver.setXMLStepLowering(expr, lowered)
}

func (f *functionTypeResolver) addScopeSymbol(scope model.Scope, name string, sym model.Symbol) (model.SymbolRef, bool) {
	return f.parentResolver.addScopeSymbol(scope, name, sym)
}

func (f *functionTypeResolver) inTrial() bool { return f.parentResolver.inTrial() }

// setMappingKey writes the type of a key whose expression carries a symbol (a `{x}` shorthand key). A literal key is
// resolved by the caller.
func setMappingKey(t typeResolver, kv *ast.BLangMappingKeyValueField, valueTy semtypes.SemType) {
	switch keyExpr := kv.Key.Expr.(type) {
	case *ast.BLangLiteral:
	case ast.BNodeWithSymbol:
		t.setSymbolType(t.nodeSymbol(keyExpr), valueTy)
		if e, ok := keyExpr.(ast.BLangExpression); ok {
			t.setNodeType(e, valueTy)
		}
	}
}
