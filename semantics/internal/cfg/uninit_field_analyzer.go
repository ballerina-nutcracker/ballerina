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
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/common/bitset"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// extractAssignedNames returns the relevant names a CFG node assigns.
type extractAssignedNames func(node ast.Node) []string

// uninitAnalyzer performs dataflow analysis on a function's CFG to check whether
// a set of named variables are initialized on all code paths.
type uninitAnalyzer struct {
	fcfg            *functionCFG
	names           []string
	nameIdx         *bitset.Context[string]
	terminalInit    bitset.BitSet // intersection of names and init over reachable terminal exits that are not error exits
	states          *initStateStore
	extractAssigned extractAssignedNames
	selfUses        *selfUseRules // set for a class's init method, whose uses of self are checked
}

// selfUseRules checks the uses of self in a class's init method (§6.8.1.5): a field may be read only where it is
// definitely assigned, and self may be used other than to access a field only where every field is. An anonymous
// function or named worker defined in init starts with the fields assigned where it is defined.
type selfUseRules struct {
	ctx   *context.CompilerContext
	tyCtx semtypes.Context
	body  *body // the body being analyzed
}

func newUninitAnalyzer(
	fcfg *functionCFG, names []string, extract extractAssignedNames, selfUses *selfUseRules) *uninitAnalyzer {
	nameIdx := bitset.NewContext[string]()
	declared := nameIdx.New()
	for _, name := range names {
		declared.Set(nameIdx.Intern(name))
	}
	terminalInit := nameIdx.New()
	terminalInit.CopyFrom(&declared)
	return &uninitAnalyzer{
		fcfg:         fcfg,
		names:        names,
		nameIdx:      nameIdx,
		terminalInit: terminalInit,
		states: newInitStateStore(fcfg, &initState{tracked: declared, init: nameIdx.New()}, func() *initState {
			return &initState{tracked: nameIdx.New(), init: nameIdx.New()}
		}),
		extractAssigned: extract,
		selfUses:        selfUses,
	}
}

// analyzeChild checks the uses of self in the body of an anonymous function or named worker defined at this point,
// starting from a copy of state. Its assignments do not initialize a field for init, which may never run it.
func (a *uninitAnalyzer) analyzeChild(key ast.BLangNode, state *initState) {
	rules := *a.selfUses
	rules.body = rules.body.children[key]
	child := newUninitAnalyzer(rules.body.cfg, a.names, a.extractAssigned, &rules)
	child.states.entry.markAllInitialized(state)
	child.analyze()
}

func (a *uninitAnalyzer) analyze() {
	if len(a.fcfg.bbs) == 0 {
		return
	}
	for _, i := range a.fcfg.topoOrder {
		bb := &a.fcfg.bbs[i]
		state := a.states.entryState(bb)
		for _, node := range bb.nodes {
			if a.selfUses != nil && bb.isReachable() {
				ast.Walk(&selfUseChecker{analyzer: a, state: state}, node.(ast.BLangNode))
			}
			for _, name := range a.extractAssigned(node) {
				// An assigned field that has an initializer is not tracked
				if p, ok := a.nameIdx.Lookup(name); ok {
					state.markInitialized(p)
				}
			}
		}
		if bb.isTerminal() && bb.isReachable() && !bb.errorExit {
			a.terminalInit.And(&state.init)
		}
		a.states.setExit(bb, state)
	}
}

// uninitializedNames returns the names that are not initialized on all terminal paths that are not error exits.
func (a *uninitAnalyzer) uninitializedNames() []string {
	var result []string
	for _, name := range a.names {
		if p, _ := a.nameIdx.Lookup(name); !a.terminalInit.Has(p) {
			result = append(result, name)
		}
	}
	return result
}

// extractFieldAssignment returns the field name for self.<field> assignments.
func extractFieldAssignment(node ast.Node) []string {
	if assignment, ok := node.(*ast.BLangAssignment); ok {
		if fieldAccess, ok := assignment.VarRef.(*ast.BLangFieldBaseAccess); ok {
			if common.IsSelfFieldAccess(fieldAccess) {
				return []string{fieldAccess.Field.GetValue()}
			}
		}
	}
	return nil
}

func analyzeUninitializedGlobalVars(
	ctx *context.CompilerContext, pkg *ast.BLangPackage, cfg *PackageCFG, parent context.TraceSpan) {
	span := parent.StartChild("Uninitialized Global Variable Analysis", "")
	defer span.End()
	globalSymbols := make(map[model.SymbolRef]bool)
	var varsNeedingInit []string
	for i := range pkg.GlobalVars {
		if pkg.GlobalVars[i].Var.Expr == nil {
			varsNeedingInit = append(varsNeedingInit, pkg.GlobalVars[i].Var.Name.GetValue())
			globalSymbols[pkg.GlobalVars[i].Var.Symbol()] = true
		}
	}
	if len(varsNeedingInit) == 0 {
		return
	}
	if pkg.InitFunction == nil {
		for _, name := range varsNeedingInit {
			for i := range pkg.GlobalVars {
				if pkg.GlobalVars[i].Var.Name.GetValue() == name {
					ctx.SemanticError("variable '"+name+"' is not initialized", pkg.GlobalVars[i].Var.Name.GetPosition())
					break
				}
			}
		}
		return
	}
	fnCfg, ok := cfg.lookupFunctionCfg(pkg.InitFunction.Symbol())
	if !ok {
		ctx.InternalError("init function CFG not found", pkg.InitFunction.GetPosition())
		return
	}
	// Use a symbol-aware extractor that only matches assignments to the actual
	// global variables, not to shadowed locals with the same name.
	extractor := func(node ast.Node) []string {
		var targets []*ast.BLangVarRef
		switch n := node.(type) {
		case *ast.BLangAssignment:
			if varRef, ok := n.VarRef.(*ast.BLangVarRef); ok {
				targets = []*ast.BLangVarRef{varRef}
			}
		case *ast.BLangDestructuringAssignment:
			targets = ast.BindingPatternRefs(n.Pattern)
		}
		var names []string
		for _, varRef := range targets {
			if globalSymbols[varRef.Symbol()] {
				names = append(names, varRef.VariableName.GetValue())
			}
		}
		return names
	}
	analyzer := newUninitAnalyzer(&fnCfg, varsNeedingInit, extractor, nil)
	analyzer.analyze()
	for _, name := range analyzer.uninitializedNames() {
		for i := range pkg.GlobalVars {
			if pkg.GlobalVars[i].Var.Name.GetValue() == name {
				ctx.SemanticError("variable '"+name+"' is not initialized", pkg.GlobalVars[i].Var.Name.GetPosition())
				break
			}
		}
	}
}

func analyzeUninitializedFields(
	ctx *context.CompilerContext, pkg *ast.BLangPackage, cfg *PackageCFG, parent context.TraceSpan) {
	span := parent.StartChild("Uninitialized Field Analysis", "")
	defer span.End()
	graphs := newBodyGraphs(cfg)
	for i := range pkg.ClassDefinitions {
		classDef := pkg.ClassDefinitions[i]
		classSpan := span.StartChild("Uninitialized Fields", classDef.Name.GetValue())
		analyzeClassUninitializedFields(ctx, classDef, cfg, graphs)
		classSpan.End()
	}
}

func analyzeClassUninitializedFields(
	ctx *context.CompilerContext, classDef *ast.BLangClassDefinition, cfg *PackageCFG, graphs *bodyGraphs) {
	var fieldsNeedingInit []string
	for _, member := range ctx.SymbolMembers(classDef.Symbol()) {
		if field, ok := member.(*model.FieldDescriptor); ok && !field.HasDefault() {
			fieldsNeedingInit = append(fieldsNeedingInit, field.MemberName())
		}
	}
	if len(fieldsNeedingInit) == 0 {
		return
	}
	if classDef.InitFunction == nil {
		reportUninitializedFields(ctx, classDef, fieldsNeedingInit)
		return
	}
	fnCfg, ok := cfg.lookupFunctionCfg(classDef.InitFunction.Symbol())
	if !ok {
		ctx.InternalError("init function CFG not found", classDef.InitFunction.GetPosition())
		return
	}
	selfUses := &selfUseRules{
		ctx: ctx, tyCtx: semtypes.ContextFrom(ctx.GetTypeEnv()), body: newBody(&fnCfg, graphs)}
	analyzer := newUninitAnalyzer(&fnCfg, fieldsNeedingInit, extractFieldAssignment, selfUses)
	analyzer.analyze()
	reportUninitializedFields(ctx, classDef, analyzer.uninitializedNames())
}

// selfUseChecker checks the uses of self in one node of a class's init method, with the fields initialized there.
type selfUseChecker struct {
	analyzer *uninitAnalyzer
	state    *initState
}

func (c *selfUseChecker) Visit(node ast.BLangNode) ast.Visitor {
	rules := c.analyzer.selfUses
	switch n := node.(type) {
	case nil:
		return nil
	case *ast.BLangAssignment:
		// Assigning self.f modifies f rather than reading it
		if access, ok := n.VarRef.(*ast.BLangFieldBaseAccess); !ok || !common.IsSelfFieldAccess(access) {
			ast.Walk(c, n.VarRef)
		}
		ast.Walk(c, n.Expr)
		return nil
	case *ast.BLangLambdaFunction:
		// The signature is evaluated in this body; the function's own body is analyzed as a child
		walkSignature(c, n.Function)
		c.analyzer.analyzeChild(n.Function, c.state)
		return nil
	case *ast.BLangNamedWorkerDeclaration:
		if n.ReturnType != nil {
			ast.Walk(c, n.ReturnType)
		}
		c.analyzer.analyzeChild(n, c.state)
		return nil
	case *ast.BLangFieldBaseAccess:
		if !common.IsSelfFieldAccess(n) || isMethodValueAccess(rules.tyCtx, n) {
			// self.m is a method value, which uses self
			return c
		}
		name := n.Field.GetValue()
		if p, ok := c.analyzer.nameIdx.Lookup(name); ok && !c.state.isInitialized(p) {
			rules.ctx.SemanticError("field '"+name+"' may not be initialized", n.GetPosition())
		}
		return nil
	case *ast.BLangVarRef:
		// Only the unqualified receiver; a qualified reference such as m:'self names a module variable
		if (n.PkgAlias == nil || n.PkgAlias.GetValue() == "") && n.VariableName.GetValue() == "self" && !c.allInitialized() {
			rules.ctx.SemanticError("cannot use 'self' before every field is initialized", n.GetPosition())
		}
	}
	return c
}

func (c *selfUseChecker) VisitTypeData(*ast.TypeData) ast.Visitor { return c }

func (c *selfUseChecker) allInitialized() bool {
	for _, name := range c.analyzer.names {
		if p, _ := c.analyzer.nameIdx.Lookup(name); !c.state.isInitialized(p) {
			return false
		}
	}
	return true
}

// reportUninitializedFields reports the fields in names that classDef declares itself. A field from a type inclusion is
// not reported yet (#1729).
func reportUninitializedFields(
	ctx *context.CompilerContext, classDef *ast.BLangClassDefinition, names []string) {
	for _, name := range names {
		for _, field := range classDef.Fields {
			if field.GetName().GetValue() == name {
				ctx.SemanticError("field '"+name+"' is not initialized", field.GetPosition())
				break
			}
		}
	}
}
