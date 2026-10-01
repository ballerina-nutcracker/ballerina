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

// Package context represents the front end state
package context

import (
	"slices"
	"sync"

	"github.com/ballerina-nutcracker/ballerina/context/internal/workermessages"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
	"github.com/ballerina-nutcracker/ballerina/values"
)

// CompilerContext maintains frontend stage state for a package.
type CompilerContext struct {
	env         *CompilerEnvironment
	mu          sync.Mutex
	diagnostics []diagnostics.Diagnostic
	warnings    []diagnostics.Diagnostic
	// unusedInferredVars holds unused single-use var captures, whose diagnostic
	// depends on their inferred type and so is reported after type resolution.
	unusedInferredVars map[model.SymbolRef]struct{}
}

func (c *CompilerContext) DiagnosticEnv() *diagnostics.DiagnosticEnv {
	return c.env.DiagnosticEnv()
}

func (c *CompilerContext) NewSymbolSpace(packageID model.PackageID) *model.SymbolSpace {
	return c.env.NewSymbolSpace(packageID)
}

func (c *CompilerContext) NewModuleScope(pkg model.PackageID, prefixes map[string]model.ExportedSymbolSpace) *model.ModuleScope {
	return c.env.NewModuleScope(pkg, prefixes)
}

func (c *CompilerContext) NewBlockScope(parent model.Scope, pkg model.PackageID) *model.BlockScope {
	return c.env.NewBlockScope(parent, pkg)
}

func (c *CompilerContext) AddSymbolToSameSpace(ref model.SymbolRef, name string, symbol model.Symbol) model.SymbolRef {
	return c.env.AddSymbolToSameSpace(ref, name, symbol)
}

func (c *CompilerContext) GetSymbol(symbol model.SymbolRef) model.Symbol {
	return c.env.GetSymbol(symbol)
}

func (c *CompilerContext) SymbolPackage(symbol model.SymbolRef) model.PackageIdentifier {
	return c.env.SymbolPackage(symbol)
}

// CreateNarrowedSymbol create a narrowed symbol for the given baseRef symbol. IMPORTANT: baseRef must be the actual symbol
// not a narrowed symbol.
func (c *CompilerContext) CreateNarrowedSymbol(baseRef model.SymbolRef) model.SymbolRef {
	return c.env.CreateNarrowedSymbol(baseRef)
}

func (c *CompilerContext) CreateFunctionSymbol(space *model.SymbolSpace, name string, signature model.TypedFunctionSignature, fnTy semtypes.SemType) model.SymbolRef {
	return c.env.CreateFunctionSymbol(space, name, signature, fnTy)
}

func (c *CompilerContext) AllocateFunctionSignature(params []model.Param, hasRest bool) model.FunctionSignatureRef {
	return c.env.AllocateFunctionSignature(params, hasRest)
}

func (c *CompilerContext) AssociateFunctionSignature(fn model.SymbolRef, ref model.FunctionSignatureRef) bool {
	return c.env.AssociateFunctionSignature(fn, ref)
}

func (c *CompilerContext) FunctionSignatureRef(fn model.SymbolRef) (model.FunctionSignatureRef, bool) {
	return c.env.FunctionSignatureRef(fn)
}

func (c *CompilerContext) AssociateReturnFunctionSignature(source, target model.FunctionSignatureRef) bool {
	return c.env.AssociateReturnFunctionSignature(source, target)
}

func (c *CompilerContext) ReturnFunctionSignatureRef(source model.FunctionSignatureRef) (model.FunctionSignatureRef, bool) {
	return c.env.ReturnFunctionSignatureRef(source)
}

func (c *CompilerContext) UpdateFunctionSignatureIncludedRecords(ref model.FunctionSignatureRef, includedRecords []*model.IncludedRecordMetadata) {
	c.env.UpdateFunctionSignatureIncludedRecords(ref, includedRecords)
}

func (c *CompilerContext) GetFunctionSignature(fn model.SymbolRef) (model.UntypedFunctionSignature, bool) {
	return c.env.GetFunctionSignature(fn)
}

func (c *CompilerContext) GetFunctionSignatureByRef(ref model.FunctionSignatureRef) model.UntypedFunctionSignature {
	return c.env.GetFunctionSignatureByRef(ref)
}

func (c *CompilerContext) UnnarrowedSymbol(symbol model.SymbolRef) model.SymbolRef {
	return c.env.UnnarrowedSymbol(symbol)
}

func (c *CompilerContext) SymbolName(symbol model.SymbolRef) string {
	return c.env.GetSymbol(symbol).Name()
}

func (c *CompilerContext) SymbolType(symbol model.SymbolRef) semtypes.SemType {
	return c.env.GetSymbol(symbol).Type()
}

func (c *CompilerContext) FunctionTypedSignature(symbol model.SymbolRef) (model.TypedFunctionSignature, bool) {
	return c.env.FunctionTypedSignature(symbol)
}

func (c *CompilerContext) SetFunctionTypedSignature(symbol model.SymbolRef, signature model.TypedFunctionSignature) bool {
	return c.env.SetFunctionTypedSignature(symbol, signature)
}

func (c *CompilerContext) DependentlyTypedFunctionType(symbol model.SymbolRef) ([]semtypes.SemType, model.TypeOp, bool) {
	return c.env.DependentlyTypedFunctionType(symbol)
}

func (c *CompilerContext) SetDependentlyTypedFunctionType(symbol model.SymbolRef, paramTypes []semtypes.SemType, returnType model.TypeOp) bool {
	return c.env.SetDependentlyTypedFunctionType(symbol, paramTypes, returnType)
}

func (c *CompilerContext) SymbolLocation(symbol model.SymbolRef) diagnostics.Location {
	return c.env.SymbolLocation(symbol)
}

func (c *CompilerContext) SymbolKind(symbol model.SymbolRef) model.SymbolKind {
	return c.env.GetSymbol(symbol).Kind()
}

func (c *CompilerContext) SymbolIsPublic(symbol model.SymbolRef) bool {
	return c.env.SymbolIsPublic(symbol)
}

// SymbolMembers returns the members of a record, object type or class
// symbol, including those added by type inclusion.
func (c *CompilerContext) SymbolMembers(symbol model.SymbolRef) []model.InclusionMember {
	carrier, ok := c.env.GetSymbol(symbol).(model.MemberCarrier)
	if !ok {
		return nil
	}
	return carrier.Members()
}

func (c *CompilerContext) SymbolIsClass(symbol model.SymbolRef) bool {
	return c.env.SymbolIsClass(symbol)
}

func (c *CompilerContext) ValueSymbolMetadata(symbol model.SymbolRef) (ValueSymbolMetadata, bool) {
	return c.env.ValueSymbolMetadata(symbol)
}

func (c *CompilerContext) NewCaptureGroup() model.CaptureGroupRef {
	return c.env.newCaptureGroup()
}

func (c *CompilerContext) AddToCaptureGroup(group model.CaptureGroupRef, ref model.SymbolRef) {
	c.env.addToCaptureGroup(group, ref)
}

// WorkerMessageTypeStore holds the type of each worker message for type
// resolution.
type WorkerMessageTypeStore = workermessages.Store

// NewWorkerMessage allocates a worker message handle.
func (c *CompilerContext) NewWorkerMessage() model.WorkerMessageRef {
	return c.env.newWorkerMessage()
}

// WorkerMessageTypes returns the store of the worker message types published
// outside candidate trials.
func (c *CompilerContext) WorkerMessageTypes() *WorkerMessageTypeStore {
	return c.env.workerMessageTypes
}

// NewWorkerMessageTypeStore returns an empty store for a candidate trial.
func (c *CompilerContext) NewWorkerMessageTypeStore() *WorkerMessageTypeStore {
	return workermessages.NewStore()
}

func (c *CompilerContext) CaptureGroupContains(group model.CaptureGroupRef, ref model.SymbolRef) bool {
	return c.env.captureGroupContains(group, ref)
}

func (c *CompilerContext) SetSymbolType(symbol model.SymbolRef, ty semtypes.SemType) {
	c.GetSymbol(symbol).SetType(ty)
}

func (c *CompilerContext) SetXMLNamespaceURI(symbol model.SymbolRef, uri string) error {
	return model.SetXMLNamespaceURI(c.GetSymbol(symbol), uri)
}

func (c *CompilerContext) SetSymbolAnnotationValue(symbol model.SymbolRef, key string, value values.AnnotationValue) {
	c.env.SetSymbolAnnotationValue(symbol, key, value)
}

func (c *CompilerContext) SymbolAnnotationValues(symbol model.SymbolRef) values.AnnotationValues {
	return c.env.SymbolAnnotationValues(symbol)
}

func (c *CompilerContext) SetRecordFieldAnnotationValue(
	symbol model.SymbolRef,
	field string,
	key string,
	value values.AnnotationValue,
) {
	c.env.SetRecordFieldAnnotationValue(symbol, field, key, value)
}

func (c *CompilerContext) RecordFieldAnnotationValues(symbol model.SymbolRef) values.FieldAnnotationValues {
	return c.env.RecordFieldAnnotationValues(symbol)
}

func (c *CompilerContext) SetMappingDefaults(mat *semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	c.env.SetMappingDefaults(mat, defaults)
}

func (c *CompilerContext) MappingDefaults(mat *semtypes.MappingAtomicType) ([]model.FieldDefault, bool) {
	return c.env.MappingDefaults(mat)
}

func (c *CompilerContext) SetObjectMethodTable(mat *semtypes.MappingAtomicType, table model.MethodTable) {
	c.env.SetObjectMethodTable(mat, table)
}

func (c *CompilerContext) ObjectMethodTable(mat *semtypes.MappingAtomicType) (model.MethodTable, bool) {
	return c.env.ObjectMethodTable(mat)
}

// ClassInitFunctionType returns the type of the init method of the class that
// defines objectTy: the declared init's type, or `function () returns ()` (not
// isolated, see defaultInitFunctionType) when the class declares none. ok is false when objectTy has no sole
// positive object atom (semtypes.ObjectPositiveAtom), when the atom has no method
// table, or when the table's owner is not a model.ClassSymbol.
func (c *CompilerContext) ClassInitFunctionType(cx semtypes.Context, objectTy semtypes.SemType) (semtypes.SemType, bool) {
	atom, ok := semtypes.ObjectPositiveAtom(cx, objectTy)
	if !ok {
		return semtypes.SemType{}, false
	}
	table, ok := c.ObjectMethodTable(atom)
	if !ok || table.Owner.IsEmpty() {
		return semtypes.SemType{}, false
	}
	if _, ok := c.GetSymbol(table.Owner).(model.ClassSymbol); !ok {
		return semtypes.SemType{}, false
	}
	if initRef, ok := table.Methods["init"]; ok {
		return c.SymbolType(initRef), true
	}
	return c.env.defaultInitFunctionType(), true
}

func (c *CompilerContext) DistinctTypeID(symbol model.SymbolRef) int {
	return c.env.DistinctTypeID(symbol)
}

func (c *CompilerContext) DistinctTypeSymbolRef(id int) (model.SymbolRef, bool) {
	return c.env.DistinctTypeSymbolRef(id)
}

func (c *CompilerContext) RegisterLangLibDistinctTypeSymbol(packageName, typeName string, ref model.SymbolRef) bool {
	return c.env.RegisterLangLibDistinctTypeSymbol(packageName, typeName, ref)
}

func (c *CompilerContext) LangLibDistinctTypeSymbol(packageName, typeName string) (model.SymbolRef, bool) {
	return c.env.LangLibDistinctTypeSymbol(packageName, typeName)
}

func (c *CompilerContext) GetDefaultPackage() *model.PackageID {
	return c.env.GetDefaultPackage()
}

func (c *CompilerContext) NewPackageID(orgName model.Name, nameComps []model.Name, version model.Name) *model.PackageID {
	return c.env.NewPackageID(orgName, nameComps, version)
}

func (c *CompilerContext) Unimplemented(message string, pos diagnostics.Location) {
	c.addDiagnostic("UNIMPLEMENTED_ERROR", diagnostics.Fatal, message, pos)
}

func (c *CompilerContext) InternalError(message string, pos diagnostics.Location) {
	c.addDiagnostic("INTERNAL_ERROR", diagnostics.Fatal, message, pos)
}

func (c *CompilerContext) SyntaxError(message string, pos diagnostics.Location) {
	c.addDiagnostic("SYNTAX_ERROR", diagnostics.Error, message, pos)
}

func (c *CompilerContext) SemanticError(message string, pos diagnostics.Location) {
	c.addDiagnostic("SEMANTIC_ERROR", diagnostics.Error, message, pos)
}

// Warning records a warning. Warnings never stop compilation and are exposed only via Warnings.
func (c *CompilerContext) Warning(message string, pos diagnostics.Location) {
	code := "WARNING"
	diagnostic := diagnostics.CreateDiagnostic(diagnostics.NewDiagnosticInfo(&code, message, diagnostics.Warning), pos)
	c.mu.Lock()
	c.warnings = append(c.warnings, diagnostic)
	c.mu.Unlock()
}

// MarkUnusedInferredVariable records an unused single-use var capture.
func (c *CompilerContext) MarkUnusedInferredVariable(symbol model.SymbolRef) {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.unusedInferredVars[symbol] = struct{}{}
}

// IsUnusedInferredVariable reports whether symbol was recorded by MarkUnusedInferredVariable.
func (c *CompilerContext) IsUnusedInferredVariable(symbol model.SymbolRef) bool {
	c.mu.Lock()
	defer c.mu.Unlock()
	_, ok := c.unusedInferredVars[symbol]
	return ok
}

// Warnings returns the recorded warnings.
func (c *CompilerContext) Warnings() []diagnostics.Diagnostic {
	c.mu.Lock()
	defer c.mu.Unlock()
	return slices.Clone(c.warnings)
}

func (c *CompilerContext) addDiagnostic(code string, severity diagnostics.DiagnosticSeverity, message string, pos diagnostics.Location) {
	diagnostic := diagnostics.CreateDiagnostic(diagnostics.NewDiagnosticInfo(&code, message, severity), pos)
	c.mu.Lock()
	c.diagnostics = append(c.diagnostics, diagnostic)
	c.mu.Unlock()
}

// HasDiagnostics reports whether any error or fatal diagnostic was recorded.
// It excludes warnings, which are exposed via Warnings.
func (c *CompilerContext) HasDiagnostics() bool {
	c.mu.Lock()
	defer c.mu.Unlock()
	return len(c.diagnostics) > 0
}

// HasErrors reports whether any error or fatal diagnostic was recorded.
// It excludes warnings, which are exposed via Warnings. Type resolution calls it
// while other goroutines report diagnostics.
func (c *CompilerContext) HasErrors() bool {
	c.mu.Lock()
	defer c.mu.Unlock()
	for _, diag := range c.diagnostics {
		switch diag.DiagnosticInfo().Severity() {
		case diagnostics.Error, diagnostics.Fatal:
			return true
		case diagnostics.Warning:
		}
	}
	return false
}

// Diagnostics returns the recorded error and fatal diagnostics.
// It excludes warnings, which are exposed via Warnings.
func (c *CompilerContext) Diagnostics() []diagnostics.Diagnostic {
	c.mu.Lock()
	defer c.mu.Unlock()
	return slices.Clone(c.diagnostics)
}

func NewCompilerContext(env *CompilerEnvironment) *CompilerContext {
	return &CompilerContext{
		env:                env,
		unusedInferredVars: make(map[model.SymbolRef]struct{}),
	}
}

// GetTypeEnv returns the type environment for this context
func (c *CompilerContext) GetTypeEnv() semtypes.Env {
	return c.env.GetTypeEnv()
}

func (c *CompilerContext) GetNextAnonymousFunctionKey(packageID *model.PackageID) string {
	return c.env.GetNextAnonymousFunctionKey(packageID)
}

func (c *CompilerContext) GetNextAnonymousTypeKey(packageID *model.PackageID) string {
	return c.env.GetNextAnonymousTypeKey(packageID)
}
