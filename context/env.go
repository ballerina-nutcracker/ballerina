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

package context

import (
	"strconv"
	"sync"

	"github.com/ballerina-nutcracker/ballerina/common/constants"
	"github.com/ballerina-nutcracker/ballerina/context/internal/capturegroups"
	"github.com/ballerina-nutcracker/ballerina/context/internal/functionsignatures"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
	"github.com/ballerina-nutcracker/ballerina/values"
)

type distinctTypeTracker struct {
	mu     sync.Mutex
	ids    map[model.SymbolRef]int
	refs   map[int]model.SymbolRef
	nextID int
}

type langLibDistinctTypeKey struct {
	packageName string
	typeName    string
}

type langLibDistinctTypeRegistry struct {
	mu      sync.RWMutex
	symbols map[langLibDistinctTypeKey]model.SymbolRef
}

func newLangLibDistinctTypeRegistry() langLibDistinctTypeRegistry {
	return langLibDistinctTypeRegistry{symbols: make(map[langLibDistinctTypeKey]model.SymbolRef)}
}

func (r *langLibDistinctTypeRegistry) register(packageName, typeName string, ref model.SymbolRef) bool {
	r.mu.Lock()
	defer r.mu.Unlock()
	key := langLibDistinctTypeKey{packageName: packageName, typeName: typeName}
	if existing, ok := r.symbols[key]; ok {
		return existing == ref
	}
	r.symbols[key] = ref
	return true
}

func (r *langLibDistinctTypeRegistry) lookup(packageName, typeName string) (model.SymbolRef, bool) {
	r.mu.RLock()
	defer r.mu.RUnlock()
	ref, ok := r.symbols[langLibDistinctTypeKey{packageName: packageName, typeName: typeName}]
	return ref, ok
}

func newDistinctTypeTracker() distinctTypeTracker {
	return distinctTypeTracker{
		ids:  make(map[model.SymbolRef]int),
		refs: make(map[int]model.SymbolRef),
	}
}

func (t *distinctTypeTracker) id(symbol model.SymbolRef) int {
	t.mu.Lock()
	defer t.mu.Unlock()
	if id, ok := t.ids[symbol]; ok {
		return id
	}
	id := t.nextID
	t.nextID++
	t.ids[symbol] = id
	t.refs[id] = symbol
	return id
}

func (t *distinctTypeTracker) symbolRef(id int) (model.SymbolRef, bool) {
	t.mu.Lock()
	defer t.mu.Unlock()
	ref, ok := t.refs[id]
	return ref, ok
}

// CompilerEnvironment maintain the shared state of the frontend.
type CompilerEnvironment struct {
	anonCountMu                sync.Mutex // guards anonTypeCount and anonFuncCount only
	anonTypeCount              map[*model.PackageID]int
	anonFuncCount              map[*model.PackageID]int
	bindingPatternCountMu      sync.Mutex // guards bindingPatternCount only
	bindingPatternCount        map[*model.PackageID]int
	packageInterner            *model.PackageIDInterner
	symbolSpaces               []*model.SymbolSpace
	symbolSpacesMu             sync.RWMutex // we need this because desugaring add new init functions concurrently we shouldn't need this if the spaces are scoped to the module, may be we should do that?
	typeEnv                    semtypes.Env
	underlyingSymbol           sync.Map
	functionSignatures         functionsignatures.Store
	captureGroups              capturegroups.Store
	distinctTypes              distinctTypeTracker
	langLibDistinctTypeSymbols langLibDistinctTypeRegistry
	mappingDefaults            sync.Map // *semtypes.MappingAtomicType -> []model.FieldDefault
	objectMethodTables         sync.Map // *semtypes.MappingAtomicType -> model.MethodTable
	defaultInitOnce            sync.Once
	defaultInitFnTy            semtypes.SemType
	// symbolAnnotations holds annotation values keyed by symbol ref, instead of
	// a field on each symbol — most symbols carry no annotations, so this avoids
	// a per-symbol word and keeps lookup keyed by reference. Values are written
	// single-threaded during top-level resolution and read concurrently later.
	symbolAnnotations sync.Map // model.SymbolRef -> values.AnnotationValues
	// recordFieldAnnotations holds the annotation values attached to individual
	// record fields, keyed by the enclosing type definition's symbol ref. Record
	// types are structural, so a field has no symbol of its own to key on.
	recordFieldAnnotations sync.Map // model.SymbolRef -> values.FieldAnnotationValues
	traceState             traceState
	diagnosticContext      *diagnostics.DiagnosticEnv
}

// SetSymbolAnnotationValue records an annotation value for the given symbol.
func (c *CompilerEnvironment) SetSymbolAnnotationValue(symbol model.SymbolRef, key string, value values.AnnotationValue) {
	actual, _ := c.symbolAnnotations.LoadOrStore(symbol, values.NewAnnotationValues())
	actual.(values.AnnotationValues)[key] = value
}

// SymbolAnnotationValues returns the annotation values for the given symbol, or
// an empty set if it has none. Callers should treat the returned map as
// read-only compiler metadata.
func (c *CompilerEnvironment) SymbolAnnotationValues(symbol model.SymbolRef) values.AnnotationValues {
	if av, ok := c.symbolAnnotations.Load(symbol); ok {
		return av.(values.AnnotationValues)
	}
	return values.NewAnnotationValues()
}

// SetRecordFieldAnnotationValue records an annotation value attached to the
// field named field of the record type defined by symbol.
func (c *CompilerEnvironment) SetRecordFieldAnnotationValue(
	symbol model.SymbolRef,
	field string,
	key string,
	value values.AnnotationValue,
) {
	actual, _ := c.recordFieldAnnotations.LoadOrStore(symbol, values.NewFieldAnnotationValues())
	actual.(values.FieldAnnotationValues).Set(field, key, value)
}

// RecordFieldAnnotationValues returns the per-field annotation values for the
// record type defined by symbol, or an empty set if it has none. Callers should
// treat the returned map as read-only compiler metadata.
func (c *CompilerEnvironment) RecordFieldAnnotationValues(symbol model.SymbolRef) values.FieldAnnotationValues {
	if av, ok := c.recordFieldAnnotations.Load(symbol); ok {
		return av.(values.FieldAnnotationValues)
	}
	return values.NewFieldAnnotationValues()
}

// SetMappingDefaults associates a package-level mapping atom with its field defaults.
// Callers must not mutate defaults after storing them.
func (c *CompilerEnvironment) SetMappingDefaults(mat *semtypes.MappingAtomicType, defaults []model.FieldDefault) {
	c.mappingDefaults.Store(mat, defaults)
}

// MappingDefaults returns the field defaults associated with a package-level mapping atom.
// Callers must treat the returned slice as read-only.
func (c *CompilerEnvironment) MappingDefaults(mat *semtypes.MappingAtomicType) ([]model.FieldDefault, bool) {
	defaults, ok := c.mappingDefaults.Load(mat)
	if !ok {
		return nil, false
	}
	return defaults.([]model.FieldDefault), true
}

// MappingDefaultsSnapshot returns the stored field defaults for symbol-table
// serialization. Only the top-level map is copied; the returned slices alias the
// stored defaults, so callers must treat them as read-only.
func (c *CompilerEnvironment) MappingDefaultsSnapshot() map[*semtypes.MappingAtomicType][]model.FieldDefault {
	snapshot := make(map[*semtypes.MappingAtomicType][]model.FieldDefault)
	c.mappingDefaults.Range(func(key, value any) bool {
		snapshot[key.(*semtypes.MappingAtomicType)] = value.([]model.FieldDefault)
		return true
	})
	return snapshot
}

// SetObjectMethodTable associates an object atom with its method table.
// Callers must not mutate the table after storing it.
func (c *CompilerEnvironment) SetObjectMethodTable(mat *semtypes.MappingAtomicType, table model.MethodTable) {
	c.objectMethodTables.Store(mat, table)
}

// ObjectMethodTable returns the method table associated with an object atom.
// Callers must treat the result as read-only.
func (c *CompilerEnvironment) ObjectMethodTable(mat *semtypes.MappingAtomicType) (model.MethodTable, bool) {
	table, ok := c.objectMethodTables.Load(mat)
	if !ok {
		return model.MethodTable{}, false
	}
	return table.(model.MethodTable), true
}

// ObjectMethodTableSnapshot returns the stored method tables for serialization.
// Only the top-level map is copied; each table's Methods map aliases the stored
// table, so callers must treat them as read-only.
func (c *CompilerEnvironment) ObjectMethodTableSnapshot() map[*semtypes.MappingAtomicType]model.MethodTable {
	snapshot := make(map[*semtypes.MappingAtomicType]model.MethodTable)
	c.objectMethodTables.Range(func(key, value any) bool {
		snapshot[key.(*semtypes.MappingAtomicType)] = value.(model.MethodTable)
		return true
	})
	return snapshot
}

func (c *CompilerEnvironment) DiagnosticEnv() *diagnostics.DiagnosticEnv {
	return c.diagnosticContext
}

func (c *CompilerEnvironment) NewSymbolSpace(packageID model.PackageID) *model.SymbolSpace {
	c.symbolSpacesMu.Lock()
	space := model.NewSymbolSpaceInner(packageID, len(c.symbolSpaces))
	c.symbolSpaces = append(c.symbolSpaces, space)
	c.symbolSpacesMu.Unlock()
	return space
}

func (c *CompilerEnvironment) NewModuleScope(pkg model.PackageID, prefixes map[string]model.ExportedSymbolSpace) *model.ModuleScope {
	if prefixes == nil {
		prefixes = make(map[string]model.ExportedSymbolSpace)
	}
	return &model.ModuleScope{
		Main:       c.NewSymbolSpace(pkg),
		Prefix:     prefixes,
		Annotation: c.NewSymbolSpace(pkg),
	}
}

func (c *CompilerEnvironment) NewBlockScope(parent model.Scope, pkg model.PackageID) *model.BlockScope {
	return &model.BlockScope{
		Parent: parent,
		Main:   c.NewSymbolSpace(pkg),
	}
}

func (c *CompilerEnvironment) GetSymbol(symbol model.SymbolRef) model.Symbol {
	return c.symbolSpace(symbol.SpaceIndex).SymbolAt(symbol.Index)
}

func (c *CompilerEnvironment) symbolSpace(index int) *model.SymbolSpace {
	c.symbolSpacesMu.RLock()
	defer c.symbolSpacesMu.RUnlock()
	// We treat 0,0 as empty space
	return c.symbolSpaces[index-1]
}

func (c *CompilerEnvironment) SymbolPackage(symbol model.SymbolRef) model.PackageIdentifier {
	if symbol.IsEmpty() {
		panic("cannot get package for empty symbol ref") //nolint:forbidigo // Empty symbol references violate a compiler invariant.
	}
	return c.symbolSpace(symbol.SpaceIndex).Pkg
}

// FindSymbol is used for symbol serialization, and is not meant to be used by other parts. This lookup is
// potentially very slow and you should have a symbolRef in the AST for anywhere that you may need a symbol
func (c *CompilerEnvironment) FindSymbol(pkg model.PackageIdentifier, name string) (model.SymbolRef, bool) {
	c.symbolSpacesMu.RLock()
	spaces := append([]*model.SymbolSpace(nil), c.symbolSpaces...)
	c.symbolSpacesMu.RUnlock()
	for _, space := range spaces {
		if space.Pkg != pkg {
			continue
		}
		if ref, ok := space.GetSymbol(name); ok {
			return ref, true
		}
	}
	return model.SymbolRef{}, false
}

func (c *CompilerEnvironment) AddSymbolToSameSpace(ref model.SymbolRef, name string, symbol model.Symbol) model.SymbolRef {
	space := c.symbolSpace(ref.SpaceIndex)
	space.AddSymbol(name, symbol)
	newRef, _ := space.GetSymbol(name)
	return newRef
}

// CreateNarrowedSymbol create a narrowed symbol for the given baseRef symbol. IMPORTANT: baseRef must be the actual symbol
// not a narrowed symbol.
func (c *CompilerEnvironment) CreateNarrowedSymbol(baseRef model.SymbolRef) model.SymbolRef {
	symbolSpace := c.symbolSpace(baseRef.SpaceIndex)
	underlyingSymbolCopy := c.GetSymbol(baseRef).Copy()
	symbolIndex := symbolSpace.AppendSymbol(underlyingSymbolCopy)
	narrowedSymbol := model.SymbolRef{
		SpaceIndex: baseRef.SpaceIndex,
		Index:      symbolIndex,
	}
	c.underlyingSymbol.Store(narrowedSymbol, baseRef)
	return narrowedSymbol
}

func (c *CompilerEnvironment) CreateFunctionSymbol(space *model.SymbolSpace, name string, signature model.TypedFunctionSignature, fnTy semtypes.SemType) model.SymbolRef {
	sym := model.NewFunctionSymbol(name, signature, false, diagnostics.NewBuiltinLocation())
	sym.SetType(fnTy)
	symbolIndex := space.AppendSymbol(sym)
	return space.RefAt(symbolIndex)
}

func (c *CompilerEnvironment) AllocateFunctionSignature(params []model.Param, hasRest bool) model.FunctionSignatureRef {
	return c.functionSignatures.Allocate(params, hasRest)
}

func (c *CompilerEnvironment) AssociateFunctionSignature(sym model.SymbolRef, ref model.FunctionSignatureRef) bool {
	return c.functionSignatures.Associate(sym, ref)
}

func (c *CompilerEnvironment) FunctionSignatureRef(sym model.SymbolRef) (model.FunctionSignatureRef, bool) {
	return c.functionSignatures.Ref(sym)
}

func (c *CompilerEnvironment) AssociateReturnFunctionSignature(source, target model.FunctionSignatureRef) bool {
	return c.functionSignatures.AssociateReturn(source, target)
}

func (c *CompilerEnvironment) ReturnFunctionSignatureRef(source model.FunctionSignatureRef) (model.FunctionSignatureRef, bool) {
	return c.functionSignatures.ReturnRef(source)
}

func (c *CompilerEnvironment) UpdateFunctionSignatureIncludedRecords(ref model.FunctionSignatureRef, includedRecords []*model.IncludedRecordMetadata) {
	c.functionSignatures.UpdateIncludedRecords(ref, includedRecords)
}

func (c *CompilerEnvironment) GetFunctionSignature(fn model.SymbolRef) (model.UntypedFunctionSignature, bool) {
	return c.functionSignatures.Get(fn)
}

func (c *CompilerEnvironment) GetFunctionSignatureByRef(ref model.FunctionSignatureRef) model.UntypedFunctionSignature {
	return c.functionSignatures.GetByRef(ref)
}

func (c *CompilerEnvironment) UnnarrowedSymbol(symbol model.SymbolRef) model.SymbolRef {
	if underlying, ok := c.underlyingSymbol.Load(symbol); ok {
		return underlying.(model.SymbolRef)
	}
	return symbol
}

func (c *CompilerEnvironment) SymbolName(symbol model.SymbolRef) string {
	return c.GetSymbol(symbol).Name()
}

func (c *CompilerEnvironment) SymbolType(symbol model.SymbolRef) semtypes.SemType {
	return c.GetSymbol(symbol).Type()
}

func (c *CompilerEnvironment) FunctionTypedSignature(symbol model.SymbolRef) (model.TypedFunctionSignature, bool) {
	function, ok := c.GetSymbol(symbol).(model.FunctionSymbol)
	if !ok {
		return model.TypedFunctionSignature{}, false
	}
	if _, dependent := function.(model.DependentlyTypedFunctionSymbol); dependent {
		return model.TypedFunctionSignature{}, false
	}
	return function.TypedSignature(), true
}

func (c *CompilerEnvironment) SetFunctionTypedSignature(symbol model.SymbolRef, signature model.TypedFunctionSignature) bool {
	function, ok := c.GetSymbol(symbol).(model.FunctionSymbol)
	if !ok {
		return false
	}
	if _, dependent := function.(model.DependentlyTypedFunctionSymbol); dependent {
		return false
	}
	function.SetTypedSignature(signature)
	return true
}

func (c *CompilerEnvironment) DependentlyTypedFunctionType(symbol model.SymbolRef) ([]semtypes.SemType, model.TypeOp, bool) {
	function, ok := c.GetSymbol(symbol).(model.DependentlyTypedFunctionSymbol)
	if !ok {
		return nil, nil, false
	}
	return function.ParamTypes(), function.ReturnType(), true
}

func (c *CompilerEnvironment) SetDependentlyTypedFunctionType(symbol model.SymbolRef, paramTypes []semtypes.SemType, returnType model.TypeOp) bool {
	function, ok := c.GetSymbol(symbol).(model.DependentlyTypedFunctionSymbol)
	if !ok {
		return false
	}
	function.SetParamTypes(paramTypes)
	function.SetReturnType(returnType)
	return true
}

func (c *CompilerEnvironment) SymbolLocation(symbol model.SymbolRef) diagnostics.Location {
	return c.GetSymbol(symbol).Location()
}

func (c *CompilerEnvironment) SymbolKind(symbol model.SymbolRef) model.SymbolKind {
	return c.GetSymbol(symbol).Kind()
}

func (c *CompilerEnvironment) SymbolIsPublic(symbol model.SymbolRef) bool {
	return c.GetSymbol(symbol).IsPublic()
}

func (c *CompilerEnvironment) SymbolIsClass(symbol model.SymbolRef) bool {
	_, ok := c.GetSymbol(symbol).(model.ClassSymbol)
	return ok
}

type ValueSymbolMetadata struct {
	Parameter    bool
	Final        bool
	Const        bool
	Configurable bool
	Isolated     bool
	TopLevel     bool
}

func (c *CompilerEnvironment) ValueSymbolMetadata(symbol model.SymbolRef) (ValueSymbolMetadata, bool) {
	valueSymbol, ok := c.GetSymbol(symbol).(model.ValueSymbol)
	if !ok {
		return ValueSymbolMetadata{}, false
	}
	return ValueSymbolMetadata{
		Parameter:    valueSymbol.IsParameter(),
		Final:        valueSymbol.IsFinal(),
		Const:        valueSymbol.IsConst(),
		Configurable: valueSymbol.IsConfigurable(),
		Isolated:     valueSymbol.IsIsolated(),
		TopLevel:     valueSymbol.IsTopLevel(),
	}, true
}

func (c *CompilerEnvironment) newCaptureGroup() model.CaptureGroupRef {
	return c.captureGroups.Allocate()
}

func (c *CompilerEnvironment) addToCaptureGroup(group model.CaptureGroupRef, ref model.SymbolRef) {
	c.captureGroups.Add(group, ref)
}

func (c *CompilerEnvironment) captureGroupContains(group model.CaptureGroupRef, ref model.SymbolRef) bool {
	return c.captureGroups.Contains(group, ref)
}

func (c *CompilerEnvironment) SetSymbolType(symbol model.SymbolRef, ty semtypes.SemType) {
	c.GetSymbol(symbol).SetType(ty)
}

func (c *CompilerEnvironment) DistinctTypeID(symbol model.SymbolRef) int {
	return c.distinctTypes.id(symbol)
}

func (c *CompilerEnvironment) DistinctTypeSymbolRef(id int) (model.SymbolRef, bool) {
	return c.distinctTypes.symbolRef(id)
}

func (c *CompilerEnvironment) RegisterLangLibDistinctTypeSymbol(packageName, typeName string, ref model.SymbolRef) bool {
	return c.langLibDistinctTypeSymbols.register(packageName, typeName, ref)
}

func (c *CompilerEnvironment) LangLibDistinctTypeSymbol(packageName, typeName string) (model.SymbolRef, bool) {
	return c.langLibDistinctTypeSymbols.lookup(packageName, typeName)
}

func (c *CompilerEnvironment) GetDefaultPackage() *model.PackageID {
	return c.packageInterner.GetDefaultPackage()
}

func (c *CompilerEnvironment) NewPackageID(orgName model.Name, nameComps []model.Name, version model.Name) *model.PackageID {
	return model.NewPackageID(c.packageInterner, orgName, nameComps, version)
}

// TraceMode selects what the frontend trace recorder records.
type TraceMode uint8

const (
	// TraceOff records nothing.
	TraceOff TraceMode = iota
	// TracePhases records a span for every frontend invocation.
	TracePhases
	// TraceNested records the TracePhases spans and the children each phase
	// starts, giving a span tree instead of one span per phase.
	TraceNested
)

func NewCompilerEnvironment(typeEnv semtypes.Env, traceMode TraceMode) *CompilerEnvironment {
	return &CompilerEnvironment{
		anonTypeCount:              make(map[*model.PackageID]int),
		anonFuncCount:              make(map[*model.PackageID]int),
		bindingPatternCount:        make(map[*model.PackageID]int),
		packageInterner:            model.DefaultPackageIDInterner,
		functionSignatures:         functionsignatures.NewStore(),
		captureGroups:              capturegroups.NewStore(),
		distinctTypes:              newDistinctTypeTracker(),
		langLibDistinctTypeSymbols: newLangLibDistinctTypeRegistry(),
		typeEnv:                    typeEnv,
		traceState:                 newTraceState(traceMode),
		diagnosticContext:          diagnostics.NewDiagnosticEnv(),
	}
}

// GetTypeEnv returns the type environment for this context
func (c *CompilerEnvironment) GetTypeEnv() semtypes.Env {
	return c.typeEnv
}

// defaultInitFunctionType returns the type of the init method of a class that
// declares none: `function () returns ()`. It is not isolated, although
// §6.8.1.5 makes it isolated when the field initializers are, because the
// field initializers are not checked for that. Built once per environment on
// first use.
func (c *CompilerEnvironment) defaultInitFunctionType() semtypes.SemType {
	c.defaultInitOnce.Do(func() {
		env := c.typeEnv
		paramListDefn := semtypes.NewListDefinition()
		paramListTy := paramListDefn.Define(env, nil, semtypes.ListMutability(semtypes.CellMutabilityNone))
		functionDefn := semtypes.NewFunctionDefinition()
		c.defaultInitFnTy = functionDefn.Define(env, paramListTy, semtypes.Nil,
			semtypes.FunctionQualifiersFrom(env, false, false))
	})
	return c.defaultInitFnTy
}

const (
	anonPrefix      = "$anon"
	builtinAnonType = anonPrefix + "Type$builtin$"
	anonType        = anonPrefix + "Type$"
)

func (c *CompilerEnvironment) GetNextAnonymousFunctionKey(packageID *model.PackageID) string {
	c.anonCountMu.Lock()
	nextValue := c.anonFuncCount[packageID]
	c.anonFuncCount[packageID] = nextValue + 1
	c.anonCountMu.Unlock()
	return constants.AnonFunctionPrefix + "_" + strconv.Itoa(nextValue)
}

// GetNextBindingPatternRootName returns a fresh name, unique within the package, for the variable that holds the
// value a structured binding pattern is matched against.
func (c *CompilerEnvironment) GetNextBindingPatternRootName(packageID *model.PackageID) string {
	c.bindingPatternCountMu.Lock()
	nextValue := c.bindingPatternCount[packageID]
	c.bindingPatternCount[packageID] = nextValue + 1
	c.bindingPatternCountMu.Unlock()
	return "$bp$" + strconv.Itoa(nextValue)
}

func (c *CompilerEnvironment) GetNextAnonymousTypeKey(packageID *model.PackageID) string {
	c.anonCountMu.Lock()
	nextValue := c.anonTypeCount[packageID]
	c.anonTypeCount[packageID] = nextValue + 1
	c.anonCountMu.Unlock()
	if packageID != nil && model.ANNOTATIONS_PKG != packageID {
		return builtinAnonType + "_" + strconv.Itoa(nextValue)
	}
	return anonType + "_" + strconv.Itoa(nextValue)
}
