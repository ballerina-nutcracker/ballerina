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

package birgen

import (
	"fmt"
	"sort"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/bir"
	compilerctx "github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/desugar"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
	"github.com/ballerina-nutcracker/ballerina/values"
)

type packageContext struct {
	CompilerContext *compilerctx.CompilerContext
	packageID       *model.PackageID // Current package ID
	birPkg          *bir.BIRPackage
	typeCtx         semtypes.Context
	// PR-TODO: extract them to memoized types struc
	stringMapTy      semtypes.SemType // Memoized map<string> type
	serviceClassKeys map[*ast.BLangService]string
}

func (c *packageContext) typeContext() semtypes.Context {
	return c.typeCtx
}

// functionContext holds the per-function emission state. Functions nest
// (lambdas/closures): `definedIn` is the block the function literal sits in
// (nil at top level) and is the cross-function link a closure walks to
// resolve captured variables. `isClosure` is set when a variable reference
// inside this function resolves into an outer function's frame, and is read
// to emit FPLoad.IsClosure.
type functionContext struct {
	enclosing    context // defining-site block in the enclosing function; nil at top level
	bbs          []*bir.BIRBasicBlock
	errorEntries []bir.BIRErrorEntry
	pkgCtx       *packageContext
	retVarDcl    *bir.BIRLocalVariableDcl // the function's return variable (frame index 0 of the root frame)
	isClosure    bool                     // true iff captures variables otherwise treated as a simple lambda
}

func (fn *functionContext) addBB() *bir.BIRBasicBlock {
	index := len(fn.bbs)
	bb := bir.BB(index)
	fn.bbs = append(fn.bbs, &bb)
	return &bb
}

// lastBBNumber returns the number assigned to the most recently allocated basic block.
func (fn *functionContext) lastBBNumber() int {
	return len(fn.bbs) - 1
}

func (fn *functionContext) loc(pos diagnostics.Location) bir.Location {
	de := fn.pkgCtx.CompilerContext.DiagnosticEnv()
	return bir.NewLocation(de.FileName(pos), de.StartLine(pos), de.EndLine(pos), de.StartColumn(pos), de.EndColumn(pos))
}

// context is one node of the lexical block tree. The whole tree (across
// nested lambdas, via `enclosing`) is the single source of truth for both
// variable resolution and abrupt-exit cleanup. Every block owns a runtime
// frame; `enclosing` stays within one function (nil at the function root) and
// closure lookups cross into the enclosing function via fn.definedIn.
type context interface {
	enclosingBlock() context
	function() *functionContext
	addTempVar(ty semtypes.SemType) *bir.BIROperand
	addLocalVar(name model.Name, ty semtypes.SemType, symbol model.SymbolRef) *bir.BIROperand
	getLocalVar(symRef model.SymbolRef) (*bir.BIROperand, bool)

	numLocals() int

	// Compiler-context proxies.
	compilerContext() *compilerctx.CompilerContext
	symbolType(symRef model.SymbolRef) semtypes.SemType
	getSymbol(symRef model.SymbolRef) model.Symbol
	unnarrowedSymbol(symRef model.SymbolRef) model.SymbolRef
	symbolName(symRef model.SymbolRef) string
	symbolPackage(symRef model.SymbolRef) model.PackageIdentifier
	typeEnv() semtypes.Env
	internalError(message string, pos diagnostics.Location)
	unimplemented(message string, pos diagnostics.Location)
}

// blockContext is the state every block shares, and is itself the node used
// for an ordinary block (if branch / match clause / bare block).
// loopBlock and lockBlock embed it.
type blockContext struct {
	fn        *functionContext
	enclosing context // lexical parent within this function; nil at the function root
	localVars []*bir.BIRLocalVariableDcl
	vars      map[model.SymbolRef]*bir.BIROperand
}

type loopBlock struct {
	blockContext
	onBreakBB, onContinueBB *bir.BIRBasicBlock
}

type lockBlock struct {
	blockContext
	key string
}

func newBlockContext(parent context) blockContext {
	return blockContext{fn: parent.function(), enclosing: parent, vars: make(map[model.SymbolRef]*bir.BIROperand)}
}

func (c *packageContext) stringMapType() semtypes.SemType {
	if semtypes.IsZero(c.stringMapTy) {
		md := semtypes.NewMappingDefinition()
		c.stringMapTy = md.Define(c.CompilerContext.GetTypeEnv(), nil, semtypes.String)
	}
	return c.stringMapTy
}

func (b *blockContext) enclosingBlock() context    { return b.enclosing }
func (b *blockContext) function() *functionContext { return b.fn }

func (b *blockContext) compilerContext() *compilerctx.CompilerContext {
	return b.fn.pkgCtx.CompilerContext
}

func (b *blockContext) symbolType(symRef model.SymbolRef) semtypes.SemType {
	return b.compilerContext().SymbolType(symRef)
}

func (b *blockContext) getSymbol(symRef model.SymbolRef) model.Symbol {
	return b.compilerContext().GetSymbol(symRef)
}

func (b *blockContext) unnarrowedSymbol(symRef model.SymbolRef) model.SymbolRef {
	return b.compilerContext().UnnarrowedSymbol(symRef)
}

func (b *blockContext) symbolName(symRef model.SymbolRef) string {
	return b.compilerContext().SymbolName(symRef)
}

func (b *blockContext) symbolPackage(symRef model.SymbolRef) model.PackageIdentifier {
	return b.compilerContext().SymbolPackage(symRef)
}

func (b *blockContext) typeEnv() semtypes.Env {
	return b.compilerContext().GetTypeEnv()
}

func (b *blockContext) internalError(message string, pos diagnostics.Location) {
	b.compilerContext().InternalError(message, pos)
}

func (b *blockContext) unimplemented(message string, pos diagnostics.Location) {
	b.compilerContext().Unimplemented(message, pos)
}

func (b *blockContext) addLocalVarInner(name model.Name, ty semtypes.SemType) *bir.BIROperand {
	varDcl := &bir.BIRLocalVariableDcl{}
	varDcl.Name = name
	varDcl.Type = ty
	b.localVars = append(b.localVars, varDcl)
	return &bir.BIROperand{VariableDcl: varDcl, Address: bir.RelativeAddress(len(b.localVars) - 1)}
}

func (b *blockContext) addTempVar(ty semtypes.SemType) *bir.BIROperand {
	return b.addLocalVarInner(model.Name(fmt.Sprintf("%%%d", len(b.localVars))), ty)
}

func (b *blockContext) addLocalVar(name model.Name, ty semtypes.SemType, symbol model.SymbolRef) *bir.BIROperand {
	operand := b.addLocalVarInner(name, ty)
	b.vars[symbol] = operand
	return operand
}

func (b *blockContext) getLocalVar(symRef model.SymbolRef) (*bir.BIROperand, bool) {
	op, ok := b.vars[symRef]
	return op, ok
}

// lookupVar resolves a symbol to an operand relative to b.
// return BIROperand, needs to capture from parent fn, found a matching operand
func lookupVar(b context, symRef model.SymbolRef) (*bir.BIROperand, bool, bool) {
	levelsUp := 0
	crossed := false
	curFn := b.function()
	cur := b
	for cur != nil {
		if op, ok := cur.getLocalVar(symRef); ok {
			if levelsUp == 0 {
				return op, crossed, true
			}
			baseIndex := levelsUp
			if op.Address.Mode == bir.AddressingModeAbsolute {
				baseIndex = levelsUp + op.Address.BaseIndex
			}
			return &bir.BIROperand{VariableDcl: op.VariableDcl, Address: bir.AbsoluteAddress(baseIndex, op.Address.FrameIndex)}, crossed, true
		}
		next := cur.enclosingBlock()
		if next == nil {
			// reached the root block of curFn; cross into the defining function
			next = curFn.enclosing
			if next == nil {
				return nil, false, false
			}
			crossed = true
			curFn = next.function()
		}
		levelsUp++
		cur = next
	}
	return nil, false, false
}

// retVar returns the function's return variable addressed from block b.
func retVar(b context) *bir.BIROperand {
	depth := 0
	cur := b
	for cur.enclosingBlock() != nil {
		depth++
		cur = cur.enclosingBlock()
	}
	retVarDcl := b.function().retVarDcl
	if depth == 0 {
		return &bir.BIROperand{VariableDcl: retVarDcl, Address: bir.RelativeAddress(0)}
	}
	return &bir.BIROperand{VariableDcl: retVarDcl, Address: bir.AbsoluteAddress(depth, 0)}
}

func (b *blockContext) numLocals() int { return len(b.localVars) }

// unwindInner emits the cleanup for leaving a single block: a PopScopeFrame,
// plus a LockEnd (ending the BB and continuing in a fresh one) when the block
// is a lock body. Shared by unwindLoop and unwindFunction.
func unwindInner(ctx context, curBB *bir.BIRBasicBlock, pos bir.Location) *bir.BIRBasicBlock {
	curBB.Instructions = append(curBB.Instructions, &bir.PopScopeFrame{Pos: pos})
	if lk, ok := ctx.(*lockBlock); ok {
		next := ctx.function().addBB()
		curBB.Terminator = bir.NewLockEnd(lk.key, next, pos)
		curBB = next
	}
	return curBB
}

// unwindLoop emits the cleanup for a break/continue: it walks the enclosing
// chain from ctx calling unwindInner on each block and stops at (and
// including) the nearest loop block, which it returns so the caller can jump
// to its break/continue target.
func unwindLoop(ctx context, curBB *bir.BIRBasicBlock, pos bir.Location) (*bir.BIRBasicBlock, *loopBlock) {
	for {
		curBB = unwindInner(ctx, curBB, pos)
		if lb, ok := ctx.(*loopBlock); ok {
			return curBB, lb
		}
		ctx = ctx.enclosingBlock()
	}
}

// unwindFunction emits the cleanup for a return/panic: it walks the enclosing
// chain from ctx to the function root calling unwindInner on each block. The
// root (call) frame is not popped — it is released by the Return/Panic.
func unwindFunction(ctx context, curBB *bir.BIRBasicBlock, pos bir.Location) *bir.BIRBasicBlock {
	for ctx.enclosingBlock() != nil {
		curBB = unwindInner(ctx, curBB, pos)
		ctx = ctx.enclosingBlock()
	}
	return curBB
}

// functionRoot returns the function's root block and the number of frames
// between ctx and it.
func functionRoot(ctx context) (context, int) {
	depth := 0
	for ctx.enclosingBlock() != nil {
		ctx = ctx.enclosingBlock()
		depth++
	}
	return ctx, depth
}

// addFunctionTempVar allocates a temp in the function's root (call) frame. It
// returns an operand addressed from ctx (to store into the temp before
// unwinding) and one addressed from the root frame (to read after unwinding
// to the function root, where the root frame is current).
func addFunctionTempVar(ctx context, ty semtypes.SemType) (fromCtx, fromRoot *bir.BIROperand) {
	root, depth := functionRoot(ctx)
	fromRoot = root.addTempVar(ty)
	if depth == 0 {
		return fromRoot, fromRoot
	}
	fromCtx = &bir.BIROperand{VariableDcl: fromRoot.VariableDcl, Address: bir.AbsoluteAddress(depth, fromRoot.Address.FrameIndex)}
	return fromCtx, fromRoot
}

// emitBlockBody pushes blk's frame, lowers stmts within blk, and on normal
// (fall-through) exit pops the frame, returning the final BB. Returns a nil
// block if control left abruptly (the abrupt-exit statement emitted its own
// unwind).
func emitBlockBody(blk context, bb *bir.BIRBasicBlock, stmts []ast.StatementNode, pos bir.Location) (statementEffect, bool) {
	// Push this block's frame at the start of bb.
	push := &bir.PushScopeFrame{}
	push.Pos = pos
	bb.Instructions = append(bb.Instructions, push)

	cur := bb
	for _, stmt := range stmts {
		effect, ok := handleStatement(blk, cur, stmt)
		if !ok {
			return statementEffect{}, false
		}
		cur = effect.block
		if cur == nil {
			// Abrupt exit: size the frame even though the abrupt-exit
			// statement emitted its own PopScopeFrame.
			push.NumLocals = blk.numLocals()
			return statementEffect{}, true
		}
	}
	// Normal fall-through exit: size the frame and pop it.
	push.NumLocals = blk.numLocals()
	cur.Instructions = append(cur.Instructions, &bir.PopScopeFrame{Pos: pos})
	return statementEffect{block: cur}, true
}

func buildLookupKey(pkg model.PackageIdentifier, qualifiedName string) string {
	return pkg.Organization + "/" + pkg.Package + ":" + qualifiedName
}

func packageIDFromIdentifier(ctx *compilerctx.CompilerContext, pkg model.PackageIdentifier) *model.PackageID {
	return ctx.NewPackageID(model.Name(pkg.Organization), model.CreateNameComps(model.Name(pkg.Package)), model.Name(pkg.Version))
}

func buildFunctionLookupKeyFromSymbol(ctx *packageContext, symRef model.SymbolRef) string {
	sym := ctx.CompilerContext.GetSymbol(symRef)
	if mono, ok := sym.(model.MonomorphicFunctionSymbol); ok {
		// For monomorphic functions (ex: dependently typed functions), in runtime we dispatch to a single
		// polymorphic function
		origRef := mono.PolymorphicSymbol()
		return buildLookupKey(ctx.CompilerContext.SymbolPackage(origRef), ctx.CompilerContext.SymbolName(origRef))
	}
	return buildLookupKey(ctx.CompilerContext.SymbolPackage(symRef), ctx.CompilerContext.SymbolName(symRef))
}

func buildGlobalVarLookupKey(pkgId *model.PackageID, name model.Name) string {
	return pkgId.OrgName.Value() + "/" + pkgId.PkgName.Value() + ":" + name.Value()
}

func newContext(compilerCtx *compilerctx.CompilerContext, packageID *model.PackageID, birPkg *bir.BIRPackage) *packageContext {
	c := &packageContext{
		CompilerContext:  compilerCtx,
		packageID:        packageID,
		birPkg:           birPkg,
		serviceClassKeys: make(map[*ast.BLangService]string),
		typeCtx:          semtypes.TypeCheckContext(compilerCtx.GetTypeEnv()),
	}
	return c
}

func GenBir(ctx *compilerctx.CompilerContext, ast *ast.BLangPackage) *bir.BIRPackage {
	span := ctx.StartPackageSpan("BIR Generation", ast.PackageID)
	defer span.End()
	birPkg := &bir.BIRPackage{}
	birPkg.PackageID = ast.PackageID
	genCtx := newContext(ctx, ast.PackageID, birPkg)
	birPkg.GlobalVars = make(map[string]bir.BIRGlobalVariableDcl)
	globalVarSpan := span.StartChild("Global Variables", "")
	for _, globalVar := range ast.GlobalVars {
		if globalVar.Pattern != nil {
			ctx.InternalError("binding pattern was not desugared", globalVar.GetPosition())
			return nil
		}
		addGlobalVar(birPkg, transformGlobalVariableDcl(genCtx, globalVar.Var))
	}
	globalVarSpan.End()
	// Constants are never added to the BIR package: a const-expr is evaluated at
	// compile time, so a foldable constant is inlined at its use sites during
	// desugar, and a constant that cannot be folded is a compile-time error
	// (see resolveConstant). Either way no constant survives to BIR generation.
	for i := range ast.ClassDefinitions {
		classDef := transformClassDefinition(genCtx, ast.ClassDefinitions[i], span)
		if classDef == nil {
			return nil
		}
		birPkg.ClassDefs = append(birPkg.ClassDefs, *classDef)
	}
	for i := range ast.Services {
		classDef := transformService(genCtx, ast.Services[i], i, span)
		if classDef == nil {
			return nil
		}
		birPkg.ClassDefs = append(birPkg.ClassDefs, *classDef)
	}
	if ast.InitFunction != nil {
		initFunc := transformFunction(genCtx, ast.InitFunction, span)
		if initFunc == nil {
			return nil
		}
		birPkg.InitFunction = initFunc
	}
	for _, function := range ast.Functions {
		if _, isOpaque := ctx.GetSymbol(function.Symbol()).(*model.OpaqueFunctionSymbol); isOpaque {
			// The lang library declaration of an opaque function is a signature only:
			// it fixes parameter names and defaults for the compiler. Calls to it are
			// monomorphized, and those functions are what reach BIR.
			continue
		}
		var birFunc *bir.BIRFunction
		if function.IsNative() {
			nativeSpan := span.StartChild("Native Function", function.GetName().GetValue())
			birFunc = transformNativeFunction(newFunctionRoot(genCtx, nil), function, nil)
			nativeSpan.End()
		} else {
			birFunc = transformFunction(genCtx, function, span)
			if birFunc == nil {
				return nil
			}
		}
		birPkg.Functions = append(birPkg.Functions, *birFunc)
		if function.IsNative() {
			continue
		}
		switch birFunc.Name.Value() {
		case "main":
			birPkg.MainFunction = birFunc
		case model.ModuleStartFunctionName:
			birPkg.StartFunction = birFunc
		case model.ModuleGracefulStopFunctionName:
			birPkg.GracefulStopFunction = birFunc
		case model.ModuleImmediateStopFunctionName:
			birPkg.ImmediateStopFunction = birFunc
		}
	}
	return birPkg
}

func addGlobalVar(birPkg *bir.BIRPackage, dcl bir.BIRGlobalVariableDcl) {
	birPkg.GlobalVars[dcl.GlobalVarLookupKey] = dcl
}

func transformGlobalVariableDcl(ctx *packageContext, ast *ast.BLangVariable) bir.BIRGlobalVariableDcl {
	name := model.Name(ast.GetName().GetValue())
	de := ctx.CompilerContext.DiagnosticEnv()
	pos := ast.GetPosition()
	dcl := bir.BIRGlobalVariableDcl{
		Pos:                bir.NewLocation(de.FileName(pos), de.StartLine(pos), de.EndLine(pos), de.StartColumn(pos), de.EndColumn(pos)),
		Name:               name,
		PkgID:              ctx.packageID,
		Type:               ctx.CompilerContext.SymbolType(ast.Symbol()),
		Flags:              ast.Flags(),
		GlobalVarLookupKey: buildGlobalVarLookupKey(ctx.packageID, name),
	}
	return dcl
}

func transformFunction(
	ctx *packageContext, astFunc *ast.BLangFunction, parent compilerctx.TraceSpan) *bir.BIRFunction {
	span := parent.StartChild("Function", astFunc.GetName().GetValue())
	defer span.End()
	return transformFunctionInner(newFunctionRoot(ctx, nil), astFunc, nil)
}

// newFunctionRoot creates the root block (the call frame) of a function.
// definedIn is the block the function literal sits in (nil at top level),
// used by closures to resolve captured variables.
func newFunctionRoot(ctx *packageContext, definedIn context) *blockContext {
	fn := &functionContext{pkgCtx: ctx, enclosing: definedIn}
	return &blockContext{fn: fn, vars: make(map[model.SymbolRef]*bir.BIROperand)}
}

func transformFunctionInner(root *blockContext, astFunc *ast.BLangFunction, selfSymbolRef *model.SymbolRef) *bir.BIRFunction {
	birFunc := transformFunctionSignature(root, astFunc, selfSymbolRef)
	return generateFunctionBody(root, birFunc, astFunc.Body, "function body", astFunc.GetPosition())
}

func generateFunctionBody(root *blockContext, birFunc *bir.BIRFunction, body ast.FunctionBodyNode, bodyKind string, pos diagnostics.Location) *bir.BIRFunction {
	var generated bool
	switch body := body.(type) {
	case *ast.BLangBlockFunctionBody:
		generated = handleBlockFunctionBody(root, body)
	case *ast.BLangExprFunctionBody:
		generated = handleExprFunctionBody(root, body)
	default:
		root.internalError(fmt.Sprintf("unexpected %s type: %T", bodyKind, body), pos)
		return nil
	}
	if !generated {
		return nil
	}
	for _, bbPtr := range root.fn.bbs {
		birFunc.BasicBlocks = append(birFunc.BasicBlocks, *bbPtr)
	}
	setFunctionLocals(root, birFunc)
	birFunc.ErrorTable = root.fn.errorEntries
	return birFunc
}

func transformNativeFunction(root *blockContext, astFunc *ast.BLangFunction, selfSymbolRef *model.SymbolRef) *bir.BIRFunction {
	if _, ok := root.fn.pkgCtx.CompilerContext.GetSymbol(astFunc.Symbol()).(model.DependentlyTypedFunctionSymbol); ok {
		name := model.Name(astFunc.GetName().GetValue())
		return &bir.BIRFunction{
			Pos:               root.fn.loc(astFunc.GetPosition()),
			Name:              name,
			OriginalName:      name,
			Flags:             astFunc.Flags(),
			FunctionLookupKey: buildFunctionLookupKeyFromSymbol(root.fn.pkgCtx, astFunc.Symbol()),
		}
	}
	birFunc := transformFunctionSignature(root, astFunc, selfSymbolRef)
	setFunctionLocals(root, birFunc)
	return birFunc
}

func transformFunctionSignature(root *blockContext, astFunc *ast.BLangFunction, selfSymbolRef *model.SymbolRef) *bir.BIRFunction {
	symRef := astFunc.Symbol()
	funcName := model.Name(astFunc.GetName().GetValue())
	birFunc := &bir.BIRFunction{}
	birFunc.Pos = root.fn.loc(astFunc.GetPosition())
	birFunc.Name = funcName
	birFunc.OriginalName = funcName
	birFunc.Flags = astFunc.Flags()
	ctx := root.fn.pkgCtx
	birFunc.FunctionLookupKey = buildFunctionLookupKeyFromSymbol(ctx, symRef)
	funcSym := ctx.CompilerContext.GetSymbol(astFunc.Symbol()).(model.FunctionSymbol)
	retOp := root.addLocalVarInner(model.Name("%0"), funcSym.TypedSignature().ReturnType)
	root.fn.retVarDcl = retOp.VariableDcl.(*bir.BIRLocalVariableDcl)
	if selfSymbolRef != nil {
		root.addLocalVar(model.Name("self"), ctx.CompilerContext.SymbolType(*selfSymbolRef), *selfSymbolRef)
	}
	requiredParams := make([]bir.BIRParameter, len(astFunc.RequiredParams))
	for i, param := range astFunc.RequiredParams {
		root.addLocalVar(model.Name(param.GetName().GetValue()), ctx.CompilerContext.SymbolType(param.Symbol()), param.Symbol())
		requiredParams[i] = bir.BIRParameter{
			Name:        model.Name(param.GetName().GetValue()),
			Flags:       param.Flags(),
			Annotations: ctx.CompilerContext.SymbolAnnotationValues(param.Symbol()),
		}
	}
	if astFunc.RestParam != nil {
		restParam := astFunc.RestParam
		ty := ctx.CompilerContext.SymbolType(restParam.Symbol())
		root.addLocalVar(model.Name(restParam.GetName().GetValue()), ty, restParam.Symbol())
		birFunc.RestParams = &bir.BIRParameter{
			Name:        model.Name(restParam.GetName().GetValue()),
			Flags:       restParam.Flags(),
			Annotations: ctx.CompilerContext.SymbolAnnotationValues(restParam.Symbol()),
		}
	}
	birFunc.RequiredParams = requiredParams
	return birFunc
}

func setFunctionLocals(root *blockContext, birFunc *bir.BIRFunction) {
	for _, varPtr := range root.localVars {
		birFunc.LocalVars = append(birFunc.LocalVars, *varPtr)
	}
	birFunc.ReturnVariable = root.fn.retVarDcl
}

func handleBlockFunctionBody(ctx context, ast *ast.BLangBlockFunctionBody) bool {
	curBB := ctx.function().addBB()
	for _, stmt := range ast.Stmts {
		effect, ok := handleStatement(ctx, curBB, stmt)
		if !ok {
			return false
		}
		curBB = effect.block
		if curBB == nil {
			return true
		}
	}
	// Add implicit return
	curBB.Terminator = bir.NewReturn(ctx.function().loc(ast.GetPosition()))
	return true
}

type statementEffect struct {
	block *bir.BIRBasicBlock
}

func handleStatement(ctx context, curBB *bir.BIRBasicBlock, stmt ast.StatementNode) (statementEffect, bool) {
	switch stmt := stmt.(type) {
	case *ast.BLangExpressionStmt:
		return expressionStatement(ctx, curBB, stmt)
	case *ast.BLangIf:
		return ifStatement(ctx, curBB, stmt)
	case *ast.BLangBlockStmt:
		return blockStatement(ctx, curBB, stmt)
	case *ast.BLangReturn:
		return returnStatement(ctx, curBB, stmt)
	case *ast.BLangVariableDef:
		return simpleVariableDefinition(ctx, curBB, stmt)
	case *ast.BLangAssignment:
		return assignmentStatement(ctx, curBB, stmt)
	case *ast.BLangCompoundAssignment:
		return compoundAssignment(ctx, curBB, stmt)
	case *ast.BLangWhile:
		return whileStatement(ctx, curBB, stmt)
	case *ast.BLangBreak:
		return breakStatement(ctx, curBB, stmt)
	case *ast.BLangContinue:
		return continueStatement(ctx, curBB, stmt)
	case *ast.BLangPanic:
		return panicStatement(ctx, curBB, stmt)
	case *ast.BLangMatchStatement:
		return matchStatement(ctx, curBB, stmt)
	case *ast.BLangXMLNS:
		// xmlns declarations have no runtime effect.
		return statementEffect{block: curBB}, true
	case *ast.BLangLock:
		return lockStatement(ctx, curBB, stmt)
	default:
		ctx.internalError(fmt.Sprintf("unexpected statement type: %T", stmt), stmt.GetPosition())
		return statementEffect{}, false
	}
}

func lockStatement(ctx context, bb *bir.BIRBasicBlock, stmt *ast.BLangLock) (statementEffect, bool) {
	pos := ctx.function().loc(stmt.GetPosition())
	if stmt.LockKey == "" {
		ctx.internalError("lock statement reached BIR-gen without a lock key", stmt.GetPosition())
		return statementEffect{}, false
	}
	key := stmt.LockKey
	bodyEntry := ctx.function().addBB()
	bb.Terminator = bir.NewLockStart(key, bodyEntry, pos)
	lk := &lockBlock{blockContext: newBlockContext(ctx), key: key}
	bodyEffect, ok := emitBlockBody(lk, bodyEntry, stmt.Body.Stmts, pos)
	if !ok {
		return statementEffect{}, false
	}
	afterLock := ctx.function().addBB()
	if bodyEffect.block != nil {
		bodyEffect.block.Terminator = bir.NewLockEnd(key, afterLock, pos)
	}
	return statementEffect{block: afterLock}, true
}

func compoundAssignment(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangCompoundAssignment) (statementEffect, bool) {
	pos := ctx.function().loc(stmt.GetPosition())
	if indexRef, ok := stmt.VarRef.(*ast.BLangIndexBasedAccess); ok {
		return compoundAssignmentToMember(ctx, curBB, stmt, indexRef, pos)
	}
	ref := stmt.VarRef
	valueEffect, ok := binaryExpressionInner(ctx, curBB, stmt.OpKind, ref, stmt.Expr, ref.Type(), stmt.GetPosition())
	if !ok {
		return statementEffect{}, false
	}
	return assignmentStatementInner(ctx, ref, valueEffect, pos)
}

// compoundAssignmentToMember handles compound assignment with an index-based access LHS
// (e.g. `x[i] += rhs`). The container reference and index expression must be evaluated
// only once even though the LHS is conceptually both read and written.
func compoundAssignmentToMember(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangCompoundAssignment, ref *ast.BLangIndexBasedAccess, pos bir.Location) (statementEffect, bool) {
	containerEffect, ok := assignmentContainerReference(ctx, curBB, ref.Expr)
	if !ok {
		return statementEffect{}, false
	}
	indexEffect, ok := handleActionOrExpression(ctx, containerEffect.block, ref.IndexExpr)
	if !ok {
		return statementEffect{}, false
	}
	curBB = indexEffect.block

	loadKind, storeKind := memberAccessInstructionKinds(ctx.function().pkgCtx.typeContext(), ref.Expr.Type())

	lhsValue := ctx.addTempVar(ref.Type())
	load := bir.NewFieldAccess(loadKind, lhsValue, indexEffect.result, containerEffect.result, pos)
	curBB.Instructions = append(curBB.Instructions, load)
	lhsEffect := snapshotIfNeeded(ctx, expressionEffect{result: lhsValue, block: curBB}, pos)
	curBB = lhsEffect.block

	rhsEffect, ok := handleActionOrExpression(ctx, curBB, stmt.Expr)
	if !ok {
		return statementEffect{}, false
	}
	rhsEffect = snapshotIfNeeded(ctx, rhsEffect, pos)
	curBB = rhsEffect.block

	kind, ok := operatorKindToBinaryInstructionKind(stmt.OpKind)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected binary operator kind: %v", stmt.OpKind), stmt.GetPosition())
		return statementEffect{}, false
	}
	resultOperand := ctx.addTempVar(ref.Type())
	binaryOp := bir.NewBinaryOp(kind, resultOperand, lhsEffect.result, rhsEffect.result, pos)
	curBB.Instructions = append(curBB.Instructions, binaryOp)

	store := bir.NewFieldAccess(storeKind, containerEffect.result, indexEffect.result, resultOperand, pos)
	curBB.Instructions = append(curBB.Instructions, store)
	return statementEffect{block: curBB}, true
}

func memberAccessInstructionKinds(tyCtx semtypes.Context, containerType semtypes.SemType) (loadKind, storeKind bir.InstructionKind) {
	containerType = semtypes.Diff(containerType, semtypes.Nil)
	switch {
	case semtypes.IsSubtype(tyCtx, containerType, semtypes.List):
		return bir.InstructionKindArrayLoad, bir.InstructionKindArrayStore
	case semtypes.IsSubtype(tyCtx, containerType, semtypes.Object):
		return bir.InstructionKindObjectLoad, bir.InstructionKindObjectStore
	case semtypes.IsSubtype(tyCtx, containerType, semtypes.String):
		return bir.InstructionKindStringLoad, bir.InstructionKindMapStore
	case semtypes.ContainsBasicType(containerType, semtypes.XML) && semtypes.IsSubtype(tyCtx, containerType, semtypes.XML):
		return bir.InstructionKindXMLLoad, 0
	case semtypes.IsSubtype(tyCtx, containerType, semtypes.Table):
		return bir.InstructionKindTableLoad, 0
	default:
		return bir.InstructionKindMapLoad, bir.InstructionKindMapStore
	}
}

func continueStatement(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangContinue) (statementEffect, bool) {
	pos := ctx.function().loc(stmt.GetPosition())
	curBB, loop := unwindLoop(ctx, curBB, pos)
	curBB.Terminator = bir.NewGoto(loop.onContinueBB, pos)
	// We don't know where to add the next statement so we return nil
	return statementEffect{block: nil}, true
}

func breakStatement(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangBreak) (statementEffect, bool) {
	pos := ctx.function().loc(stmt.GetPosition())
	curBB, loop := unwindLoop(ctx, curBB, pos)
	curBB.Terminator = bir.NewGoto(loop.onBreakBB, pos)
	// We don't know where to add the next statement so we return nil
	return statementEffect{block: nil}, true
}

func whileStatement(ctx context, bb *bir.BIRBasicBlock, stmt *ast.BLangWhile) (statementEffect, bool) {
	pos := ctx.function().loc(stmt.GetPosition())
	loopHead := ctx.function().addBB()
	// jump to loop head
	bb.Terminator = bir.NewGoto(loopHead, pos)
	// The loop condition is evaluated in the enclosing block's frame.
	condEffect, ok := handleActionOrExpression(ctx, loopHead, stmt.Expr)
	if !ok {
		return statementEffect{}, false
	}

	loopBody := ctx.function().addBB()
	loopEnd := ctx.function().addBB()
	// conditionally jump to loop body
	condEffect.block.Terminator = bir.NewBranch(condEffect.result, loopBody, loopEnd, pos)

	// Each iteration gets its own frame; emitBlockBody pushes/pops it.
	loop := &loopBlock{blockContext: newBlockContext(ctx), onBreakBB: loopEnd, onContinueBB: loopHead}
	bodyEffect, ok := emitBlockBody(loop, loopBody, stmt.Body.Stmts, pos)
	if !ok {
		return statementEffect{}, false
	}

	// This could happen if the while block always ends return, break or continue
	if bodyEffect.block != nil {
		bodyEffect.block.Terminator = bir.NewGoto(loopHead, pos)
	}
	return statementEffect{block: loopEnd}, true
}

func assignmentStatement(ctx context, bb *bir.BIRBasicBlock, stmt *ast.BLangAssignment) (statementEffect, bool) {
	valueEffect, ok := handleActionOrExpression(ctx, bb, stmt.Expr)
	if !ok {
		return statementEffect{}, false
	}
	return assignmentStatementInner(ctx, stmt.VarRef, valueEffect, ctx.function().loc(stmt.GetPosition()))
}

func assignmentStatementInner(ctx context, ref ast.BLangExpression, valueEffect expressionEffect, pos bir.Location) (statementEffect, bool) {
	switch varRef := ref.(type) {
	case *ast.BLangIndexBasedAccess:
		return assignToMemberStatement(ctx, varRef, valueEffect, pos)
	case *ast.BLangWildCardBindingPattern:
		return assignToWildcardBindingPattern(ctx, valueEffect, pos)
	case *ast.BLangVarRef:
		return assignToSimpleVariable(ctx, varRef, valueEffect, pos)
	default:
		ctx.internalError(fmt.Sprintf("unexpected assignment variable reference type: %T", ref), ref.GetPosition())
		return statementEffect{}, false
	}
}

func assignToWildcardBindingPattern(ctx context, valueEffect expressionEffect, pos bir.Location) (statementEffect, bool) {
	refEffect, ok := wildcardBindingPattern(ctx, valueEffect.block)
	if !ok {
		return statementEffect{}, false
	}
	currBB := refEffect.block
	mov := bir.NewMove(valueEffect.result, refEffect.result, pos)
	currBB.Instructions = append(currBB.Instructions, mov)
	return statementEffect{block: currBB}, true
}

func assignToSimpleVariable(ctx context, varRef *ast.BLangVarRef, valueEffect expressionEffect, pos bir.Location) (statementEffect, bool) {
	refEffect, ok := simpleVariableReference(ctx, valueEffect.block, varRef)
	if !ok {
		return statementEffect{}, false
	}
	currBB := refEffect.block
	mov := bir.NewMove(valueEffect.result, refEffect.result, pos)
	currBB.Instructions = append(currBB.Instructions, mov)
	return statementEffect{block: currBB}, true
}

func assignToMemberStatement(ctx context, varRef *ast.BLangIndexBasedAccess, valueEffect expressionEffect, pos bir.Location) (statementEffect, bool) {
	currBB := valueEffect.block
	containerRefEffect, ok := assignmentContainerReference(ctx, currBB, varRef.Expr)
	if !ok {
		return statementEffect{}, false
	}
	currBB = containerRefEffect.block
	indexEffect, ok := handleActionOrExpression(ctx, currBB, varRef.IndexExpr)
	if !ok {
		return statementEffect{}, false
	}
	currBB = indexEffect.block
	_, storeKind := memberAccessInstructionKinds(ctx.function().pkgCtx.typeContext(), varRef.Expr.Type())
	fieldAccess := bir.NewFieldAccess(storeKind, containerRefEffect.result, indexEffect.result, valueEffect.result, pos)
	currBB.Instructions = append(currBB.Instructions, fieldAccess)
	return statementEffect{block: currBB}, true
}

func simpleVariableDefinition(ctx context, bb *bir.BIRBasicBlock, stmt *ast.BLangVariableDef) (statementEffect, bool) {
	if stmt.Pattern != nil {
		ctx.internalError("binding pattern was not desugared", stmt.GetPosition())
		return statementEffect{}, false
	}
	ty := ctx.symbolType(stmt.Var.Symbol())
	varName := model.Name(stmt.Var.GetName().GetValue())
	if stmt.Var.Expr == nil {
		ctx.addLocalVar(varName, ty, stmt.Var.Symbol())
		// just declare the variable
		return statementEffect{block: bb}, true
	}
	exprResult, ok := handleActionOrExpression(ctx, bb, stmt.Var.Expr)
	if !ok {
		return statementEffect{}, false
	}
	curBB := exprResult.block
	lhsOp := ctx.addLocalVar(varName, ty, stmt.Var.Symbol())
	move := bir.NewMove(exprResult.result, lhsOp, ctx.function().loc(stmt.GetPosition()))
	curBB.Instructions = append(curBB.Instructions, move)
	return statementEffect{block: curBB}, true
}

func returnStatement(ctx context, bb *bir.BIRBasicBlock, stmt *ast.BLangReturn) (statementEffect, bool) {
	curBB := bb
	pos := ctx.function().loc(stmt.GetPosition())
	if stmt.Expr != nil {
		valueEffect, ok := handleActionOrExpression(ctx, curBB, stmt.Expr)
		if !ok {
			return statementEffect{}, false
		}
		curBB = valueEffect.block
		mov := bir.NewMove(valueEffect.result, retVar(ctx), pos)
		curBB.Instructions = append(curBB.Instructions, mov)
	}
	curBB = unwindFunction(ctx, curBB, pos)
	curBB.Terminator = bir.NewReturn(pos)
	return statementEffect{}, true
}

func panicStatement(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangPanic) (statementEffect, bool) {
	pos := ctx.function().loc(stmt.GetPosition())
	errorEffect, ok := handleActionOrExpression(ctx, curBB, stmt.Expr)
	if !ok {
		return statementEffect{}, false
	}
	curBB = errorEffect.block
	// The frame pops emitted by unwindFunction discard the frame holding the
	// error operand, so when there are frames to pop, stash it in a
	// function-level temp (read back from the root frame after unwinding).
	panicOp := errorEffect.result
	if _, depth := functionRoot(ctx); depth > 0 {
		store, fromRoot := addFunctionTempVar(ctx, errorEffect.result.VariableDcl.GetType())
		curBB.Instructions = append(curBB.Instructions, bir.NewMove(errorEffect.result, store, pos))
		panicOp = fromRoot
	}
	curBB = unwindFunction(ctx, curBB, pos)
	curBB.Terminator = bir.NewPanic(panicOp, pos)
	return statementEffect{}, true
}

func expressionStatement(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangExpressionStmt) (statementEffect, bool) {
	result, ok := handleActionOrExpression(ctx, curBB, stmt.Expr)
	if !ok {
		return statementEffect{}, false
	}
	// We are ignoring the expression result (We can have one for things like call)
	return statementEffect{block: result.block}, true
}

func ifStatement(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangIf) (statementEffect, bool) {
	cond, ok := handleActionOrExpression(ctx, curBB, stmt.Expr)
	if !ok {
		return statementEffect{}, false
	}
	curBB = cond.block
	thenBB := ctx.function().addBB()
	var finalBB *bir.BIRBasicBlock
	thenEffect, ok := blockStatement(ctx, thenBB, &stmt.Body)
	if !ok {
		return statementEffect{}, false
	}
	// TODO: refactor this
	if stmt.ElseStmt != nil {
		elseBB := ctx.function().addBB()
		// Add branch to current BB
		curBB.Terminator = bir.NewBranch(cond.result, thenBB, elseBB, ctx.function().loc(stmt.GetPosition()))

		elseEffect, ok := handleStatement(ctx, elseBB, stmt.ElseStmt)
		if !ok {
			return statementEffect{}, false
		}
		finalBB = ctx.function().addBB()
		if elseEffect.block != nil {
			elseEffect.block.Terminator = bir.NewGoto(finalBB, ctx.function().loc(stmt.GetPosition()))
		}
	} else {
		finalBB = ctx.function().addBB()
		curBB.Terminator = bir.NewBranch(cond.result, thenBB, finalBB, ctx.function().loc(stmt.GetPosition()))
	}
	// this could be nil if the control flow moved out of the if (ex: break, continue, return, etc)
	if thenEffect.block != nil {
		thenEffect.block.Terminator = bir.NewGoto(finalBB, ctx.function().loc(stmt.GetPosition()))
	}
	return statementEffect{block: finalBB}, true
}

func blockStatement(ctx context, bb *bir.BIRBasicBlock, stmt *ast.BLangBlockStmt) (statementEffect, bool) {
	child := newBlockContext(ctx)
	return emitBlockBody(&child, bb, stmt.Stmts, ctx.function().loc(stmt.GetPosition()))
}

func matchStatement(ctx context, curBB *bir.BIRBasicBlock, stmt *ast.BLangMatchStatement) (statementEffect, bool) {
	exprEffect, ok := handleActionOrExpression(ctx, curBB, stmt.Expr)
	if !ok {
		return statementEffect{}, false
	}
	curBB = exprEffect.block
	matchOperand := exprEffect.result
	targetIsAny := semtypes.IsSubtype(ctx.function().pkgCtx.typeCtx, stmt.Expr.Type(), semtypes.Any)
	finalBB := ctx.function().addBB()

	for _, clause := range stmt.MatchClauses {
		clauseBodyBB := ctx.function().addBB()

		if isUnconditionalWildcard(&clause, targetIsAny) {
			curBB.Terminator = bir.NewGoto(clauseBodyBB, ctx.function().loc(stmt.GetPosition()))
			bodyEffect, ok := blockStatement(ctx, clauseBodyBB, &clause.Body)
			if !ok {
				return statementEffect{}, false
			}
			if bodyEffect.block != nil {
				bodyEffect.block.Terminator = bir.NewGoto(finalBB, ctx.function().loc(stmt.GetPosition()))
			}
			continue
		}

		var condOperand *bir.BIROperand
		for _, pattern := range clause.Patterns {
			switch p := pattern.(type) {
			case *ast.BLangConstPattern:
				patternEffect, ok := handleActionOrExpression(ctx, curBB, p.Expr)
				if !ok {
					return statementEffect{}, false
				}
				curBB = patternEffect.block
				eqResult := ctx.addTempVar(semtypes.Boolean)
				eqPos := ctx.function().loc(p.Expr.GetPosition())
				binaryOp := bir.NewBinaryOp(bir.InstructionKindEqual, eqResult, matchOperand, patternEffect.result, eqPos)
				curBB.Instructions = append(curBB.Instructions, binaryOp)
				condOperand = orOperands(ctx, curBB, condOperand, eqResult, eqPos)
			case *ast.BLangWildCardMatchPattern:
				pos := ctx.function().loc(p.GetPosition())
				matched := wildcardMatchCondition(ctx, curBB, matchOperand, targetIsAny, pos)
				condOperand = orOperands(ctx, curBB, condOperand, matched, pos)
			default:
				ctx.internalError(fmt.Sprintf("unexpected match pattern type: %T", pattern), pattern.GetPosition())
				return statementEffect{}, false
			}
		}

		nextCheckBB := ctx.function().addBB()
		if clause.Guard != nil {
			guardBB := ctx.function().addBB()
			curBB.Terminator = bir.NewBranch(condOperand, guardBB, nextCheckBB, ctx.function().loc(stmt.GetPosition()))
			guardEffect, ok := handleActionOrExpression(ctx, guardBB, clause.Guard)
			if !ok {
				return statementEffect{}, false
			}
			curBB = guardEffect.block
			condOperand = guardEffect.result
		}
		curBB.Terminator = bir.NewBranch(condOperand, clauseBodyBB, nextCheckBB, ctx.function().loc(stmt.GetPosition()))

		bodyEffect, ok := blockStatement(ctx, clauseBodyBB, &clause.Body)
		if !ok {
			return statementEffect{}, false
		}
		if bodyEffect.block != nil {
			bodyEffect.block.Terminator = bir.NewGoto(finalBB, ctx.function().loc(stmt.GetPosition()))
		}

		curBB = nextCheckBB
	}

	if !stmt.IsExhaustive {
		curBB.Terminator = bir.NewGoto(finalBB, ctx.function().loc(stmt.GetPosition()))
	}

	return statementEffect{block: finalBB}, true
}

// wildcardMatchCondition emits the test for `_`, which matches only values belonging to `any`.
func wildcardMatchCondition(ctx context, bb *bir.BIRBasicBlock, matchOperand *bir.BIROperand, targetIsAny bool, pos bir.Location) *bir.BIROperand {
	result := ctx.addTempVar(semtypes.Boolean)
	if targetIsAny {
		bb.Instructions = append(bb.Instructions, bir.NewConstantLoad(result, true, pos))
	} else {
		bb.Instructions = append(bb.Instructions, bir.NewTypeTest(semtypes.Any, result, matchOperand, pos))
	}
	return result
}

func isUnconditionalWildcard(clause *ast.BLangMatchClause, targetIsAny bool) bool {
	if !targetIsAny || clause.Guard != nil {
		return false
	}
	if len(clause.Patterns) != 1 {
		return false
	}
	_, ok := clause.Patterns[0].(*ast.BLangWildCardMatchPattern)
	return ok
}

func orOperands(ctx context, bb *bir.BIRBasicBlock, existing *bir.BIROperand, new *bir.BIROperand, pos bir.Location) *bir.BIROperand {
	if existing == nil {
		return new
	}
	result := ctx.addTempVar(semtypes.Boolean)
	binaryOp := bir.NewBinaryOp(bir.InstructionKindOr, result, existing, new, pos)
	bb.Instructions = append(bb.Instructions, binaryOp)
	return result
}

func handleExprFunctionBody(ctx context, body *ast.BLangExprFunctionBody) bool {
	curBB := ctx.function().addBB()
	effect, ok := handleActionOrExpression(ctx, curBB, body.Expr)
	if !ok {
		return false
	}
	curBB = effect.block
	if curBB != nil {
		pos := ctx.function().loc(body.Expr.GetPosition())
		curBB.Instructions = append(curBB.Instructions, bir.NewMove(effect.result, retVar(ctx), pos))
		curBB.Terminator = bir.NewReturn(pos)
	}
	return true
}

func lambdaFunction(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangLambdaFunction) (expressionEffect, bool) {
	root := newFunctionRoot(ctx.function().pkgCtx, ctx)
	birFunc := transformFunctionInner(root, expr.Function, nil)
	if birFunc == nil {
		return expressionEffect{}, false
	}
	ctx.function().pkgCtx.birPkg.Functions = append(ctx.function().pkgCtx.birPkg.Functions, *birFunc)
	funcType := expr.Type()
	resultOperand := ctx.addTempVar(funcType)
	fpLoad := bir.NewFPLoad(birFunc.FunctionLookupKey, funcType, resultOperand, ctx.function().loc(expr.GetPosition()))
	fpLoad.IsClosure = root.fn.isClosure
	curBB.Instructions = append(curBB.Instructions, fpLoad)
	// If the inner function is a closure, this function also needs parent frame
	// access to maintain the frame chain for nested closures
	if root.fn.isClosure {
		ctx.function().isClosure = true
	}
	return expressionEffect{result: resultOperand, block: curBB}, true
}

func expressionThunk(ctx context, curBB *bir.BIRBasicBlock, expr *desugar.BLangExpressionThunk) (expressionEffect, bool) {
	for _, stmt := range expr.InitStmts {
		effect, ok := handleStatement(ctx, curBB, stmt)
		if !ok {
			return expressionEffect{}, false
		}
		curBB = effect.block
		if curBB == nil {
			ctx.internalError("expression thunk setup cannot complete abruptly", stmt.GetPosition())
			return expressionEffect{}, false
		}
	}
	return handleActionOrExpression(ctx, curBB, expr.Expr)
}

type expressionEffect struct {
	result *bir.BIROperand
	block  *bir.BIRBasicBlock
}

// snapshotIfNeeded stores values without storage identity in a temp var before referencing so that modification in one part
// of an expression dont' affect the other.
func snapshotIfNeeded(ctx context, effect expressionEffect, pos bir.Location) expressionEffect {
	op := effect.result
	if _, isLocal := op.VariableDcl.(*bir.BIRLocalVariableDcl); isLocal && semtypes.IsSubtype(ctx.function().pkgCtx.typeContext(), op.VariableDcl.GetType(), semtypes.SimpleBasic) {
		tempOp := ctx.addTempVar(op.VariableDcl.GetType())
		effect.block.Instructions = append(effect.block.Instructions, bir.NewMove(op, tempOp, pos))
		effect.result = tempOp
	}
	return effect
}

func handleActionOrExpression(ctx context, curBB *bir.BIRBasicBlock, expr ast.BLangActionOrExpression) (expressionEffect, bool) {
	switch expr := expr.(type) {
	case *ast.BLangInvocation:
		return generateCall(ctx, curBB, expr)
	case *ast.BLangLiteral:
		return literal(ctx, curBB, expr)
	case *ast.BLangNumericLiteral:
		return literal(ctx, curBB, &expr.BLangLiteral)
	case *ast.BLangBinaryExpr:
		return binaryExpression(ctx, curBB, expr)
	case *ast.BLangTernaryExpr:
		return ternaryExpression(ctx, curBB, expr)
	case *ast.BLangNilConditionalExpr:
		return nilConditionalExpression(ctx, curBB, expr)
	case *ast.BLangCheckedExpr:
		return checkedExpression(ctx, curBB, expr.Expr, expr.Type(), false, expr.GetPosition())
	case *ast.BLangCheckPanickedExpr:
		return checkedExpression(ctx, curBB, expr.Expr, expr.Type(), true, expr.GetPosition())
	case *ast.BLangVarRef:
		return simpleVariableReference(ctx, curBB, expr)
	case *ast.BLangUnaryExpr:
		return unaryExpression(ctx, curBB, expr)
	case *ast.BLangWildCardBindingPattern:
		return wildcardBindingPattern(ctx, curBB)
	case *ast.BLangGroupExpr:
		return handleActionOrExpression(ctx, curBB, expr.Expression)
	case *ast.BLangIndexBasedAccess:
		return indexBasedAccess(ctx, curBB, expr)
	case *ast.BLangFieldBaseAccess:
		return fieldBaseAccess(ctx, curBB, expr)
	case *ast.BLangListConstructorExpr:
		return listConstructorExpression(ctx, curBB, expr)
	case *ast.BLangTypeConversionExpr:
		return typeConversionExpression(ctx, curBB, expr)
	case *ast.BLangTypeTestExpr:
		return typeTestExpression(ctx, curBB, expr)
	case *ast.BLangMappingConstructorExpr:
		return mappingConstructorExpression(ctx, curBB, expr)
	case *ast.BLangTableConstructorExpr:
		return tableConstructorExpression(ctx, curBB, expr)
	case *ast.BLangAnnotAccessExpr:
		return annotAccessExpression(ctx, curBB, expr)
	case *ast.BLangErrorConstructorExpr:
		return errorConstructorExpression(ctx, curBB, expr)
	case *ast.BLangTrapExpr:
		return trapExpression(ctx, curBB, expr)
	case *ast.BLangNewExpression:
		return newExpression(ctx, curBB, expr)
	case *desugar.BLangServiceInit:
		return serviceInitExpression(ctx, curBB, expr)
	case *desugar.BLangExpressionThunk:
		return expressionThunk(ctx, curBB, expr)
	case *ast.BLangLambdaFunction:
		return lambdaFunction(ctx, curBB, expr)
	case *ast.BLangRemoteMethodCallAction:
		return generateCall(ctx, curBB, expr)
	case *ast.BLangClientResourceAccessAction:
		return generateResourceAccessCall(ctx, curBB, expr)
	case *ast.BLangStartAction:
		return generateStartAction(ctx, curBB, expr)
	case *ast.BLangSingleWaitAction:
		return generateSingleWaitAction(ctx, curBB, expr)
	case *ast.BLangAlternateWaitAction:
		return generateAlternateWaitAction(ctx, curBB, expr)
	case *ast.BLangMultipleWaitAction:
		return generateMultipleWaitAction(ctx, curBB, expr)
	case *ast.BLangTypedescExpr:
		return typedescExpression(ctx, curBB, expr)
	case *ast.BLangXMLSequenceLiteral:
		return xmlSequenceLiteral(ctx, curBB, expr)
	case *ast.BLangXMLElementLiteral:
		return xmlElementLiteral(ctx, curBB, expr)
	case *ast.BLangXMLPILiteral:
		return xmlPILiteral(ctx, curBB, expr)
	case *ast.BLangXMLCommentLiteral:
		return xmlCommentLiteral(ctx, curBB, expr)
	case *ast.BLangXMLTextLiteral:
		return xmlTextLiteral(ctx, curBB, expr)
	case *ast.BLangXMLFilterExpression:
		return xmlFilterExpression(ctx, curBB, expr)
	case *ast.BLangTemplateExpr:
		return templateExpression(ctx, curBB, expr)
	case *ast.BLangAlternateWorkerReceive,
		*ast.BLangArrowFunction,
		*ast.BLangBadExprOrAction,
		*ast.BLangCommitExpr,
		*ast.BLangConstRef,
		*ast.BLangDefaultArg,
		*ast.BLangInferredTypedescDefault,
		*ast.BLangRequiredDefaultValueExpr,
		*ast.BLangConfigurableDefaultExpr,
		*ast.BLangNamedArgsExpression,
		*ast.BLangQueryExpr,
		*ast.BLangWorkerReceive,
		*ast.BLangXMLStepExpression,
		*ast.BLangXMLTemplateExpr,
		*ast.AbstractExpression:
		ctx.internalError(fmt.Sprintf("expression type: %T should be desugared", expr), expr.GetPosition())
		return expressionEffect{}, false
	}
	panic("unreachable: unhandled expression in BIR generation") //nolint:forbidigo // Every AST expression variant and both desugar expression variants are handled above.
}

func generateStartAction(ctx context, curBB *bir.BIRBasicBlock, action *ast.BLangStartAction) (expressionEffect, bool) {
	pos := ctx.function().loc(action.GetPosition())
	invocable, ok := action.Call.(ast.Invocable)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected start action call type: %T", action.Call), action.GetPosition())
		return expressionEffect{}, false
	}
	callEffect, ok := generateCallSite(ctx, curBB, invocable)
	if !ok {
		return expressionEffect{}, false
	}
	thenBB := ctx.function().addBB()
	result := ctx.addTempVar(action.Type())
	callEffect.block.Terminator = bir.NewStartAction(callEffect.call, action.IsIsolated, thenBB, result, pos)
	return expressionEffect{result: result, block: thenBB}, true
}

func generateSingleWaitAction(ctx context, curBB *bir.BIRBasicBlock, action *ast.BLangSingleWaitAction) (expressionEffect, bool) {
	pos := ctx.function().loc(action.GetPosition())
	futureEffect, ok := handleActionOrExpression(ctx, curBB, action.FutureExpr)
	if !ok {
		return futureEffect, false
	}
	thenBB := ctx.function().addBB()
	result := ctx.addTempVar(action.Type())
	futureEffect.block.Terminator = bir.NewSingleWaitAction(*futureEffect.result, thenBB, result, pos)
	return expressionEffect{result: result, block: thenBB}, true
}

func generateAlternateWaitAction(ctx context, curBB *bir.BIRBasicBlock, action *ast.BLangAlternateWaitAction) (expressionEffect, bool) {
	futures := make([]bir.BIROperand, 0, len(action.FutureExprs))
	for _, futureExpr := range action.FutureExprs {
		futureEffect, ok := handleActionOrExpression(ctx, curBB, futureExpr)
		if !ok {
			return futureEffect, false
		}
		curBB = futureEffect.block
		futures = append(futures, *futureEffect.result)
	}
	thenBB := ctx.function().addBB()
	result := ctx.addTempVar(action.Type())
	curBB.Terminator = bir.NewAlternateWaitAction(futures, thenBB, result, ctx.function().loc(action.GetPosition()))
	return expressionEffect{result: result, block: thenBB}, true
}

func generateMultipleWaitAction(ctx context, curBB *bir.BIRBasicBlock, action *ast.BLangMultipleWaitAction) (expressionEffect, bool) {
	futures := make([]bir.BIROperand, 0, len(action.FutureExprs))
	for _, futureExpr := range action.FutureExprs {
		futureEffect, ok := handleActionOrExpression(ctx, curBB, futureExpr)
		if !ok {
			return futureEffect, false
		}
		curBB = futureEffect.block
		futures = append(futures, *futureEffect.result)
	}
	thenBB := ctx.function().addBB()
	ty := action.Type()
	result := ctx.addTempVar(ty)
	curBB.Terminator = bir.NewMultipleWaitAction(futures, action.FieldNames, ty, thenBB, result, ctx.function().loc(action.GetPosition()))
	return expressionEffect{result: result, block: thenBB}, true
}

func typedescExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangTypedescExpr) (expressionEffect, bool) {
	resultOperand := ctx.addTempVar(expr.Type())
	td := values.NewTypeDescWithFieldAnnotations(ctx.typeEnv(), expr.Constraint, nil, nil)
	curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(resultOperand, td, ctx.function().loc(expr.GetPosition())))
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

func annotAccessExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangAnnotAccessExpr) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	receiver, ok := handleActionOrExpression(ctx, curBB, expr.Expr)
	if !ok {
		return receiver, false
	}
	curBB = receiver.block
	symRef := expr.Symbol()
	sym := ctx.getSymbol(symRef)
	keyOp := ctx.addTempVar(semtypes.String)
	curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(keyOp, model.AnnotationKey(ctx.symbolPackage(symRef), sym.Name()), pos))
	resultOperand := ctx.addTempVar(expr.Type())
	curBB.Instructions = append(curBB.Instructions, bir.NewBinaryOp(bir.InstructionKindAnnotAccess, resultOperand, receiver.result, keyOp, pos))
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

func xmlSingleStringLiteral[I bir.BIRNonTerminator](ctx context, curBB *bir.BIRBasicBlock, astPos diagnostics.Location, ty semtypes.SemType, body string, newInstr func(lhsOp, bodyOp *bir.BIROperand, pos bir.Location) I) (expressionEffect, bool) {
	pos := ctx.function().loc(astPos)
	bodyOp := ctx.addTempVar(semtypes.String)
	curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(bodyOp, body, pos))
	resultOp := ctx.addTempVar(ty)
	curBB.Instructions = append(curBB.Instructions, newInstr(resultOp, bodyOp, pos))
	return expressionEffect{result: resultOp, block: curBB}, true
}

func xmlTextLiteral(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangXMLTextLiteral) (expressionEffect, bool) {
	return xmlSingleStringLiteral(ctx, curBB, expr.GetPosition(), expr.Type(), expr.Body, bir.NewXMLTextInstr)
}

func xmlCommentLiteral(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangXMLCommentLiteral) (expressionEffect, bool) {
	return xmlSingleStringLiteral(ctx, curBB, expr.GetPosition(), expr.Type(), expr.Body, bir.NewXMLCommentInstr)
}

func xmlPILiteral(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangXMLPILiteral) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	targetOp := ctx.addTempVar(semtypes.String)
	curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(targetOp, expr.Target, pos))
	dataOp := ctx.addTempVar(semtypes.String)
	curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(dataOp, expr.Data, pos))
	resultOp := ctx.addTempVar(expr.Type())
	curBB.Instructions = append(curBB.Instructions, bir.NewXMLPIInstr(resultOp, targetOp, dataOp, pos))
	return expressionEffect{result: resultOp, block: curBB}, true
}

func xmlFilterExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangXMLFilterExpression) (expressionEffect, bool) {
	receiver, ok := handleActionOrExpression(ctx, curBB, expr.Expression)
	if !ok {
		return receiver, false
	}
	patterns := make([]bir.XMLNamePattern, len(expr.NamePattern))
	for i, pattern := range expr.NamePattern {
		birPattern := bir.XMLNamePattern{}
		switch pattern.Kind {
		case ast.NamePatternKindWildCard:
			birPattern.Kind = bir.XMLNamePatternKindWildCard
		case ast.NamePatternKindIdentifier:
			birPattern.Kind = bir.XMLNamePatternKindIdentifier
			birPattern.Identifier = pattern.Identifier.GetValue()
		case ast.NamePatternKindQualifiedIdentifier, ast.NamePatternKindPrefix:
			if pattern.NamespaceSymbol.IsEmpty() {
				ctx.internalError("XML name pattern has no resolved namespace symbol", expr.GetPosition())
				return expressionEffect{}, false
			}
			uri, err := model.XMLNamespaceURI(ctx.getSymbol(pattern.NamespaceSymbol))
			if err != nil {
				ctx.internalError(err.Error(), expr.GetPosition())
				return expressionEffect{}, false
			}
			birPattern.NamespaceURI = uri
			if pattern.Kind == ast.NamePatternKindQualifiedIdentifier {
				birPattern.Kind = bir.XMLNamePatternKindQualifiedIdentifier
				birPattern.Identifier = pattern.Identifier.GetValue()
			} else {
				birPattern.Kind = bir.XMLNamePatternKindPrefix
			}
		default:
			ctx.internalError("unexpected XML name pattern kind", expr.GetPosition())
			return expressionEffect{}, false
		}
		patterns[i] = birPattern
	}
	resultOp := ctx.addTempVar(expr.Type())
	pos := ctx.function().loc(expr.GetPosition())
	receiver.block.Instructions = append(receiver.block.Instructions, bir.NewXMLFilterInstr(resultOp, receiver.result, patterns, pos))
	return expressionEffect{result: resultOp, block: receiver.block}, true
}

func xmlElementLiteral(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangXMLElementLiteral) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	var contentOp *bir.BIROperand
	if expr.Content != nil {
		eff, ok := handleActionOrExpression(ctx, curBB, expr.Content)
		if !ok {
			return eff, false
		}
		curBB = eff.block
		contentOp = eff.result
	}
	var attrsOp *bir.BIROperand
	if len(expr.Attrs) > 0 {
		fields := make([]mappingField, 0, len(expr.Attrs))
		for _, attr := range expr.Attrs {
			name := attr.Name
			if !attr.NamespaceSymbol.IsEmpty() {
				uri, err := model.XMLNamespaceURI(ctx.getSymbol(attr.NamespaceSymbol))
				if err != nil {
					ctx.internalError(err.Error(), attr.GetPosition())
					return expressionEffect{}, false
				}
				_, localName := splitXMLQualifiedName(name)
				name = values.ExpandedXMLName(uri, localName)
			}
			fields = append(fields, mappingField{key: name, value: attr.Value})
		}
		attrMapEff, ok := mappingConstructorExpressionInner(ctx, curBB, ctx.function().pkgCtx.stringMapType(), fields, nil, pos)
		if !ok {
			return attrMapEff, false
		}
		curBB = attrMapEff.block
		attrsOp = attrMapEff.result
	}
	var namespacesOp *bir.BIROperand
	if len(expr.Namespaces) > 0 {
		var ok bool
		namespacesOp, curBB, ok = buildXMLNamespacesMap(ctx, curBB, expr.Namespaces, expr.GetPosition())
		if !ok {
			return expressionEffect{}, false
		}
	}
	namespaceURI := ""
	if !expr.NamespaceSymbol.IsEmpty() {
		var err error
		namespaceURI, err = model.XMLNamespaceURI(ctx.getSymbol(expr.NamespaceSymbol))
		if err != nil {
			ctx.internalError(err.Error(), expr.GetPosition())
			return expressionEffect{}, false
		}
	}
	resultOp := ctx.addTempVar(expr.Type())
	curBB.Instructions = append(curBB.Instructions, bir.NewXMLElementInstr(resultOp, expr.Prefix, expr.LocalName, namespaceURI, contentOp, attrsOp, namespacesOp, pos))
	return expressionEffect{result: resultOp, block: curBB}, true
}

func splitXMLQualifiedName(name string) (string, string) {
	for i := range len(name) {
		if name[i] == ':' {
			return name[:i], name[i+1:]
		}
	}
	return "", name
}

type xmlNamespaceDecl struct {
	key string
	uri string
}

func xmlNamespaceDecls(ctx context, refs []model.SymbolRef, pos diagnostics.Location) ([]xmlNamespaceDecl, bool) {
	decls := make([]xmlNamespaceDecl, 0, len(refs))
	for _, ref := range refs {
		symbol := ctx.getSymbol(ref)
		key, err := model.XMLNamespaceDeclKey(symbol)
		if err != nil {
			ctx.internalError(err.Error(), pos)
			return nil, false
		}
		uri, err := model.XMLNamespaceURI(symbol)
		if err != nil {
			ctx.internalError(err.Error(), pos)
			return nil, false
		}
		decls = append(decls, xmlNamespaceDecl{key: key, uri: uri})
	}
	return decls, true
}

// buildXMLNamespacesMap constructs a string map of XML namespace declarations
// from an element's resolved namespace symbols. Iteration is sorted by emitted
// declaration key for deterministic output.
func buildXMLNamespacesMap(ctx context, curBB *bir.BIRBasicBlock, ns []model.SymbolRef, sourcePos diagnostics.Location) (*bir.BIROperand, *bir.BIRBasicBlock, bool) {
	namespaces, ok := xmlNamespaceDecls(ctx, ns, sourcePos)
	if !ok {
		return nil, curBB, false
	}
	pos := ctx.function().loc(sourcePos)
	sort.SliceStable(namespaces, func(i, j int) bool {
		return namespaces[i].key < namespaces[j].key
	})
	entries := make([]bir.MappingConstructorEntry, 0, len(namespaces))
	for _, ns := range namespaces {
		keyOp := ctx.addTempVar(semtypes.String)
		curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(keyOp, ns.key, pos))
		valOp := ctx.addTempVar(semtypes.String)
		curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(valOp, ns.uri, pos))
		entries = append(entries, bir.NewMappingConstructorKeyValueEntry(keyOp, valOp))
	}
	resultOp := ctx.addTempVar(ctx.function().pkgCtx.stringMapType())
	curBB.Instructions = append(curBB.Instructions, bir.NewMapConstructor(ctx.function().pkgCtx.stringMapType(), resultOp, entries, nil, false, pos))
	return resultOp, curBB, true
}

func templateExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangTemplateExpr) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	operands := make([]*bir.BIROperand, len(expr.Insertions))
	for i, ins := range expr.Insertions {
		eff, ok := handleActionOrExpression(ctx, curBB, ins)
		if !ok {
			return eff, false
		}
		curBB = eff.block
		operands[i] = eff.result
	}
	var kind bir.TemplateKind
	switch expr.Kind {
	case ast.TemplateExprKindString:
		kind = bir.TemplateKindString
	case ast.TemplateExprKindXML:
		kind = bir.TemplateKindXML
	default:
		ctx.internalError(fmt.Sprintf("invalid template expression kind: %d", expr.Kind), expr.GetPosition())
		return expressionEffect{}, false
	}
	resultOp := ctx.addTempVar(expr.Type())
	curBB.Instructions = append(curBB.Instructions, bir.NewEvalTemplateExpr(kind, expr.Strings, operands, resultOp, pos))
	return expressionEffect{result: resultOp, block: curBB}, true
}

func xmlSequenceLiteral(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangXMLSequenceLiteral) (expressionEffect, bool) {
	if len(expr.Children) == 1 {
		return handleActionOrExpression(ctx, curBB, expr.Children[0])
	}
	pos := ctx.function().loc(expr.GetPosition())
	var childOps []*bir.BIROperand
	for _, child := range expr.Children {
		eff, ok := handleActionOrExpression(ctx, curBB, child)
		if !ok {
			return eff, false
		}
		curBB = eff.block
		childOps = append(childOps, eff.result)
	}
	resultOp := ctx.addTempVar(expr.Type())
	curBB.Instructions = append(curBB.Instructions, bir.NewXMLSequenceInstr(resultOp, childOps, pos))
	return expressionEffect{result: resultOp, block: curBB}, true
}

type mappingField struct {
	key string
	// keyExpr is set for a computed key, whose name is only known at runtime.
	keyExpr ast.BLangExpression
	value   ast.BLangExpression
}

func mappingConstructorExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangMappingConstructorExpr) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	var entries []bir.MappingConstructorEntry
	for _, field := range expr.Fields {
		switch f := field.(type) {
		case *ast.BLangMappingKeyValueField:
			field := mappingField{keyExpr: f.Key.Expr, value: f.ValueExpr}
			if f.Key.Kind != ast.MappingKeyComputed {
				keyName, ok := mappingKeyName(ctx, f.Key)
				if !ok {
					return expressionEffect{}, false
				}
				field = mappingField{key: keyName, value: f.ValueExpr}
			}
			entry, nextBB, ok := mappingKeyValueEntry(ctx, curBB, field, pos)
			if !ok {
				return expressionEffect{block: nextBB}, false
			}
			curBB = nextBB
			entries = append(entries, entry)
		case *ast.BLangMappingSpreadField:
			operandEffect, ok := handleActionOrExpression(ctx, curBB, f.Expr)
			if !ok {
				return operandEffect, false
			}
			curBB = operandEffect.block
			entries = append(entries, bir.NewMappingConstructorSpreadEntry(operandEffect.result))
		default:
			ctx.internalError(fmt.Sprintf("unexpected mapping field kind %T", field), field.GetPosition())
			return expressionEffect{}, false
		}
	}
	defaults := mappingConstructorDefaults(ctx, expr.FieldDefaults)
	return newMapInstruction(ctx, curBB, expr.Type(), entries, defaults, pos), true
}

func mappingConstructorDefaults(ctx context, fieldDefaults []model.FieldDefault) []bir.MappingConstructorDefaultEntry {
	var defaults []bir.MappingConstructorDefaultEntry
	for _, fd := range fieldDefaults {
		defaults = append(defaults, bir.MappingConstructorDefaultEntry{
			FieldName:         fd.FieldName,
			FunctionLookupKey: buildFunctionLookupKeyFromSymbol(ctx.function().pkgCtx, fd.FnRef),
		})
	}
	return defaults
}

func mappingKeyName(ctx context, key *ast.BLangMappingKey) (string, bool) {
	lit, ok := key.Expr.(*ast.BLangLiteral)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected mapping key expression type: %T", key.Expr), key.GetPosition())
		return "", false
	}
	name, ok := lit.Value.(string)
	if !ok {
		ctx.internalError(fmt.Sprintf("invalid mapping key literal type: %T", lit.Value), key.GetPosition())
		return "", false
	}
	return name, true
}

func newMappingConstructorEntry(field mappingField, keyOp, valueOp *bir.BIROperand) *bir.MappingConstructorKeyValueEntry {
	if field.keyExpr != nil {
		return bir.NewComputedMappingConstructorKeyValueEntry(keyOp, valueOp)
	}
	return bir.NewMappingConstructorKeyValueEntry(keyOp, valueOp)
}

func mappingFieldKey(ctx context, curBB *bir.BIRBasicBlock, field mappingField, pos bir.Location) (expressionEffect, bool) {
	if field.keyExpr != nil {
		return handleActionOrExpression(ctx, curBB, field.keyExpr)
	}
	keyOperand := ctx.addTempVar(semtypes.String)
	curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(keyOperand, field.key, pos))
	return expressionEffect{result: keyOperand, block: curBB}, true
}

func mappingConstructorExpressionInner(ctx context, curBB *bir.BIRBasicBlock, mapType semtypes.SemType, fields []mappingField, defaults []bir.MappingConstructorDefaultEntry, pos bir.Location) (expressionEffect, bool) {
	var entries []bir.MappingConstructorEntry
	for _, field := range fields {
		entry, nextBB, ok := mappingKeyValueEntry(ctx, curBB, field, pos)
		if !ok {
			return expressionEffect{block: nextBB}, false
		}
		curBB = nextBB
		entries = append(entries, entry)
	}
	return newMapInstruction(ctx, curBB, mapType, entries, defaults, pos), true
}

func mappingKeyValueEntry(ctx context, curBB *bir.BIRBasicBlock, field mappingField,
	pos bir.Location) (bir.MappingConstructorEntry, *bir.BIRBasicBlock, bool) {
	keyEffect, ok := mappingFieldKey(ctx, curBB, field, pos)
	if !ok {
		return nil, keyEffect.block, false
	}
	valueEffect, ok := handleActionOrExpression(ctx, keyEffect.block, field.value)
	if !ok {
		return nil, valueEffect.block, false
	}
	return newMappingConstructorEntry(field, keyEffect.result, valueEffect.result), valueEffect.block, true
}

func newMapInstruction(ctx context, curBB *bir.BIRBasicBlock, mapType semtypes.SemType,
	entries []bir.MappingConstructorEntry, defaults []bir.MappingConstructorDefaultEntry, pos bir.Location) expressionEffect {
	resultOperand := ctx.addTempVar(mapType)
	isReadonly := semtypes.IsSubtype(ctx.function().pkgCtx.typeCtx, mapType, semtypes.ValReadonly)
	newMap := bir.NewMapConstructor(mapType, resultOperand, entries, defaults, isReadonly, pos)
	curBB.Instructions = append(curBB.Instructions, newMap)
	return expressionEffect{result: resultOperand, block: curBB}
}

// tableConstructorExpression evaluates the rows in order and builds the table from them. The generic table is the
// only table implementation so far.
func tableConstructorExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangTableConstructorExpr) (expressionEffect, bool) {
	rows := make([]*bir.BIROperand, len(expr.Rows))
	for i, row := range expr.Rows {
		rowEffect, ok := mappingConstructorExpression(ctx, curBB, row)
		if !ok {
			return rowEffect, false
		}
		curBB = rowEffect.block
		rows[i] = rowEffect.result
	}
	tableTy := expr.Type()
	resultOperand := ctx.addTempVar(tableTy)
	tyCx := ctx.function().pkgCtx.typeCtx
	isReadonly := semtypes.IsSubtype(tyCx, tableTy, semtypes.ValReadonly)
	curBB.Instructions = append(curBB.Instructions, bir.NewNewTable(newTableKind(tyCx, tableTy), resultOperand, tableTy,
		expr.KeySequence, rows, isReadonly, ctx.function().loc(expr.GetPosition())))
	return expressionEffect{result: resultOperand, block: curBB}, true
}

// newTableKind returns the NewTable kind for tables of type ty.
func newTableKind(cx semtypes.Context, ty semtypes.SemType) bir.InstructionKind {
	if values.IsHashTableType(cx, ty) {
		return bir.InstructionKindNewHashTable
	}
	return bir.InstructionKindNewGenericTable
}

func errorConstructorExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangErrorConstructorExpr) (expressionEffect, bool) {
	// Message is the first positional arg
	msgEffect, ok := handleActionOrExpression(ctx, curBB, expr.PositionalArgs[0])
	if !ok {
		return msgEffect, false
	}
	curBB = msgEffect.block

	// Cause is the optional second positional arg
	var causeOp *bir.BIROperand
	if len(expr.PositionalArgs) > 1 {
		causeEffect, ok := handleActionOrExpression(ctx, curBB, expr.PositionalArgs[1])
		if !ok {
			return causeEffect, false
		}
		curBB = causeEffect.block
		causeOp = causeEffect.result
	}

	// Detail from named args
	var detailOp *bir.BIROperand
	if len(expr.NamedArgs) > 0 || len(expr.FieldDefaults) > 0 {
		var fields []mappingField
		for _, namedArg := range expr.NamedArgs {
			fields = append(fields, mappingField{key: namedArg.Name.GetValue(), value: namedArg.Expr})
		}
		defaults := mappingConstructorDefaults(ctx, expr.FieldDefaults)
		detailEffect, ok := mappingConstructorExpressionInner(ctx, curBB, semtypes.Mapping, fields, defaults, ctx.function().loc(expr.GetPosition()))
		if !ok {
			return detailEffect, false
		}
		curBB = detailEffect.block
		detailOp = detailEffect.result
	}

	resultOperand := ctx.addTempVar(expr.Type())
	newError := bir.NewErrorConstructor(expr.Type(), errorConstructorTypeName(ctx, expr), resultOperand, msgEffect.result, causeOp, detailOp, ctx.function().loc(expr.GetPosition()))
	curBB.Instructions = append(curBB.Instructions, newError)
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

// errorConstructorTypeName returns the name of the referenced error type when
// that type has type-ids, and "" otherwise.
func errorConstructorTypeName(ctx context, expr *ast.BLangErrorConstructorExpr) string {
	if expr.ErrorTypeRef == nil {
		return ""
	}
	// Only distinct types induce type-ids (spec 5.6.1, 5.7.1). A type without
	// type-ids equals the plain error type with its detail type.
	tyCtx := ctx.function().pkgCtx.typeContext()
	errorTy := ctx.symbolType(expr.ErrorTypeRef.Symbol())
	detailTy, ok := semtypes.ErrorDetailType(tyCtx, errorTy)
	if !ok {
		ctx.internalError("error type reference is not an error type", expr.ErrorTypeRef.GetPosition())
		return ""
	}
	if semtypes.IsSubtype(tyCtx, semtypes.ErrorWithDetail(detailTy), errorTy) {
		return ""
	}
	return expr.ErrorTypeRef.TypeName.Value
}

func typeConversionExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangTypeConversionExpr) (expressionEffect, bool) {
	exprEffect, ok := handleActionOrExpression(ctx, curBB, expr.Expression)
	if !ok {
		return exprEffect, false
	}
	curBB = exprEffect.block
	resultOperand := ctx.addTempVar(expr.Type())
	typeCast := bir.NewTypeCast(expr.TypeDescriptor.Type(), resultOperand, exprEffect.result, ctx.function().loc(expr.GetPosition()))
	curBB.Instructions = append(curBB.Instructions, typeCast)
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

func typeTestExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangTypeTestExpr) (expressionEffect, bool) {
	exprEffect, ok := handleActionOrExpression(ctx, curBB, expr.Expr)
	if !ok {
		return exprEffect, false
	}
	curBB = exprEffect.block
	resultOperand := ctx.addTempVar(expr.Type())
	typeTest := &bir.TypeTest{}
	typeTest.Pos = ctx.function().loc(expr.GetPosition())
	typeTest.LhsOp = resultOperand
	typeTest.RhsOp = exprEffect.result
	typeTest.Type = expr.TestedType.Type
	typeTest.IsNegation = expr.IsNegation()
	curBB.Instructions = append(curBB.Instructions, typeTest)
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

// materializeFiller emits BIR instructions that construct a fresh filler
// value for ty at runtime.
func materializeFiller(ctx context, bb *bir.BIRBasicBlock, ty semtypes.SemType, f semtypes.Filler, sourcePos diagnostics.Location) (*bir.BIROperand, *bir.BIRBasicBlock, bool) {
	tyCx := ctx.function().pkgCtx.typeCtx
	pos := ctx.function().loc(sourcePos)
	switch f := f.(type) {
	case semtypes.SingleValueFiller:
		operand := ctx.addTempVar(ty)
		bb.Instructions = append(bb.Instructions, bir.NewConstantLoad(operand, f.Value, pos))
		return operand, bb, true
	case semtypes.MappingFiller:
		operand := ctx.addTempVar(f.Type)
		bb.Instructions = append(bb.Instructions, bir.NewMapConstructor(f.Type, operand, nil, nil, f.Readonly, pos))
		return operand, bb, true
	case semtypes.ListFiller:
		memberOperands := make([]*bir.BIROperand, len(f.Members))
		for i, memberFiller := range f.Members {
			var ok bool
			memberOperands[i], bb, ok = materializeFiller(ctx, bb, f.Atomic.MemberAtInnerVal(i), memberFiller, sourcePos)
			if !ok {
				return nil, bb, false
			}
		}
		sizeOperand := ctx.addTempVar(semtypes.Int)
		bb.Instructions = append(bb.Instructions, bir.NewConstantLoad(sizeOperand, int64(len(memberOperands)), pos))
		restFiller, _ := values.FillerFactoryFor(tyCx, f.Atomic.Rest())
		operand := ctx.addTempVar(f.Type)
		bb.Instructions = append(bb.Instructions, bir.NewArrayConstructor(f.Type, operand, sizeOperand, memberOperands, restFiller, f.Readonly, pos))
		return operand, bb, true
	case semtypes.TableFiller:
		operand := ctx.addTempVar(f.Type)
		bb.Instructions = append(bb.Instructions, bir.NewNewTable(newTableKind(tyCx, f.Type), operand, f.Type,
			f.KeySequence, nil, f.Readonly, pos))
		return operand, bb, true
	case semtypes.ObjectFiller, semtypes.StreamFiller, semtypes.XMLFiller:
		ctx.unimplemented(fmt.Sprintf("filler materialization not implemented for %T", f), sourcePos)
		return nil, bb, false
	default:
		ctx.internalError(fmt.Sprintf("unexpected filler kind %T in BIR generation", f), sourcePos)
		return nil, bb, false
	}
}

func listConstructorExpression(ctx context, bb *bir.BIRBasicBlock, expr *ast.BLangListConstructorExpr) (expressionEffect, bool) {
	initValues := make([]*bir.BIROperand, len(expr.Exprs))
	for i, expr := range expr.Exprs {
		exprEffect, ok := handleActionOrExpression(ctx, bb, expr)
		if !ok {
			return exprEffect, false
		}
		bb = exprEffect.block
		initValues[i] = exprEffect.result
	}

	lat := expr.AtomicType
	exprPos := ctx.function().loc(expr.GetPosition())
	tyCx := ctx.function().pkgCtx.typeCtx
	for i := len(expr.Exprs); i < lat.FixedLength(); i++ {
		ty := lat.MemberAtInnerVal(i)
		filler, ok := semtypes.FillerValue(tyCx, ty)
		if !ok {
			ctx.internalError("no filler value for list member type; semantic analysis should have rejected this", expr.GetPosition())
			return expressionEffect{}, false
		}
		fillerOperand, nextBB, ok := materializeFiller(ctx, bb, ty, filler, expr.GetPosition())
		if !ok {
			return expressionEffect{}, false
		}
		bb = nextBB
		initValues = append(initValues, fillerOperand)
	}
	restFiller, _ := values.FillerFactoryFor(tyCx, lat.Rest())

	sizeOperand := ctx.addTempVar(semtypes.Int)
	constantLoad := bir.NewConstantLoad(sizeOperand, int64(len(initValues)), exprPos)
	bb.Instructions = append(bb.Instructions, constantLoad)

	resultOperand := ctx.addTempVar(semtypes.List)
	listTy := expr.Type()
	isReadonly := semtypes.IsSubtype(tyCx, listTy, semtypes.ValReadonly)
	newArray := bir.NewArrayConstructor(listTy, resultOperand, sizeOperand, initValues, restFiller, isReadonly, exprPos)
	bb.Instructions = append(bb.Instructions, newArray)
	return expressionEffect{
		result: resultOperand,
		block:  bb,
	}, true
}

// assignmentContainerReference produces the container reference for an indexed assignment LHS.
// When the container is itself an index-based access on a list or mapping, the inner read
// must be a filling load so that intermediate arrays grow (and fill) and absent map keys
// are populated with a filler value before storing.
func assignmentContainerReference(ctx context, bb *bir.BIRBasicBlock, expr ast.BLangExpression) (expressionEffect, bool) {
	inner, ok := expr.(*ast.BLangIndexBasedAccess)
	if !ok {
		return handleActionOrExpression(ctx, bb, expr)
	}
	// The container of an indexed lvalue access can show up as a nilable type
	// when it itself comes from another map index (e.g. `m["a"]["b"]` where the
	// inner lookup nominally yields `T?`). After filling, the container is
	// guaranteed non-nil, so we strip `()` before classifying.
	containerType := semtypes.Diff(inner.Expr.Type(), semtypes.Nil)
	tyCtx := ctx.function().pkgCtx.typeContext()
	var fillingKind bir.InstructionKind
	switch {
	case semtypes.IsSubtype(tyCtx, containerType, semtypes.List):
		fillingKind = bir.InstructionKindArrayFillingLoad
	case semtypes.IsSubtype(tyCtx, containerType, semtypes.Mapping):
		fillingKind = bir.InstructionKindMapFillingLoad
	default:
		return handleActionOrExpression(ctx, bb, expr)
	}
	resultOperand := ctx.addTempVar(inner.Type())
	indexEffect, ok := handleActionOrExpression(ctx, bb, inner.IndexExpr)
	if !ok {
		return indexEffect, false
	}
	containerRefEffect, ok := assignmentContainerReference(ctx, indexEffect.block, inner.Expr)
	if !ok {
		return containerRefEffect, false
	}
	fieldAccess := bir.NewFieldAccess(fillingKind, resultOperand, indexEffect.result, containerRefEffect.result, ctx.function().loc(inner.GetPosition()))
	containerRefEffect.block.Instructions = append(containerRefEffect.block.Instructions, fieldAccess)
	return expressionEffect{
		result: resultOperand,
		block:  containerRefEffect.block,
	}, true
}

func indexBasedAccess(ctx context, bb *bir.BIRBasicBlock, expr *ast.BLangIndexBasedAccess) (expressionEffect, bool) {
	// Assignment is handled in assignmentStatement to this is always a load
	resultOperand := ctx.addTempVar(expr.Type())
	loadKind, _ := memberAccessInstructionKinds(ctx.function().pkgCtx.typeContext(), expr.Expr.Type())
	indexEffect, ok := handleActionOrExpression(ctx, bb, expr.IndexExpr)
	if !ok {
		return indexEffect, false
	}
	containerRefEffect, ok := handleActionOrExpression(ctx, indexEffect.block, expr.Expr)
	if !ok {
		return containerRefEffect, false
	}
	currBB := containerRefEffect.block
	fieldAccess := bir.NewFieldAccess(loadKind, resultOperand, indexEffect.result, containerRefEffect.result, ctx.function().loc(expr.GetPosition()))
	currBB.Instructions = append(currBB.Instructions, fieldAccess)
	return expressionEffect{
		result: resultOperand,
		block:  currBB,
	}, true
}

// fieldBaseAccess generates the field accesses that desugar keeps: optional
// field accesses and accesses that may name a method. Desugar lowers every
// other field access to an index access.
func fieldBaseAccess(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangFieldBaseAccess) (expressionEffect, bool) {
	switch {
	case expr.IsOptionalAccess():
		return optionalFieldAccess(ctx, curBB, expr)
	case desugar.IsMethodValueAccess(ctx.function().pkgCtx.typeContext(), expr):
		return methodValueAccess(ctx, curBB, expr)
	default:
		ctx.internalError("non-optional field access to a field should have been desugared to index access", expr.GetPosition())
		return expressionEffect{}, false
	}
}

func methodValueAccess(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangFieldBaseAccess) (expressionEffect, bool) {
	receiverEffect, ok := handleActionOrExpression(ctx, curBB, expr.Expr)
	if !ok {
		return receiverEffect, false
	}
	resultOperand := ctx.addTempVar(expr.Type())
	load := bir.NewMethodValueLoad(expr.Field.GetValue(), resultOperand, receiverEffect.result, ctx.function().loc(expr.GetPosition()))
	receiverEffect.block.Instructions = append(receiverEffect.block.Instructions, load)
	return expressionEffect{result: resultOperand, block: receiverEffect.block}, true
}

func optionalFieldAccess(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangFieldBaseAccess) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	baseEffect, ok := handleActionOrExpression(ctx, curBB, expr.Expr)
	if !ok {
		return baseEffect, false
	}
	baseTy := expr.Expr.Type()
	keyOperand := ctx.addTempVar(semtypes.String)
	baseEffect.block.Instructions = append(baseEffect.block.Instructions, bir.NewConstantLoad(keyOperand, expr.FieldName(baseTy), pos))
	resultOperand := ctx.addTempVar(expr.Type())
	load := bir.NewFieldAccess(bir.InstructionKindMapLoad, resultOperand, keyOperand, baseEffect.result, pos)

	// TODO: cover the error-base path when lax optional access typing is
	// supported: https://github.com/ballerina-nutcracker/ballerina/issues/558
	if semtypes.IsNever(semtypes.Intersect(baseTy, semtypes.Error)) {
		baseEffect.block.Instructions = append(baseEffect.block.Instructions, load)
		return expressionEffect{result: resultOperand, block: baseEffect.block}, true
	}

	isErrorOperand := ctx.addTempVar(semtypes.Boolean)
	baseEffect.block.Instructions = append(baseEffect.block.Instructions, bir.NewTypeTest(semtypes.Error, isErrorOperand, baseEffect.result, pos))
	errorBB := ctx.function().addBB()
	loadBB := ctx.function().addBB()
	doneBB := ctx.function().addBB()
	baseEffect.block.Terminator = bir.NewBranch(isErrorOperand, errorBB, loadBB, pos)
	errorBB.Instructions = append(errorBB.Instructions, bir.NewMove(baseEffect.result, resultOperand, pos))
	errorBB.Terminator = bir.NewGoto(doneBB, pos)
	loadBB.Instructions = append(loadBB.Instructions, load)
	loadBB.Terminator = bir.NewGoto(doneBB, pos)
	return expressionEffect{result: resultOperand, block: doneBB}, true
}

func wildcardBindingPattern(ctx context, curBB *bir.BIRBasicBlock) (expressionEffect, bool) {
	return expressionEffect{
		result: ctx.addTempVar(semtypes.Never),
		block:  curBB,
	}, true
}

// operatorKindToUnaryInstructionKind maps an AST unary operator to its BIR instruction kind.
func operatorKindToUnaryInstructionKind(op model.OperatorKind) (bir.InstructionKind, bool) {
	switch op {
	case model.OperatorKind_NOT:
		return bir.InstructionKindNot, true
	case model.OperatorKind_SUB:
		return bir.InstructionKindNegate, true
	case model.OperatorKind_BITWISE_COMPLEMENT:
		return bir.InstructionKindBitwiseComplement, true
	default:
		return 0, false
	}
}

// isNilLiftableUnaryOp reports whether an operator propagates a nil operand as nil.
// Unary + is absent because desugar replaces it with its operand before BIR gen.
func isNilLiftableUnaryOp(op model.OperatorKind) bool {
	switch op {
	case model.OperatorKind_SUB, model.OperatorKind_BITWISE_COMPLEMENT:
		return true
	default:
		return false
	}
}

// nilLiftedUnaryExpression evaluates a nullable operand and applies the operator only when it is non-nil.
func nilLiftedUnaryExpression(ctx context, bb *bir.BIRBasicBlock, expr *ast.BLangUnaryExpr) (expressionEffect, bool) {
	kind, ok := operatorKindToUnaryInstructionKind(expr.Operator)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected unary operator kind: %v", expr.Operator), expr.GetPosition())
		return expressionEffect{}, false
	}
	pos := ctx.function().loc(expr.GetPosition())
	opEffect, ok := handleActionOrExpression(ctx, bb, expr.Expr)
	if !ok {
		return opEffect, false
	}
	isNil := nilTest(ctx, opEffect.block, opEffect.result, pos)

	nilBB := ctx.function().addBB()
	opBB := ctx.function().addBB()
	doneBB := ctx.function().addBB()
	opEffect.block.Terminator = bir.NewBranch(isNil, nilBB, opBB, pos)

	result := ctx.addTempVar(expr.Type())
	nilBB.Instructions = append(nilBB.Instructions, bir.NewConstantLoad(result, nil, pos))
	nilBB.Terminator = bir.NewGoto(doneBB, pos)
	opBB.Instructions = append(opBB.Instructions, bir.NewUnaryOp(kind, result, opEffect.result, pos))
	opBB.Terminator = bir.NewGoto(doneBB, pos)
	return expressionEffect{result: result, block: doneBB}, true
}

func unaryExpression(ctx context, bb *bir.BIRBasicBlock, expr *ast.BLangUnaryExpr) (expressionEffect, bool) {
	if isNilLiftableUnaryOp(expr.Operator) {
		ty := expr.Expr.Type()
		if semtypes.ContainsBasicType(ty, semtypes.Nil) {
			return nilLiftedUnaryExpression(ctx, bb, expr)
		}
	}
	kind, ok := operatorKindToUnaryInstructionKind(expr.Operator)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected unary operator kind: %v", expr.Operator), expr.GetPosition())
		return expressionEffect{}, false
	}
	opEffect, ok := handleActionOrExpression(ctx, bb, expr.Expr)
	if !ok {
		return opEffect, false
	}

	resultOperand := ctx.addTempVar(expr.Type())
	curBB := opEffect.block
	unaryOp := bir.NewUnaryOp(kind, resultOperand, opEffect.result, ctx.function().loc(expr.GetPosition()))
	curBB.Instructions = append(curBB.Instructions, unaryOp)
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

type callable interface {
	ast.Invocable
	GetName() ast.IdentifierNode
}

type callEffect struct {
	call  bir.CallSite
	block *bir.BIRBasicBlock
	pos   diagnostics.Location
}

func generateResourceAccessCall(ctx context, bb *bir.BIRBasicBlock, expr *ast.BLangClientResourceAccessAction) (expressionEffect, bool) {
	effect, ok := generateResourceCall(ctx, bb, expr)
	if !ok {
		return expressionEffect{}, false
	}
	return finishCall(ctx, effect, expr.Type())
}

func generateResourceCall(ctx context, bb *bir.BIRBasicBlock, expr *ast.BLangClientResourceAccessAction) (callEffect, bool) {
	curBB := bb
	pos := expr.GetPosition()
	birPos := ctx.function().loc(pos)
	recvEffect, ok := handleActionOrExpression(ctx, curBB, expr.Expr)
	if !ok {
		return callEffect{}, false
	}
	curBB = recvEffect.block
	receiver := *recvEffect.result
	var pathSegments []bir.BIROperand
	for i := range expr.Path {
		seg := &expr.Path[i]
		switch seg.Kind {
		case ast.ResourceAccessSegmentName:
			temp := ctx.addTempVar(semtypes.StringConst(seg.Name))
			curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(temp, seg.Name, birPos))
			pathSegments = append(pathSegments, *temp)
		case ast.ResourceAccessSegmentComputed:
			effect, ok := handleActionOrExpression(ctx, curBB, seg.Expr)
			if !ok {
				return callEffect{}, false
			}
			effect = snapshotIfNeeded(ctx, effect, birPos)
			curBB = effect.block
			pathSegments = append(pathSegments, *effect.result)
		}
	}
	var args []bir.BIROperand
	for _, arg := range expr.ArgExprs {
		effect, ok := handleActionOrExpression(ctx, curBB, arg)
		if !ok {
			return callEffect{}, false
		}
		effect = snapshotIfNeeded(ctx, effect, birPos)
		curBB = effect.block
		args = append(args, *effect.result)
	}
	call := bir.CallSite{
		Kind:         bir.CallKindResource,
		Args:         args,
		Receiver:     &receiver,
		MethodName:   expr.MethodName,
		MemberName:   resourceMemberName(ctx.compilerContext(), expr.MethodSymbol()),
		PathSegments: pathSegments,
	}
	return callEffect{call: call, block: curBB, pos: pos}, true
}

func generateCall(ctx context, bb *bir.BIRBasicBlock, callable callable) (expressionEffect, bool) {
	if ast.IsStreamOperation(callable) {
		return streamMethodCall(ctx, bb, callable)
	}
	effect, ok := generateCallSite(ctx, bb, callable)
	if !ok {
		return expressionEffect{}, false
	}
	return finishCall(ctx, effect, callable.Type())
}

func finishCall(ctx context, effect callEffect, resultType semtypes.SemType) (expressionEffect, bool) {
	thenBB := ctx.function().addBB()
	result := ctx.addTempVar(resultType)
	pos := ctx.function().loc(effect.pos)
	switch effect.call.Kind {
	case bir.CallKindFunction, bir.CallKindFunctionPointer, bir.CallKindMethod:
		effect.block.Terminator = bir.NewCall(effect.call, thenBB, result, pos)
	case bir.CallKindResource:
		effect.block.Terminator = bir.NewResourceFunctionCall(effect.call, thenBB, result, pos)
	default:
		ctx.internalError(fmt.Sprintf("unexpected call kind: %d", effect.call.Kind), effect.pos)
		return expressionEffect{}, false
	}
	return expressionEffect{result: result, block: thenBB}, true
}

func generateCallSite(ctx context, bb *bir.BIRBasicBlock, invocable ast.Invocable) (callEffect, bool) {
	if resource, ok := invocable.(*ast.BLangClientResourceAccessAction); ok {
		return generateResourceCall(ctx, bb, resource)
	}
	callable, ok := invocable.(callable)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected invocable type: %T", invocable), invocable.GetPosition())
		return callEffect{}, false
	}
	curBB := bb
	pos := callable.GetPosition()
	birPos := ctx.function().loc(pos)
	var args []bir.BIROperand
	var receiver *bir.BIROperand
	if callable.Receiver() != nil {
		effect, ok := handleActionOrExpression(ctx, curBB, callable.Receiver())
		if !ok {
			return callEffect{}, false
		}
		curBB = effect.block
		receiver = effect.result
		args = append(args, *receiver)
	}
	for _, arg := range callable.CallArgs() {
		effect, ok := handleActionOrExpression(ctx, curBB, arg)
		if !ok {
			return callEffect{}, false
		}
		effect = snapshotIfNeeded(ctx, effect, birPos)
		curBB = effect.block
		args = append(args, *effect.result)
	}
	callName := callable.GetName().GetValue()
	if _, isRemote := callable.(*ast.BLangRemoteMethodCallAction); isRemote {
		callName = model.RemoteMethodName(callName)
	}
	call := bir.CallSite{Kind: bir.CallKindMethod, Args: args, Receiver: receiver, Name: model.Name(callName)}
	if receiver == nil {
		call.Kind = bir.CallKindFunction
		symRef := callable.ResolvedSymbol()
		sym := ctx.getSymbol(symRef)
		if sym.Kind() == model.SymbolKindFunction {
			call.FunctionLookupKey = buildFunctionLookupKeyFromSymbol(ctx.function().pkgCtx, symRef)
			call.CalleePkg = packageIDFromIdentifier(ctx.compilerContext(), ctx.symbolPackage(symRef))
		} else {
			call.Kind = bir.CallKindFunctionPointer
			unnarrowedRef := ctx.unnarrowedSymbol(symRef)
			if op, crossedFunction, ok := lookupVar(ctx, unnarrowedRef); ok {
				call.FpOperand = op
				ctx.function().isClosure = ctx.function().isClosure || crossedFunction
			} else {
				pkgID := packageIDFromIdentifier(ctx.compilerContext(), ctx.symbolPackage(unnarrowedRef))
				global := &bir.BIRGlobalVariableDcl{}
				global.Name = model.Name(ctx.symbolName(unnarrowedRef))
				global.PkgID = pkgID
				global.GlobalVarLookupKey = buildGlobalVarLookupKey(pkgID, global.Name)
				call.FpOperand = &bir.BIROperand{VariableDcl: global}
			}
		}
	}
	return callEffect{call: call, block: curBB, pos: pos}, true
}

func literal(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangLiteral) (expressionEffect, bool) {
	if expr.GetLiteralKind() == ast.LiteralKindByteArray {
		return byteArrayLiteral(ctx, curBB, expr)
	}
	resultOperand := ctx.addTempVar(expr.Type())
	constantLoad := bir.NewConstantLoad(resultOperand, expr.Value, ctx.function().loc(expr.GetPosition()))
	curBB.Instructions = append(curBB.Instructions, constantLoad)
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

// byteArrayLiteral constructs a new list holding expr's decoded bytes on each evaluation.
func byteArrayLiteral(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangLiteral) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	bytes := expr.Value.([]byte)
	members := make([]*bir.BIROperand, len(bytes))
	for i, b := range bytes {
		members[i] = ctx.addTempVar(semtypes.Byte)
		curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(members[i], int64(b), pos))
	}
	size := ctx.addTempVar(semtypes.Int)
	curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(size, int64(len(bytes)), pos))
	result := ctx.addTempVar(semtypes.List)
	isReadonly := semtypes.IsSubtype(ctx.function().pkgCtx.typeCtx, expr.Type(), semtypes.ValReadonly)
	// The type is closed, so there is no rest filler.
	newArray := bir.NewArrayConstructor(expr.Type(), result, size, members, nil, isReadonly, pos)
	curBB.Instructions = append(curBB.Instructions, newArray)
	return expressionEffect{result: result, block: curBB}, true
}

func operatorKindToBinaryInstructionKind(opKind model.OperatorKind) (bir.InstructionKind, bool) {
	switch opKind {
	case model.OperatorKind_ADD:
		return bir.InstructionKindAdd, true
	case model.OperatorKind_SUB:
		return bir.InstructionKindSub, true
	case model.OperatorKind_MUL:
		return bir.InstructionKindMul, true
	case model.OperatorKind_DIV:
		return bir.InstructionKindDiv, true
	case model.OperatorKind_MOD:
		return bir.InstructionKindMod, true
	case model.OperatorKind_EQUAL:
		return bir.InstructionKindEqual, true
	case model.OperatorKind_NOT_EQUAL:
		return bir.InstructionKindNotEqual, true
	case model.OperatorKind_GREATER_THAN:
		return bir.InstructionKindGreaterThan, true
	case model.OperatorKind_GREATER_EQUAL:
		return bir.InstructionKindGreaterEqual, true
	case model.OperatorKind_LESS_THAN:
		return bir.InstructionKindLessThan, true
	case model.OperatorKind_LESS_EQUAL:
		return bir.InstructionKindLessEqual, true
	case model.OperatorKind_REF_EQUAL:
		return bir.InstructionKindRefEqual, true
	case model.OperatorKind_REF_NOT_EQUAL:
		return bir.InstructionKindRefNotEqual, true
	case model.OperatorKind_BITWISE_AND:
		return bir.InstructionKindBitwiseAnd, true
	case model.OperatorKind_BITWISE_OR:
		return bir.InstructionKindBitwiseOr, true
	case model.OperatorKind_BITWISE_XOR:
		return bir.InstructionKindBitwiseXor, true
	case model.OperatorKind_BITWISE_LEFT_SHIFT:
		return bir.InstructionKindBitwiseLeftShift, true
	case model.OperatorKind_BITWISE_RIGHT_SHIFT:
		return bir.InstructionKindBitwiseRightShift, true
	case model.OperatorKind_BITWISE_UNSIGNED_RIGHT_SHIFT:
		return bir.InstructionKindBitwiseUnsignedRightShift, true
	default:
		return 0, false
	}
}

func binaryExpressionInner(ctx context, curBB *bir.BIRBasicBlock, opKind model.OperatorKind, lhsExpr ast.BLangExpression, rhsExpr ast.BLangActionOrExpression, resultType semtypes.SemType, exprPos diagnostics.Location) (expressionEffect, bool) {
	kind, ok := operatorKindToBinaryInstructionKind(opKind)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected binary operator kind: %v", opKind), exprPos)
		return expressionEffect{}, false
	}
	pos := ctx.function().loc(exprPos)
	resultOperand := ctx.addTempVar(resultType)
	op1Effect, ok := handleActionOrExpression(ctx, curBB, lhsExpr)
	if !ok {
		return op1Effect, false
	}
	op1Effect = snapshotIfNeeded(ctx, op1Effect, pos)
	curBB = op1Effect.block
	op2Effect, ok := handleActionOrExpression(ctx, curBB, rhsExpr)
	if !ok {
		return op2Effect, false
	}
	op2Effect = snapshotIfNeeded(ctx, op2Effect, pos)
	curBB = op2Effect.block
	binaryOp := bir.NewBinaryOp(kind, resultOperand, op1Effect.result, op2Effect.result, pos)
	curBB.Instructions = append(curBB.Instructions, binaryOp)
	return expressionEffect{
		result: resultOperand,
		block:  curBB,
	}, true
}

// isNilLiftableBinaryOp reports whether an operator propagates a nil operand as nil.
func isNilLiftableBinaryOp(op model.OperatorKind) bool {
	switch op {
	case model.OperatorKind_ADD, model.OperatorKind_SUB, // additive-expr
		model.OperatorKind_MUL, model.OperatorKind_DIV, model.OperatorKind_MOD, // multiplicative-expr
		model.OperatorKind_BITWISE_LEFT_SHIFT, model.OperatorKind_BITWISE_RIGHT_SHIFT,
		model.OperatorKind_BITWISE_UNSIGNED_RIGHT_SHIFT,                                               // shift-expr
		model.OperatorKind_BITWISE_AND, model.OperatorKind_BITWISE_OR, model.OperatorKind_BITWISE_XOR: // binary-bitwise-expr
		return true
	default:
		return false
	}
}

// nilLiftedOperands reports which operands are nullable and whether the operation needs lifting.
func nilLiftedOperands(op model.OperatorKind, lhsTy, rhsTy semtypes.SemType) (lhsNullable, rhsNullable, lifted bool) {
	if !isNilLiftableBinaryOp(op) {
		return false, false, false
	}
	lhsNullable = semtypes.ContainsBasicType(lhsTy, semtypes.Nil)
	rhsNullable = semtypes.ContainsBasicType(rhsTy, semtypes.Nil)
	return lhsNullable, rhsNullable, lhsNullable || rhsNullable
}

// pinOperand create a copy of value before evaluating a later, potentially mutating operand.
func pinOperand(ctx context, effect expressionEffect, ty semtypes.SemType, pos bir.Location) expressionEffect {
	temp := ctx.addTempVar(ty)
	effect.block.Instructions = append(effect.block.Instructions, bir.NewMove(effect.result, temp, pos))
	return expressionEffect{result: temp, block: effect.block}
}

// nilTest emits a nil type test and returns its boolean result.
func nilTest(ctx context, bb *bir.BIRBasicBlock, operand *bir.BIROperand, pos bir.Location) *bir.BIROperand {
	result := ctx.addTempVar(semtypes.Boolean)
	bb.Instructions = append(bb.Instructions, bir.NewTypeTest(semtypes.Nil, result, operand, pos))
	return result
}

// nilLiftedBinaryExpression evaluates both operands in source order and branches around the operation when either is nil.
func nilLiftedBinaryExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangBinaryExpr, lhsNullable, rhsNullable bool) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	kind, ok := operatorKindToBinaryInstructionKind(expr.OpKind)
	if !ok {
		ctx.internalError(fmt.Sprintf("unexpected binary operator kind: %v", expr.OpKind), expr.GetPosition())
		return expressionEffect{}, false
	}
	lhsEffect, ok := handleActionOrExpression(ctx, curBB, expr.LhsExpr)
	if !ok {
		return lhsEffect, false
	}
	lhsEffect = pinOperand(ctx, lhsEffect, expr.LhsExpr.Type(), pos)
	rhsEffect, ok := handleActionOrExpression(ctx, lhsEffect.block, expr.RhsExpr)
	if !ok {
		return rhsEffect, false
	}
	curBB = rhsEffect.block

	var nilOperand *bir.BIROperand
	if lhsNullable {
		nilOperand = nilTest(ctx, curBB, lhsEffect.result, pos)
	}
	if rhsNullable {
		rhsNil := nilTest(ctx, curBB, rhsEffect.result, pos)
		if nilOperand == nil {
			nilOperand = rhsNil
		} else {
			anyNil := ctx.addTempVar(semtypes.Boolean)
			curBB.Instructions = append(curBB.Instructions, bir.NewBinaryOp(bir.InstructionKindOr, anyNil, nilOperand, rhsNil, pos))
			nilOperand = anyNil
		}
	}

	nilBB := ctx.function().addBB()
	opBB := ctx.function().addBB()
	doneBB := ctx.function().addBB()
	curBB.Terminator = bir.NewBranch(nilOperand, nilBB, opBB, pos)

	result := ctx.addTempVar(expr.Type())
	nilBB.Instructions = append(nilBB.Instructions, bir.NewConstantLoad(result, nil, pos))
	nilBB.Terminator = bir.NewGoto(doneBB, pos)
	opBB.Instructions = append(opBB.Instructions, bir.NewBinaryOp(kind, result, lhsEffect.result, rhsEffect.result, pos))
	opBB.Terminator = bir.NewGoto(doneBB, pos)
	return expressionEffect{result: result, block: doneBB}, true
}

func binaryExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangBinaryExpr) (expressionEffect, bool) {
	if lhsNullable, rhsNullable, lifted := nilLiftedOperands(expr.OpKind, expr.LhsExpr.Type(), expr.RhsExpr.Type()); lifted {
		return nilLiftedBinaryExpression(ctx, curBB, expr, lhsNullable, rhsNullable)
	}
	switch expr.OpKind {
	case model.OperatorKind_AND, model.OperatorKind_OR:
		return logicalExpression(ctx, curBB, expr)
	default:
		return binaryExpressionInner(ctx, curBB, expr.OpKind, expr.LhsExpr, expr.RhsExpr, expr.Type(), expr.GetPosition())
	}
}

func ternaryExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangTernaryExpr) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	resultOperand := ctx.addTempVar(expr.Type())

	conditionEffect, ok := handleActionOrExpression(ctx, curBB, expr.Condition)
	if !ok {
		return conditionEffect, false
	}
	thenBB := ctx.function().addBB()
	elseBB := ctx.function().addBB()
	doneBB := ctx.function().addBB()
	conditionEffect.block.Terminator = bir.NewBranch(conditionEffect.result, thenBB, elseBB, pos)

	thenEffect, ok := handleActionOrExpression(ctx, thenBB, expr.ThenExpr)
	if !ok {
		return thenEffect, false
	}
	thenEffect.block.Instructions = append(thenEffect.block.Instructions, bir.NewMove(thenEffect.result, resultOperand, pos))
	thenEffect.block.Terminator = bir.NewGoto(doneBB, pos)

	elseEffect, ok := handleActionOrExpression(ctx, elseBB, expr.ElseExpr)
	if !ok {
		return elseEffect, false
	}
	elseEffect.block.Instructions = append(elseEffect.block.Instructions, bir.NewMove(elseEffect.result, resultOperand, pos))
	elseEffect.block.Terminator = bir.NewGoto(doneBB, pos)

	return expressionEffect{
		result: resultOperand,
		block:  doneBB,
	}, true
}

func nilConditionalExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangNilConditionalExpr) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	resultOperand := ctx.addTempVar(expr.Type())

	lhsEffect, ok := handleActionOrExpression(ctx, curBB, expr.LhsExpr)
	if !ok {
		return lhsEffect, false
	}
	isNilOperand := ctx.addTempVar(semtypes.Boolean)
	lhsEffect.block.Instructions = append(lhsEffect.block.Instructions, bir.NewTypeTest(semtypes.Nil, isNilOperand, lhsEffect.result, pos))

	rhsBB := ctx.function().addBB()
	lhsBB := ctx.function().addBB()
	rhsEffect, ok := handleActionOrExpression(ctx, rhsBB, expr.RhsExpr)
	if !ok {
		return rhsEffect, false
	}
	doneBB := ctx.function().addBB()
	lhsEffect.block.Terminator = bir.NewBranch(isNilOperand, rhsBB, lhsBB, pos)

	rhsEffect.block.Instructions = append(rhsEffect.block.Instructions, bir.NewMove(rhsEffect.result, resultOperand, pos))
	rhsEffect.block.Terminator = bir.NewGoto(doneBB, pos)

	lhsBB.Instructions = append(lhsBB.Instructions, bir.NewMove(lhsEffect.result, resultOperand, pos))
	lhsBB.Terminator = bir.NewGoto(doneBB, pos)

	return expressionEffect{
		result: resultOperand,
		block:  doneBB,
	}, true
}

func checkedExpression(ctx context, curBB *bir.BIRBasicBlock, expr ast.BLangActionOrExpression, resultType semtypes.SemType, isPanic bool, exprPos diagnostics.Location) (expressionEffect, bool) {
	pos := ctx.function().loc(exprPos)
	resultOperand := ctx.addTempVar(resultType)
	innerEffect, ok := handleActionOrExpression(ctx, curBB, expr)
	if !ok {
		return innerEffect, false
	}

	isErrorOperand := ctx.addTempVar(semtypes.Boolean)
	typeTest := bir.NewTypeTest(semtypes.Error, isErrorOperand, innerEffect.result, pos)
	innerEffect.block.Instructions = append(innerEffect.block.Instructions, typeTest)

	errorBB := ctx.function().addBB()
	successBB := ctx.function().addBB()
	doneBB := ctx.function().addBB()
	innerEffect.block.Terminator = bir.NewBranch(isErrorOperand, errorBB, successBB, pos)

	if isPanic {
		panicOp := innerEffect.result
		if _, depth := functionRoot(ctx); depth > 0 {
			store, fromRoot := addFunctionTempVar(ctx, innerEffect.result.VariableDcl.GetType())
			errorBB.Instructions = append(errorBB.Instructions, bir.NewMove(innerEffect.result, store, pos))
			panicOp = fromRoot
		}
		errorBB = unwindFunction(ctx, errorBB, pos)
		errorBB.Terminator = bir.NewPanic(panicOp, pos)
	} else {
		errorBB.Instructions = append(errorBB.Instructions, bir.NewMove(innerEffect.result, retVar(ctx), pos))
		errorBB = unwindFunction(ctx, errorBB, pos)
		errorBB.Terminator = bir.NewReturn(pos)
	}

	successBB.Instructions = append(successBB.Instructions, bir.NewMove(innerEffect.result, resultOperand, pos))
	successBB.Terminator = bir.NewGoto(doneBB, pos)
	return expressionEffect{result: resultOperand, block: doneBB}, true
}

func logicalExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangBinaryExpr) (expressionEffect, bool) {
	pos := ctx.function().loc(expr.GetPosition())
	resultOperand := ctx.addTempVar(expr.Type())

	lhsEffect, ok := handleActionOrExpression(ctx, curBB, expr.LhsExpr)
	if !ok {
		return lhsEffect, false
	}
	curBB = lhsEffect.block
	curBB.Instructions = append(curBB.Instructions, bir.NewMove(lhsEffect.result, resultOperand, pos))

	evalRhsBB := ctx.function().addBB()
	doneBB := ctx.function().addBB()
	if expr.OpKind == model.OperatorKind_AND {
		curBB.Terminator = bir.NewBranch(lhsEffect.result, evalRhsBB, doneBB, pos)
	} else {
		curBB.Terminator = bir.NewBranch(lhsEffect.result, doneBB, evalRhsBB, pos)
	}

	rhsEffect, ok := handleActionOrExpression(ctx, evalRhsBB, expr.RhsExpr)
	if !ok {
		return rhsEffect, false
	}
	rhsEffect.block.Instructions = append(rhsEffect.block.Instructions, bir.NewMove(rhsEffect.result, resultOperand, pos))
	rhsEffect.block.Terminator = bir.NewGoto(doneBB, pos)

	return expressionEffect{
		result: resultOperand,
		block:  doneBB,
	}, true
}

func simpleVariableReference(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangVarRef) (expressionEffect, bool) {
	varName := expr.VariableName.GetValue()
	symRef := ctx.unnarrowedSymbol(expr.Symbol())

	if operand, crossedFunction, ok := lookupVar(ctx, symRef); ok {
		ctx.function().isClosure = ctx.function().isClosure || crossedFunction
		return expressionEffect{
			result: operand,
			block:  curBB,
		}, true
	}

	// Try function lookup
	sym := ctx.getSymbol(symRef)
	if sym.Kind() == model.SymbolKindType {
		resultOperand := ctx.addTempVar(expr.Type())

		constraint := ctx.symbolType(symRef)
		td := values.NewTypeDescWithFieldAnnotations(ctx.typeEnv(), constraint, ctx.compilerContext().SymbolAnnotationValues(symRef), ctx.compilerContext().RecordFieldAnnotationValues(symRef))

		curBB.Instructions = append(curBB.Instructions, bir.NewConstantLoad(resultOperand, td, ctx.function().loc(expr.GetPosition())))
		return expressionEffect{
			result: resultOperand,
			block:  curBB,
		}, true
	}
	if sym.Kind() == model.SymbolKindFunction {
		funcType := ctx.symbolType(symRef)
		lookupKey := buildFunctionLookupKeyFromSymbol(ctx.function().pkgCtx, symRef)
		resultOperand := ctx.addTempVar(funcType)
		fpLoad := bir.NewFPLoad(lookupKey, funcType, resultOperand, ctx.function().loc(expr.GetPosition()))
		curBB.Instructions = append(curBB.Instructions, fpLoad)
		return expressionEffect{
			result: resultOperand,
			block:  curBB,
		}, true
	}
	if sym.Kind() == model.SymbolKindConstant {
		ctx.internalError("constant reference was not inlined during desugar", expr.GetPosition())
		return expressionEffect{}, false
	}

	// Global variable reference
	pkgId := packageIDFromIdentifier(ctx.compilerContext(), ctx.symbolPackage(symRef))
	gv := &bir.BIRGlobalVariableDcl{}
	gv.Name = model.Name(varName)
	gv.PkgID = pkgId
	gv.GlobalVarLookupKey = buildGlobalVarLookupKey(pkgId, gv.Name)
	return expressionEffect{
		result: &bir.BIROperand{VariableDcl: gv},
		block:  curBB,
	}, true
}

func trapExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangTrapExpr) (expressionEffect, bool) {
	resultOperand := ctx.addTempVar(expr.Type())

	trapStartBB := ctx.function().addBB()
	curBB.Terminator = bir.NewGoto(trapStartBB, ctx.function().loc(expr.GetPosition()))

	innerEffect, ok := handleActionOrExpression(ctx, trapStartBB, expr.Expr)
	if !ok {
		return innerEffect, false
	}
	trapEndBB := innerEffect.block

	mov := bir.NewMove(innerEffect.result, resultOperand, ctx.function().loc(expr.GetPosition()))
	trapEndBB.Instructions = append(trapEndBB.Instructions, mov)

	// Operand lowering can allocate blocks after its returned join block, so capture the
	// allocation frontier before afterTrapBB is added and include every operand block.
	regionEnd := ctx.function().lastBBNumber()
	afterTrapBB := ctx.function().addBB()
	trapEndBB.Terminator = bir.NewGoto(afterTrapBB, ctx.function().loc(expr.GetPosition()))

	fn := ctx.function()
	fn.errorEntries = append(fn.errorEntries, bir.BIRErrorEntry{
		Start:   trapStartBB.Number,
		End:     regionEnd,
		Target:  afterTrapBB.Number,
		ErrorOp: resultOperand,
	})

	return expressionEffect{
		result: resultOperand,
		block:  afterTrapBB,
	}, true
}

func transformClassDefinition(
	ctx *packageContext, class *ast.BLangClassDefinition, parent compilerctx.TraceSpan) *bir.BIRClassDef {
	className := class.GetName().GetValue()
	span := parent.StartChild("Class", className)
	defer span.End()
	classLookupKey := buildLookupKey(ctx.CompilerContext.SymbolPackage(class.Symbol()), ctx.CompilerContext.SymbolName(class.Symbol()))
	methodLookupKey := func(methodName string, symRef model.SymbolRef) string {
		return buildLookupKey(ctx.CompilerContext.SymbolPackage(symRef), className+"."+ctx.CompilerContext.SymbolName(symRef))
	}
	resourceNames := func(rm *ast.BLangResourceMethod, memberName string) (model.Name, string) {
		name := className + "." + memberName
		return model.Name(name), buildLookupKey(ctx.CompilerContext.SymbolPackage(rm.Symbol()), name)
	}
	birClassDef := transformClassBody(ctx, class.Scope(), classLookupKey, model.Name(className), class.Fields, class.InitFunction, class.Methods, class.ResourceMethods, methodLookupKey, resourceNames, class.GetPosition(), span)
	if birClassDef == nil {
		return nil
	}
	birClassDef.Annotations = ctx.CompilerContext.SymbolAnnotationValues(class.Symbol())
	birClassDef.IsReadonly = class.IsReadonly()
	return birClassDef
}

func transformService(
	ctx *packageContext, svc *ast.BLangService, idx int, parent compilerctx.TraceSpan) *bir.BIRClassDef {
	className := fmt.Sprintf("$service$%d", idx)
	span := parent.StartChild("Service", className)
	defer span.End()
	pkg := model.PackageIdentifierFromID(ctx.packageID)
	classLookupKey := buildLookupKey(pkg, className)
	ctx.serviceClassKeys[svc] = classLookupKey
	methodLookupKey := func(methodName string, _ model.SymbolRef) string {
		return buildLookupKey(pkg, className+"."+methodName)
	}
	resourceNames := func(_ *ast.BLangResourceMethod, memberName string) (model.Name, string) {
		return model.Name(memberName), buildLookupKey(pkg, className+"."+memberName)
	}
	birClassDef := transformClassBody(ctx, svc.Scope(), classLookupKey, model.Name(className), svc.Fields, svc.InitFunction, svc.Methods, svc.ResourceMethods, methodLookupKey, resourceNames, svc.GetPosition(), span)
	if birClassDef == nil {
		return nil
	}
	birClassDef.Annotations = ctx.CompilerContext.SymbolAnnotationValues(svc.Symbol())
	return birClassDef
}

func transformClassBody(
	ctx *packageContext,
	classScope model.Scope,
	classLookupKey string,
	className model.Name,
	fields []*ast.BLangVariable,
	initFn *ast.BLangFunction,
	methods map[string]*ast.BLangFunction,
	resourceMethods []*ast.BLangResourceMethod,
	methodLookupKey func(string, model.SymbolRef) string,
	resourceNames func(rm *ast.BLangResourceMethod, memberName string) (model.Name, string),
	pos diagnostics.Location,
	parent compilerctx.TraceSpan,
) *bir.BIRClassDef {
	selfRef, ok := classScope.GetSymbol("self")
	if !ok {
		ctx.CompilerContext.InternalError("self symbol not found in class scope", pos)
		return nil
	}

	birClassDef := &bir.BIRClassDef{
		Name:        className,
		LookupKey:   classLookupKey,
		Annotations: values.NewAnnotationValues(),
		VTable:      make(map[string]*bir.BIRFunction),
		RTable:      make(map[string][]bir.BIRResourceMethod),
	}

	for _, field := range fields {
		birClassDef.Fields = append(birClassDef.Fields, bir.ObjectField{
			Name: field.GetName().GetValue(),
			Ty:   ctx.CompilerContext.SymbolType(field.Symbol()),
		})
	}

	initSpan := parent.StartChild("Init Function", "init")
	initFunc := transformFunctionInner(newFunctionRoot(ctx, nil), initFn, &selfRef)
	initSpan.End()
	if initFunc == nil {
		return nil
	}
	initFunc.FunctionLookupKey = methodLookupKey("init", initFn.Symbol())
	birClassDef.VTable["init"] = initFunc

	for methodName, method := range methods {
		fn := transformMethod(ctx, method, methodName, &selfRef, parent)
		if fn == nil {
			return nil
		}
		fn.FunctionLookupKey = methodLookupKey(methodName, method.Symbol())
		birClassDef.VTable[methodName] = fn
	}

	for _, rm := range resourceMethods {
		memberName := resourceMemberName(ctx.CompilerContext, rm.Symbol())
		name, lookupKey := resourceNames(rm, memberName)
		fn := transformResourceMethod(ctx, rm, name, lookupKey, &selfRef, parent)
		if fn == nil {
			return nil
		}
		methodName := rm.GetName().GetValue()
		entry := buildResourceMethodEntry(rm, memberName, fn)
		birClassDef.RTable[methodName] = append(birClassDef.RTable[methodName], entry)
	}

	return birClassDef
}

func transformMethod(
	ctx *packageContext,
	method *ast.BLangFunction,
	methodName string,
	selfSymbolRef *model.SymbolRef,
	parent compilerctx.TraceSpan,
) *bir.BIRFunction {
	span := parent.StartChild("Method", methodName)
	defer span.End()
	if method.IsNative() {
		return transformNativeFunction(newFunctionRoot(ctx, nil), method, selfSymbolRef)
	}
	return transformFunctionInner(newFunctionRoot(ctx, nil), method, selfSymbolRef)
}

// resourceMemberName returns the object member name of a resource method (semtypes.ResourceMemberName).
func resourceMemberName(cx *compilerctx.CompilerContext, rm model.SymbolRef) string {
	return cx.GetSymbol(rm).(model.ResourceMethodSymbol).CanonicalName()
}

// transformResourceMethod generates the BIR function of a resource method, named name and looked up by
// lookupKey.
func transformResourceMethod(
	ctx *packageContext,
	rm *ast.BLangResourceMethod,
	name model.Name,
	lookupKey string,
	selfSymbolRef *model.SymbolRef,
	parent compilerctx.TraceSpan,
) *bir.BIRFunction {
	span := parent.StartChild("Resource Method", rm.GetName().GetValue())
	defer span.End()
	if rm.IsNative() {
		return transformNativeResourceMethod(newFunctionRoot(ctx, nil), rm, name, lookupKey, selfSymbolRef)
	}
	return transformResourceMethodInner(newFunctionRoot(ctx, nil), rm, name, lookupKey, selfSymbolRef)
}

func buildResourceMethodEntry(rm *ast.BLangResourceMethod, memberName string, fn *bir.BIRFunction) bir.BIRResourceMethod {
	var pathSegments []bir.ResourcePathSegmentDef
	restTy := semtypes.Never
	for i := range rm.ResourcePath {
		seg := &rm.ResourcePath[i]
		segTy := resourcePathSegmentType(seg)
		if seg.Kind == ast.ResourcePathSegmentParamRest {
			restTy = segTy
		} else {
			pathSegments = append(pathSegments, bir.ResourcePathSegmentDef{Ty: segTy})
		}
	}
	return bir.BIRResourceMethod{
		MemberName:    memberName,
		PathSegments:  pathSegments,
		RestSegmentTy: restTy,
		Fn:            fn,
	}
}

func resourcePathSegmentType(seg *ast.BLangResourcePathSegment) semtypes.SemType {
	if seg.Kind == ast.ResourcePathSegmentName {
		return semtypes.StringConst(seg.Name)
	}
	return seg.ParamType.Type()
}

func transformResourceMethodInner(root *blockContext, rm *ast.BLangResourceMethod, name model.Name, lookupKey string, selfSymbolRef *model.SymbolRef) *bir.BIRFunction {
	birFunc := transformResourceMethodSignature(root, rm, name, lookupKey, selfSymbolRef)
	return generateFunctionBody(root, birFunc, rm.Body, "resource function body", rm.GetPosition())
}

func transformNativeResourceMethod(root *blockContext, rm *ast.BLangResourceMethod, name model.Name, lookupKey string, selfSymbolRef *model.SymbolRef) *bir.BIRFunction {
	if _, ok := root.fn.pkgCtx.CompilerContext.GetSymbol(rm.Symbol()).(model.DependentlyTypedFunctionSymbol); ok {
		return &bir.BIRFunction{
			Pos:               root.fn.loc(rm.GetPosition()),
			Name:              name,
			OriginalName:      model.Name(rm.GetName().GetValue()),
			Flags:             rm.Flags(),
			FunctionLookupKey: lookupKey,
		}
	}
	birFunc := transformResourceMethodSignature(root, rm, name, lookupKey, selfSymbolRef)
	setFunctionLocals(root, birFunc)
	return birFunc
}

func transformResourceMethodSignature(root *blockContext, rm *ast.BLangResourceMethod, name model.Name, lookupKey string, selfSymbolRef *model.SymbolRef) *bir.BIRFunction {
	symRef := rm.Symbol()
	ctx := root.fn.pkgCtx
	birFunc := &bir.BIRFunction{}
	birFunc.Pos = root.fn.loc(rm.GetPosition())
	birFunc.Name = name
	birFunc.OriginalName = name
	birFunc.Flags = rm.Flags()
	birFunc.FunctionLookupKey = lookupKey
	funcSym := ctx.CompilerContext.GetSymbol(symRef).(model.FunctionSymbol)
	retOp := root.addLocalVarInner(model.Name("%0"), funcSym.TypedSignature().ReturnType)
	root.fn.retVarDcl = retOp.VariableDcl.(*bir.BIRLocalVariableDcl)
	if selfSymbolRef != nil {
		root.addLocalVar(model.Name("self"), ctx.CompilerContext.SymbolType(*selfSymbolRef), *selfSymbolRef)
	}
	var requiredParams []bir.BIRParameter
	for i := range rm.ResourcePath {
		seg := &rm.ResourcePath[i]
		if seg.Kind == ast.ResourcePathSegmentName || seg.Name == "" {
			continue
		}
		name := seg.Name
		ref, ok := rm.Scope().GetSymbol(name)
		if !ok {
			continue
		}
		root.addLocalVar(model.Name(name), ctx.CompilerContext.SymbolType(ref), ref)
		requiredParams = append(requiredParams, bir.BIRParameter{
			Name:        model.Name(name),
			Annotations: ctx.CompilerContext.SymbolAnnotationValues(ref),
		})
	}
	for i := range rm.RequiredParams {
		param := &rm.RequiredParams[i]
		root.addLocalVar(model.Name(param.GetName().GetValue()), ctx.CompilerContext.SymbolType(param.Symbol()), param.Symbol())
		requiredParams = append(requiredParams, bir.BIRParameter{
			Name:        model.Name(param.GetName().GetValue()),
			Flags:       param.Flags(),
			Annotations: ctx.CompilerContext.SymbolAnnotationValues(param.Symbol()),
		})
	}
	if rm.RestParam != nil {
		restParam := rm.RestParam
		ty := ctx.CompilerContext.SymbolType(restParam.Symbol())
		root.addLocalVar(model.Name(restParam.GetName().GetValue()), ty, restParam.Symbol())
		birFunc.RestParams = &bir.BIRParameter{
			Name:        model.Name(restParam.GetName().GetValue()),
			Flags:       restParam.Flags(),
			Annotations: ctx.CompilerContext.SymbolAnnotationValues(restParam.Symbol()),
		}
	}
	birFunc.RequiredParams = requiredParams
	return birFunc
}

func newExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangNewExpression) (expressionEffect, bool) {
	if semtypes.IsSubtypeSimple(expr.Type(), semtypes.Stream) {
		return newStreamExpression(ctx, curBB, expr)
	}
	classSymbol := expr.ClassSymbol
	className := ctx.symbolName(classSymbol)
	classLookupKey := buildLookupKey(ctx.symbolPackage(classSymbol), className)
	objectTy := semtypes.Diff(expr.Type(), semtypes.Error)
	return emitObjectInit(ctx, curBB, classLookupKey, objectTy, expr.Type(), expr.ArgsExprs, expr.GetPosition())
}

func serviceInitExpression(ctx context, curBB *bir.BIRBasicBlock, expr *desugar.BLangServiceInit) (expressionEffect, bool) {
	classLookupKey, ok := ctx.function().pkgCtx.serviceClassKeys[expr.Service]
	if !ok {
		// We should have set this when going over the service decl at the begining
		ctx.internalError("service class not registered", expr.GetPosition())
		return expressionEffect{}, false
	}
	objectTy := semtypes.Diff(expr.Type(), semtypes.Error)
	return emitObjectInit(ctx, curBB, classLookupKey, objectTy, expr.Type(), nil, expr.GetPosition())
}

func emitObjectInit(ctx context, curBB *bir.BIRBasicBlock, classLookupKey string, objectTy semtypes.SemType, resultTy semtypes.SemType, argExprs []ast.BLangExpression, pos diagnostics.Location) (expressionEffect, bool) {
	object := ctx.addTempVar(objectTy)
	newObj := bir.NewObjectConstructor(classLookupKey, object, ctx.function().loc(pos))
	curBB.Instructions = append(curBB.Instructions, newObj)

	var args []bir.BIROperand
	args = append(args, *object)
	for _, arg := range argExprs {
		argEffect, ok := handleActionOrExpression(ctx, curBB, arg)
		if !ok {
			return argEffect, false
		}
		curBB = argEffect.block
		args = append(args, *argEffect.result)
	}

	initMethodLookupKey := classLookupKey + ".init"
	initResult := ctx.addTempVar(semtypes.Union(semtypes.Nil, semtypes.Error))
	initDoneBB := ctx.function().addBB()
	callSite := bir.CallSite{Kind: bir.CallKindMethod, Args: args, Receiver: &args[0], Name: model.Name("init")}
	call := bir.NewCall(callSite, initDoneBB, initResult, ctx.function().loc(pos))
	call.CachedMethodLookupKey = initMethodLookupKey
	curBB.Terminator = call

	result := ctx.addTempVar(resultTy)
	isInitResultNil := ctx.addTempVar(semtypes.Boolean)
	nilCheck := bir.NewTypeTest(semtypes.Nil, isInitResultNil, initResult, ctx.function().loc(pos))
	initDoneBB.Instructions = append(initDoneBB.Instructions, nilCheck)

	assignObjectBB := ctx.function().addBB()
	assignErrorBB := ctx.function().addBB()
	thenBB := ctx.function().addBB()
	initDoneBB.Terminator = bir.NewBranch(isInitResultNil, assignObjectBB, assignErrorBB, ctx.function().loc(pos))

	assignObjectBB.Instructions = append(assignObjectBB.Instructions, bir.NewMove(object, result, ctx.function().loc(pos)))
	assignObjectBB.Terminator = bir.NewGoto(thenBB, ctx.function().loc(pos))

	assignErrorBB.Instructions = append(assignErrorBB.Instructions, bir.NewMove(initResult, result, ctx.function().loc(pos)))
	assignErrorBB.Terminator = bir.NewGoto(thenBB, ctx.function().loc(pos))

	return expressionEffect{
		result: result,
		block:  thenBB,
	}, true
}

func streamMethodCall(ctx context, curBB *bir.BIRBasicBlock, callable callable) (expressionEffect, bool) {
	recvEffect, ok := handleActionOrExpression(ctx, curBB, callable.Receiver())
	if !ok {
		return recvEffect, false
	}
	curBB = recvEffect.block
	result := ctx.addTempVar(callable.Type())
	pos := ctx.function().loc(callable.GetPosition())
	switch callable.GetName().GetValue() {
	case "next":
		curBB.Instructions = append(curBB.Instructions, bir.NewStreamNext(result, recvEffect.result, pos))
	case "close":
		curBB.Instructions = append(curBB.Instructions, bir.NewStreamClose(result, recvEffect.result, pos))
	default:
		ctx.internalError("unexpected stream method: "+callable.GetName().GetValue(), callable.GetPosition())
		return expressionEffect{}, false
	}
	return expressionEffect{result: result, block: curBB}, true
}

func newStreamExpression(ctx context, curBB *bir.BIRBasicBlock, expr *ast.BLangNewExpression) (expressionEffect, bool) {
	argEffect, ok := handleActionOrExpression(ctx, curBB, expr.ArgsExprs[0])
	if !ok {
		return argEffect, false
	}
	curBB = argEffect.block
	result := ctx.addTempVar(expr.Type())
	instr := bir.NewStreamConstructor(expr.Type(), result, argEffect.result, ctx.function().loc(expr.GetPosition()))
	curBB.Instructions = append(curBB.Instructions, instr)
	return expressionEffect{result: result, block: curBB}, true
}
