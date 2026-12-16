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
	"sync"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// Analyze perform analysis on the control flow graph. This would perform
// - Rechability analysis: validate there is way to reach a given statement
// - Explicit return analysis: validate in call code paths functions with non-nil return types do return a value or panic
// - Unitialized variable analysis: validate all variables are initialized before use in all code paths
// - Unitialized field analysis: validate object fields are initialized in all code paths in init method (if they don't have inline initializers)
// - Unitialized global var analysis: validate all module global variables are initialized in module init funciton (if they don't have inline initializers)
// - Final reassignment analysis: validate final variables and class/service fields without inline initializers are not assigned when possibly assigned already
func Analyze(ctx *context.CompilerContext, pkg *ast.BLangPackage, cfg *PackageCFG, parent context.TraceSpan) {
	var wg sync.WaitGroup
	wg.Go(func() { analyzeReachability(ctx, cfg, parent) })
	wg.Go(func() { analyzeExplicitReturn(ctx, pkg, cfg, parent) })
	wg.Go(func() { analyzeUninitializedVars(ctx, pkg, cfg, parent) })
	wg.Go(func() { analyzeUninitializedFields(ctx, pkg, cfg, parent) })
	wg.Go(func() { analyzeUninitializedGlobalVars(ctx, pkg, cfg, parent) })
	wg.Go(func() { analyzeFinalReassignments(ctx, pkg, cfg, parent) })
	wg.Wait()
}

// analyzeReachability checks for unreachable code in all functions.
func analyzeReachability(ctx *context.CompilerContext, cfg *PackageCFG, parent context.TraceSpan) {
	span := parent.StartChild("Reachability Analysis", "")
	defer span.End()
	var wg sync.WaitGroup
	for ref, fcfg := range cfg.allFunctionCfgs {
		wg.Add(1)
		go func(ref model.SymbolRef, fcfg *functionCFG) {
			defer wg.Done()
			fnSpan := span.StartChildFunc("Reachability", func() string { return ctx.SymbolName(ref) })
			defer fnSpan.End()
			for _, bb := range fcfg.bbs {
				if !bb.isReachable() {
					for _, node := range bb.nodes {
						ctx.SemanticError("unreachable code", node.GetPosition())
					}
				}
			}
		}(ref, fcfg)
	}
	wg.Wait()
}

// analyzeExplicitReturn validates that functions with non-nil return types
// have explicit return statements.
func analyzeExplicitReturn(
	ctx *context.CompilerContext, pkg *ast.BLangPackage, cfg *PackageCFG, parent context.TraceSpan) {
	span := parent.StartChild("Explicit Return Analysis", "")
	defer span.End()
	var wg sync.WaitGroup
	spawn := func(n invokableNode) {
		wg.Go(func() { analyzeInvokableExplicitReturn(ctx, n, cfg, span) })
	}
	for i := range pkg.Functions {
		spawn(pkg.Functions[i])
	}
	spawnObjectMembers := func(methods map[string]*ast.BLangFunction, resourceMethods []*ast.BLangResourceMethod) {
		for _, method := range methods {
			spawn(method)
		}
		for _, rm := range resourceMethods {
			spawn(rm)
		}
	}
	for i := range pkg.ClassDefinitions {
		c := pkg.ClassDefinitions[i]
		spawnObjectMembers(c.Methods, c.ResourceMethods)
	}
	for i := range pkg.Services {
		s := pkg.Services[i]
		spawnObjectMembers(s.Methods, s.ResourceMethods)
	}
	for i := range cfg.lambdaCfgs {
		lambda := &cfg.lambdaCfgs[i]
		wg.Go(func() { analyzeExplicitReturnWithCfg(ctx, lambda.fn, lambda.cfg) })
	}
	for _, worker := range cfg.workers {
		wg.Go(func() {
			// A worker has no function symbol, so its return type comes from the
			// future<T> its own symbol carries.
			retType := semtypes.FutureEventualType(
				semtypes.ContextFrom(ctx.GetTypeEnv()), ctx.SymbolType(worker.decl.Symbol()))
			checkExplicitReturn(ctx, worker.decl, retType, worker.cfg)
		})
	}
	wg.Wait()
}

type invokableNode interface {
	ast.BLangNode
	IsNative() bool
	Symbol() model.SymbolRef
	GetBody() ast.FunctionBodyNode
}

func analyzeInvokableExplicitReturn(
	ctx *context.CompilerContext, fn invokableNode, cfg *PackageCFG, parent context.TraceSpan) {
	span := parent.StartChildFunc("Explicit Return", func() string { return ctx.SymbolName(fn.Symbol()) })
	defer span.End()
	fnCfg, ok := cfg.lookupFunctionCfg(fn.Symbol())
	if !ok {
		return
	}
	analyzeExplicitReturnWithCfg(ctx, fn, fnCfg)
}

func analyzeExplicitReturnWithCfg(ctx *context.CompilerContext, fn invokableNode, fnCfg functionCFG) {
	if fn.IsNative() {
		return
	}
	if _, ok := fn.GetBody().(*ast.BLangExprFunctionBody); ok {
		return
	}
	sym := ctx.GetSymbol(fn.Symbol()).(model.FunctionSymbol)
	checkExplicitReturn(ctx, fn, sym.TypedSignature().ReturnType, fnCfg)
}

// checkExplicitReturn validates that every reachable terminal block of a
// function-like body satisfies the body's declared return type: a type that
// cannot be nil needs an explicit return or a panic on every path, and `never`
// needs a panic. Falling off the end is a nil return, so a type containing nil
// needs no check at all.
func checkExplicitReturn(
	ctx *context.CompilerContext,
	node ast.BLangNode,
	retType semtypes.SemType,
	bodyCfg functionCFG,
) {
	if semtypes.ContainsBasicType(retType, semtypes.Nil) {
		return
	}
	tyCtx := semtypes.ContextFrom(ctx.GetTypeEnv())
	message := "missing return statement"
	satisfied := func(bb basicBlock) bool {
		return terminalBlockHasReturnOrPanic(tyCtx, bb)
	}
	if semtypes.IsNever(retType) {
		message = "expected panic"
		satisfied = terminalBlockHasPanic
	}
	for _, bb := range bodyCfg.bbs {
		if !bb.isTerminal() || !bb.isReachable() {
			continue
		}
		if satisfied(bb) {
			continue
		}
		ctx.SemanticError(message, positionForMissingReturn(bb, node))
	}
}

func terminalBlockHasReturnOrPanic(tyCtx semtypes.Context, bb basicBlock) bool {
	if len(bb.nodes) == 0 {
		return false
	}
	switch last := bb.nodes[len(bb.nodes)-1].(type) {
	case *ast.BLangReturn, *ast.BLangPanic:
		return true
	case *ast.BLangExpressionStmt:
		// A check or checkpanic whose operand is always an error leaves the function (see
		// analyzeStatement in control_flow_analyzer.go); any other expression statement,
		// including a query action, falls through to the end of the function.
		expr, ok := last.Expr.(ast.BLangExpression)
		return ok && alwaysTerminatesViaCheck(tyCtx, expr)
	default:
		return false
	}
}

func terminalBlockHasPanic(bb basicBlock) bool {
	return bb.panics
}

func positionForMissingReturn(bb basicBlock, fn ast.BLangNode) diagnostics.Location {
	if len(bb.nodes) > 0 {
		return bb.nodes[len(bb.nodes)-1].GetPosition()
	}
	return fn.GetPosition()
}
