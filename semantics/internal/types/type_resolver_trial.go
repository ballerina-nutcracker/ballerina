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

// trialTypeResolver resolves an expression against one candidate. It keeps symbol types and mapping defaults in
// its own maps, reading them from the resolver it was forked from when it has no entry, owns its resolution
// context, and suppresses semantic errors. Dropping it discards the trial.
type trialTypeResolver struct {
	parentResolver        typeResolver
	resolution            typeResolutionContext
	symbolTypes           map[model.SymbolRef]semtypes.SemType
	mappingDefaultsByAtom map[*semtypes.MappingAtomicType][]model.FieldDefault
	// reported records that the trial reported an unimplemented error or failed to resolve a dependency.
	reported bool
}

// newTrial returns a trial forked from parent. Its resolution context is empty except for the parent's depth.
func newTrial(parent typeResolver) *trialTypeResolver {
	resolution := newTypeResolutionContext()
	resolution.depth = parent.resolutionContext().depth
	return &trialTypeResolver{
		parentResolver:        parent,
		resolution:            resolution,
		symbolTypes:           make(map[model.SymbolRef]semtypes.SemType),
		mappingDefaultsByAtom: make(map[*semtypes.MappingAtomicType][]model.FieldDefault),
	}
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
	r.symbolTypes[ref] = ty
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

func (r *trialTypeResolver) createFunctionSymbol(space *model.SymbolSpace, name string, sig model.TypedFunctionSignature, fnTy semtypes.SemType) model.SymbolRef {
	return r.parentResolver.createFunctionSymbol(space, name, sig, fnTy)
}

func (r *trialTypeResolver) allocateFunctionSignature(params []model.Param, hasRest bool) model.FunctionSignatureRef {
	return r.parentResolver.allocateFunctionSignature(params, hasRest)
}

func (r *trialTypeResolver) associateFunctionSignature(owner model.SymbolRef, ref model.FunctionSignatureRef) bool {
	return r.parentResolver.associateFunctionSignature(owner, ref)
}

func (r *trialTypeResolver) functionSignatureRef(owner model.SymbolRef) (model.FunctionSignatureRef, bool) {
	return r.parentResolver.functionSignatureRef(owner)
}

func (r *trialTypeResolver) returnFunctionSignatureRef(source model.FunctionSignatureRef) (model.FunctionSignatureRef, bool) {
	return r.parentResolver.returnFunctionSignatureRef(source)
}

func (r *trialTypeResolver) updateFunctionSignatureIncludedRecords(ref model.FunctionSignatureRef, includedRecords []*model.IncludedRecordMetadata) {
	r.parentResolver.updateFunctionSignatureIncludedRecords(ref, includedRecords)
}

func (r *trialTypeResolver) functionSignature(owner model.SymbolRef) (model.UntypedFunctionSignature, bool) {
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

func (r *trialTypeResolver) addImplicitImport(name string, imp ast.BLangImportPackage) {
	r.parentResolver.addImplicitImport(name, imp)
}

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
	r.mappingDefaultsByAtom[atom] = defaults
}

func (r *trialTypeResolver) mappingDefaults(atom *semtypes.MappingAtomicType) ([]model.FieldDefault, bool) {
	if defaults, ok := r.mappingDefaultsByAtom[atom]; ok {
		return defaults, true
	}
	return r.parentResolver.mappingDefaults(atom)
}

func (r *trialTypeResolver) setObjectMethodTable(atom *semtypes.MappingAtomicType, table model.MethodTable) {
	r.parentResolver.setObjectMethodTable(atom, table)
}

func (r *trialTypeResolver) objectMethodTable(atom *semtypes.MappingAtomicType) (model.MethodTable, bool) {
	return r.parentResolver.objectMethodTable(atom)
}

func (r *trialTypeResolver) currentScope() model.Scope     { return r.parentResolver.currentScope() }
func (r *trialTypeResolver) setCurrentScope(s model.Scope) { r.parentResolver.setCurrentScope(s) }

func (r *trialTypeResolver) nextXMLStepFnName() string { return r.parentResolver.nextXMLStepFnName() }

func (r *trialTypeResolver) nextMonoFnName(origName string) string {
	return r.parentResolver.nextMonoFnName(origName)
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
