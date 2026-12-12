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

// trialTypeResolver resolves an expression against one candidate. It keeps every write in its own maps and
// forwards reads it has no entry for to the resolver it was forked from. It owns its resolution context and
// suppresses semantic errors. Dropping it discards the trial.
type trialTypeResolver struct {
	parentResolver typeResolver
	resolution     typeResolutionContext
	// reported records that the trial reported an unimplemented error or failed to resolve a dependency.
	reported bool

	symbolTypes           map[model.SymbolRef]semtypes.SemType
	mappingDefaultsByAtom map[*semtypes.MappingAtomicType][]model.FieldDefault
	methodTables          map[*semtypes.MappingAtomicType]model.MethodTable
	nodeTypes             map[ast.BLangActionOrExpression]semtypes.SemType
	patternTypes          map[ast.BindingPatternNode]semtypes.SemType
	typeDatas             map[typeDataNode]ast.TypeData
	typeDataTypes         map[*ast.TypeData]semtypes.SemType
	literalValues         map[*ast.BLangLiteral]any
	nodeSymbols           map[symbolNode]model.SymbolRef
	methodSymbols         map[methodSymbolNode]model.SymbolRef
	rawSymbols            map[invocable]model.Symbol
	callArgs              map[invocable][]ast.BLangExpression
	langLibAliases        map[*ast.BLangInvocation]ast.BLangIdentifier
	laxAccesses           map[*ast.BLangFieldBaseAccess]bool
	newExpressions        map[*ast.BLangNewExpression]newExpressionResult
	errorDefaults         map[*ast.BLangErrorConstructorExpr][]model.FieldDefault
	mappingConstructors   map[*ast.BLangMappingConstructorExpr]mappingInherentType
	tableKeySequences     map[*ast.BLangTableConstructorExpr][]string
	queryReadonly         map[*ast.BLangQueryExpr]bool
	listConstructors      map[*ast.BLangListConstructorExpr]listInherentType
	typedSignatures       map[model.SymbolRef]model.TypedFunctionSignature
	signatureRefs         map[model.SymbolRef]model.FunctionSignatureRef
	typeDefinitions       map[*semtypes.Definition]semtypes.Definition
}

type newExpressionResult struct {
	args     []ast.BLangExpression
	classRef model.SymbolRef
}

type mappingInherentType struct {
	atom     semtypes.MappingAtomicType
	defaults []model.FieldDefault
}

type listInherentType struct {
	atom          semtypes.ListAtomicType
	spreadMembers []bool
}

// newTrial returns a trial forked from parent. Its resolution context is empty except for the parent's depth.
func newTrial(parent typeResolver) *trialTypeResolver {
	resolution := newTypeResolutionContext()
	resolution.depth = parent.resolutionContext().depth
	return &trialTypeResolver{parentResolver: parent, resolution: resolution}
}

// put stores value under key in *m, allocating the map on first use.
func put[K comparable, V any](m *map[K]V, key K, value V) {
	if *m == nil {
		*m = make(map[K]V)
	}
	(*m)[key] = value
}

func (r *trialTypeResolver) resolutionContext() *typeResolutionContext { return &r.resolution }

func (r *trialTypeResolver) typeContext() semtypes.Context { return r.parentResolver.typeContext() }
func (r *trialTypeResolver) expectedReturnType() semtypes.SemType {
	return r.parentResolver.expectedReturnType()
}
func (r *trialTypeResolver) parent() typeResolver  { return r.parentResolver }
func (r *trialTypeResolver) typeEnv() semtypes.Env { return r.parentResolver.typeEnv() }
func (r *trialTypeResolver) isEphemeral() bool     { return true }

func (r *trialTypeResolver) semanticError(string, diagnostics.Location) {}

func (r *trialTypeResolver) internalError(msg string, loc diagnostics.Location) {
	r.parentResolver.internalError(msg, loc)
}

func (r *trialTypeResolver) unimplemented(msg string, loc diagnostics.Location) {
	r.reported = true
	r.parentResolver.unimplemented(msg, loc)
}

func (r *trialTypeResolver) symbolType(ref model.SymbolRef) semtypes.SemType {
	if ty, ok := r.symbolTypes[ref]; ok {
		return ty
	}
	return r.parentResolver.symbolType(ref)
}

func (r *trialTypeResolver) setSymbolType(ref model.SymbolRef, ty semtypes.SemType) {
	put(&r.symbolTypes, ref, ty)
}

func (r *trialTypeResolver) getSymbol(ref model.SymbolRef) model.Symbol {
	return r.parentResolver.getSymbol(ref)
}

func (r *trialTypeResolver) unnarrowedSymbol(ref model.SymbolRef) model.SymbolRef {
	return r.parentResolver.unnarrowedSymbol(ref)
}

func (r *trialTypeResolver) symbolName(ref model.SymbolRef) string {
	return r.parentResolver.symbolName(ref)
}

func (r *trialTypeResolver) createNarrowedSymbol(ref model.SymbolRef) model.SymbolRef {
	return r.parentResolver.createNarrowedSymbol(ref)
}

// createFunctionSymbol creates nothing and returns an empty ref.
func (r *trialTypeResolver) createFunctionSymbol(*model.SymbolSpace, string, model.TypedFunctionSignature, semtypes.SemType) model.SymbolRef {
	return model.SymbolRef{}
}

// allocateFunctionSignature allocates nothing and returns a zero ref.
func (r *trialTypeResolver) allocateFunctionSignature([]model.Param, bool) model.FunctionSignatureRef {
	return 0
}

// associateFunctionSignature records the association in the trial, so that a symbol the trial narrows keeps its
// signature. A monomorphic opaque function is created in the shared symbol space and cached there, so its
// association is forwarded to the parent. A symbol the trial creates has an empty ref; it is not recorded.
func (r *trialTypeResolver) associateFunctionSignature(owner model.SymbolRef, ref model.FunctionSignatureRef) bool {
	if owner.IsEmpty() {
		return true
	}
	if _, ok := r.getSymbol(owner).(*monomorphicOpaqueFn); ok {
		return r.parentResolver.associateFunctionSignature(owner, ref)
	}
	if _, ok := r.functionSignatureRef(owner); ok {
		return false
	}
	put(&r.signatureRefs, owner, ref)
	return true
}

func (r *trialTypeResolver) functionSignatureRef(owner model.SymbolRef) (model.FunctionSignatureRef, bool) {
	if ref, ok := r.signatureRefs[owner]; ok {
		return ref, true
	}
	return r.parentResolver.functionSignatureRef(owner)
}

func (r *trialTypeResolver) returnFunctionSignatureRef(source model.FunctionSignatureRef) (model.FunctionSignatureRef, bool) {
	return r.parentResolver.returnFunctionSignatureRef(source)
}

// updateFunctionSignatureIncludedRecords records nothing.
func (r *trialTypeResolver) updateFunctionSignatureIncludedRecords(model.FunctionSignatureRef, []*model.IncludedRecordMetadata) {
}

func (r *trialTypeResolver) functionSignature(owner model.SymbolRef) (model.UntypedFunctionSignature, bool) {
	if ref, ok := r.signatureRefs[owner]; ok {
		return r.functionSignatureByRef(ref), true
	}
	return r.parentResolver.functionSignature(owner)
}

func (r *trialTypeResolver) functionSignatureByRef(ref model.FunctionSignatureRef) model.UntypedFunctionSignature {
	return r.parentResolver.functionSignatureByRef(ref)
}

func (r *trialTypeResolver) compilerContext() *context.CompilerContext {
	return r.parentResolver.compilerContext()
}

func (r *trialTypeResolver) lookupImportedSymbols(name string) (model.ExportedSymbolSpace, bool) {
	return r.parentResolver.lookupImportedSymbols(name)
}

// addImplicitImport adds nothing.
func (r *trialTypeResolver) addImplicitImport(string, ast.BLangImportPackage) {}

func (r *trialTypeResolver) hasImplicitImport(name string) bool {
	return r.parentResolver.hasImplicitImport(name)
}

// ensureResolved reports false for an empty ref and true when ref has a type in the trial. Otherwise the parent
// resolves ref, and a failure marks the trial reported.
func (r *trialTypeResolver) ensureResolved(ref model.SymbolRef) bool {
	if ref.IsEmpty() {
		return false
	}
	if !semtypes.IsZero(r.symbolType(ref)) || r.parentResolver.ensureResolved(ref) {
		return true
	}
	r.reported = true
	return false
}

func (r *trialTypeResolver) setMappingDefaults(atom *semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	put(&r.mappingDefaultsByAtom, atom, defaults)
}

func (r *trialTypeResolver) mappingDefaults(atom *semtypes.MappingAtomicType) ([]model.FieldDefault, bool) {
	if defaults, ok := r.mappingDefaultsByAtom[atom]; ok {
		return defaults, true
	}
	return r.parentResolver.mappingDefaults(atom)
}

func (r *trialTypeResolver) setObjectMethodTable(atom *semtypes.MappingAtomicType, table model.MethodTable) {
	put(&r.methodTables, atom, table)
}

func (r *trialTypeResolver) objectMethodTable(atom *semtypes.MappingAtomicType) (model.MethodTable, bool) {
	if table, ok := r.methodTables[atom]; ok {
		return table, true
	}
	return r.parentResolver.objectMethodTable(atom)
}

func (r *trialTypeResolver) currentScope() model.Scope     { return r.parentResolver.currentScope() }
func (r *trialTypeResolver) setCurrentScope(s model.Scope) { r.parentResolver.setCurrentScope(s) }

func (r *trialTypeResolver) nextXMLStepFnName() string { return r.parentResolver.nextXMLStepFnName() }

// nextMonoFnName returns a name for a monomorphized origName without advancing any counter.
func (r *trialTypeResolver) nextMonoFnName(origName string) string {
	return "$mono$" + origName + "$trial"
}

func (r *trialTypeResolver) packageID() *model.PackageID { return r.parentResolver.packageID() }

// ensureTypeCheck runs check now when the type env is ready. Otherwise it queues nothing and reports true.
func (r *trialTypeResolver) ensureTypeCheck(check func(cx semtypes.Context) bool, onFail func()) bool {
	if !r.typeEnv().IsReady() {
		return true
	}
	if !check(r.typeContext()) {
		onFail()
		return false
	}
	return true
}

// deferAnnotationSite claims every site and drops it.
func (r *trialTypeResolver) deferAnnotationSite(ast.BLangNode) bool { return true }

func (r *trialTypeResolver) opaqueContext() *opaque.Context { return r.parentResolver.opaqueContext() }

func (r *trialTypeResolver) traceSpan() context.TraceSpan { return r.parentResolver.traceSpan() }
func (r *trialTypeResolver) setTraceSpan(span context.TraceSpan) {
	r.parentResolver.setTraceSpan(span)
}

func (r *trialTypeResolver) nodeType(node ast.BLangActionOrExpression) semtypes.SemType {
	if ty, ok := r.nodeTypes[node]; ok {
		return ty
	}
	return r.parentResolver.nodeType(node)
}

func (r *trialTypeResolver) setNodeType(node ast.BLangActionOrExpression, ty semtypes.SemType) {
	put(&r.nodeTypes, node, ty)
}

func (r *trialTypeResolver) patternType(p ast.BindingPatternNode) semtypes.SemType {
	if ty, ok := r.patternTypes[p]; ok {
		return ty
	}
	return r.parentResolver.patternType(p)
}

func (r *trialTypeResolver) setPatternType(p ast.BindingPatternNode, ty semtypes.SemType) {
	put(&r.patternTypes, p, ty)
}

func (r *trialTypeResolver) typeData(node typeDataNode) ast.TypeData {
	if data, ok := r.typeDatas[node]; ok {
		return data
	}
	return r.parentResolver.typeData(node)
}

func (r *trialTypeResolver) setTypeData(node typeDataNode, data ast.TypeData) {
	put(&r.typeDatas, node, data)
}

func (r *trialTypeResolver) typeDataType(data *ast.TypeData) semtypes.SemType {
	if ty, ok := r.typeDataTypes[data]; ok {
		return ty
	}
	return r.parentResolver.typeDataType(data)
}

func (r *trialTypeResolver) setTypeDataType(data *ast.TypeData, ty semtypes.SemType) {
	put(&r.typeDataTypes, data, ty)
}

func (r *trialTypeResolver) literalValue(node *ast.BLangLiteral) any {
	if value, ok := r.literalValues[node]; ok {
		return value
	}
	return r.parentResolver.literalValue(node)
}

func (r *trialTypeResolver) setLiteralValue(node *ast.BLangLiteral, value any) {
	put(&r.literalValues, node, value)
}

func (r *trialTypeResolver) nodeSymbol(node symbolNode) model.SymbolRef {
	if ref, ok := r.nodeSymbols[node]; ok {
		return ref
	}
	return r.parentResolver.nodeSymbol(node)
}

func (r *trialTypeResolver) setNodeSymbol(node symbolNode, ref model.SymbolRef) {
	put(&r.nodeSymbols, node, ref)
}

func (r *trialTypeResolver) setMethodSymbol(node methodSymbolNode, ref model.SymbolRef) {
	put(&r.methodSymbols, node, ref)
}

func (r *trialTypeResolver) invocationRawSymbol(inv invocable) model.Symbol {
	if symbol, ok := r.rawSymbols[inv]; ok {
		return symbol
	}
	return r.parentResolver.invocationRawSymbol(inv)
}

func (r *trialTypeResolver) setInvocationResolvedSymbol(inv invocable, ref model.SymbolRef) {
	put[invocable, model.Symbol](&r.rawSymbols, inv, &ref)
}

func (r *trialTypeResolver) invocationCallArgs(inv invocable) []ast.BLangExpression {
	if args, ok := r.callArgs[inv]; ok {
		return args
	}
	return r.parentResolver.invocationCallArgs(inv)
}

func (r *trialTypeResolver) setInvocationCallArgs(inv invocable, args []ast.BLangExpression) {
	put(&r.callArgs, inv, args)
}

// moveLangLibReceiver records args as the call arguments of expr, which then has no receiver.
func (r *trialTypeResolver) moveLangLibReceiver(expr *ast.BLangInvocation, args []ast.BLangExpression, pkgAlias ast.BLangIdentifier) {
	put[invocable](&r.callArgs, expr, args)
	put(&r.langLibAliases, expr, pkgAlias)
}

func (r *trialTypeResolver) clearStreamOperationSymbol(expr *ast.BLangInvocation) {
	put[invocable, model.Symbol](&r.rawSymbols, expr, nil)
}

func (r *trialTypeResolver) isLaxAccess(expr *ast.BLangFieldBaseAccess) bool {
	return r.laxAccesses[expr] || r.parentResolver.isLaxAccess(expr)
}

func (r *trialTypeResolver) setLaxAccess(expr *ast.BLangFieldBaseAccess) {
	put(&r.laxAccesses, expr, true)
}

func (r *trialTypeResolver) newExpressionArgs(node *ast.BLangNewExpression) []ast.BLangExpression {
	if result, ok := r.newExpressions[node]; ok {
		return result.args
	}
	return r.parentResolver.newExpressionArgs(node)
}

func (r *trialTypeResolver) setNewExpressionResult(node *ast.BLangNewExpression, args []ast.BLangExpression, classRef model.SymbolRef) {
	put(&r.newExpressions, node, newExpressionResult{args: args, classRef: classRef})
}

func (r *trialTypeResolver) setErrorConstructorDefaults(node *ast.BLangErrorConstructorExpr, defaults []model.FieldDefault) {
	put(&r.errorDefaults, node, defaults)
}

func (r *trialTypeResolver) mappingConstructorInherentType(node *ast.BLangMappingConstructorExpr) semtypes.MappingAtomicType {
	if inherent, ok := r.mappingConstructors[node]; ok {
		return inherent.atom
	}
	return r.parentResolver.mappingConstructorInherentType(node)
}

func (r *trialTypeResolver) mappingConstructorFieldDefaults(node *ast.BLangMappingConstructorExpr) []model.FieldDefault {
	if inherent, ok := r.mappingConstructors[node]; ok {
		return inherent.defaults
	}
	return r.parentResolver.mappingConstructorFieldDefaults(node)
}

func (r *trialTypeResolver) setMappingConstructorInherentType(node *ast.BLangMappingConstructorExpr, atom semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	put(&r.mappingConstructors, node, mappingInherentType{atom: atom, defaults: defaults})
}

func (r *trialTypeResolver) setTableConstructorKeySequence(node *ast.BLangTableConstructorExpr, keySequence []string) {
	put(&r.tableKeySequences, node, keySequence)
}

func (r *trialTypeResolver) setQueryConstructsReadonly(node *ast.BLangQueryExpr, constructsReadonly bool) {
	put(&r.queryReadonly, node, constructsReadonly)
}

func (r *trialTypeResolver) listConstructorInherentType(node *ast.BLangListConstructorExpr) semtypes.ListAtomicType {
	if inherent, ok := r.listConstructors[node]; ok {
		return inherent.atom
	}
	return r.parentResolver.listConstructorInherentType(node)
}

func (r *trialTypeResolver) listConstructorSpreadMembers(node *ast.BLangListConstructorExpr) []bool {
	if inherent, ok := r.listConstructors[node]; ok {
		return inherent.spreadMembers
	}
	return r.parentResolver.listConstructorSpreadMembers(node)
}

func (r *trialTypeResolver) setListConstructorInherentType(node *ast.BLangListConstructorExpr, atom semtypes.ListAtomicType, spreadMembers []bool) {
	put(&r.listConstructors, node, listInherentType{atom: atom, spreadMembers: spreadMembersIfAny(spreadMembers)})
}

func (r *trialTypeResolver) functionTypedSignature(fn model.SymbolRef) model.TypedFunctionSignature {
	if sig, ok := r.typedSignatures[fn]; ok {
		return sig
	}
	return r.parentResolver.functionTypedSignature(fn)
}

func (r *trialTypeResolver) setFunctionTypedSignature(fn model.SymbolRef, sig model.TypedFunctionSignature) {
	put(&r.typedSignatures, fn, sig)
}

func (r *trialTypeResolver) typeDefinition(field *semtypes.Definition) semtypes.Definition {
	if defn, ok := r.typeDefinitions[field]; ok {
		return defn
	}
	return r.parentResolver.typeDefinition(field)
}

func (r *trialTypeResolver) setTypeDefinition(field *semtypes.Definition, defn semtypes.Definition) {
	put(&r.typeDefinitions, field, defn)
}

func (r *trialTypeResolver) xmlStepLowering(expr *ast.BLangXMLStepExpression) ast.BLangExpression {
	return r.parentResolver.xmlStepLowering(expr)
}

// setXMLStepLowering stores the lowering in the parent.
func (r *trialTypeResolver) setXMLStepLowering(expr *ast.BLangXMLStepExpression, lowered ast.BLangExpression) {
	r.parentResolver.setXMLStepLowering(expr, lowered)
}

// addScopeSymbol adds nothing and returns an empty ref.
func (r *trialTypeResolver) addScopeSymbol(model.Scope, string, model.Symbol) (model.SymbolRef, bool) {
	return model.SymbolRef{}, true
}

func (r *trialTypeResolver) inTrial() bool { return true }
