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

// Package scope holds the scope contexts, rule sets and facts of the semantic
// analyzer (stage 6). The descent in package analysis pushes a context per
// semantic scope and runs the active rule sets at each node through the
// Apply* helpers; it cannot reach a parent context or call a rule. It chooses
// where facts are demanded by pushing NewStartCall or NewIsolatedVarInit;
// outside a demanding context facts carry no meaning and must not be read.
package scope

import (
	"slices"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/common"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	semcommon "github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// Context is the innermost scope of the descent. Its queries are answered by
// the package context at the root of the chain.
type Context interface {
	CompilerCtx() *context.CompilerContext
	TyCtx() semtypes.Context
	ModuleVar(model.SymbolRef) (VarDecl, bool)
	SemanticErr(msg string, loc diagnostics.Location)
	InternalErr(msg string, loc diagnostics.Location)
	UnimplementedErr(msg string, loc diagnostics.Location)
	parent() Context
	rules() []ruleSet
	factsNeeded() bool
}

// ScopeID identifies a closure within a context chain; it is the number of
// closures from the package down to and including it.
type ScopeID uint16

// ClosureKind is the kind of an expression closure.
type ClosureKind uint8

const (
	DefaultParam ClosureKind = iota
	// IsolatedFunctionTypeDefault is a parameter default of an isolated
	// function type descriptor or method declaration.
	IsolatedFunctionTypeDefault
	RecordFieldDefault
	ConfigurableDefault
)

type functionKind uint8

const (
	fnFunction functionKind = iota
	fnModuleInit
	fnMethod
	fnLambda
	fnExpressionClosure
	fnWorker
)

// invokableSignatureNode is implemented by functions, methods, lambdas'
// functions and resource methods.
type invokableSignatureNode interface {
	ast.BLangNode
	Symbol() model.SymbolRef
	IsIsolated() bool
	IsNative() bool
	GetParameters() []ast.BLangVariable
	GetRestParam() *ast.BLangVariable
	Scope() model.Scope
}

type (
	contextBase struct {
		outer Context
	}

	ruleBase struct {
		active []ruleSet
	}

	// factsBase records whether facts are computed under a context.
	factsBase struct {
		need bool
	}

	packageContext struct {
		ruleBase
		factsBase
		compilerCtx *context.CompilerContext
		tyCtx       semtypes.Context
		moduleVars  map[model.SymbolRef]VarDecl
	}

	functionContext struct {
		contextBase
		ruleBase
		factsBase
		class    ClassInfo
		retTy    semtypes.SemType
		locals   map[model.SymbolRef]VarDecl
		symbol   model.SymbolRef
		self     model.SymbolRef
		id       ScopeID
		kind     functionKind
		isolated bool
		// workerRefs maps each named worker declared in the function's body to
		// the one value reference already seen for it, nil until one is.
		workerRefs map[model.SymbolRef]*ast.BLangVarRef
		// patternImplied holds the constructors SetPatternImplied set for the destructuring assignment being
		// validated, nil outside one.
		patternImplied map[*ast.BLangMappingConstructorExpr]struct{}
	}

	lockContext struct {
		contextBase
		ruleBase
		factsBase
		lock       *ast.BLangLock
		locals     map[model.SymbolRef]struct{}
		restricted model.SymbolRef
	}

	isolatedExprContext struct {
		contextBase
		ruleBase
		factsBase
	}

	// factsContext is the scope of an expression whose facts a consumer reads;
	// it demands them and carries the parent's rules unchanged.
	factsContext struct {
		contextBase
		ruleBase
		factsBase
	}

	repeatedRegionContext struct {
		contextBase
		ruleBase
		factsBase
	}
)

var (
	_ Context = (*packageContext)(nil)
	_ Context = (*functionContext)(nil)
	_ Context = (*lockContext)(nil)
	_ Context = (*isolatedExprContext)(nil)
	_ Context = (*factsContext)(nil)
	_ Context = (*repeatedRegionContext)(nil)
)

func (c contextBase) parent() Context { return c.outer }

func (r ruleBase) rules() []ruleSet { return r.active }

func (f factsBase) factsNeeded() bool { return f.need }

func (c contextBase) CompilerCtx() *context.CompilerContext { return c.outer.CompilerCtx() }

func (c contextBase) TyCtx() semtypes.Context { return c.outer.TyCtx() }

func (c contextBase) ModuleVar(sym model.SymbolRef) (VarDecl, bool) { return c.outer.ModuleVar(sym) }

func (c contextBase) SemanticErr(msg string, loc diagnostics.Location) { c.outer.SemanticErr(msg, loc) }

func (c contextBase) InternalErr(msg string, loc diagnostics.Location) { c.outer.InternalErr(msg, loc) }

func (c contextBase) UnimplementedErr(msg string, loc diagnostics.Location) {
	c.outer.UnimplementedErr(msg, loc)
}

func (c *packageContext) parent() Context { return nil }

func (c *packageContext) CompilerCtx() *context.CompilerContext { return c.compilerCtx }

func (c *packageContext) TyCtx() semtypes.Context { return c.tyCtx }

func (c *packageContext) ModuleVar(sym model.SymbolRef) (VarDecl, bool) {
	md, ok := c.moduleVars[c.compilerCtx.UnnarrowedSymbol(sym)]
	return md, ok
}

func (c *packageContext) SemanticErr(msg string, loc diagnostics.Location) {
	c.compilerCtx.SemanticError(msg, loc)
}

func (c *packageContext) InternalErr(msg string, loc diagnostics.Location) {
	c.compilerCtx.InternalError(msg, loc)
}

func (c *packageContext) UnimplementedErr(msg string, loc diagnostics.Location) {
	c.compilerCtx.Unimplemented(msg, loc)
}

// NewPackage builds the root context of a package. It reads the module-level
// variable and constant declarations and the imported public value symbols
// to build their metadata, and reports nothing.
func NewPackage(ctx *context.CompilerContext, tyCtx semtypes.Context, pkg *ast.BLangPackage, imported map[string]model.ExportedSymbolSpace) Context {
	moduleVars := make(map[model.SymbolRef]VarDecl)
	for _, def := range pkg.GlobalVars {
		if !ast.SymbolIsSet(def.Var) {
			continue
		}
		// The variables of a binding pattern are initialized with their root
		noInit := def.Var.Expr == nil
		for _, v := range def.Variables() {
			moduleVars[v.Symbol()] = newVarDecl(ctx.SymbolType(v.Symbol()), v.IsFinal(), v.IsConfigurable(),
				v.Flags().Has(model.FlagIsolated), noInit)
		}
	}
	for _, c := range semcommon.DeclaredVariables(pkg.Constants) {
		moduleVars[c.Symbol()] = newVarDecl(ctx.SymbolType(c.Symbol()), true, c.IsConfigurable(),
			c.Flags().Has(model.FlagIsolated), false)
	}
	for _, space := range imported {
		for ref := range space.PublicMainSymbols() {
			md, ok := ctx.ValueSymbolMetadata(ref)
			if !ok || md.Parameter {
				continue
			}
			moduleVars[ref] = newVarDecl(ctx.SymbolType(ref), md.Final || md.Const, md.Configurable, md.Isolated, false)
		}
	}
	return &packageContext{
		active:      closureRules(false),
		need:        false,
		compilerCtx: ctx,
		tyCtx:       tyCtx,
		moduleVars:  moduleVars,
	}
}

// NewFunction pushes the closure of a module-level function.
func NewFunction(parent Context, node invokableSignatureNode) Context {
	fc := newFunctionContext(parent, node)
	if parent.CompilerCtx().SymbolName(node.Symbol()) == "init" {
		fc.kind = fnModuleInit
	}
	fc.isolated = node.IsIsolated() && !node.IsNative()
	return finishFunctionContext(fc, node)
}

// NewMethod pushes the closure of a method or resource method of class, a
// class or service.
func NewMethod(parent Context, node invokableSignatureNode, class ClassInfo) Context {
	fc := newFunctionContext(parent, node)
	fc.kind = fnMethod
	fc.isolated = node.IsIsolated() && !node.IsNative()
	fc.class = class
	fc.self = class.self
	return finishFunctionContext(fc, node)
}

// NewLambda pushes the closure of a lambda expression's function. Its class
// and self are inherited from the enclosing closure, and it is isolated when
// the lambda symbol's typed signature is isolated or the enclosing closure is.
func NewLambda(parent Context, node invokableSignatureNode) Context {
	fc := newFunctionContext(parent, node)
	fc.kind = fnLambda
	enclosing, hasEnclosing := EnclosingFunction(parent)
	sig, hasSig := parent.CompilerCtx().FunctionTypedSignature(node.Symbol())
	fc.isolated = (hasSig && sig.Flags&model.FuncSymbolFlagIsolated != 0) || (hasEnclosing && enclosing.IsIsolated())
	if hasEnclosing {
		fc.class, fc.self = enclosing.class, enclosing.self
	}
	return finishFunctionContext(fc, node)
}

func newFunctionContext(parent Context, node invokableSignatureNode) *functionContext {
	fc := &functionContext{
		outer:  parent,
		need:   false,
		locals: make(map[model.SymbolRef]VarDecl),
		symbol: node.Symbol(),
		id:     nextScopeID(parent),
	}
	if sig, ok := parent.CompilerCtx().FunctionTypedSignature(node.Symbol()); ok {
		fc.retTy = sig.ReturnType
	}
	return fc
}

func finishFunctionContext(fc *functionContext, node invokableSignatureNode) Context {
	seedParameterLocals(fc, node)
	fc.active = closureRules(fc.isolated)
	return fc
}

// NewExpressionClosure pushes the closure of a default-parameter expression
// (parent is the owning invokable's context), of a parameter default of an
// isolated function type, of a record-field default or of a configurable
// variable's default.
func NewExpressionClosure(parent Context, kind ClosureKind) Context {
	enclosing, hasEnclosing := EnclosingFunction(parent)
	fc := &functionContext{
		outer:  parent,
		need:   false,
		locals: make(map[model.SymbolRef]VarDecl),
		id:     nextScopeID(parent),
		kind:   fnExpressionClosure,
	}
	if hasEnclosing {
		fc.class, fc.self = enclosing.class, enclosing.self
	}
	switch kind {
	case DefaultParam:
		fc.isolated = hasEnclosing && enclosing.IsIsolated()
	case IsolatedFunctionTypeDefault, RecordFieldDefault:
		fc.isolated = true
	case ConfigurableDefault:
		fc.isolated = false
	}
	fc.active = closureRules(fc.isolated)
	return fc
}

func closureRules(isolated bool) []ruleSet {
	if isolated {
		return []ruleSet{outsideLockRules(), isolationRules()}
	}
	return []ruleSet{outsideLockRules()}
}

// NewLock pushes the scope of a lock statement's body. Inside it the
// outside-lock checks do not apply and the three lock rule sets do.
func NewLock(parent Context, lock *ast.BLangLock) Context {
	common.Assert(func() bool { _, nested := EnclosingLock(parent); return !nested })
	return &lockContext{
		outer: parent,
		active: slices.Concat(withoutKind(parent.rules(), outsideLock),
			[]ruleSet{lockCandidateRules(), lockTransferRules(), lockCallRules()}),
		need:   true,
		lock:   lock,
		locals: make(map[model.SymbolRef]struct{}),
	}
}

// NewIsolatedExpr pushes the scope of an expression that is isolated whatever
// its operands (IsolatedWhateverOperands) inside a lock: a reference to a
// variable outside the lock is allowed within it, so the transfer rules do not
// apply.
func NewIsolatedExpr(parent Context, expr ast.BLangExpression) Context {
	common.Assert(func() bool {
		_, inLock := EnclosingLock(parent)
		return inLock && IsolatedWhateverOperands(parent, expr)
	})
	return &isolatedExprContext{
		outer:  parent,
		active: withoutKind(parent.rules(), lockTransfer),
		need:   true,
	}
}

// NewStartCall pushes the scope of a start action's call. Its facts decide
// whether the started strand is isolated, so they are demanded.
//
//shallow:allow named start-action scope constructor exposes the private facts-context constructor
func NewStartCall(parent Context) Context {
	return newFactsContext(parent)
}

// NewIsolatedVarInit pushes the scope of an isolated module-level variable's
// initializer, which must be an isolated expression, so its facts are
// demanded.
func NewIsolatedVarInit(parent Context, v *ast.BLangVariable) Context {
	common.Assert(func() bool { md, ok := parent.ModuleVar(v.Symbol()); return ok && md.IsIsolated() })
	return newFactsContext(parent)
}

// NewIsolatedFieldValue pushes the scope of the value assigned by access to a
// field of an isolated object, which must be an isolated expression, so its
// facts are demanded.
func NewIsolatedFieldValue(parent Context, access *ast.BLangFieldBaseAccess) Context {
	common.Assert(func() bool { return IsolatedObjectFieldTarget(parent, access) })
	return newFactsContext(parent)
}

func newFactsContext(parent Context) *factsContext {
	return &factsContext{contextBase{outer: parent}, ruleBase{active: parent.rules()}, factsBase{need: true}}
}

func withoutKind(rules []ruleSet, kind ruleKind) []ruleSet {
	return slices.DeleteFunc(slices.Clone(rules), func(r ruleSet) bool { return r.kind == kind })
}

func seedParameterLocals(fc *functionContext, node invokableSignatureNode) {
	params := node.GetParameters()
	for i := range params {
		if ast.SymbolIsSet(&params[i]) {
			defineParameter(fc, params[i].Symbol())
		}
	}
	if rest := node.GetRestParam(); rest != nil && ast.SymbolIsSet(rest) {
		defineParameter(fc, rest.Symbol())
	}
	if rm, ok := node.(*ast.BLangResourceMethod); ok {
		for i := range rm.ResourcePath {
			seg := &rm.ResourcePath[i]
			if seg.Kind == ast.ResourcePathSegmentName || seg.Name == "" {
				continue
			}
			if ref, ok := node.Scope().GetSymbol(seg.Name); ok {
				defineParameter(fc, ref)
			}
		}
	}
	if fc.kind == fnMethod {
		defineParameter(fc, fc.self)
	}
}

func defineParameter(fc *functionContext, sym model.SymbolRef) {
	common.Assert(func() bool { _, defined := fc.locals[sym]; return !defined })
	fc.locals[sym] = newVarDecl(fc.CompilerCtx().SymbolType(sym), true, false, false, false)
}
