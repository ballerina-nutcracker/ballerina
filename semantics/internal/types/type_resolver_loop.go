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
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/opaque"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// loopTypeResolver wraps the resolver active for a while/foreach loop. Every
// operation other than recordBreak / recordContinue delegates to the parent.
// break / continue chains are accumulated locally so the loop arm can fold them
// into the post-loop chain. For a loop with an on fail clause, so are the chains
// at the points where a check can fail.
type loopTypeResolver struct {
	parentResolver typeResolver
	breaks         []*binding
	continues      []*binding
	hasOnFail      bool
	fails          []*binding
}

// inLoop reports whether t resolves code inside a loop of the current function.
func inLoop(t typeResolver) bool {
	for r := t; r != nil; r = r.parent() {
		switch r.(type) {
		case *loopTypeResolver:
			return true
		case *functionTypeResolver, *packageTypeResolver:
			return false
		}
	}
	return false
}

// recordFailPoint records chain as a point where a check can fail, on the
// innermost enclosing loop that has an on fail clause. A failure does not leave
// the function it happens in, so the search stops at a function. It also stops
// at a trial, which must not write to the resolvers around it. A fail
// statement is such a point too, and has to be recorded here once it is
// supported.
func recordFailPoint(t typeResolver, chain *binding) {
	for r := t; r != nil; r = r.parent() {
		switch r := r.(type) {
		case *loopTypeResolver:
			if r.hasOnFail {
				r.fails = append(r.fails, chain)
				return
			}
		case *functionTypeResolver, *trialTypeResolver:
			return
		case *packageTypeResolver:
			return
		}
	}
}

func (l *loopTypeResolver) recordBreak(chain *binding) {
	l.breaks = append(l.breaks, chain)
}

func (l *loopTypeResolver) recordContinue(chain *binding) {
	l.continues = append(l.continues, chain)
}

func (l *loopTypeResolver) typeContext() semtypes.Context { return l.parentResolver.typeContext() }
func (l *loopTypeResolver) expectedReturnType() semtypes.SemType {
	return l.parentResolver.expectedReturnType()
}
func (l *loopTypeResolver) parent() typeResolver { return l.parentResolver }
func (l *loopTypeResolver) traceSpan() context.TraceSpan {
	return l.parentResolver.traceSpan()
}

func (l *loopTypeResolver) setTraceSpan(span context.TraceSpan) {
	l.parentResolver.setTraceSpan(span)
}

func (l *loopTypeResolver) nextMonoFnName(origName string) string {
	return l.parentResolver.nextMonoFnName(origName)
}
func (l *loopTypeResolver) nextXMLStepFnName() string {
	return l.parentResolver.nextXMLStepFnName()
}
func (l *loopTypeResolver) packageID() *model.PackageID { return l.parentResolver.packageID() }
func (l *loopTypeResolver) typeEnv() semtypes.Env       { return l.parentResolver.typeEnv() }
func (l *loopTypeResolver) opaqueContext() *opaque.Context {
	return l.parentResolver.opaqueContext()
}

func (l *loopTypeResolver) semanticError(msg string, loc diagnostics.Location) {
	l.parentResolver.semanticError(msg, loc)
}

func (l *loopTypeResolver) internalError(msg string, loc diagnostics.Location) {
	l.parentResolver.internalError(msg, loc)
}

func (l *loopTypeResolver) unimplemented(msg string, loc diagnostics.Location) {
	l.parentResolver.unimplemented(msg, loc)
}

func (l *loopTypeResolver) symbolType(ref model.SymbolRef) semtypes.SemType {
	return l.parentResolver.symbolType(ref)
}

func (l *loopTypeResolver) setSymbolType(ref model.SymbolRef, ty semtypes.SemType) {
	l.parentResolver.setSymbolType(ref, ty)
}

func (l *loopTypeResolver) getSymbol(ref model.SymbolRef) model.Symbol {
	return l.parentResolver.getSymbol(ref)
}

func (l *loopTypeResolver) unnarrowedSymbol(ref model.SymbolRef) model.SymbolRef {
	return l.parentResolver.unnarrowedSymbol(ref)
}

func (l *loopTypeResolver) symbolName(ref model.SymbolRef) string {
	return l.parentResolver.symbolName(ref)
}

func (l *loopTypeResolver) createNarrowedSymbol(ref model.SymbolRef) model.SymbolRef {
	return l.parentResolver.createNarrowedSymbol(ref)
}

func (l *loopTypeResolver) createFunctionSymbol(space *model.SymbolSpace, name string, sig model.TypedFunctionSignature, fnTy semtypes.SemType) model.SymbolRef {
	return l.parentResolver.createFunctionSymbol(space, name, sig, fnTy)
}

func (l *loopTypeResolver) allocateFunctionSignature(params []model.Param, hasRest bool) model.FunctionSignatureRef {
	return l.parentResolver.allocateFunctionSignature(params, hasRest)
}

func (l *loopTypeResolver) associateFunctionSignature(owner model.SymbolRef, ref model.FunctionSignatureRef) bool {
	return l.parentResolver.associateFunctionSignature(owner, ref)
}

func (l *loopTypeResolver) functionSignatureRef(owner model.SymbolRef) (model.FunctionSignatureRef, bool) {
	return l.parentResolver.functionSignatureRef(owner)
}

func (l *loopTypeResolver) returnFunctionSignatureRef(source model.FunctionSignatureRef) (model.FunctionSignatureRef, bool) {
	return l.parentResolver.returnFunctionSignatureRef(source)
}

func (l *loopTypeResolver) updateFunctionSignatureIncludedRecords(ref model.FunctionSignatureRef, includedRecords []*model.IncludedRecordMetadata) {
	l.parentResolver.updateFunctionSignatureIncludedRecords(ref, includedRecords)
}

func (l *loopTypeResolver) functionSignature(owner model.SymbolRef) (model.UntypedFunctionSignature, bool) {
	return l.parentResolver.functionSignature(owner)
}

func (l *loopTypeResolver) functionSignatureByRef(ref model.FunctionSignatureRef) model.UntypedFunctionSignature {
	return l.parentResolver.functionSignatureByRef(ref)
}

func (l *loopTypeResolver) compilerContext() *context.CompilerContext {
	return l.parentResolver.compilerContext()
}

func (l *loopTypeResolver) lookupImportedSymbols(name string) (model.ExportedSymbolSpace, bool) {
	return l.parentResolver.lookupImportedSymbols(name)
}

func (l *loopTypeResolver) addImplicitImport(name string, imp ast.BLangImportPackage) {
	l.parentResolver.addImplicitImport(name, imp)
}

func (l *loopTypeResolver) hasImplicitImport(name string) bool {
	return l.parentResolver.hasImplicitImport(name)
}

func (l *loopTypeResolver) ensureResolved(ref model.SymbolRef) bool {
	return l.parentResolver.ensureResolved(ref)
}

func (l *loopTypeResolver) setMappingDefaults(atom *semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	l.parentResolver.setMappingDefaults(atom, defaults)
}

func (l *loopTypeResolver) mappingDefaults(atom *semtypes.MappingAtomicType) ([]model.FieldDefault, bool) {
	return l.parentResolver.mappingDefaults(atom)
}

func (l *loopTypeResolver) setObjectMethodTable(atom *semtypes.MappingAtomicType, table model.MethodTable) {
	l.parentResolver.setObjectMethodTable(atom, table)
}

func (l *loopTypeResolver) objectMethodTable(atom *semtypes.MappingAtomicType) (model.MethodTable, bool) {
	return l.parentResolver.objectMethodTable(atom)
}

func (l *loopTypeResolver) currentScope() model.Scope     { return l.parentResolver.currentScope() }
func (l *loopTypeResolver) setCurrentScope(s model.Scope) { l.parentResolver.setCurrentScope(s) }

func (l *loopTypeResolver) deferAnnotationSite(site ast.BLangNode) bool {
	return l.parentResolver.deferAnnotationSite(site)
}

func (l *loopTypeResolver) ensureTypeCheck(check func(cx semtypes.Context) bool, onFail func()) bool {
	return l.parentResolver.ensureTypeCheck(check, onFail)
}

// validateLoopAssignments emits diagnostics for every assignment, inside the loop
// body, to a variable narrowed outside the loop, when the assignment's effect
// reaches the top of the loop — i.e. it is on the body's natural-completion
// path or on a continue path. Break paths are excluded because they exit the
// loop and therefore cannot leak into the next iteration.
func validateLoopAssignments(t typeResolver, loopT *loopTypeResolver, bodyEffect statementEffect, loopEntry *binding) {
	chains := make([]*binding, 0, 1+len(loopT.continues))
	if !bodyEffect.nonCompletion {
		chains = append(chains, bodyEffect.binding)
	}
	chains = append(chains, loopT.continues...)
	reportOutsideLoopAssignments(t, chains, loopEntry)
}

func (l *loopTypeResolver) resolutionContext() *typeResolutionContext {
	return l.parentResolver.resolutionContext()
}

func (l *loopTypeResolver) nodeType(node ast.BLangActionOrExpression) semtypes.SemType {
	return l.parentResolver.nodeType(node)
}

func (l *loopTypeResolver) setNodeType(node ast.BLangActionOrExpression, ty semtypes.SemType) {
	l.parentResolver.setNodeType(node, ty)
}

func (l *loopTypeResolver) patternType(p ast.BindingPatternNode) semtypes.SemType {
	return l.parentResolver.patternType(p)
}

func (l *loopTypeResolver) setPatternType(p ast.BindingPatternNode, ty semtypes.SemType) {
	l.parentResolver.setPatternType(p, ty)
}

func (l *loopTypeResolver) typeData(node typeDataNode) ast.TypeData {
	return l.parentResolver.typeData(node)
}

func (l *loopTypeResolver) setTypeData(node typeDataNode, data ast.TypeData) {
	l.parentResolver.setTypeData(node, data)
}

func (l *loopTypeResolver) typeDataType(data *ast.TypeData) semtypes.SemType {
	return l.parentResolver.typeDataType(data)
}

func (l *loopTypeResolver) setTypeDataType(data *ast.TypeData, ty semtypes.SemType) {
	l.parentResolver.setTypeDataType(data, ty)
}

func (l *loopTypeResolver) literalValue(node *ast.BLangLiteral) any {
	return l.parentResolver.literalValue(node)
}

func (l *loopTypeResolver) setLiteralValue(node *ast.BLangLiteral, value any) {
	l.parentResolver.setLiteralValue(node, value)
}

func (l *loopTypeResolver) nodeSymbol(node symbolNode) model.SymbolRef {
	return l.parentResolver.nodeSymbol(node)
}

func (l *loopTypeResolver) setNodeSymbol(node symbolNode, ref model.SymbolRef) {
	l.parentResolver.setNodeSymbol(node, ref)
}

func (l *loopTypeResolver) setMethodSymbol(node methodSymbolNode, ref model.SymbolRef) {
	l.parentResolver.setMethodSymbol(node, ref)
}

func (l *loopTypeResolver) invocationRawSymbol(inv invocable) model.Symbol {
	return l.parentResolver.invocationRawSymbol(inv)
}

func (l *loopTypeResolver) setInvocationResolvedSymbol(inv invocable, ref model.SymbolRef) {
	l.parentResolver.setInvocationResolvedSymbol(inv, ref)
}

func (l *loopTypeResolver) invocationCallArgs(inv invocable) []ast.BLangExpression {
	return l.parentResolver.invocationCallArgs(inv)
}

func (l *loopTypeResolver) setInvocationCallArgs(inv invocable, args []ast.BLangExpression) {
	l.parentResolver.setInvocationCallArgs(inv, args)
}

func (l *loopTypeResolver) moveLangLibReceiver(expr *ast.BLangInvocation, args []ast.BLangExpression, pkgAlias ast.BLangIdentifier) {
	l.parentResolver.moveLangLibReceiver(expr, args, pkgAlias)
}

func (l *loopTypeResolver) clearStreamOperationSymbol(expr *ast.BLangInvocation) {
	l.parentResolver.clearStreamOperationSymbol(expr)
}

func (l *loopTypeResolver) isLaxAccess(expr *ast.BLangFieldBaseAccess) bool {
	return l.parentResolver.isLaxAccess(expr)
}

func (l *loopTypeResolver) setLaxAccess(expr *ast.BLangFieldBaseAccess) {
	l.parentResolver.setLaxAccess(expr)
}

func (l *loopTypeResolver) newExpressionArgs(node *ast.BLangNewExpression) []ast.BLangExpression {
	return l.parentResolver.newExpressionArgs(node)
}

func (l *loopTypeResolver) setNewExpressionResult(node *ast.BLangNewExpression, args []ast.BLangExpression, classRef model.SymbolRef) {
	l.parentResolver.setNewExpressionResult(node, args, classRef)
}

func (l *loopTypeResolver) setErrorConstructorDefaults(node *ast.BLangErrorConstructorExpr, defaults []model.FieldDefault) {
	l.parentResolver.setErrorConstructorDefaults(node, defaults)
}

func (l *loopTypeResolver) mappingConstructorInherentType(node *ast.BLangMappingConstructorExpr) semtypes.MappingAtomicType {
	return l.parentResolver.mappingConstructorInherentType(node)
}

func (l *loopTypeResolver) mappingConstructorFieldDefaults(node *ast.BLangMappingConstructorExpr) []model.FieldDefault {
	return l.parentResolver.mappingConstructorFieldDefaults(node)
}

func (l *loopTypeResolver) setMappingConstructorInherentType(node *ast.BLangMappingConstructorExpr, atom semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	l.parentResolver.setMappingConstructorInherentType(node, atom, defaults)
}

func (l *loopTypeResolver) setTableConstructorKeySequence(node *ast.BLangTableConstructorExpr, keySequence []string) {
	l.parentResolver.setTableConstructorKeySequence(node, keySequence)
}

func (l *loopTypeResolver) setQueryConstructsReadonly(node *ast.BLangQueryExpr, constructsReadonly bool) {
	l.parentResolver.setQueryConstructsReadonly(node, constructsReadonly)
}

func (l *loopTypeResolver) listConstructorInherentType(node *ast.BLangListConstructorExpr) semtypes.ListAtomicType {
	return l.parentResolver.listConstructorInherentType(node)
}

func (l *loopTypeResolver) listConstructorSpreadMembers(node *ast.BLangListConstructorExpr) []bool {
	return l.parentResolver.listConstructorSpreadMembers(node)
}

func (l *loopTypeResolver) setListConstructorInherentType(node *ast.BLangListConstructorExpr, atom semtypes.ListAtomicType, spreadMembers []bool) {
	l.parentResolver.setListConstructorInherentType(node, atom, spreadMembers)
}

func (l *loopTypeResolver) functionTypedSignature(fn model.SymbolRef) model.TypedFunctionSignature {
	return l.parentResolver.functionTypedSignature(fn)
}

func (l *loopTypeResolver) setFunctionTypedSignature(fn model.SymbolRef, sig model.TypedFunctionSignature) {
	l.parentResolver.setFunctionTypedSignature(fn, sig)
}

func (l *loopTypeResolver) typeDefinition(field *semtypes.Definition) semtypes.Definition {
	return l.parentResolver.typeDefinition(field)
}

func (l *loopTypeResolver) setTypeDefinition(field *semtypes.Definition, defn semtypes.Definition) {
	l.parentResolver.setTypeDefinition(field, defn)
}

func (l *loopTypeResolver) xmlStepLowering(expr *ast.BLangXMLStepExpression) ast.BLangExpression {
	return l.parentResolver.xmlStepLowering(expr)
}

func (l *loopTypeResolver) setXMLStepLowering(expr *ast.BLangXMLStepExpression, lowered ast.BLangExpression) {
	l.parentResolver.setXMLStepLowering(expr, lowered)
}

func (l *loopTypeResolver) addScopeSymbol(scope model.Scope, name string, sym model.Symbol) (model.SymbolRef, bool) {
	return l.parentResolver.addScopeSymbol(scope, name, sym)
}

func (l *loopTypeResolver) inTrial() bool { return l.parentResolver.inTrial() }
