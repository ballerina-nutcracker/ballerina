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

// Package desugar represents AST-> AST transforms
package desugar

import (
	"fmt"
	"maps"
	"sync"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
	"github.com/ballerina-nutcracker/ballerina/values"
)

type desugaredNode[E ast.Node] struct {
	initStmts       []ast.StatementNode
	replacementNode E
}

// packageContext holds shared state for desugaring a single package.
//
// IMPORTANT: typeContext on packageContext must only be used from the goroutine
// that owns the package-level desugar flow (the main goroutine in DesugarPackage).
// Worker goroutines (per-function/class/service) must use their own non-shared
// typeContext via functionContext.typeCtx().
type packageContext struct {
	compilerCtx            *context.CompilerContext
	pkg                    *ast.BLangPackage
	importedSymbols        map[string]model.ExportedSymbolSpace
	importMu               sync.Mutex
	addedImplicitImports   map[string]bool
	defaultClosureOwnersMu sync.Mutex
	defaultClosureOwners   map[model.SymbolRef]struct{}
	desugarSymbolCounter   int
	typeContext            semtypes.Context
	xmlIteratorTypes       *semtypes.SemTypeCache
	// packageName is the name of the package the module belongs to; pkg.PackageID.PkgName is
	// the module name.
	packageName string
}

var _ desugarContext = &packageContext{}

func newPackageContext(compilerCtx *context.CompilerContext, pkg *ast.BLangPackage, importedSymbols map[string]model.ExportedSymbolSpace, packageName string) *packageContext {
	return &packageContext{
		compilerCtx:          compilerCtx,
		pkg:                  pkg,
		importedSymbols:      importedSymbols,
		packageName:          packageName,
		addedImplicitImports: make(map[string]bool),
		defaultClosureOwners: make(map[model.SymbolRef]struct{}),
		typeContext:          semtypes.ContextFrom(compilerCtx.GetTypeEnv()),
		xmlIteratorTypes:     semtypes.NewSemTypeCache(),
	}
}

func (ctx *packageContext) typeCtx() semtypes.Context {
	return ctx.typeContext
}

func (ctx *packageContext) packageContext() *packageContext {
	return ctx
}

func (ctx *packageContext) addImplicitImport(pkgName string, imp ast.BLangImportPackage) {
	ctx.importMu.Lock()
	defer ctx.importMu.Unlock()
	if !ctx.addedImplicitImports[pkgName] {
		ctx.addedImplicitImports[pkgName] = true
		ctx.pkg.AddImportIfAbsent(&imp)
	}
}

func newIdentifier(value string) *ast.BLangIdentifier {
	identifier := &ast.BLangIdentifier{Value: value}
	identifier.SetPosition(diagnostics.NewBuiltinLocation())
	return identifier
}

func (ctx *packageContext) addDefaultClosureOwner(expr ast.BLangActionOrExpression) {
	lambda := inferredLambda(expr)
	if lambda == nil {
		return
	}
	ctx.defaultClosureOwnersMu.Lock()
	defer ctx.defaultClosureOwnersMu.Unlock()
	ctx.defaultClosureOwners[lambda.Function.Symbol()] = struct{}{}
}

func (ctx *packageContext) needsDefaultClosures(owner model.SymbolRef) bool {
	ctx.defaultClosureOwnersMu.Lock()
	defer ctx.defaultClosureOwnersMu.Unlock()
	_, ok := ctx.defaultClosureOwners[owner]
	return ok
}

func inferredLambda(expr ast.BLangActionOrExpression) *ast.BLangLambdaFunction {
	switch expr := expr.(type) {
	case *ast.BLangGroupExpr:
		return inferredLambda(expr.Expression)
	case *ast.BLangLambdaFunction:
		return expr
	case nil,
		*BLangServiceInit,
		*BLangExpressionThunk,
		*ast.BLangAlternateWaitAction,
		*ast.BLangAlternateWorkerReceive,
		*ast.BLangAnnotAccessExpr,
		*ast.BLangArrowFunction,
		*ast.BLangBadExprOrAction,
		*ast.BLangBinaryExpr,
		*ast.BLangCheckPanickedExpr,
		*ast.BLangCheckedExpr,
		*ast.BLangClientResourceAccessAction,
		*ast.BLangCommitExpr,
		*ast.BLangConstRef,
		*ast.BLangDefaultArg,
		*ast.BLangErrorConstructorExpr,
		*ast.BLangFieldBaseAccess,
		*ast.BLangIndexBasedAccess,
		*ast.BLangInferredTypedescDefault,
		*ast.BLangRequiredDefaultValueExpr,
		*ast.BLangConfigurableDefaultExpr,
		*ast.BLangInvocation,
		*ast.BLangListConstructorExpr,
		*ast.BLangLiteral,
		*ast.BLangMappingConstructorExpr,
		*ast.BLangTableConstructorExpr,
		*ast.BLangMultipleWaitAction,
		*ast.BLangNamedArgsExpression,
		*ast.BLangNewExpression,
		*ast.BLangNilConditionalExpr,
		*ast.BLangNumericLiteral,
		*ast.BLangQueryExpr,
		*ast.BLangRemoteMethodCallAction,
		*ast.BLangSingleWaitAction,
		*ast.BLangStartAction,
		*ast.BLangTemplateExpr,
		*ast.BLangTernaryExpr,
		*ast.BLangTrapExpr,
		*ast.BLangTypeConversionExpr,
		*ast.BLangTypeTestExpr,
		*ast.BLangTypedescExpr,
		*ast.BLangUnaryExpr,
		*ast.BLangVarRef,
		*ast.BLangWildCardBindingPattern,
		*ast.BLangWorkerReceive,
		*ast.BLangXMLCommentLiteral,
		*ast.BLangXMLElementLiteral,
		*ast.BLangXMLFilterExpression,
		*ast.BLangXMLPILiteral,
		*ast.BLangXMLSequenceLiteral,
		*ast.BLangXMLStepExpression,
		*ast.BLangXMLTemplateExpr,
		*ast.BLangXMLTextLiteral,
		*ast.AbstractExpression:
		return nil
	}
	panic("unreachable: unhandled expression in inferredLambda") //nolint:forbidigo // Every AST and desugar expression variant and nil are handled above.
}

func (ctx *packageContext) getImportedSymbolSpace(pkgName string) (model.ExportedSymbolSpace, bool) {
	space, ok := ctx.importedSymbols[pkgName]
	return space, ok
}

func (ctx *packageContext) symbolType(symbol model.SymbolRef) semtypes.SemType {
	return ctx.compilerCtx.SymbolType(symbol)
}

func (ctx *packageContext) newFunctionScope(parent model.Scope) *model.BlockScope {
	return ctx.compilerCtx.NewBlockScope(parent, *ctx.pkg.PackageID)
}

func (ctx *packageContext) getSymbol(ref model.SymbolRef) model.Symbol {
	return ctx.compilerCtx.GetSymbol(ref)
}

func (ctx *packageContext) unnarrowedSymbol(ref model.SymbolRef) model.SymbolRef {
	return ctx.compilerCtx.UnnarrowedSymbol(ref)
}

func (ctx *packageContext) functionSignature(ref model.SymbolRef) (model.UntypedFunctionSignature, bool) {
	return ctx.compilerCtx.GetFunctionSignature(ref)
}

func (ctx *packageContext) functionSignatureByRef(ref model.FunctionSignatureRef) model.UntypedFunctionSignature {
	return ctx.compilerCtx.GetFunctionSignatureByRef(ref)
}

func (ctx *packageContext) associateFunctionSignature(source, target model.SymbolRef) {
	ref, ok := ctx.compilerCtx.FunctionSignatureRef(source)
	if !ok {
		return
	}
	if !ctx.compilerCtx.AssociateFunctionSignature(target, ref) {
		ctx.internalError("function signature already set", ctx.getSymbol(source).Location())
	}
}

func (ctx *packageContext) getSymbolType(ref model.SymbolRef) semtypes.SemType {
	return ctx.compilerCtx.SymbolType(ref)
}

func (ctx *packageContext) setSymbolType(ref model.SymbolRef, ty semtypes.SemType) {
	ctx.compilerCtx.SetSymbolType(ref, ty)
}

func (ctx *packageContext) typeEnv() semtypes.Env {
	return ctx.compilerCtx.GetTypeEnv()
}

func (ctx *packageContext) nextDesugarSymbolName() string {
	name := fmt.Sprintf("$desugar$%d", ctx.desugarSymbolCounter)
	ctx.desugarSymbolCounter++
	return name
}

func (ctx *packageContext) addSymbolToSameSpace(ref model.SymbolRef, name string, symbol model.Symbol) model.SymbolRef {
	return ctx.compilerCtx.AddSymbolToSameSpace(ref, name, symbol)
}

func (ctx *packageContext) addModuleSymbol(name string, symbol model.Symbol) model.SymbolRef {
	ctx.pkg.Scope.AddSymbol(name, symbol)
	ref, _ := ctx.pkg.Scope.GetSymbol(name)
	return ref
}

func (ctx *packageContext) internalError(msg string, pos diagnostics.Location) {
	ctx.compilerCtx.InternalError(msg, pos)
}

func (ctx *packageContext) unimplemented(msg string) {
	ctx.compilerCtx.Unimplemented(msg, diagnostics.Location{})
}

type functionContext struct {
	pkgCtx               *packageContext
	owner                model.SymbolRef
	scopeStack           []model.Scope
	desugarSymbolCounter int
	loopVarStack         []ast.LExpr // Stack to track loop variables (nil for while, varRef for desugared foreach)
	defaultClosureVars   map[model.SymbolRef]model.SymbolRef
	generatedFunctions   []*ast.BLangFunction
	workerFutureSlots    map[model.SymbolRef]*ast.BLangVarRef
	// uniqueNamePrefix is unique within the module. Append to it to build
	// unique names for generated functions, prefixing the result with a
	// `$<kind>` tag (see constants.WorkerClosurePrefix) so generated names group by
	// the construct they came from and never collide with source names.
	uniqueNamePrefix string
	isIsolated       bool
	trapDepth        int
	// typeContext is the non-shared type context for this function. It is owned
	// by the goroutine desugaring this function and must not be shared.
	typeContext semtypes.Context
	// span is this function's trace span. Nested functions desugared from this
	// context attach beneath it. Like typeContext it is goroutine-confined.
	span context.TraceSpan
}

// typeCtx returns the function-local type context, lazily creating it on first
// use. Because functionContext is confined to a single goroutine, this needs no
// synchronization.
func (ctx *functionContext) typeCtx() semtypes.Context {
	if ctx.typeContext == nil {
		ctx.typeContext = semtypes.ContextFrom(ctx.pkgCtx.typeEnv())
	}
	return ctx.typeContext
}

func (ctx *functionContext) packageContext() *packageContext {
	return ctx.pkgCtx
}

var _ desugarContext = &functionContext{}

func (ctx *functionContext) internalError(msg string, pos diagnostics.Location) {
	ctx.pkgCtx.internalError(msg, pos)
}

func (ctx *functionContext) unimplemented(msg string) {
	ctx.pkgCtx.unimplemented(msg)
}

func (ctx *functionContext) functionSignature(ref model.SymbolRef) (model.UntypedFunctionSignature, bool) {
	return ctx.pkgCtx.functionSignature(ref)
}

func (ctx *functionContext) functionSignatureByRef(ref model.FunctionSignatureRef) model.UntypedFunctionSignature {
	return ctx.pkgCtx.functionSignatureByRef(ref)
}

func (ctx *functionContext) associateFunctionSignature(source, target model.SymbolRef) {
	ctx.pkgCtx.associateFunctionSignature(source, target)
}

func (ctx *functionContext) getImportedSymbolSpace(pkgName string) (model.ExportedSymbolSpace, bool) {
	return ctx.pkgCtx.getImportedSymbolSpace(pkgName)
}

func (ctx *functionContext) addImplicitImport(pkgName string, imp ast.BLangImportPackage) {
	ctx.pkgCtx.addImplicitImport(pkgName, imp)
}

func (ctx *functionContext) symbolType(symbol model.SymbolRef) semtypes.SemType {
	return ctx.pkgCtx.symbolType(symbol)
}

func (ctx *functionContext) pushScope(scope model.Scope) {
	ctx.scopeStack = append(ctx.scopeStack, scope)
}

func (ctx *functionContext) popScope() {
	if len(ctx.scopeStack) == 0 {
		ctx.internalError("cannot pop from empty scope stack", diagnostics.NewBuiltinLocation())
		return
	}
	ctx.scopeStack = ctx.scopeStack[:len(ctx.scopeStack)-1]
}

func (ctx *functionContext) currentScope() model.Scope {
	if len(ctx.scopeStack) == 0 {
		ctx.internalError("scope stack is empty", diagnostics.NewBuiltinLocation())
		return nil
	}
	return ctx.scopeStack[len(ctx.scopeStack)-1]
}

func (ctx *functionContext) pushLoopVar(varRef ast.LExpr) {
	ctx.loopVarStack = append(ctx.loopVarStack, varRef)
}

func (ctx *functionContext) popLoopVar() {
	if len(ctx.loopVarStack) == 0 {
		ctx.internalError("cannot pop from empty loopVar stack", diagnostics.NewBuiltinLocation())
		return
	}
	ctx.loopVarStack = ctx.loopVarStack[:len(ctx.loopVarStack)-1]
}

func (ctx *functionContext) currentLoopVar() ast.LExpr {
	if len(ctx.loopVarStack) == 0 {
		return nil
	}
	return ctx.loopVarStack[len(ctx.loopVarStack)-1]
}

func (ctx *functionContext) nextDesugarSymbolName() string {
	name := fmt.Sprintf("$desugar$%d", ctx.desugarSymbolCounter)
	ctx.desugarSymbolCounter++
	return name
}

func (ctx *functionContext) addSymbolToSameSpace(ref model.SymbolRef, name string, symbol model.Symbol) model.SymbolRef {
	return ctx.pkgCtx.addSymbolToSameSpace(ref, name, symbol)
}

func (ctx *functionContext) newFunctionScope(parent model.Scope) *model.BlockScope {
	return ctx.pkgCtx.newFunctionScope(parent)
}

func (ctx *functionContext) setSymbolType(ref model.SymbolRef, ty semtypes.SemType) {
	ctx.pkgCtx.setSymbolType(ref, ty)
}

func (ctx *functionContext) getSymbol(ref model.SymbolRef) model.Symbol {
	return ctx.pkgCtx.getSymbol(ref)
}

func (ctx *functionContext) unnarrowedSymbol(ref model.SymbolRef) model.SymbolRef {
	return ctx.pkgCtx.unnarrowedSymbol(ref)
}

func (ctx *functionContext) typeEnv() semtypes.Env {
	return ctx.pkgCtx.typeEnv()
}

type desugarContext interface {
	packageContext() *packageContext
	nextDesugarSymbolName() string
	addSymbolToSameSpace(ref model.SymbolRef, name string, symbol model.Symbol) model.SymbolRef
	newFunctionScope(parent model.Scope) *model.BlockScope
	setSymbolType(ref model.SymbolRef, ty semtypes.SemType)
	symbolType(ref model.SymbolRef) semtypes.SemType
	getSymbol(ref model.SymbolRef) model.Symbol
	unnarrowedSymbol(ref model.SymbolRef) model.SymbolRef
	functionSignature(ref model.SymbolRef) (model.UntypedFunctionSignature, bool)
	functionSignatureByRef(ref model.FunctionSignatureRef) model.UntypedFunctionSignature
	associateFunctionSignature(source, target model.SymbolRef)
	typeEnv() semtypes.Env
	internalError(msg string, pos diagnostics.Location)
}

type desugaredSymbol struct {
	name     string
	ty       semtypes.SemType
	kind     model.SymbolKind
	location diagnostics.Location
	isPublic bool
}

var _ model.Symbol = &desugaredSymbol{}

func (s *desugaredSymbol) Name() string {
	return s.name
}

func (s *desugaredSymbol) Type() semtypes.SemType {
	return s.ty
}

func (s *desugaredSymbol) Kind() model.SymbolKind {
	return s.kind
}

func (s *desugaredSymbol) SetType(_ semtypes.SemType) {
	panic("SetType is not supported for desugared symbols") //nolint:forbidigo // This invariant guards immutable synthetic symbol types.
}

func (s *desugaredSymbol) Location() diagnostics.Location {
	return s.location
}

func (s *desugaredSymbol) IsPublic() bool {
	return s.isPublic
}

func (s *desugaredSymbol) Copy() model.Symbol {
	cp := *s
	return &cp
}

func (ctx *functionContext) addDesugardSymbol(ty semtypes.SemType, kind model.SymbolKind, pos diagnostics.Location) (string, model.SymbolRef) {
	if len(ctx.scopeStack) == 0 {
		ctx.internalError("cannot add desugared symbol when scope stack is empty", pos)
		return "", model.SymbolRef{}
	}
	name := ctx.nextDesugarSymbolName()
	symbol := &desugaredSymbol{
		name:     name,
		ty:       ty,
		kind:     kind,
		location: pos,
		isPublic: false,
	}
	ctx.currentScope().AddSymbol(name, symbol)
	ref, _ := ctx.currentScope().GetSymbol(name)
	return name, ref
}

// moduleInitNode is a unified handle over either a module-level constant or a
// module-level variable for the purpose of building the synthetic init function
// in dependency order.
type moduleInitNode struct {
	sym  model.SymbolRef
	expr ast.BLangExpression // nil if the declaration has no initializer
	name ast.IdentifierNode
	// pattern is the binding pattern whose variables are bound from the variable, or nil
	pattern ast.BindingPatternNode
}

// collectModuleInitNodes gathers module-level global variables for the synthetic
// init function. Constants are not included: a foldable constant is inlined at
// its use sites and an unfoldable one is a compile-time error, so no constant
// needs runtime initialization.
func collectModuleInitNodes(pkg *ast.BLangPackage) []moduleInitNode {
	nodes := make([]moduleInitNode, 0, len(pkg.GlobalVars))
	for i := range pkg.GlobalVars {
		gv := pkg.GlobalVars[i].Var
		var expr ast.BLangExpression
		if gv.Expr != nil {
			expr = gv.Expr.(ast.BLangExpression)
		}
		nodes = append(nodes, moduleInitNode{
			sym:     gv.Symbol(),
			expr:    expr,
			name:    gv.Name,
			pattern: pkg.GlobalVars[i].Pattern,
		})
	}
	return nodes
}

// declareModulePatternVariables replaces each module variable definition with a binding pattern by the definition of
// its root, without the pattern, followed by a definition without initializer of each variable of the pattern.
func declareModulePatternVariables(pkg *ast.BLangPackage) {
	globals := make([]*ast.BLangVariableDef, 0, len(pkg.GlobalVars))
	for _, def := range pkg.GlobalVars {
		globals = append(globals, def)
		if def.Pattern == nil {
			continue
		}
		for _, v := range ast.BindingPatternVariables(def.Pattern) {
			varDef := &ast.BLangVariableDef{Var: v}
			varDef.SetPosition(v.GetPosition())
			globals = append(globals, varDef)
		}
		def.Pattern = nil
	}
	pkg.GlobalVars = globals
}

// We desugar module initializers into the init function, so they should no longer be there.
func clearModuleInitExprs(pkg *ast.BLangPackage) {
	for i := range pkg.GlobalVars {
		pkg.GlobalVars[i].Var.Expr = nil
	}
}

// Accumulate all the nodes referred by a given node. Assume all references to be valid
// (semantic analysis should have cought any invalid cases) and is agnostic towards the exact expression
type dependencyVisitor struct {
	compilerCtx    *context.CompilerContext
	nodeSet        map[model.SymbolRef]int // symbol → index into nodes slice
	runtimeGlobals map[string]model.SymbolRef
	deps           map[int]struct{}
}

// mark current node depnds on on the given
func (v *dependencyVisitor) depends(ref model.SymbolRef) {
	unnarrowed := v.compilerCtx.UnnarrowedSymbol(ref)
	if idx, ok := v.nodeSet[unnarrowed]; ok {
		v.deps[idx] = struct{}{}
	}
}

func (v *dependencyVisitor) Visit(node ast.BLangNode) ast.Visitor {
	switch n := node.(type) {
	case *ast.BLangConstRef:
		v.depends(n.Symbol())
	case *ast.BLangVarRef:
		v.depends(n.Symbol())
	case *ast.BLangAnnotAccessExpr:
		v.dependsOnRuntimeAnnotation(n)
	}
	return v
}

func (v *dependencyVisitor) VisitTypeData(_ *ast.TypeData) ast.Visitor { return v }

func (v *dependencyVisitor) dependsOnRuntimeAnnotation(expr *ast.BLangAnnotAccessExpr) {
	receiver, ok := expr.Expr.(ast.BNodeWithSymbol)
	if !ok {
		v.compilerCtx.InternalError("annotation access receiver has no symbol", expr.GetPosition())
		return
	}
	annotationSymbol := v.compilerCtx.GetSymbol(expr.Symbol())
	key := model.AnnotationKey(v.compilerCtx.SymbolPackage(expr.Symbol()), annotationSymbol.Name())
	ref, ok := v.compilerCtx.SymbolAnnotationValues(receiver.Symbol())[key].(*values.RuntimeAnnotationValueRef)
	if !ok {
		// Compile-time annotation values and absent annotations do not add module-init dependencies.
		return
	}
	if global, ok := v.runtimeGlobals[ref.GlobalLookupKey()]; ok {
		v.depends(global)
	}
}

func toplogicallySortInits(compilerCtx *context.CompilerContext, nodes []moduleInitNode) ([]int, bool) {
	nodeSet := make(map[model.SymbolRef]int, len(nodes))
	runtimeGlobals := make(map[string]model.SymbolRef, len(nodes))
	for i, n := range nodes {
		nodeSet[n.sym] = i
		if n.pattern != nil {
			// The node also initializes the variables of its pattern
			for _, v := range ast.BindingPatternVariables(n.pattern) {
				nodeSet[v.Symbol()] = i
			}
		}
		ref := n.sym
		pkg := compilerCtx.SymbolPackage(ref)
		runtimeGlobals[pkg.Organization+"/"+pkg.Package+":"+n.name.GetValue()] = ref
	}

	deps := make([][]int, len(nodes))
	for i := range nodes {
		if nodes[i].expr == nil {
			continue
		}
		v := &dependencyVisitor{
			compilerCtx:    compilerCtx,
			nodeSet:        nodeSet,
			runtimeGlobals: runtimeGlobals,
			deps:           make(map[int]struct{}),
		}
		ast.Walk(v, nodes[i].expr)
		for d := range v.deps {
			deps[i] = append(deps[i], d)
		}
	}

	// https://en.wikipedia.org/wiki/Topological_sorting#Depth-first_search
	const (
		unvisited = 0
		inStack   = 1
		done      = 2
	)
	state := make([]int, len(nodes))
	order := make([]int, 0, len(nodes))

	var visit func(i int) bool
	visit = func(i int) bool {
		switch state[i] {
		case inStack:
			compilerCtx.InternalError(
				fmt.Sprintf("invalid cycle detected for %s", nodes[i].name.GetValue()),
				nodes[i].name.GetPosition(),
			)
			return false
		case done:
			return true
		default:
			state[i] = inStack
			for _, d := range deps[i] {
				if !visit(d) {
					return false
				}
			}
			state[i] = done
			order = append(order, i)
			return true
		}
	}

	for i := range nodes {
		if !visit(i) {
			return nil, false
		}
	}
	return order, true
}

func buildInitAssignment(compilerCtx *context.CompilerContext, node moduleInitNode) ast.StatementNode {
	initExpr := node.expr
	basePos := initExpr.GetPosition()
	varRef := &ast.BLangVarRef{
		VariableName: node.name,
	}
	varRef.SetSymbol(node.sym)
	varRef.Ty = compilerCtx.SymbolType(node.sym)
	assignment := &ast.BLangAssignment{
		VarRef: varRef,
		Expr:   initExpr,
	}
	setPositionIfMissing(assignment, basePos)
	return assignment
}

// createConfigurableValueInvocation builds the call that initializes a configurable variable:
//
//	lang.__internal:configurableValue("<org>", "<package>", "<module>", "<name>", <default>, <typedesc of R>)
//
// where R is the variable's type and <default> is `()` for a required variable (`?`), or a
// closure returning the default value otherwise.
func createConfigurableValueInvocation(pkgCtx *packageContext, pkgID *model.PackageID, node moduleInitNode) *ast.BLangInvocation {
	pos := node.expr.GetPosition()
	ty := pkgCtx.symbolType(node.sym)
	env := pkgCtx.typeEnv()
	var defaultValue ast.BLangExpression
	if configurableDefault, ok := node.expr.(*ast.BLangConfigurableDefaultExpr); ok {
		// Not walked here: desugarFunction walks the lambda when it desugars the init function.
		fn := createDefaultClosureFunction(pkgCtx, configurableDefault.FnRef, configurableDefault.FnScope, configurableDefault.Expr, ty, pos)
		lambda := &ast.BLangLambdaFunction{Function: fn}
		lambda.Ty = recordFieldDefaultFnType(env, ty)
		setPositionIfMissing(lambda, pos)
		defaultValue = lambda
	} else {
		// A required variable (`?`) has no default.
		defaultValue = createNilLiteral(pos)
	}
	typedesc := &ast.BLangTypedescExpr{Constraint: ty}
	typedesc.Ty = semtypes.TypedescContaining(env, ty)
	typedesc.SetPosition(pos)
	args := []ast.BLangExpression{
		createStringLiteral(pkgID.OrgName.Value(), pos),
		createStringLiteral(pkgCtx.packageName, pos),
		createStringLiteral(pkgID.PkgName.Value(), pos),
		createStringLiteral(node.name.GetValue(), pos),
		defaultValue,
		typedesc,
	}
	return createLangInternalInvocation(pkgCtx, "configurableValue", ty, args, pos)
}

// wrapInCheck wraps an expression with a check (check <expr>).
func wrapInCheck(expr ast.BLangExpression) ast.BLangExpression {
	exprTy := expr.Type()
	if !semtypes.ContainsBasicType(exprTy, semtypes.Error) {
		return expr
	}
	narrowed := semtypes.Diff(exprTy, semtypes.Error)
	checked := &ast.BLangCheckedExpr{Expr: expr}
	checked.Ty = narrowed
	checked.SetPosition(expr.GetPosition())
	return checked
}

// createExpressionStmt wraps the given expression into a BLangExpressionStmt
func createExpressionStmt(expr ast.BLangExpression, pos diagnostics.Location) *ast.BLangExpressionStmt {
	stmt := &ast.BLangExpressionStmt{Expr: expr}
	stmt.SetPosition(pos)
	return stmt
}

// serviceInitResultType returns the static result type of constructing a
// service. If the service type is T  and init function return () then this is T, else if error? then it is E|error
func serviceInitResultType(pkgCtx *packageContext, svc *ast.BLangService, svcTy semtypes.SemType) semtypes.SemType {
	if svc.InitFunction == nil {
		return svcTy
	}
	fnSym, ok := pkgCtx.getSymbol(svc.InitFunction.Symbol()).(model.FunctionSymbol)
	if !ok {
		pkgCtx.internalError("failed to find init function symbol", svc.InitFunction.GetPosition())
		return semtypes.Never
	}
	retTy := fnSym.TypedSignature().ReturnType
	errComponent := semtypes.Diff(retTy, semtypes.Nil)
	return semtypes.Union(errComponent, svcTy)
}

func desugarInitFn(
	pkgCtx *packageContext,
	compilerCtx *context.CompilerContext,
	pkg *ast.BLangPackage,
	parent context.TraceSpan,
) []*ast.BLangFunction {
	span := parent.StartChild("Module Init", "")
	defer span.End()
	nodes := collectModuleInitNodes(pkg)
	declareModulePatternVariables(pkg)
	order, ok := toplogicallySortInits(compilerCtx, nodes)
	if !ok {
		pkgCtx.internalError("module init dependency ordering failed", pkg.GetPosition())
		return nil
	}

	// we need init if the package has any module level constant/variable with init expressions or services
	needInit := pkg.InitFunction != nil || len(pkg.Services) > 0
	if !needInit {
		for _, n := range nodes {
			if n.expr != nil {
				needInit = true
				break
			}
		}
	}
	if !needInit {
		return nil
	}

	initFnCreated := pkg.InitFunction == nil
	initPos := pickInitFunctionPosition(nodes, pkg)
	if initFnCreated {
		createInitFunction(compilerCtx, pkg, initPos)
	}

	// We unconditionally treat init to be fallable if listeners need lifecycle handling, irrespective of whether
	// service init or listener registration can actually fail.
	hasListeners := len(pkg.Services) > 0 || hasModuleListenerVar(compilerCtx, nodes)

	widenInitReturnTypeToErrorOptional(compilerCtx, pkg.InitFunction)
	initSpan := span.StartChild("Function", pkg.InitFunction.Name.GetValue())
	defer initSpan.End()
	cx := newFunctionContext(pkgCtx, "", pkg.InitFunction, initSpan)
	cx.pushScope(pkg.InitFunction.Scope())

	var initStmts []ast.StatementNode
	var moduleListenersRef *ast.BLangVarRef
	if hasListeners {
		mlRef, mlInitStmt := addModuleListenersGlobal(pkgCtx, pkg, initPos)
		moduleListenersRef = mlRef
		initStmts = append(initStmts, mlInitStmt)
	}

	for _, idx := range order {
		node := nodes[idx]
		if node.expr == nil {
			continue
		}
		vs, isVar := compilerCtx.GetSymbol(node.sym).(*model.VariableSymbol)
		if isVar && vs.IsListener() {
			initStmts = append(initStmts, buildListnerInit(pkgCtx, node, moduleListenersRef)...)
			continue
		}
		if isVar && vs.IsConfigurable() {
			node.expr = createConfigurableValueInvocation(pkgCtx, pkg.PackageID, node)
		}
		initStmts = append(initStmts, buildInitAssignment(compilerCtx, node))
		if node.pattern != nil {
			// Bind the variables of the pattern from the root, in the init function's context
			rootRef := createVarRef(node.name, node.sym, node.pattern.Type())
			setPositionIfMissing(rootRef, node.pattern.GetPosition())
			initStmts = append(initStmts, expandPattern(cx, node.pattern, rootRef, assignPattern)...)
		}
	}
	cx.popScope()
	clearModuleInitExprs(pkg)

	for i := range pkg.Services {
		initStmts = append(initStmts, buildServiceInitStmts(pkgCtx, pkg, pkg.Services[i], moduleListenersRef)...)
	}
	body := pkg.InitFunction.Body.(*ast.BLangBlockFunctionBody)
	// The generated module initialization runs before anything the user wrote.
	// It goes in the initialization region rather than ahead of the trailing
	// statements, because a named worker declared in the user's `init` is
	// started between the two regions and may read module state.
	body.InitStmts = append(initStmts, body.InitStmts...)

	*pkg.InitFunction = *desugarFunctionWithContext(cx, pkg.InitFunction)
	generatedFunctions := cx.generatedFunctions

	if hasListeners {
		createLifeCycleHooks(pkgCtx, pkg, moduleListenersRef, initPos)
	}
	return generatedFunctions
}

// createLifeCycleHooks generates `$start`, `$gracefulStop` and `$immediateStop`
// for the module and appends them to pkg.Functions. Each function iterates
// the `$moduleListeners` array and invokes the listener method that
// listenerMethodFor returns for the function name, propagating errors via
// `check`.
func createLifeCycleHooks(pkgCtx *packageContext, pkg *ast.BLangPackage, moduleListenersRef *ast.BLangVarRef, initPos diagnostics.Location) {
	compilerCtx := pkgCtx.compilerCtx
	errorOrNil := semtypes.Union(semtypes.Nil, semtypes.Error)
	pkgID := pkg.PackageID
	tyCtx := pkgCtx.typeCtx()
	elementTy := semtypes.ListMemberTypeInnerVal(tyCtx, moduleListenersRef.Type(), semtypes.Int)

	buildMethodCallStmt := func(scope model.Scope, listenerRef ast.BLangExpression, methodName string) ast.StatementNode {
		fnTy := semtypes.ObjectMemberType(tyCtx, semtypes.StringConst(methodName), elementTy)
		if semtypes.IsZero(fnTy) {
			pkgCtx.internalError("listener element type does not expose method "+methodName, listenerRef.GetPosition())
			return nil
		}
		ld := semtypes.NewListDefinition()
		paramList := ld.Define(pkgCtx.typeEnv(), nil, semtypes.ListMutability(semtypes.CellMutabilityNone))
		retTy := semtypes.FunctionReturnType(tyCtx, fnTy, paramList)

		fnSymName := "$" + methodName + "Method"
		fnSym := &desugaredSymbol{name: fnSymName, ty: fnTy, kind: model.SymbolKindFunction, location: initPos}
		scope.AddSymbol(fnSymName, fnSym)
		fnSymRef, _ := scope.GetSymbol(fnSymName)

		inv := &ast.BLangInvocation{}
		inv.Name = newIdentifier(methodName)
		inv.Expr = listenerRef
		inv.SetSymbol(fnSymRef)
		inv.Ty = retTy
		inv.SetPosition(initPos)
		return createExpressionStmt(wrapInCheck(inv), initPos)
	}

	buildForeach := func(fnScope model.Scope, methodName string) *ast.BLangForeach {
		foreachScope := compilerCtx.NewBlockScope(fnScope, *pkgID)
		loopVarName := "$listener"
		loopSym := &desugaredSymbol{name: loopVarName, ty: elementTy, kind: model.SymbolKindVariable, location: initPos}
		foreachScope.AddSymbol(loopVarName, loopSym)
		loopSymRef, _ := foreachScope.GetSymbol(loopVarName)

		loopVarIdent := newIdentifier(loopVarName)
		loopVarIdent.SetPosition(initPos)
		loopVar := &ast.BLangVariable{Name: loopVarIdent}
		loopVar.SetSymbol(loopSymRef)
		loopVar.SetPosition(initPos)
		loopVarDef := &ast.BLangVariableDef{Var: loopVar}
		loopVarDef.SetPosition(initPos)

		loopVarRef := &ast.BLangVarRef{VariableName: loopVarIdent}
		loopVarRef.SetSymbol(loopSymRef)
		loopVarRef.Ty = elementTy
		loopVarRef.SetPosition(initPos)

		collectionRef := *moduleListenersRef
		collectionRef.VariableName = moduleListenersRef.VariableName
		bodyStmt := buildMethodCallStmt(foreachScope, loopVarRef, methodName)

		foreach := &ast.BLangForeach{
			VariableDef: loopVarDef,
			Collection:  &collectionRef,
			Body:        ast.BLangBlockStmt{Stmts: []ast.StatementNode{bodyStmt}},
		}
		foreach.Body.SetPosition(initPos)
		foreach.SetScope(foreachScope)
		foreach.SetPosition(initPos)
		return foreach
	}

	buildLifecycleFn := func(fnName string) *ast.BLangFunction {
		fn := &ast.BLangFunction{}
		fn.Name = newIdentifier(fnName)
		fn.SetPosition(initPos)

		signature := model.TypedFunctionSignature{ReturnType: errorOrNil}
		fnSymbol := model.NewFunctionSymbol(fnName, signature, false, initPos)
		symbolSpace := compilerCtx.NewSymbolSpace(*pkgID)
		symbolSpace.AddSymbol(fnName, fnSymbol)
		symRef, _ := symbolSpace.GetSymbol(fnName)
		fn.SetSymbol(symRef)
		fnScope := compilerCtx.NewBlockScope(nil, *pkgID)
		fn.SetScope(fnScope)

		foreachStmt := buildForeach(fnScope, listenerMethodFor(fnName))

		body := &ast.BLangBlockFunctionBody{Stmts: []ast.StatementNode{foreachStmt}}
		body.SetPosition(initPos)
		fn.Body = body
		return fn
	}

	for _, fnName := range []string{StartFunctionName, GracefulStopFunctionName, ImmediateStopFunctionName} {
		pkg.Functions = append(pkg.Functions, buildLifecycleFn(fnName))
	}
}

// Names of the per-module lifecycle dispatch functions emitted by desugar.
// Each one iterates the module's listener array and invokes the matching
// listener method (see listenerMethodFor).
const (
	StartFunctionName         = model.ModuleStartFunctionName
	GracefulStopFunctionName  = model.ModuleGracefulStopFunctionName
	ImmediateStopFunctionName = model.ModuleImmediateStopFunctionName
)

// listenerMethodFor returns the listener method name that the given lifecycle
// dispatch function calls. Returns "" if name is not a lifecycle function.
func listenerMethodFor(name string) string {
	switch name {
	case StartFunctionName:
		return "start"
	case GracefulStopFunctionName:
		return "gracefulStop"
	case ImmediateStopFunctionName:
		return "immediateStop"
	}
	return ""
}

func hasModuleListenerVar(compilerCtx *context.CompilerContext, nodes []moduleInitNode) bool {
	for _, n := range nodes {
		if vs, ok := compilerCtx.GetSymbol(n.sym).(*model.VariableSymbol); ok && vs.IsListener() {
			return true
		}
	}
	return false
}

func buildModuleInitVarRef(compilerCtx *context.CompilerContext, node moduleInitNode) *ast.BLangVarRef {
	pos := diagnostics.Location{}
	if node.expr != nil {
		pos = node.expr.GetPosition()
	}
	listenerVarRef := &ast.BLangVarRef{VariableName: node.name}
	listenerVarRef.SetSymbol(node.sym)
	listenerVarRef.Ty = compilerCtx.SymbolType(node.sym)
	listenerVarRef.SetPosition(pos)
	return listenerVarRef
}

func buildListnerInit(pkgCtx *packageContext, node moduleInitNode, moduleListenersRef *ast.BLangVarRef) []ast.StatementNode {
	compilerCtx := pkgCtx.compilerCtx
	pos := node.expr.GetPosition()
	listenerVarRef := buildModuleInitVarRef(compilerCtx, node)

	assign := &ast.BLangAssignment{VarRef: listenerVarRef, Expr: wrapInCheck(node.expr)}
	assign.SetPosition(pos)

	registerStmt := buildListenerRegistration(pkgCtx, moduleListenersRef, listenerVarRef, pos)
	return []ast.StatementNode{assign, registerStmt}
}

// buildListenerRegistration builds the statement that registers a listener
// value in `$moduleListeners`. Registration is idempotent (spec 8.3.2):
// `lang.__internal:registerListener` skips an object that is already
// registered with this or any other module, which can only be decided at
// runtime.
func buildListenerRegistration(pkgCtx *packageContext, moduleListenersRef, listenerRef *ast.BLangVarRef, pos diagnostics.Location) ast.StatementNode {
	mlRef := *moduleListenersRef
	valueRef := *listenerRef
	inv := createLangInternalInvocation(pkgCtx, "registerListener", semtypes.Nil, []ast.BLangExpression{&mlRef, &valueRef}, pos)
	return createExpressionStmt(inv, pos)
}

func pickInitFunctionPosition(nodes []moduleInitNode, pkg *ast.BLangPackage) diagnostics.Location {
	for _, n := range nodes {
		if n.expr != nil {
			return n.expr.GetPosition()
		}
	}
	if len(pkg.Services) > 0 {
		return pkg.Services[0].GetPosition()
	}
	if pkg.InitFunction != nil {
		return pkg.InitFunction.GetPosition()
	}
	return diagnostics.Location{}
}

// widenInitReturnTypeToErrorOptional mutates the module init function so its
// return type is `error?`
func widenInitReturnTypeToErrorOptional(compilerCtx *context.CompilerContext, initFn *ast.BLangFunction) {
	newRet := semtypes.Union(semtypes.Nil, semtypes.Error)
	fnSym, ok := compilerCtx.GetSymbol(initFn.Symbol()).(model.FunctionSymbol)
	if !ok {
		compilerCtx.InternalError("module init function symbol is not a FunctionSymbol", initFn.GetPosition())
		return
	}
	sig := fnSym.TypedSignature()
	sig.ReturnType = newRet
	fnSym.SetTypedSignature(sig)
}

func createInitFunction(compilerCtx *context.CompilerContext, pkg *ast.BLangPackage, initPos diagnostics.Location) {
	pkg.InitFunction = &ast.BLangFunction{}
	pkg.InitFunction.Name = newIdentifier("init")
	body := &ast.BLangBlockFunctionBody{}
	body.SetPosition(initPos)
	pkg.InitFunction.Body = body
	pkg.InitFunction.SetPosition(initPos)
	pkgID := pkg.PackageID
	signature := model.TypedFunctionSignature{ReturnType: semtypes.Nil}
	initSymbol := model.NewFunctionSymbol("init", signature, false, initPos)
	symbolSpace := compilerCtx.NewSymbolSpace(*pkgID)
	symbolSpace.AddSymbol("init", initSymbol)
	symRef, _ := symbolSpace.GetSymbol("init")
	pkg.InitFunction.SetSymbol(symRef)
	fnScope := compilerCtx.NewBlockScope(nil, *pkgID)
	pkg.InitFunction.SetScope(fnScope)
}

// moduleListenersGlobalName is the module-level variable that holds every
// listener value evaluated during module init (see design.md). Lifecycle
// methods (`$gracefulStop`, `$immediateStop`) are suppose to use this array.
// https://github.com/ballerina-nutcracker/ballerina/issues/475
const moduleListenersGlobalName = "$moduleListeners"

func addModuleListenersGlobal(pkgCtx *packageContext, pkg *ast.BLangPackage, pos diagnostics.Location) (*ast.BLangVarRef, ast.StatementNode) {
	tyCtx := pkgCtx.typeCtx()
	env := pkgCtx.typeEnv()
	var listnerTop semtypes.SemType
	{
		listDefn := semtypes.NewListDefinition()
		stringArr := listDefn.Define(env, nil, semtypes.ListRest(semtypes.String))
		listnerTop = semtypes.Union(semtypes.ListenerTy(tyCtx, semtypes.Never, stringArr), semtypes.Union(semtypes.ListenerTy(tyCtx, semtypes.Never, semtypes.String), semtypes.ListenerTy(tyCtx, semtypes.Never, semtypes.Nil)))
	}
	var arrTy semtypes.SemType
	{
		listDefn := semtypes.NewListDefinition()
		arrTy = listDefn.Define(env, nil, semtypes.ListRest(listnerTop))
	}

	sym := model.NewVariableSymbol(moduleListenersGlobalName, false, false, false, pos)
	symRef := pkgCtx.addModuleSymbol(moduleListenersGlobalName, &sym)
	pkgCtx.setSymbolType(symRef, arrTy)

	global := &ast.BLangVariable{}
	global.SetName(newIdentifier(moduleListenersGlobalName))
	global.SetSymbol(symRef)
	global.SetPosition(pos)
	globalDef := &ast.BLangVariableDef{Var: global}
	globalDef.SetPosition(pos)
	pkg.AddGlobalVariable(globalDef)

	ref := &ast.BLangVarRef{VariableName: newIdentifier(moduleListenersGlobalName)}
	ref.VariableName.SetPosition(pos)
	ref.SetSymbol(symRef)
	ref.Ty = arrTy
	ref.SetPosition(pos)

	emptyList := &ast.BLangListConstructorExpr{Exprs: []ast.BLangExpression{}}
	emptyList.Ty = arrTy
	emptyList.AtomicType = semtypes.ListAtomicInner
	emptyList.SetPosition(pos)

	assignRef := *ref
	assign := &ast.BLangAssignment{VarRef: &assignRef, Expr: emptyList}
	assign.SetPosition(pos)
	return ref, assign
}

// buildServiceInitStmts produces the statements that, for each service
// declaration in the module, construct the service instance into a synthetic
// local in the init function and then, for each expression in the service's
// `on` clause in order, evaluate it, register the listener and call `attach`
// on it (spec 8.3.2). The statements run in the module init function after
// all module-level variable initializers.
func buildServiceInitStmts(pkgCtx *packageContext, pkg *ast.BLangPackage, svc *ast.BLangService, moduleListenersRef *ast.BLangVarRef) []ast.StatementNode {
	svcTy := svc.GetTypeData().Type
	if semtypes.IsZero(svcTy) || semtypes.IsZero(svc.ObjectBodyType) {
		pkgCtx.internalError("service types unresolved at desugar", svc.GetPosition())
		return nil
	}
	initExpr := &BLangServiceInit{Service: svc}
	initExpr.Ty = serviceInitResultType(pkgCtx, svc, svc.ObjectBodyType)
	initExpr.SetPosition(svc.GetPosition())

	varDef, svcRef := createDesugaredLocal(pkgCtx, pkg.InitFunction.Scope(), svcTy, wrapInCheck(initExpr), svc.GetPosition())
	stmts := []ast.StatementNode{varDef}

	for _, listenerExpr := range svc.AttachedExprs {
		listenerRef, listenerStmts := buildServiceListenerInit(pkgCtx, pkg, listenerExpr, moduleListenersRef)
		if listenerRef == nil {
			continue
		}
		stmts = append(stmts, listenerStmts...)
		refCopy := *svcRef
		attachInv := buildListenerAttachInvocation(pkgCtx, svc, listenerRef, &refCopy)
		if attachInv == nil {
			continue
		}
		stmts = append(stmts, createExpressionStmt(wrapInCheck(attachInv), svc.GetPosition()))
	}
	return stmts
}

// buildServiceListenerInit returns the expression a service attaches to for
// one expression in its `on` clause, with the statements that must run first.
// A reference to a `listener` variable is used as is: its declaration has
// already registered the object. Any other expression is evaluated into a
// synthetic local in the init function and the resulting listener is
// registered in `$moduleListeners`, which skips an object that is already
// registered with any module.
func buildServiceListenerInit(pkgCtx *packageContext, pkg *ast.BLangPackage, listenerExpr ast.BLangExpression, moduleListenersRef *ast.BLangVarRef) (ast.BLangExpression, []ast.StatementNode) {
	if ref, ok := listenerExpr.(*ast.BLangVarRef); ok {
		if vs, ok := pkgCtx.getSymbol(ref.Symbol()).(*model.VariableSymbol); ok && vs.IsListener() {
			return listenerExpr, nil
		}
	}
	pos := listenerExpr.GetPosition()
	exprTy := listenerExpr.Type()
	if semtypes.IsZero(exprTy) {
		pkgCtx.internalError("listener expression has no type at desugar", pos)
		return nil, nil
	}
	listenerTy := semtypes.Diff(exprTy, semtypes.Error)
	varDef, listenerRef := createDesugaredLocal(pkgCtx, pkg.InitFunction.Scope(), listenerTy, wrapInCheck(listenerExpr), pos)

	registerStmt := buildListenerRegistration(pkgCtx, moduleListenersRef, listenerRef, pos)
	return listenerRef, []ast.StatementNode{varDef, registerStmt}
}

func createDesugaredLocal(pkgCtx *packageContext, scope model.Scope, ty semtypes.SemType, initExpr ast.BLangExpression, pos diagnostics.Location) (*ast.BLangVariableDef, *ast.BLangVarRef) {
	name := pkgCtx.nextDesugarSymbolName()
	sym := &desugaredSymbol{name: name, ty: ty, kind: model.SymbolKindVariable, location: pos}
	scope.AddSymbol(name, sym)
	symRef, _ := scope.GetSymbol(name)

	ident := newIdentifier(name)
	ident.SetPosition(pos)

	variable := &ast.BLangVariable{Name: ident}
	variable.SetSymbol(symRef)
	variable.SetInitialExpression(initExpr)
	variable.SetPosition(pos)

	varDef := &ast.BLangVariableDef{Var: variable}
	varDef.SetPosition(pos)

	ref := &ast.BLangVarRef{VariableName: ident}
	ref.SetSymbol(symRef)
	ref.Ty = ty
	ref.SetPosition(pos)
	return varDef, ref
}

// createArrayPushInvocation builds an `array:push(<listExpr>, <valueExpr>)`
func createArrayPushInvocation(pkgCtx *packageContext, listExpr, valueExpr ast.BLangExpression) *ast.BLangInvocation {
	pkgName := "lang.array"
	space, ok := pkgCtx.getImportedSymbolSpace(pkgName)
	if !ok {
		pkgCtx.internalError(pkgName+" symbol space not found", listExpr.GetPosition())
		return nil
	}
	pushRef, ok := space.GetSymbol("push")
	if !ok {
		pkgCtx.internalError(pkgName+":push symbol not found", listExpr.GetPosition())
		return nil
	}
	pushSym, ok := pkgCtx.getSymbol(pushRef).(*model.OpaqueFunctionSymbol)
	if !ok {
		pkgCtx.internalError(pkgName+":push is not an opaque function symbol", listExpr.GetPosition())
		return nil
	}
	pkgCtx.addImplicitImport(pkgName, ast.BLangImportPackage{
		OrgName:      newIdentifier("ballerina"),
		PkgNameComps: []ast.BLangIdentifier{{Value: "lang"}, {Value: "array"}},
		Alias:        newIdentifier(pkgName),
	})
	inv := &ast.BLangInvocation{PkgAlias: newIdentifier(pkgName)}
	inv.Name = newIdentifier(pushSym.Name())
	inv.ArgExprs = []ast.BLangExpression{listExpr, valueExpr}
	inv.SetSymbol(pushRef)
	inv.Ty = semtypes.Nil
	inv.SetPosition(valueExpr.GetPosition())
	return inv
}

// buildListenerAttachInvocation produces an invocation expression
// `<listenerExpr>.attach(<svcRef>, <attachPoint>)` corresponding to a single
// (listener, service) pair.
func buildListenerAttachInvocation(pkgCtx *packageContext, svc *ast.BLangService, listenerExpr ast.BLangExpression, svcRef ast.BLangExpression) *ast.BLangInvocation {
	listenerTy := listenerExpr.Type()
	if semtypes.IsZero(listenerTy) {
		pkgCtx.internalError("listener expression has no type at desugar", listenerExpr.GetPosition())
		return nil
	}
	tyCtx := pkgCtx.typeCtx()
	attachFnTy := semtypes.ObjectMemberType(tyCtx, semtypes.StringConst("attach"), listenerTy)
	if semtypes.IsZero(attachFnTy) {
		pkgCtx.internalError("listener type has no attach method type at desugar", listenerExpr.GetPosition())
		return nil
	}
	paramListTy := semtypes.FunctionParamListType(tyCtx, attachFnTy)
	attachPointParamTy := semtypes.ListMemberTypeInnerVal(tyCtx, paramListTy, semtypes.IntConst(1))
	attachPointExpr := buildAttachPointExpression(pkgCtx, svc, attachPointParamTy)
	if attachPointExpr == nil {
		return nil
	}
	inv := &ast.BLangInvocation{}
	inv.Name = newIdentifier("attach")
	inv.Expr = listenerExpr
	inv.ArgExprs = []ast.BLangExpression{svcRef, attachPointExpr}
	argListDefn := semtypes.NewListDefinition()
	argListTy := argListDefn.Define(pkgCtx.typeEnv(),
		[]semtypes.SemType{svcRef.Type(), attachPointExpr.Type()},
		semtypes.ListMutability(semtypes.CellMutabilityNone))
	if !semtypes.IsSubtype(tyCtx, argListTy, paramListTy) {
		pkgCtx.internalError("desugared listener attach arguments do not match the listener parameter types", svc.GetPosition())
		return nil
	}
	inv.Ty = semtypes.FunctionReturnType(tyCtx, attachFnTy, argListTy)
	inv.SetPosition(svc.GetPosition())
	return inv
}

// buildAttachPointExpression returns an AST expression representing the
// service's attach-point value: () for the absent case, the original string
// literal, or an array literal of the resource path segments.
func buildAttachPointExpression(pkgCtx *packageContext, svc *ast.BLangService, attachPointParamTy semtypes.SemType) ast.BLangExpression {
	attachPointTy := svc.AttachPointType
	if semtypes.IsZero(attachPointTy) {
		pkgCtx.internalError("service attach-point type unresolved at desugar", svc.GetPosition())
		return nil
	}
	if svc.AttachPointLiteral != nil {
		svc.AttachPointLiteral.Ty = attachPointTy
		return svc.AttachPointLiteral
	}
	if svc.AbsoluteResourcePath == nil {
		lit := &ast.BLangLiteral{Value: nil}
		lit.Ty = attachPointTy
		lit.SetPosition(svc.GetPosition())
		return lit
	}
	elements := make([]ast.BLangExpression, len(svc.AbsoluteResourcePath))
	members := make([]semtypes.ListMemberInfo, len(elements))
	for i := range svc.AbsoluteResourcePath {
		lit := &ast.BLangLiteral{Value: svc.AbsoluteResourcePath[i].Value}
		lit.Ty = semtypes.StringConst(svc.AbsoluteResourcePath[i].Value)
		lit.SetPosition(svc.AbsoluteResourcePath[i].GetPosition())
		elements[i] = lit
		members[i] = semtypes.ListMemberInfo{Index: i, ValueType: lit.Type()}
	}
	listTy := semtypes.Intersect(attachPointParamTy, semtypes.List)
	var arrayTy semtypes.SemType
	found := false
	for _, alt := range semtypes.ListAlternatives(pkgCtx.typeCtx(), listTy) {
		if !semtypes.ListAlternativeAllowsMembers(pkgCtx.typeCtx(), alt, members) {
			continue
		}
		if found {
			pkgCtx.internalError("listener attach-point parameter has multiple applicable list types", svc.GetPosition())
			return nil
		}
		arrayTy = alt.Type()
		found = true
	}
	if !found {
		pkgCtx.internalError("listener attach-point parameter has no applicable list type", svc.GetPosition())
		return nil
	}
	lat := semtypes.ToListAtomicType(pkgCtx.typeEnv(), arrayTy)
	if lat == nil {
		pkgCtx.internalError("applicable listener attach-point list type is not atomic", svc.GetPosition())
		return nil
	}
	arr := &ast.BLangListConstructorExpr{Exprs: elements, AtomicType: *lat}
	arr.Ty = arrayTy
	arr.SetPosition(svc.GetPosition())
	return arr
}

func newSimpleVariable(name string, ty semtypes.SemType) *ast.BLangVariable {
	typeNode := &ast.BLangValueType{}
	typeNode.SetTypeData(ast.TypeData{Type: ty})
	v := &ast.BLangVariable{Name: newIdentifier(name)}
	v.SetTypeNode(typeNode)
	return v
}

func createDefaultValueFunction(name string, defaultExpr ast.BLangExpression, requiredParams []ast.BLangVariable) *ast.BLangFunction {
	pos := defaultExpr.GetPosition()
	retStmt := &ast.BLangReturn{Expr: defaultExpr}
	retStmt.SetPosition(pos)
	body := &ast.BLangBlockFunctionBody{Stmts: []ast.StatementNode{retStmt}}
	body.SetPosition(pos)
	nameNode := newIdentifier(name)
	nameNode.SetPosition(pos)

	fn := ast.NewBLangFunction(ast.InvokableData{
		Position:       pos,
		Name:           nameNode,
		RequiredParams: requiredParams,
		Body:           body,
	})
	return fn
}

type desugaredRecordFieldResult struct {
	fn      *ast.BLangFunction
	symRef  model.SymbolRef
	fieldTy semtypes.SemType
}

type desugaredTypeDescResult struct {
	recordFields []desugaredRecordFieldResult
	functions    []*ast.BLangFunction
}

type localDefaultClosure struct {
	declaration ast.StatementNode
	assignment  ast.StatementNode
}

func desugarLocalDefaultClosure(cx *functionContext, fn *ast.BLangFunction) localDefaultClosure {
	fnType := cx.symbolType(fn.Symbol())
	lambda := &ast.BLangLambdaFunction{Function: fn}
	lambda.Ty = fnType
	setPositionIfMissing(lambda, fn.GetPosition())

	result := walkExpression(cx, lambda)
	varDef, varRef := assignToLocal(cx, result.(ast.BLangExpression), fn.GetPosition())
	declaration := varDef.(*ast.BLangVariableDef)
	lambdaExpr := declaration.Var.Expr
	declaration.Var.SetInitialExpression(nil)

	assignment := &ast.BLangAssignment{VarRef: varRef, Expr: lambdaExpr}
	setPositionIfMissing(assignment, fn.GetPosition())
	if cx.defaultClosureVars == nil {
		cx.defaultClosureVars = make(map[model.SymbolRef]model.SymbolRef)
	}
	cx.defaultClosureVars[fn.Symbol()] = varRef.Symbol()
	return localDefaultClosure{declaration: declaration, assignment: assignment}
}

func desugarLocalTypeDescDefaults(cx *functionContext, functions []*ast.BLangFunction) []ast.StatementNode {
	declarations := make([]ast.StatementNode, 0, len(functions))
	assignments := make([]ast.StatementNode, 0, len(functions))
	for _, fn := range functions {
		closure := desugarLocalDefaultClosure(cx, fn)
		declarations = append(declarations, closure.declaration)
		assignments = append(assignments, closure.assignment)
	}
	return append(declarations, assignments...)
}

// recordFieldDefaultFnType builds the type of a record field default function, `function () returns fieldTy`.
func recordFieldDefaultFnType(env semtypes.Env, fieldTy semtypes.SemType) semtypes.SemType {
	paramListDefn := semtypes.NewListDefinition()
	paramListTy := paramListDefn.Define(env, nil, semtypes.ListMutability(semtypes.CellMutabilityNone))
	fnDefn := semtypes.NewFunctionDefinition()
	return fnDefn.Define(env, paramListTy, fieldTy, semtypes.FunctionQualifiersFrom(env, false, false))
}

func desugarRecordFieldDefault(cx *functionContext, field desugaredRecordFieldResult) ast.StatementNode {
	fn := desugarNestedFunction(cx, field.fn)
	fnType := recordFieldDefaultFnType(cx.typeEnv(), field.fieldTy)
	lambda := &ast.BLangLambdaFunction{Function: fn}
	lambda.Ty = fnType
	setPositionIfMissing(lambda, fn.GetPosition())

	varName, varSymRef := cx.addDesugardSymbol(fnType, model.SymbolKindVariable, fn.GetPosition())
	varIdent := newIdentifier(varName)
	simpleVar := &ast.BLangVariable{Name: varIdent}
	simpleVar.Expr = lambda
	simpleVar.SetSymbol(varSymRef)
	varDef := &ast.BLangVariableDef{Var: simpleVar}
	setPositionIfMissing(varDef, fn.GetPosition())
	return varDef
}

func (r *desugaredTypeDescResult) append(other desugaredTypeDescResult) {
	r.recordFields = append(r.recordFields, other.recordFields...)
	r.functions = append(r.functions, other.functions...)
}

func desugarTypeDesc(ctx desugarContext, typeDesc ast.BType, parentScope model.Scope) desugaredTypeDescResult {
	switch td := typeDesc.(type) {
	case *ast.BLangRecordType:
		return desugarRecordTypeDesc(ctx, td, parentScope)
	case *ast.BLangFunctionType:
		return desugarFunctionTypeDesc(ctx, td, parentScope)
	case *ast.BLangObjectType:
		return desugarObjectTypeDesc(ctx, td, parentScope)
	case *ast.BLangArrayType:
		if elem, ok := td.Elemtype.TypeDescriptor.(ast.BType); ok {
			return desugarTypeDesc(ctx, elem, parentScope)
		}
	case *ast.BLangConstrainedType:
		if constraint, ok := td.Constraint.TypeDescriptor.(ast.BType); ok {
			return desugarTypeDesc(ctx, constraint, parentScope)
		}
	case *ast.BLangTableType:
		var result desugaredTypeDescResult
		if row, ok := td.Row.TypeDescriptor.(ast.BType); ok {
			result.append(desugarTypeDesc(ctx, row, parentScope))
		}
		if key, ok := td.KeyConstraint.TypeDescriptor.(ast.BType); ok {
			result.append(desugarTypeDesc(ctx, key, parentScope))
		}
		return result
	case *ast.BLangErrorTypeNode:
		if detail, ok := td.DetailType.TypeDescriptor.(ast.BType); ok {
			return desugarTypeDesc(ctx, detail, parentScope)
		}
	case *ast.BLangTupleTypeNode:
		var result desugaredTypeDescResult
		for i := range td.Members {
			if member, ok := td.Members[i].TypeDesc.(ast.BType); ok {
				result.append(desugarTypeDesc(ctx, member, parentScope))
			}
		}
		if td.Rest != nil {
			result.append(desugarTypeDesc(ctx, td.Rest, parentScope))
		}
		return result
	case *ast.BLangUnionTypeNode:
		var result desugaredTypeDescResult
		if lhs, ok := td.Lhs().TypeDescriptor.(ast.BType); ok {
			result.append(desugarTypeDesc(ctx, lhs, parentScope))
		}
		if rhs, ok := td.Rhs().TypeDescriptor.(ast.BType); ok {
			result.append(desugarTypeDesc(ctx, rhs, parentScope))
		}
		return result
	case *ast.BLangIntersectionTypeNode:
		var result desugaredTypeDescResult
		if lhs, ok := td.Lhs().TypeDescriptor.(ast.BType); ok {
			result.append(desugarTypeDesc(ctx, lhs, parentScope))
		}
		if rhs, ok := td.Rhs().TypeDescriptor.(ast.BType); ok {
			result.append(desugarTypeDesc(ctx, rhs, parentScope))
		}
		return result
	}
	return desugaredTypeDescResult{}
}

func desugarFunctionTypeDesc(ctx desugarContext, fnType *ast.BLangFunctionType, parentScope model.Scope) desugaredTypeDescResult {
	result := desugaredTypeDescResult{functions: desugarFunctionTypeParamDefaults(ctx, fnType)}
	for i := range fnType.RequiredParams {
		result.append(desugarTypeDesc(ctx, fnType.RequiredParams[i].TypeDesc, parentScope))
	}
	if fnType.RestParam != nil && fnType.RestParam.TypeDesc != nil {
		result.append(desugarTypeDesc(ctx, fnType.RestParam.TypeDesc, parentScope))
	}

	result.append(desugarTypeDesc(ctx, fnType.ReturnTypeDescriptor, parentScope))
	return result
}

// setRecordDefaultFnSignature populates the signature of the record field default function symbol
// allocated during symbol resolution.
func setRecordDefaultFnSignature(ctx *packageContext, fnRef model.SymbolRef, fieldTy semtypes.SemType, loc diagnostics.Location) {
	ctx.compilerCtx.SetFunctionTypedSignature(fnRef, model.TypedFunctionSignature{ReturnType: fieldTy})
	handle := ctx.compilerCtx.AllocateFunctionSignature(nil, false)
	if !ctx.compilerCtx.AssociateFunctionSignature(fnRef, handle) {
		ctx.internalError("function signature already set", loc)
	}
}

// createDefaultClosureFunction builds the function evaluating a default value allocated by symbol
// resolution: a record field default or the default value of a configurable variable.
func createDefaultClosureFunction(ctx *packageContext, fnRef model.SymbolRef, fnScope model.Scope, expr ast.BLangExpression, ty semtypes.SemType, loc diagnostics.Location) *ast.BLangFunction {
	setRecordDefaultFnSignature(ctx, fnRef, ty, loc)
	fn := createDefaultValueFunction(ctx.getSymbol(fnRef).Name(), expr, nil)
	fn.SetSymbol(fnRef)
	fn.SetScope(fnScope)
	return fn
}

func desugarRecordTypeDesc(ctx desugarContext, recType *ast.BLangRecordType, parentScope model.Scope) desugaredTypeDescResult {
	var result desugaredTypeDescResult
	for _, field := range recType.FieldPtrs() {
		result.append(desugarTypeDesc(ctx, field.Type, parentScope))
		if field.Default == nil {
			continue
		}
		symRef := field.Default.FnRef
		fieldTy := field.Type.Type()
		// Not walked here: desugarFunction desugars the generated function exactly once, and walkReturn hoists its setup statements.
		fn := createDefaultClosureFunction(ctx.packageContext(), symRef, field.Default.FnScope, field.Default.Expr, fieldTy, field.GetPosition())
		result.recordFields = append(result.recordFields, desugaredRecordFieldResult{fn: fn, symRef: symRef, fieldTy: fieldTy})
	}
	if recType.RestType != nil {
		result.append(desugarTypeDesc(ctx, recType.RestType, parentScope))
	}
	return result
}

func desugarObjectTypeDesc(ctx desugarContext, objType *ast.BLangObjectType, parentScope model.Scope) desugaredTypeDescResult {
	var result desugaredTypeDescResult
	for member := range objType.Members() {
		switch m := member.(type) {
		case *ast.BObjectField:
			result.append(desugarTypeDesc(ctx, m.Ty, parentScope))
		case *ast.BMethodDecl:
			result.append(desugarFunctionTypeDesc(ctx, &m.BLangFunctionType, parentScope))
		}
	}
	return result
}

func desugarTopLevelTypeDescs(cx *packageContext, pkg *ast.BLangPackage) {
	for i := range pkg.TypeDefinitions {
		defn := pkg.TypeDefinitions[i]
		typeDesc, ok := defn.GetTypeData().TypeDescriptor.(ast.BType)
		if !ok {
			cx.internalError("type definition has no BType type descriptor", defn.GetPosition())
			return
		}
		result := desugarTypeDesc(cx, typeDesc, nil)
		pkg.Functions = append(pkg.Functions, result.functions...)
		for _, rf := range result.recordFields {
			pkg.Functions = append(pkg.Functions, rf.fn)
		}
	}
}

func createDefaultClosures(ctx desugarContext, sig model.UntypedFunctionSignature,
	paramTypeSupplier func(int) semtypes.SemType, paramExprSupplier func(int) ast.BLangExpression, paramSymbolSupplier func(int) model.SymbolRef,
) []*ast.BLangFunction {
	var defaultClosures []*ast.BLangFunction
	for i := range sig.FixedParamCount() {
		def := sig.Default[i]
		if def == nil || def.Kind == model.DefaultableParamKindInferredTypedesc {
			continue
		}
		expr := paramExprSupplier(i)
		if expr == nil {
			ctx.internalError("missing expression for defaultable param", ctx.getSymbol(def.Symbol).Location())
			return nil
		}
		closureParams := sig.DefaultClosureParams(i)
		prevParamNames := make([]string, len(closureParams))
		prevParamTypes := make([]semtypes.SemType, len(closureParams))
		prevParamSymbol := make([]model.SymbolRef, len(closureParams))
		for j, paramIndex := range closureParams {
			prevParamNames[j] = sig.ParamNames[paramIndex]
			prevParamTypes[j] = paramTypeSupplier(paramIndex)
			prevParamSymbol[j] = paramSymbolSupplier(paramIndex)
		}
		defaultClosure := createDefaultClosure(ctx, def, expr, prevParamNames, prevParamTypes, prevParamSymbol)
		defaultClosures = append(defaultClosures, defaultClosure)
	}
	return defaultClosures
}

func createDefaultClosure(ctx desugarContext, def *model.DefaultableParam, expr ast.BLangExpression,
	prevParamNames []string, prevParamTypes []semtypes.SemType, prevParamSymbol []model.SymbolRef,
) *ast.BLangFunction {
	symRef := def.Symbol
	fnName := ctx.getSymbol(symRef).Name()
	fnScope := def.Scope
	if fnScope == nil {
		ctx.internalError("default value closure scope not allocated", ctx.getSymbol(symRef).Location())
		return nil
	}
	symbolMapping := make(map[model.SymbolRef]model.SymbolRef)
	requiredParams := make([]ast.BLangVariable, 0, len(prevParamNames))
	for j := range len(prevParamNames) {
		paramName := prevParamNames[j]
		paramTy := prevParamTypes[j]
		param := newSimpleVariable(paramName, paramTy)
		param.SetRequiredParam()
		fnScope.AddSymbol(paramName, new(model.NewVariableSymbol(paramName, false, false, true, ctx.getSymbol(prevParamSymbol[j]).Location())))
		paramSymRef, _ := fnScope.GetSymbol(paramName)
		ctx.setSymbolType(paramSymRef, paramTy)
		param.SetSymbol(paramSymRef)
		requiredParams = append(requiredParams, *param)
		ctx.associateFunctionSignature(prevParamSymbol[j], paramSymRef)
		symbolMapping[prevParamSymbol[j]] = paramSymRef
	}
	defaultClosure := createDefaultValueFunction(fnName, expr, requiredParams)
	defaultClosure.SetSymbol(symRef)
	defaultClosure.SetScope(fnScope)
	remapSymbolRefs(ctx, defaultClosure.Body.(ast.BLangNode), symbolMapping)
	return defaultClosure
}

func desugarFunctionParamDefaults(ctx desugarContext, fn ast.FunctionSignature, symbol model.SymbolRef,
	scope model.Scope,
) []*ast.BLangFunction {
	functions := desugarParamDefaultClosures(ctx, fn, symbol)
	types := desugarSignatureTypeDescs(ctx, fn, scope)
	functions = append(functions, types.functions...)
	for _, field := range types.recordFields {
		functions = append(functions, field.fn)
	}
	return functions
}

// desugarParamDefaultClosures creates the default closures for the defaultable parameters of fn.
func desugarParamDefaultClosures(ctx desugarContext, fn ast.FunctionSignature, symbol model.SymbolRef) []*ast.BLangFunction {
	params := fn.Parameters()
	sig, ok := ctx.functionSignature(symbol)
	if !ok {
		ctx.internalError("function signature not found", fn.GetPosition())
		return nil
	}
	return createDefaultClosures(ctx, sig,
		func(i int) semtypes.SemType {
			return ctx.symbolType(params[i].Symbol())
		},
		func(i int) ast.BLangExpression {
			return params[i].DefaultExpr()
		},
		func(i int) model.SymbolRef {
			return params[i].Symbol()
		},
	)
}

// desugarSignatureTypeDescs desugars the defaults of the type descriptors used in the signature of fn.
func desugarSignatureTypeDescs(ctx desugarContext, fn ast.FunctionSignature, scope model.Scope) desugaredTypeDescResult {
	var result desugaredTypeDescResult
	appendTypeDefaults := func(typeDesc ast.BType) {
		if typeDesc == nil {
			return
		}
		result.append(desugarTypeDesc(ctx, typeDesc, scope))
	}
	for _, param := range fn.Parameters() {
		appendTypeDefaults(param.Type())
	}
	if restParam := fn.RestParameter(); restParam != nil {
		appendTypeDefaults(restParam.Type())
	}
	if returnType := fn.ReturnType(); returnType != nil {
		if returnTypeNode, ok := returnType.(*ast.BLangReturnTypeDescriptor); ok {
			if returnTypeNode != nil {
				appendTypeDefaults(returnTypeNode.TypeDescriptor)
			}
		} else if typeDesc, ok := returnType.(ast.BType); ok {
			appendTypeDefaults(typeDesc)
		}
	}
	return result
}

func desugarFunctionTypeParamDefaults(ctx desugarContext, fnType *ast.BLangFunctionType) []*ast.BLangFunction {
	if fnType.IsAnyFunction() {
		return nil
	}
	sig := ctx.functionSignatureByRef(fnType.SignatureRef())
	return createDefaultClosures(ctx, sig,
		func(i int) semtypes.SemType {
			return fnType.RequiredParams[i].TypeDesc.Type()
		},
		func(i int) ast.BLangExpression {
			return fnType.RequiredParams[i].InitExpr
		},
		func(i int) model.SymbolRef {
			return fnType.RequiredParams[i].SymbolRef
		},
	)
}

func desugarGlobalVars(pkgCtx *packageContext, pkg *ast.BLangPackage) {
	for i := range pkg.GlobalVars {
		gv := pkg.GlobalVars[i].Var
		if typeNode := gv.TypeNode(); typeNode != nil {
			result := desugarTypeDesc(pkgCtx, typeNode, nil)
			pkg.Functions = append(pkg.Functions, result.functions...)
			for _, field := range result.recordFields {
				pkg.Functions = append(pkg.Functions, field.fn)
			}
			continue
		}
		pkgCtx.addDefaultClosureOwner(gv.Expr)
	}
}

func desugarTopLevelFunctionDefaults(pkgCtx *packageContext, pkg *ast.BLangPackage) {
	fnCount := len(pkg.Functions)
	for i := range fnCount {
		function := pkg.Functions[i]
		pkg.Functions = append(pkg.Functions, desugarFunctionParamDefaults(pkgCtx, function, function.Symbol(), function.Scope())...)
	}
}

func desugarClassMethodDefaults(pkgCtx *packageContext, pkg *ast.BLangPackage) {
	desugarObjectMethodDefaults := func(initFn *ast.BLangFunction, methods map[string]*ast.BLangFunction, resourceMethods []*ast.BLangResourceMethod) {
		if initFn != nil {
			pkg.Functions = append(pkg.Functions, desugarFunctionParamDefaults(pkgCtx, initFn, initFn.Symbol(), initFn.Scope())...)
		}
		for _, method := range methods {
			pkg.Functions = append(pkg.Functions, desugarFunctionParamDefaults(pkgCtx, method, method.Symbol(), method.Scope())...)
		}
		for _, method := range resourceMethods {
			pkg.Functions = append(pkg.Functions, desugarFunctionParamDefaults(pkgCtx, method, method.Symbol(), method.Scope())...)
		}
	}
	for i := range pkg.ClassDefinitions {
		classDef := pkg.ClassDefinitions[i]
		desugarObjectMethodDefaults(classDef.InitFunction, classDef.Methods, classDef.ResourceMethods)
	}
	for i := range pkg.Services {
		svc := pkg.Services[i]
		desugarObjectMethodDefaults(svc.InitFunction, svc.Methods, svc.ResourceMethods)
	}
}

type symbolRemapper struct {
	ctx     desugarContext
	mapping map[model.SymbolRef]model.SymbolRef
}

func (r symbolRemapper) Visit(node ast.BLangNode) ast.Visitor {
	if ref, ok := node.(ast.BNodeWithSymbol); ok {
		oldSym := ref.Symbol()
		if newSym, found := r.mapping[r.ctx.unnarrowedSymbol(oldSym)]; found {
			ref.SetSymbol(newSym)
		}
	}
	return r
}

func (r symbolRemapper) VisitTypeData(_ *ast.TypeData) ast.Visitor {
	return r
}

// remapSymbolRefs updates symbols based on the mapping given
func remapSymbolRefs(ctx desugarContext, node ast.BLangNode, mapping map[model.SymbolRef]model.SymbolRef) {
	if len(mapping) == 0 {
		return
	}
	// This runs on source defaults before desugaring, so the tree cannot yet
	// contain desugar-only nodes that ast.Walk does not know about.
	ast.Walk(symbolRemapper{ctx: ctx, mapping: mapping}, node)
}

// runPreludeStep brackets one sequential desugaring step with its own span.
func runPreludeStep(parent context.TraceSpan, operation string, step func()) {
	span := parent.StartChild(operation, "")
	defer span.End()
	step()
}

// DesugarPackage returns a desugared package (may be new or same instance). packageName is the
// name of the package the module belongs to.
func DesugarPackage(compilerCtx *context.CompilerContext, pkg *ast.BLangPackage, importedSymbols map[string]model.ExportedSymbolSpace, packageName string) *ast.BLangPackage {
	span := compilerCtx.StartPackageSpan("Desugaring", pkg.PackageID)
	defer span.End()
	if importedSymbols == nil {
		importedSymbols = make(map[string]model.ExportedSymbolSpace)
	}
	pkgCtx := newPackageContext(compilerCtx, pkg, importedSymbols, packageName)

	var wg sync.WaitGroup

	recoverPanic := func(pos *diagnostics.Location) {
		if r := recover(); r != nil {
			compilerCtx.InternalError(fmt.Sprintf("panic during desugaring: %v", r), *pos)
		}
	}

	// Desugar type definition default expressions into standalone functions
	runPreludeStep(span, "Type Descriptors", func() { desugarTopLevelTypeDescs(pkgCtx, pkg) })
	runPreludeStep(span, "Global Variables", func() { desugarGlobalVars(pkgCtx, pkg) })
	runPreludeStep(span, "Function Defaults", func() { desugarTopLevelFunctionDefaults(pkgCtx, pkg) })
	runPreludeStep(span, "Class Method Defaults", func() { desugarClassMethodDefaults(pkgCtx, pkg) })

	desugarObject := func(class *ast.BLangClassDefinition) []*ast.BLangFunction {
		classSpan := span.StartChild("Class", class.Name.GetValue())
		defer classSpan.End()
		desugarClassDefinition(pkgCtx, class, classSpan)
		className := class.Name.GetValue()
		var generatedFunctions []*ast.BLangFunction
		for name, method := range class.Methods {
			fn, generated := desugarFunction(pkgCtx, className, method, classSpan)
			class.Methods[name] = fn
			generatedFunctions = append(generatedFunctions, generated...)
		}
		for _, rm := range class.ResourceMethods {
			generatedFunctions = append(generatedFunctions, desugarResourceMethod(pkgCtx, className, rm, classSpan)...)
		}
		fn, generated := desugarFunction(pkgCtx, className, class.InitFunction, classSpan)
		*class.InitFunction = *fn
		return append(generatedFunctions, generated...)
	}
	desugarService := func(svc *ast.BLangService) []*ast.BLangFunction {
		svcSpan := span.StartChildFunc("Service", func() string { return compilerCtx.SymbolName(svc.Symbol()) })
		defer svcSpan.End()
		desugarServiceDefinition(pkgCtx, svc, svcSpan)
		serviceName := pkgCtx.compilerCtx.SymbolName(svc.Symbol())
		var generatedFunctions []*ast.BLangFunction
		for name, method := range svc.Methods {
			fn, generated := desugarFunction(pkgCtx, serviceName, method, svcSpan)
			svc.Methods[name] = fn
			generatedFunctions = append(generatedFunctions, generated...)
		}
		for _, rm := range svc.ResourceMethods {
			generatedFunctions = append(generatedFunctions, desugarResourceMethod(pkgCtx, serviceName, rm, svcSpan)...)
		}
		fn, generated := desugarFunction(pkgCtx, serviceName, svc.InitFunction, svcSpan)
		*svc.InitFunction = *fn
		return append(generatedFunctions, generated...)
	}
	runPreludeStep(span, "Service Init Synthesis", func() {
		for i := range pkg.Services {
			ensureServiceDefaultInitFunction(pkgCtx, pkg.Services[i])
		}
	})

	generatedFunctions := desugarInitFn(pkgCtx, compilerCtx, pkg, span)

	// Each worker writes generated functions to its own result slot. The slots
	// are merged only after all workers finish, so generation never blocks on
	// package-level result collection.
	functionResults := make([][]*ast.BLangFunction, len(pkg.Functions))
	for i := range pkg.Functions {
		wg.Go(func() {
			pos := diagnostics.NewBuiltinLocation()
			defer recoverPanic(&pos)
			function := pkg.Functions[i]
			pos = function.GetPosition()
			fn, generated := desugarFunction(pkgCtx, "", function, span)
			pkg.Functions[i] = fn
			functionResults[i] = generated
		})
	}

	objectResults := make([][]*ast.BLangFunction, len(pkg.ClassDefinitions))
	for i := range pkg.ClassDefinitions {
		wg.Go(func() {
			pos := diagnostics.NewBuiltinLocation()
			defer recoverPanic(&pos)
			class := pkg.ClassDefinitions[i]
			pos = class.GetPosition()
			objectResults[i] = desugarObject(class)
		})
	}
	serviceResults := make([][]*ast.BLangFunction, len(pkg.Services))
	for i := range pkg.Services {
		wg.Go(func() {
			pos := diagnostics.NewBuiltinLocation()
			defer recoverPanic(&pos)
			service := pkg.Services[i]
			pos = service.GetPosition()
			serviceResults[i] = desugarService(service)
		})
	}

	wg.Wait()
	for _, result := range functionResults {
		generatedFunctions = append(generatedFunctions, result...)
	}
	for _, result := range objectResults {
		generatedFunctions = append(generatedFunctions, result...)
	}
	for _, result := range serviceResults {
		generatedFunctions = append(generatedFunctions, result...)
	}
	pkg.Functions = append(pkg.Functions, generatedFunctions...)

	pkg.Constants = nil
	return pkg
}

func desugarClassDefinition(
	pkgCtx *packageContext, class *ast.BLangClassDefinition, parent context.TraceSpan) {
	span := parent.StartChild("Class Body Init", "")
	defer span.End()
	if class.InitFunction == nil {
		class.InitFunction = synthesizeDefaultInitFunction(pkgCtx, class.Scope(), class.GetPosition())
	}
	desugarClassBodyInit(pkgCtx, class.Scope(), class.Fields, class.InitFunction)
}

func desugarServiceDefinition(pkgCtx *packageContext, svc *ast.BLangService, parent context.TraceSpan) {
	span := parent.StartChild("Class Body Init", "")
	defer span.End()
	// svc.InitFunction is guaranteed non-nil by the ensureServiceDefaultInitFunction pre-pass.
	desugarClassBodyInit(pkgCtx, svc.Scope(), svc.Fields, svc.InitFunction)
}

func synthesizeDefaultInitFunction(pkgCtx *packageContext, classScope model.Scope, pos diagnostics.Location) *ast.BLangFunction {
	fn := ast.BLangFunction{}
	fn.SetAttached()
	fn.Name = newIdentifier("init")
	body := &ast.BLangBlockFunctionBody{}
	body.SetPosition(pos)
	fn.Body = body
	fn.SetScope(pkgCtx.newFunctionScope(classScope))
	fn.SetPosition(pos)
	initSymbol := model.NewFunctionSymbol("init", model.TypedFunctionSignature{ReturnType: semtypes.Nil}, false, pos)
	classScope.AddSymbol("init", initSymbol)
	symRef, _ := classScope.GetSymbol("init")
	fn.SetSymbol(symRef)
	return &fn
}

// We are doing this seperately unlike class to avoid race conditions, service init it needed for module init
func ensureServiceDefaultInitFunction(pkgCtx *packageContext, svc *ast.BLangService) {
	if svc.InitFunction != nil {
		return
	}
	svc.InitFunction = synthesizeDefaultInitFunction(pkgCtx, svc.Scope(), svc.GetPosition())
}

func desugarClassBodyInit(pkgCtx *packageContext, classScope model.Scope, fields []*ast.BLangVariable, initFn *ast.BLangFunction) {
	selfRef, ok := classScope.GetSymbol("self")
	if !ok {
		pkgCtx.internalError("self symbol not found in class scope", initFn.GetPosition())
		return
	}
	classType := pkgCtx.getSymbol(selfRef).Type()

	var initStmts []ast.StatementNode
	for _, field := range fields {
		initExpr := field.GetInitialExpression()
		if initExpr == nil {
			continue
		}
		initExprBal := initExpr.(ast.BLangExpression)
		basePos := initExprBal.GetPosition()

		selfVarRef := &ast.BLangVarRef{
			VariableName: newIdentifier("self"),
		}
		selfVarRef.SetSymbol(selfRef)
		selfVarRef.Ty = classType

		fieldAccess := &ast.BLangFieldBaseAccess{
			Field: newIdentifier(field.GetName().GetValue()),
		}
		fieldAccess.Expr = selfVarRef
		fieldAccess.Ty = pkgCtx.getSymbolType(field.Symbol())

		assignment := &ast.BLangAssignment{
			VarRef: fieldAccess,
			Expr:   initExprBal,
		}
		setPositionIfMissing(assignment, basePos)

		initStmts = append(initStmts, assignment)
		field.SetInitialExpression(nil)
	}

	if len(initStmts) > 0 {
		body := initFn.Body.(*ast.BLangBlockFunctionBody)
		// Field initializers belong to the initialization region: the named
		// workers of `init` are started after that region and a worker body
		// may read `self.f`.
		body.InitStmts = append(initStmts, body.InitStmts...)
	}
}

func desugarResourceMethod(
	pkgCtx *packageContext, typeName string, rm *ast.BLangResourceMethod, parent context.TraceSpan,
) []*ast.BLangFunction {
	if rm.Body == nil {
		return nil
	}
	span := parent.StartChild("Resource Method", rm.Name.GetValue())
	defer span.End()
	cx := &functionContext{
		pkgCtx:           pkgCtx,
		owner:            rm.Symbol(),
		uniqueNamePrefix: uniqueName(pkgCtx, typeName, rm.Symbol()),
		isIsolated:       rm.IsIsolated(),
		span:             span,
	}
	cx.pushScope(rm.Scope())
	defer cx.popScope()
	switch body := rm.Body.(type) {
	case *ast.BLangBlockFunctionBody:
		walkBlockFunctionBody(cx, body)
	case *ast.BLangExprFunctionBody:
		body.Expr = walkExpression(cx, body.Expr.(ast.BLangActionOrExpression)).(ast.BLangExpression)
	}
	return cx.generatedFunctions
}

// desugarFunction returns a desugared function and functions generated while
// desugaring it. parentPrefix is the enclosing class or service name, empty for a
// function that is not a method.
func desugarFunction(
	pkgCtx *packageContext, parentPrefix string, fn *ast.BLangFunction, parent context.TraceSpan,
) (*ast.BLangFunction, []*ast.BLangFunction) {
	span := parent.StartChild("Function", fn.Name.GetValue())
	defer span.End()
	cx := newFunctionContext(pkgCtx, parentPrefix, fn, span)
	return desugarFunctionWithContext(cx, fn), cx.generatedFunctions
}

// newFunctionContext returns the context to desugar the top-level function fn in, traced under span.
func newFunctionContext(pkgCtx *packageContext, parentPrefix string, fn *ast.BLangFunction, span context.TraceSpan) *functionContext {
	return &functionContext{
		pkgCtx:           pkgCtx,
		owner:            fn.Symbol(),
		uniqueNamePrefix: uniqueName(pkgCtx, parentPrefix, fn.Symbol()),
		isIsolated:       fn.IsIsolated(),
		span:             span,
	}
}

func uniqueName(pkgCtx *packageContext, parentPrefix string, owner model.SymbolRef) string {
	name := pkgCtx.compilerCtx.SymbolName(owner)
	if parentPrefix == "" {
		return name
	}
	return parentPrefix + "." + name
}

func desugarNestedFunction(cx *functionContext, fn *ast.BLangFunction) *ast.BLangFunction {
	span := cx.span.StartChild("Function", fn.Name.GetValue())
	defer span.End()
	nested := &functionContext{
		pkgCtx:            cx.pkgCtx,
		owner:             fn.Symbol(),
		uniqueNamePrefix:  uniqueName(cx.pkgCtx, cx.uniqueNamePrefix, fn.Symbol()),
		workerFutureSlots: cx.workerFutureSlots,
		// A call in the nested function reaches a local default closure of the enclosing function by capturing it.
		defaultClosureVars: maps.Clone(cx.defaultClosureVars),
		isIsolated:         fn.IsIsolated(),
		span:               span,
	}
	fn = desugarFunctionWithContext(nested, fn)
	cx.generatedFunctions = append(cx.generatedFunctions, nested.generatedFunctions...)
	return fn
}

func desugarFunctionWithContext(cx *functionContext, fn *ast.BLangFunction) *ast.BLangFunction {
	if fn.Body == nil {
		return fn
	}

	// Push function scope
	cx.pushScope(fn.Scope())
	defer cx.popScope()

	switch body := fn.Body.(type) {
	case *ast.BLangBlockFunctionBody:
		walkBlockFunctionBody(cx, body)
	case *ast.BLangExprFunctionBody:
		if body.Expr != nil {
			body.Expr = walkExpression(cx, body.Expr.(ast.BLangActionOrExpression)).(ast.BLangExpression)
		}
	case *ast.BLangExternFunctionBody:
		// Nothing to desugar
	}

	return fn
}

// BLangExpressionThunk is a desugar-only expression that runs InitStmts and
// then evaluates Expr, in place of the source expression it replaces. BIR gen
// lowers it inline, so it never becomes a function of its own.
type BLangExpressionThunk struct {
	ast.AbstractExpression
	InitStmts []ast.StatementNode
	Expr      ast.BLangActionOrExpression
}

var _ ast.BLangExpression = &BLangExpressionThunk{}

// BLangServiceInit is a desugar-only expression that constructs an
// instance of the (anonymous) class body of the referenced service.
// It is never produced by user source: services have no name and are
// not addressable via `new`. The desugarer emits this in place of
// the `new <class>()` it would emit for a named class.
type BLangServiceInit struct {
	ast.AbstractExpression
	Service *ast.BLangService
}

var (
	_ ast.BLangExpression = &BLangServiceInit{}
	_ ast.BLangNode       = &BLangServiceInit{}
)
