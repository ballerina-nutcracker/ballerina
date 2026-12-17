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

package cfg

import (
	"slices"
	"sync"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/common/bitset"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// uninitVarAnalyzer performs definite-assignment analysis on one function body. It tracks every variable the body can
// reference that may be uninitialized: the body's own locals, and the variables in scope when the body starts (module
// variables and, for an anonymous function or a named worker, the variables of the body that defines it).
type uninitVarAnalyzer struct {
	ctx      *context.CompilerContext
	body     *body
	vars     *bitset.Context[model.SymbolRef] // bit position of each tracked variable in every state
	states   *initStateStore
	loopVars loopVarCollections
	module   *moduleInit // set only for the module's init function and the bodies it defines
}

// loopVarCollections maps the loop variable of each foreach statement, which has no initializer, to the collection it
// iterates over.
type loopVarCollections map[*ast.BLangVariableDef]ast.BLangActionOrExpression

// moduleInit holds what the module's init function needs to reject calls into the module before every module
// variable is initialized. Outside init and the bodies it defines, every module variable is initialized.
type moduleInit struct {
	pkg        model.PackageIdentifier
	pending    []model.SymbolRef        // module variables declared without an initializer
	moduleVars map[model.SymbolRef]bool // every module variable
	noFunction semtypes.SemType         // the values that cannot hold a function value at any depth
	tyCtx      semtypes.Context
}

// noFunctionType returns the type of the values that cannot hold a function value at any depth. An object's field, a
// future's result or a detail field of an error's cause can be a function value, and a stream runs its generator when
// any module reads it, so these are left out.
func noFunctionType(env semtypes.Env) semtypes.SemType {
	listDef := &semtypes.ListDefinition{}
	mapDef := &semtypes.MappingDefinition{}
	members := []semtypes.SemType{
		semtypes.SimpleOrString, semtypes.XML, semtypes.Regexp, semtypes.Handle, semtypes.Typedesc,
		semtypes.TableContaining(env, mapDef.GetSemType(env)),
		listDef.GetSemType(env), mapDef.GetSemType(env),
	}
	t := semtypes.Never
	for _, m := range members {
		t = semtypes.Union(t, m)
	}
	listDef.Define(env, nil, semtypes.ListRest(t))
	mapDef.Define(env, nil, t)
	return t
}

// newModuleInit returns what the analysis of fn, the module's init function, needs.
func newModuleInit(ctx *context.CompilerContext, pkg *ast.BLangPackage, fn common.FunctionDecl) *moduleInit {
	module := &moduleInit{
		pkg:        ctx.SymbolPackage(fn.Symbol()),
		moduleVars: make(map[model.SymbolRef]bool),
		tyCtx:      semtypes.ContextFrom(ctx.GetTypeEnv()),
		noFunction: noFunctionType(ctx.GetTypeEnv()),
	}
	for _, def := range pkg.GlobalVars {
		for _, v := range def.Variables() {
			module.moduleVars[v.Symbol()] = true
			if def.Var.Expr == nil {
				module.pending = append(module.pending, v.Symbol())
			}
		}
	}
	return module
}

// body is a function, anonymous function or named worker body, with the anonymous function and named worker bodies
// it defines. A child is analyzed where its parent defines it, so only a parent can reach it.
type body struct {
	cfg      *functionCFG
	children map[ast.BLangNode]*body // keyed by the child's *ast.BLangFunction or *ast.BLangNamedWorkerDeclaration
}

// bodyGraphs holds the graphs of every anonymous function and named worker body in a package.
type bodyGraphs struct {
	lambdas map[*ast.BLangFunction]*functionCFG
	workers map[model.SymbolRef]workerCFG
}

func newBodyGraphs(cfg *PackageCFG) *bodyGraphs {
	graphs := &bodyGraphs{lambdas: make(map[*ast.BLangFunction]*functionCFG), workers: cfg.workers}
	for i := range cfg.lambdaCfgs {
		graphs.lambdas[cfg.lambdaCfgs[i].fn] = &cfg.lambdaCfgs[i].cfg
	}
	return graphs
}

func newBody(fcfg *functionCFG, graphs *bodyGraphs) *body {
	b := &body{cfg: fcfg, children: make(map[ast.BLangNode]*body)}
	collector := &childCollector{graphs: graphs, parent: b}
	for _, bb := range fcfg.bbs {
		for _, node := range bb.nodes {
			ast.Walk(collector, node.(ast.BLangNode))
		}
	}
	return b
}

// childCollector finds the anonymous functions and named workers a body defines. The signature of an anonymous
// function and the return type of a named worker are evaluated in the body that defines it, so an anonymous function
// within them is also a child.
type childCollector struct {
	graphs *bodyGraphs
	parent *body
}

func (c *childCollector) Visit(node ast.BLangNode) ast.Visitor {
	switch n := node.(type) {
	case nil:
		return nil
	case *ast.BLangLambdaFunction:
		c.parent.children[n.Function] = newBody(c.graphs.lambdas[n.Function], c.graphs)
		walkSignature(c, n.Function)
		return nil
	case *ast.BLangNamedWorkerDeclaration:
		worker := c.graphs.workers[n.Symbol()]
		c.parent.children[n] = newBody(&worker.cfg, c.graphs)
		if n.ReturnType != nil {
			ast.Walk(c, n.ReturnType)
		}
		return nil
	}
	return c
}

func (c *childCollector) VisitTypeData(*ast.TypeData) ast.Visitor { return c }

// moduleLevelLambda is an anonymous function outside every function body, with the variables bound by the queries
// that enclose it.
type moduleLevelLambda struct {
	fn        *ast.BLangFunction
	queryVars []model.SymbolRef
}

// moduleLevelLambdaCollector finds the anonymous functions outside every function body, such as in a module
// variable's initializer or a parameter default.
type moduleLevelLambdaCollector struct {
	lambdas   *[]moduleLevelLambda
	queryVars []model.SymbolRef // variables bound by the queries enclosing the current node
}

func (c *moduleLevelLambdaCollector) Visit(node ast.BLangNode) ast.Visitor {
	switch n := node.(type) {
	case nil, *ast.BLangBlockFunctionBody, *ast.BLangExprFunctionBody:
		return nil
	case *ast.BLangLambdaFunction:
		*c.lambdas = append(*c.lambdas, moduleLevelLambda{fn: n.Function, queryVars: c.queryVars})
	case *ast.BLangQueryExpr:
		// A query clause binds its variable before any expression of a later clause, including an anonymous
		// function, is evaluated, so the function can read every variable of the query.
		vars := &queryVarCollector{vars: slices.Clone(c.queryVars)}
		ast.Walk(vars, n)
		return &moduleLevelLambdaCollector{lambdas: c.lambdas, queryVars: vars.vars}
	}
	return c
}

func (c *moduleLevelLambdaCollector) VisitTypeData(*ast.TypeData) ast.Visitor { return c }

// queryVarCollector finds the variables a query binds, outside the bodies of the anonymous functions within it.
type queryVarCollector struct {
	vars []model.SymbolRef
}

func (c *queryVarCollector) Visit(node ast.BLangNode) ast.Visitor {
	switch n := node.(type) {
	case nil, *ast.BLangBlockFunctionBody, *ast.BLangExprFunctionBody:
		return nil
	case *ast.BLangVariableDef:
		c.vars = append(c.vars, n.Var.Symbol())
		if n.Pattern != nil {
			for _, v := range ast.BindingPatternVariables(n.Pattern) {
				c.vars = append(c.vars, v.Symbol())
			}
		}
	}
	return c
}

func (c *queryVarCollector) VisitTypeData(*ast.TypeData) ast.Visitor { return c }

// walkSignature walks the parameter types, parameter defaults and return type of an anonymous function, which are
// evaluated in the body that defines it.
func walkSignature(v ast.Visitor, fn *ast.BLangFunction) {
	for i := range fn.RequiredParams {
		walkParam(v, &fn.RequiredParams[i])
	}
	if fn.RestParam != nil {
		walkParam(v, fn.RestParam)
	}
	if rt := fn.ReturnType(); rt != nil {
		ast.Walk(v, rt.(ast.BLangNode))
	}
}

func walkParam(v ast.Visitor, param *ast.BLangVariable) {
	if tn := param.TypeNode(); tn != nil {
		ast.Walk(v, tn.(ast.BLangNode))
	}
	if param.Expr != nil {
		ast.Walk(v, param.Expr)
	}
}

type loopVarCollector struct {
	loopVars loopVarCollections
}

func (c *loopVarCollector) Visit(node ast.BLangNode) ast.Visitor {
	if node == nil {
		return nil
	}
	if foreach, ok := node.(*ast.BLangForeach); ok && foreach.VariableDef != nil {
		c.loopVars[foreach.VariableDef] = foreach.Collection
	}
	return c
}

func (c *loopVarCollector) VisitTypeData(*ast.TypeData) ast.Visitor { return c }

// newUninitVarAnalyzer returns an analyzer for b, which starts with the variables in entry.
func newUninitVarAnalyzer(
	ctx *context.CompilerContext, b *body, vars *bitset.Context[model.SymbolRef], entry *initState,
	loopVars loopVarCollections, module *moduleInit) *uninitVarAnalyzer {
	return &uninitVarAnalyzer{
		ctx:  ctx,
		body: b,
		vars: vars,
		states: newInitStateStore(b.cfg, entry, func() *initState {
			return &initState{tracked: vars.New(), init: vars.New()}
		}),
		loopVars: loopVars,
		module:   module,
	}
}

// analyze checks the blocks execution can reach: the entry block and the blocks with a reachable forward predecessor.
// Unreachable code is already an error, so its blocks are not checked and leave an empty state, which merges ignore.
func (a *uninitVarAnalyzer) analyze() {
	fcfg := a.body.cfg
	if len(fcfg.bbs) == 0 {
		return
	}
	live := make([]bool, len(fcfg.bbs))
	for _, i := range fcfg.topoOrder {
		bb := &fcfg.bbs[i]
		state := a.states.entryState(bb)
		live[i] = i == 0 || slices.ContainsFunc(bb.parents, func(p int) bool {
			return live[p] && !slices.Contains(bb.backedgeParents, p)
		})
		if live[i] {
			for _, node := range bb.nodes {
				a.analyzeNode(node, state)
			}
		}
		a.states.setExit(bb, state)
	}
}

// analyzeNode processes a single node in the CFG
func (a *uninitVarAnalyzer) analyzeNode(node ast.Node, state *initState) {
	switch n := node.(type) {
	case *ast.BLangVariableDef:
		// A declared type can hold defaults, which are evaluated here
		if tn := n.Var.TypeNode(); tn != nil {
			ast.Walk(newVarRefChecker(a, state), tn.(ast.BLangNode))
		}
		p := a.vars.Intern(n.Var.Symbol())
		switch {
		case n.Var.Expr != nil:
			// The initializer can name the variable it initializes, which is not yet initialized there
			state.markTracked(p)
			a.checkExpression(n.Var.Expr, state)
			state.markInitialized(p)
		case a.loopVars[n] != nil:
			if a.moduleVarPending(state) {
				a.checkIteration(a.loopVars[n])
			}
			state.markInitialized(p)
		default:
			state.markTracked(p)
		}
		a.markPatternInitialized(n, state)
	case *ast.BLangAssignment:
		a.checkExpression(n.Expr, state)
		a.markAssignmentTarget(n.VarRef, state)
	case *ast.BLangDestructuringAssignment:
		a.checkExpression(n.Expr, state)
		for _, ref := range ast.BindingPatternRefs(n.Pattern) {
			a.markAssignmentTarget(ref, state)
		}
	case *ast.BLangCompoundAssignment:
		// The target is read before it is assigned, so it is checked whole
		a.checkExpression(n.VarRef, state)
		a.checkExpression(n.Expr, state)
		a.markVariable(n.VarRef, state)
	case *ast.BLangNamedWorkerDeclaration:
		// The return type is evaluated in this body; the worker's own body is analyzed as a child
		if n.ReturnType != nil {
			ast.Walk(newVarRefChecker(a, state), n.ReturnType)
		}
		a.analyzeChild(n, state)
	case ast.BLangExpression:
		// Expression nodes (like conditions in while loops and foreach collections) need to be checked
		a.checkExpression(n, state)
	case ast.BLangNode:
		ast.Walk(newVarRefChecker(a, state), n)
	default:
		a.ctx.InternalError("unexpected node", node.GetPosition())
	}
}

// analyzeChild analyzes the body of an anonymous function or named worker defined at this point, starting from a
// copy of state: a variable the body captures is initialized in the body exactly when it is initialized here.
func (a *uninitVarAnalyzer) analyzeChild(key ast.BLangNode, state *initState) {
	entry := &initState{tracked: a.vars.New(), init: a.vars.New()}
	entry.copyFrom(state)
	newUninitVarAnalyzer(a.ctx, a.body.children[key], a.vars, entry, a.loopVars, a.module).analyze()
}

// moduleVarPending reports whether this body runs in the module's init function, or is defined in it, at a point where
// a module variable declared without an initializer may not be initialized.
func (a *uninitVarAnalyzer) moduleVarPending(state *initState) bool {
	if a.module == nil {
		return false
	}
	for _, ref := range a.module.pending {
		if p, ok := a.vars.Lookup(ref); ok && state.isTracked(p) && !state.isInitialized(p) {
			return true
		}
	}
	return false
}

func (a *uninitVarAnalyzer) reportModuleCall(node ast.Node) {
	a.ctx.SemanticError(
		"cannot call or refer to a method, or a function of this module, before every module variable is initialized",
		node.GetPosition())
}

// runsModuleCode reports whether node may run a function or method of this module: a call to or reference to a
// function of this module, or to a module variable whose type can hold a function value at any depth; the
// construction of an object of a class of this module; a call to a stream's next or close method, which calls the
// stream generator's; or a method call or method value on any object, since a module
// variable whose type is from another module can hold an object of a class of this module.
func (a *uninitVarAnalyzer) runsModuleCode(node ast.BLangNode) bool {
	switch n := node.(type) {
	case *ast.BLangInvocation:
		if ast.IsStreamOperation(n) || n.Expr != nil && a.isObject(n.Expr) {
			return true
		}
		return a.isModuleFunction(n.Symbol())
	case *ast.BLangRemoteMethodCallAction, *ast.BLangClientResourceAccessAction:
		return true
	case *ast.BLangVarRef:
		return a.isModuleFunction(a.ctx.UnnarrowedSymbol(n.Symbol()))
	case *ast.BLangNewExpression:
		return !n.ClassSymbol.IsEmpty() && a.ctx.SymbolPackage(n.ClassSymbol) == a.module.pkg
	case *ast.BLangFieldBaseAccess:
		return isMethodValueAccess(a.module.tyCtx, n)
	}
	return false
}

// moduleCodeFinder finds whether an expression contains one that may run code of this module when it is evaluated.
type moduleCodeFinder struct {
	analyzer *uninitVarAnalyzer
	found    bool
}

func (f *moduleCodeFinder) Visit(node ast.BLangNode) ast.Visitor {
	if node == nil || f.found {
		return nil
	}
	f.found = f.analyzer.runsModuleCode(node)
	return f
}

func (f *moduleCodeFinder) VisitTypeData(*ast.TypeData) ast.Visitor { return f }

// checkIteration reports a foreach statement over an object, since iterating calls the object's methods. A collection
// containing an expression that runs module code is already reported, and a range expression evaluates to an object whose methods are
// not of this module.
func (a *uninitVarAnalyzer) checkIteration(collection ast.BLangActionOrExpression) {
	for {
		group, ok := collection.(*ast.BLangGroupExpr)
		if !ok {
			break
		}
		collection = group.Expression
	}
	if !a.isObject(collection) {
		return
	}
	if binary, ok := collection.(*ast.BLangBinaryExpr); ok && common.IsRangeExpr(binary) {
		return
	}
	finder := &moduleCodeFinder{analyzer: a}
	ast.Walk(finder, collection)
	if finder.found {
		return
	}
	a.reportModuleCall(collection)
}

func (a *uninitVarAnalyzer) isObject(expr ast.BLangActionOrExpression) bool {
	return semtypes.IsSubtype(a.module.tyCtx, expr.Type(), semtypes.Object)
}

// isModuleFunction reports whether sym is a function of this module, or a module variable whose type can hold a
// function value at any depth, which can be one of this module. A dependently-typed function is instantiated in the
// module that calls it, so it belongs to the module of the function it instantiates.
func (a *uninitVarAnalyzer) isModuleFunction(sym model.SymbolRef) bool {
	if a.ctx.SymbolKind(sym) == model.SymbolKindVariable {
		return a.module.moduleVars[sym] && !semtypes.IsSubtype(a.module.tyCtx, a.ctx.SymbolType(sym), a.module.noFunction)
	}
	if a.ctx.SymbolKind(sym) != model.SymbolKindFunction {
		return false
	}
	return a.ctx.SymbolPackage(a.ctx.PolymorphicSymbol(sym)) == a.module.pkg
}

// isMethodValueAccess reports whether the field access expr names a method of an object, making a method value.
func isMethodValueAccess(tyCtx semtypes.Context, expr *ast.BLangFieldBaseAccess) bool {
	if expr.PkgAlias != nil || !semtypes.IsSubtype(tyCtx, expr.Expr.Type(), semtypes.Object) {
		return false
	}
	kind := semtypes.ObjectMemberKind(tyCtx, semtypes.StringConst(expr.Field.GetValue()), expr.Expr.Type())
	return !semtypes.IsEmpty(tyCtx, semtypes.Intersect(kind, semtypes.StringConst("method")))
}

// markAssignmentTarget marks the target of an assignment as initialized
func (a *uninitVarAnalyzer) markAssignmentTarget(expr ast.BLangExpression, state *initState) {
	// Check for wildcard pattern - no tracking needed
	if _, ok := expr.(*ast.BLangWildCardBindingPattern); ok {
		return
	}

	// For complex expressions (index access, field access), check the expression
	// but don't mark anything as initialized - these modify existing data
	if !a.markVariable(expr, state) {
		a.checkExpression(expr, state)
	}
}

// markVariable marks the variable that expr refers to as initialized, and reports whether expr is a variable reference.
func (a *uninitVarAnalyzer) markVariable(expr ast.BLangExpression, state *initState) bool {
	nodeWithSymbol, ok := expr.(ast.NodeWithSymbol)
	if !ok {
		return false
	}
	ref := a.ctx.UnnarrowedSymbol(nodeWithSymbol.Symbol())
	if p, ok := a.vars.Lookup(ref); ok && state.isTracked(p) {
		state.markInitialized(p)
	}
	return true
}

// markPatternInitialized marks the variables of def's binding pattern, if it has one, initialized: the pattern binds
// each of them from the root.
func (a *uninitVarAnalyzer) markPatternInitialized(def *ast.BLangVariableDef, state *initState) {
	if def.Pattern == nil {
		return
	}
	for _, v := range ast.BindingPatternVariables(def.Pattern) {
		state.markInitialized(a.vars.Intern(v.Symbol()))
	}
}

// checkExpression walks an expression and checks all variable references
func (a *uninitVarAnalyzer) checkExpression(expr ast.BLangActionOrExpression, state *initState) {
	ast.Walk(newVarRefChecker(a, state), expr)
}

// checkVariableReference reports a reference to a variable that may not be initialized. A narrowed symbol is checked
// as the variable it narrows. Parameters are initialized when the body starts, a reference with a module prefix is
// to a variable its module initialized before this one, and other symbols are not variables, so none of these is
// checked. Every other reference must be to a tracked variable, except `self`: a method body binds it to the
// receiver, so it is always initialized. A local variable named `self` is declared in a body, so it is tracked.
func (a *uninitVarAnalyzer) checkVariableReference(symRef model.SymbolRef, node ast.Node, state *initState) {
	var alias ast.IdentifierNode
	switch node := node.(type) {
	case *ast.BLangVarRef:
		alias = node.PkgAlias
	case *ast.BLangInvocation:
		alias = node.PkgAlias
	}
	if alias != nil && alias.GetValue() != "" {
		return
	}
	ref := a.ctx.UnnarrowedSymbol(symRef)
	if a.ctx.SymbolKind(ref) != model.SymbolKindVariable {
		return
	}
	p, ok := a.vars.Lookup(ref)
	if !ok || !state.isTracked(p) {
		if name := a.ctx.SymbolName(ref); name != "self" {
			a.ctx.InternalError("reference to untracked variable '"+name+"'", node.GetPosition())
		}
		return
	}
	if !state.isInitialized(p) {
		a.ctx.SemanticError("variable may not be initialized", node.GetPosition())
	}
}

// varRefChecker is a visitor that checks variable references in expressions
type varRefChecker struct {
	analyzer *uninitVarAnalyzer
	state    *initState
	// checkModuleCalls is set where code of this module must not run, because a module variable may not be
	// initialized. It is cleared within an expression already reported, so the expression is reported once.
	checkModuleCalls bool
}

func newVarRefChecker(a *uninitVarAnalyzer, state *initState) *varRefChecker {
	return &varRefChecker{analyzer: a, state: state, checkModuleCalls: a.moduleVarPending(state)}
}

var _ ast.Visitor = &varRefChecker{}

func (v *varRefChecker) Visit(node ast.BLangNode) ast.Visitor {
	if node == nil {
		return nil
	}
	next := v
	switch n := node.(type) {
	case *ast.BLangInvocation:
		if v.checkModuleCalls && v.analyzer.runsModuleCode(n) {
			next = v.reportModuleCall(n)
		}
		// A stream operation, such as s.next(), has no function symbol, but its receiver and arguments are checked
		if ast.IsStreamOperation(n) {
			return next
		}
	case *ast.BLangVarRef, *ast.BLangNewExpression, *ast.BLangFieldBaseAccess, *ast.BLangRemoteMethodCallAction,
		*ast.BLangClientResourceAccessAction:
		if v.checkModuleCalls && v.analyzer.runsModuleCode(n) {
			next = v.reportModuleCall(n)
		}
	case *ast.BLangLambdaFunction:
		// The signature is evaluated in this body; the function's own body is analyzed as a child
		walkSignature(v, n.Function)
		v.analyzer.analyzeChild(n.Function, v.state)
		return nil
	case *ast.BLangFunctionTypeParam:
		// A parameter of a function type descriptor declares no variable, but its default is checked here
		return v
	case *ast.BLangVariableDef:
		// The only declarations within an expression are query variables, each bound by its clause: a from or join
		// variable, which has no initializer, to each member of the collection, and a let or group by key variable
		// to its initializer. They, and the variables of their binding patterns, are initialized here. A declared
		// type can hold defaults, which are evaluated here too.
		if tn := n.Var.TypeNode(); tn != nil {
			ast.Walk(v, tn.(ast.BLangNode))
		}
		if n.Var.Expr != nil {
			ast.Walk(v, n.Var.Expr)
		}
		v.state.markInitialized(v.analyzer.vars.Intern(n.Var.Symbol()))
		v.analyzer.markPatternInitialized(n, v.state)
		return nil
	case *ast.BLangVariable:
		v.analyzer.ctx.InternalError("unexpected variable declaration in an expression", n.GetPosition())
		return nil
	}
	if nodeWithSymbol, ok := node.(ast.NodeWithSymbol); ok {
		v.analyzer.checkVariableReference(nodeWithSymbol.Symbol(), node, v.state)
	}
	return next
}

// reportModuleCall reports node as running code of this module, and returns the visitor for its children.
func (v *varRefChecker) reportModuleCall(node ast.BLangNode) *varRefChecker {
	v.analyzer.reportModuleCall(node)
	return &varRefChecker{analyzer: v.analyzer, state: v.state}
}

func (v *varRefChecker) VisitTypeData(typeData *ast.TypeData) ast.Visitor {
	// TypeDesc could have default values
	return v
}

// analyzeUninitializedVars is the public entry point for uninitialized variable analysis
func analyzeUninitializedVars(
	ctx *context.CompilerContext, pkg *ast.BLangPackage, cfg *PackageCFG, parent context.TraceSpan) {
	span := parent.StartChild("Uninitialized Variable Analysis", "")
	defer span.End()
	graphs := newBodyGraphs(cfg)
	loopVars := make(loopVarCollections)
	ast.Walk(&loopVarCollector{loopVars: loopVars}, pkg)
	var wg sync.WaitGroup
	for _, fn := range common.PackageFunctionDecls(pkg) {
		wg.Go(func() {
			analyzeFunctionUninitializedVars(ctx, pkg, fn, cfg, graphs, loopVars, span)
		})
	}
	// Module variable initializers are evaluated before the module's init function assigns any variable
	var initializers []ast.Node
	for _, def := range pkg.GlobalVars {
		if def.Var.Expr != nil {
			initializers = append(initializers, def.Var.Expr)
		}
	}
	wg.Go(func() {
		vars := bitset.NewContext[model.SymbolRef]()
		fcfg := &functionCFG{bbs: []basicBlock{{nodes: initializers}}, topoOrder: []int{0}}
		newUninitVarAnalyzer(ctx, newBody(fcfg, graphs), vars, moduleInitState(pkg, vars), loopVars, nil).analyze()
	})
	// Any other anonymous function outside every function body starts with the module variables in scope
	var moduleLambdas []moduleLevelLambda
	rest := *pkg
	rest.GlobalVars = nil
	ast.Walk(&moduleLevelLambdaCollector{lambdas: &moduleLambdas}, &rest)
	for _, def := range pkg.GlobalVars {
		// A declared type can hold defaults, which the initializers above do not include
		if tn := def.Var.TypeNode(); tn != nil {
			ast.Walk(&moduleLevelLambdaCollector{lambdas: &moduleLambdas}, tn.(ast.BLangNode))
		}
	}
	for _, lambda := range moduleLambdas {
		wg.Go(func() {
			vars := bitset.NewContext[model.SymbolRef]()
			entry := moduleScopeState(pkg, vars)
			for _, sym := range lambda.queryVars {
				entry.markInitialized(vars.Intern(sym))
			}
			b := newBody(graphs.lambdas[lambda.fn], graphs)
			newUninitVarAnalyzer(ctx, b, vars, entry, loopVars, nil).analyze()
		})
	}
	wg.Wait()
}

// moduleScopeState returns the state in which every module variable is initialized.
func moduleScopeState(pkg *ast.BLangPackage, vars *bitset.Context[model.SymbolRef]) *initState {
	state := &initState{tracked: vars.New(), init: vars.New()}
	for _, def := range pkg.GlobalVars {
		for _, v := range def.Variables() {
			state.markInitialized(vars.Intern(v.Symbol()))
		}
	}
	return state
}

// moduleInitState returns the state in which the module's init function starts: a module variable with an
// initializer is initialized, and one without is declared but not yet initialized.
func moduleInitState(pkg *ast.BLangPackage, vars *bitset.Context[model.SymbolRef]) *initState {
	state := &initState{tracked: vars.New(), init: vars.New()}
	for _, def := range pkg.GlobalVars {
		// The variables of a binding pattern are initialized with their root
		for _, v := range def.Variables() {
			if def.Var.Expr == nil {
				state.markTracked(vars.Intern(v.Symbol()))
			} else {
				state.markInitialized(vars.Intern(v.Symbol()))
			}
		}
	}
	return state
}

// analyzeFunctionUninitializedVars analyzes a single function for uninitialized variables
func analyzeFunctionUninitializedVars(
	ctx *context.CompilerContext, pkg *ast.BLangPackage, fn common.FunctionDecl, cfg *PackageCFG,
	graphs *bodyGraphs, loopVars loopVarCollections, parent context.TraceSpan) {
	span := parent.StartChild("Uninitialized Variables", fn.GetName().GetValue())
	defer span.End()
	fnCfg, ok := cfg.lookupFunctionCfg(fn.Symbol())
	if !ok {
		return
	}
	vars := bitset.NewContext[model.SymbolRef]()
	var entry *initState
	var module *moduleInit
	if pkg.InitFunction != nil && fn.Symbol() == pkg.InitFunction.Symbol() {
		entry = moduleInitState(pkg, vars)
		module = newModuleInit(ctx, pkg, fn)
	} else {
		entry = moduleScopeState(pkg, vars)
	}
	newUninitVarAnalyzer(ctx, newBody(&fnCfg, graphs), vars, entry, loopVars, module).analyze()
}
