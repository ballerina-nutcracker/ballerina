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
	"sort"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
	"github.com/ballerina-nutcracker/ballerina/values"
)

type invocable interface {
	ast.Invocable
	SetReceiver(ast.BLangExpression)
	SetCallArgs([]ast.BLangExpression)
}

func walkExpression(cx *functionContext, node ast.BLangActionOrExpression) ast.BLangActionOrExpression {
	lowered := walkExpressionInner(cx, node)
	if len(lowered.initStmts) == 0 {
		return lowered.replacementNode
	}
	// Enclose setup statements at the expression boundary so they retain the
	// expression's lazy evaluation, loop, and trap semantics.
	return createExpressionThunk(lowered)
}

func walkExpressionInner(cx *functionContext, node ast.BLangActionOrExpression) desugaredNode[ast.BLangActionOrExpression] {
	switch expr := node.(type) {
	case *ast.BLangBinaryExpr:
		return walkBinaryExpr(cx, expr)
	case *ast.BLangTernaryExpr:
		return walkTernaryExpr(cx, expr)
	case *ast.BLangUnaryExpr:
		return walkUnaryExpr(cx, expr)
	case *ast.BLangNilConditionalExpr:
		return walkNilConditionalExpr(cx, expr)
	case *ast.BLangGroupExpr:
		return walkGroupExpr(cx, expr)
	case *ast.BLangIndexBasedAccess:
		return walkIndexBasedAccess(cx, expr)
	case *ast.BLangFieldBaseAccess:
		return walkFieldBaseAccess(cx, expr)
	case *ast.BLangInvocation:
		return walkInvocation(cx, expr)
	case *ast.BLangListConstructorExpr:
		return walkListConstructorExpr(cx, expr)
	case *ast.BLangMappingConstructorExpr:
		return walkMappingConstructorExpr(cx, expr)
	case *ast.BLangTableConstructorExpr:
		for _, row := range expr.Rows {
			walkMappingConstructorExpr(cx, row)
		}
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangErrorConstructorExpr:
		return walkErrorConstructorExpr(cx, expr)
	case *ast.BLangCheckedExpr:
		return walkCheckedExpr(cx, expr)
	case *ast.BLangCheckPanickedExpr:
		return walkCheckPanickedExpr(cx, expr)
	case *ast.BLangTrapExpr:
		return walkTrapExpr(cx, expr)
	case *ast.BLangLambdaFunction:
		return walkLambdaFunction(cx, expr)
	case *ast.BLangTypeConversionExpr:
		return walkTypeConversionExpr(cx, expr)
	case *ast.BLangTypeTestExpr:
		return walkTypeTestExpr(cx, expr)
	case *ast.BLangAnnotAccessExpr:
		return walkAnnotAccessExpr(cx, expr)
	case *ast.BLangArrowFunction:
		return walkArrowFunction(cx, expr)
	case *ast.BLangQueryExpr:
		return walkQueryExpr(cx, expr)
	case *ast.BLangTypedescExpr:
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangLiteral:
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangNumericLiteral:
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangVarRef:
		if replacement := rewriteReference(cx, expr); replacement != nil {
			return desugaredNode[ast.BLangActionOrExpression]{replacementNode: replacement}
		}
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangConstRef:
		if replacement := rewriteReference(cx, &expr.BLangVarRef); replacement != nil {
			return desugaredNode[ast.BLangActionOrExpression]{replacementNode: replacement}
		}
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangNewExpression:
		return walkNewExpression(cx, expr)
	case *BLangServiceInit, *BLangExpressionThunk:
		// Desugar-introduced nodes; nothing to rewrite further.
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangNamedArgsExpression:
		result := walkExpression(cx, expr.Expr)
		expr.Expr = result.(ast.BLangExpression)
		return desugaredNode[ast.BLangActionOrExpression]{
			replacementNode: expr,
		}
	case *ast.BLangRemoteMethodCallAction:
		return walkInvocation(cx, expr)
	case *ast.BLangClientResourceAccessAction:
		return walkClientResourceAccessAction(cx, expr)
	case *ast.BLangStartAction:
		return walkStartAction(cx, expr)
	case *ast.BLangSingleWaitAction:
		expr.FutureExpr = walkExpression(cx, expr.FutureExpr).(ast.BLangExpression)
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangAlternateWaitAction:
		for i, futureExpr := range expr.FutureExprs {
			expr.FutureExprs[i] = walkExpression(cx, futureExpr).(ast.BLangExpression)
		}
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangMultipleWaitAction:
		for i, futureExpr := range expr.FutureExprs {
			expr.FutureExprs[i] = walkExpression(cx, futureExpr).(ast.BLangExpression)
		}
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangWildCardBindingPattern:
		// Wildcard binding pattern can appear in variable references (e.g., _ = expr)
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangXMLSequenceLiteral:
		for i, child := range expr.Children {
			r := walkExpression(cx, child)
			expr.Children[i] = r.(ast.BLangExpression)
		}
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangXMLElementLiteral:
		for i := range expr.Attrs {
			if expr.Attrs[i].Value != nil {
				r := walkExpression(cx, expr.Attrs[i].Value)
				expr.Attrs[i].Value = r.(ast.BLangExpression)
			}
		}
		if expr.Content != nil {
			r := walkExpression(cx, expr.Content)
			expr.Content = r.(ast.BLangExpression)
		}
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangXMLPILiteral, *ast.BLangXMLCommentLiteral, *ast.BLangXMLTextLiteral:
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	case *ast.BLangTemplateExpr:
		return walkTemplateExpr(cx, expr)
	case *ast.BLangXMLTemplateExpr:
		return walkXMLTemplateExpr(cx, expr)
	case *ast.BLangXMLFilterExpression:
		return walkXMLFilterExpression(cx, expr)
	case *ast.BLangXMLStepExpression:
		if expr.LoweredExpression == nil {
			cx.internalError("XML step expression has no lowering", expr.GetPosition())
			return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
		}
		return walkExpressionInner(cx, expr.LoweredExpression)
	case *ast.BLangAlternateWorkerReceive,
		*ast.BLangBadExprOrAction,
		*ast.BLangCommitExpr,
		*ast.BLangDefaultArg,
		*ast.BLangInferredTypedescDefault,
		*ast.BLangRequiredDefaultValueExpr,
		*ast.BLangConfigurableDefaultExpr,
		*ast.BLangWorkerReceive,
		*ast.AbstractExpression:
		cx.internalError(fmt.Sprintf("unexpected expression type: %T", node), node.GetPosition())
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: node}
	}
	panic("unreachable: unhandled expression in desugar") //nolint:forbidigo // Every supported and rejected expression variant is handled above.
}

func createExpressionThunk(lowered desugaredNode[ast.BLangActionOrExpression]) *BLangExpressionThunk {
	pos := lowered.replacementNode.GetPosition()
	thunk := &BLangExpressionThunk{InitStmts: lowered.initStmts, Expr: lowered.replacementNode}
	thunk.Ty = lowered.replacementNode.Type()
	thunk.SetPosition(pos)
	return thunk
}

func walkTernaryExpr(cx *functionContext, expr *ast.BLangTernaryExpr) desugaredNode[ast.BLangActionOrExpression] {
	expr.Condition = walkExpression(cx, expr.Condition).(ast.BLangExpression)
	expr.ThenExpr = walkExpression(cx, expr.ThenExpr).(ast.BLangExpression)
	expr.ElseExpr = walkExpression(cx, expr.ElseExpr).(ast.BLangExpression)
	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkBinaryExpr(cx *functionContext, expr *ast.BLangBinaryExpr) desugaredNode[ast.BLangActionOrExpression] {
	if expr.LhsExpr != nil {
		result := walkExpression(cx, expr.LhsExpr)
		expr.LhsExpr = result.(ast.BLangExpression)
	}

	if expr.RhsExpr != nil {
		result := walkExpression(cx, expr.RhsExpr)
		expr.RhsExpr = result.(ast.BLangExpression)
	}
	if isRangeExpr(expr) {
		// A range used as the collection of a foreach is lowered to a counting
		// loop before it reaches here; any other range is a value.
		closed := expr.GetOperatorKind() == model.OperatorKind_CLOSED_RANGE
		inv := createLangInternalInvocation(cx, "createIntRange", expr.Ty,
			[]ast.BLangExpression{expr.LhsExpr, expr.RhsExpr, createBoolLiteral(closed, expr.GetPosition())}, expr.GetPosition())
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: inv}
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkUnaryExpr(cx *functionContext, expr *ast.BLangUnaryExpr) desugaredNode[ast.BLangActionOrExpression] {

	if expr.Expr != nil {
		result := walkExpression(cx, expr.Expr)
		expr.Expr = result.(ast.BLangExpression)
	}

	// Unary + is identity — desugar to just the operand (BIR gen doesn't handle unary +)
	if expr.Operator == model.OperatorKind_ADD {
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr.Expr}
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkNilConditionalExpr(cx *functionContext, expr *ast.BLangNilConditionalExpr) desugaredNode[ast.BLangActionOrExpression] {

	if expr.LhsExpr != nil {
		result := walkExpression(cx, expr.LhsExpr)
		expr.LhsExpr = result.(ast.BLangExpression)
	}

	if expr.RhsExpr != nil {
		result := walkExpression(cx, expr.RhsExpr)
		expr.RhsExpr = result.(ast.BLangExpression)
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkGroupExpr(cx *functionContext, expr *ast.BLangGroupExpr) desugaredNode[ast.BLangActionOrExpression] {

	if expr.Expression != nil {
		result := walkExpression(cx, expr.Expression)
		expr.Expression = result.(ast.BLangExpression)
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkIndexBasedAccess(cx *functionContext, expr *ast.BLangIndexBasedAccess) desugaredNode[ast.BLangActionOrExpression] {

	if expr.Expr != nil {
		result := walkExpression(cx, expr.Expr)
		expr.Expr = result.(ast.BLangExpression)
	}

	if expr.IndexExpr != nil {
		result := walkExpression(cx, expr.IndexExpr)
		expr.IndexExpr = result.(ast.BLangExpression)
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkFieldBaseAccess(cx *functionContext, expr *ast.BLangFieldBaseAccess) desugaredNode[ast.BLangActionOrExpression] {
	if expr.IsLax() {
		return walkLaxFieldBaseAccess(cx, expr)
	}

	if expr.Expr != nil {
		result := walkExpression(cx, expr.Expr)
		expr.Expr = result.(ast.BLangExpression)
	}

	// A member that may be a method evaluates to a function value bound to the
	// receiver, not to a field read, so it stays a field access.
	if expr.IsOptionalAccess() || IsMethodValueAccess(cx.typeCtx(), expr) {
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
	}

	indexAccess := createFieldIndexAccess(expr.Expr, expr.FieldName(expr.Expr.Type()), expr.Type(), expr.GetPosition())

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: indexAccess}
}

func walkLaxFieldBaseAccess(cx *functionContext, expr *ast.BLangFieldBaseAccess) desugaredNode[ast.BLangActionOrExpression] {
	var initStmts []ast.StatementNode
	pos := expr.GetPosition()
	resultTy := expr.Type()
	memberTy := semtypes.Diff(resultTy, semtypes.Error)
	baseTy := expr.Expr.Type()

	receiver := walkExpression(cx, expr.Expr).(ast.BLangExpression)
	receiverName, receiverSymbol, initStmts := createOperandTempVar(cx, baseTy, receiver, pos, initStmts)

	var resultInit ast.BLangExpression
	if expr.IsOptionalAccess() {
		resultInit = createNilLiteral(pos)
	} else {
		resultInit = createErrorWithMessage("lax field access failed", pos)
	}
	resultName, resultSymbol, initStmts := createOperandTempVar(cx, resultTy, resultInit, pos, initStmts)

	receiverTest := func(ty semtypes.SemType, negated bool) *ast.BLangTypeTestExpr {
		ref := createVarRef(receiverName, receiverSymbol, baseTy)
		setPositionIfMissing(ref, pos)
		test := ast.NewBLangTypeTestExpr(pos, ref, ast.TypeData{Type: ty}, negated)
		test.Ty = semtypes.Boolean
		setPositionIfMissing(test, pos)
		return test
	}
	assignReceiver := func(ty semtypes.SemType) *ast.BLangAssignment {
		ref := createVarRef(receiverName, receiverSymbol, ty)
		setPositionIfMissing(ref, pos)
		return createResultAssignment(resultName, resultSymbol, resultTy, ref, pos)
	}
	assignError := func(message string) *ast.BLangAssignment {
		return createResultAssignment(resultName, resultSymbol, resultTy, createErrorWithMessage(message, pos), pos)
	}
	block := func(stmts ...ast.StatementNode) ast.BLangBlockStmt {
		body := ast.BLangBlockStmt{Stmts: stmts}
		setPositionIfMissing(&body, pos)
		return body
	}
	newIf := func(test ast.BLangExpression, body ast.BLangBlockStmt, elseStmt ast.StatementNode) *ast.BLangIf {
		stmt := &ast.BLangIf{Expr: test, Body: body, ElseStmt: elseStmt}
		stmt.SetScope(cx.currentScope())
		setPositionIfMissing(stmt, pos)
		return stmt
	}

	mappingTy := semtypes.Intersect(baseTy, semtypes.Mapping)
	mapRef := createVarRef(receiverName, receiverSymbol, mappingTy)
	setPositionIfMissing(mapRef, pos)
	keyExpr := createStringLiteral(expr.FieldName(baseTy), pos)
	getInvocation := createLangMapGetInvocation(cx, mapRef, keyExpr, memberTy, pos)
	lookupTy := semtypes.Union(memberTy, semtypes.Error)
	trapExpr := &ast.BLangTrapExpr{Expr: getInvocation}
	trapExpr.Ty = lookupTy
	setPositionIfMissing(trapExpr, pos)
	lookupName, lookupSymbol, lookupStmts := createOperandTempVar(cx, lookupTy, trapExpr, pos, nil)

	lookupErrorRef := createVarRef(lookupName, lookupSymbol, semtypes.Error)
	setPositionIfMissing(lookupErrorRef, pos)
	lookupErrorAssign := createResultAssignment(resultName, resultSymbol, resultTy, lookupErrorRef, pos)
	lookupValueRef := createVarRef(lookupName, lookupSymbol, memberTy)
	setPositionIfMissing(lookupValueRef, pos)
	lookupValueAssign := createResultAssignment(resultName, resultSymbol, resultTy, lookupValueRef, pos)
	lookupTestRef := createVarRef(lookupName, lookupSymbol, lookupTy)
	setPositionIfMissing(lookupTestRef, pos)
	lookupMemberTest := ast.NewBLangTypeTestExpr(pos, lookupTestRef, ast.TypeData{Type: memberTy}, false)
	lookupMemberTest.Ty = semtypes.Boolean
	setPositionIfMissing(lookupMemberTest, pos)
	invalidMemberBody := block(assignError("invalid lax field member"))
	memberIf := newIf(lookupMemberTest, block(lookupValueAssign), &invalidMemberBody)

	lookupErrorTest := createErrorTypeTest(lookupName, lookupSymbol, lookupTy, pos)
	var lookupErrorBody ast.BLangBlockStmt
	if expr.IsOptionalAccess() {
		lookupErrorBody = block()
	} else {
		lookupErrorBody = block(lookupErrorAssign)
	}
	lookupIf := newIf(lookupErrorTest, lookupErrorBody, memberIf)
	mappingBody := block(append(lookupStmts, lookupIf)...)

	notMappingIf := newIf(receiverTest(semtypes.Mapping, true), block(assignError("lax field access receiver is not a mapping")), &mappingBody)
	errorIf := newIf(receiverTest(semtypes.Error, false), block(assignReceiver(semtypes.Error)), notMappingIf)
	var outer ast.StatementNode = errorIf
	if expr.IsOptionalAccess() {
		outer = newIf(receiverTest(semtypes.Nil, false), block(), errorIf)
	}
	initStmts = append(initStmts, outer)

	resultRef := createVarRef(resultName, resultSymbol, resultTy)
	setPositionIfMissing(resultRef, pos)
	return desugaredNode[ast.BLangActionOrExpression]{initStmts: initStmts, replacementNode: resultRef}
}

func createLangMapGetInvocation(cx *functionContext, mapExpr ast.BLangExpression, keyExpr ast.BLangExpression, returnTy semtypes.SemType, pos diagnostics.Location) *ast.BLangInvocation {
	const pkgName = "lang.map"
	space, ok := cx.getImportedSymbolSpace(pkgName)
	if !ok {
		cx.internalError(pkgName+" symbol space not found", pos)
		return nil
	}
	symbolRef, ok := space.GetSymbol("get")
	if !ok {
		cx.internalError(pkgName+":get symbol not found", pos)
		return nil
	}
	cx.addImplicitImport(pkgName, ast.BLangImportPackage{
		OrgName:      &ast.BLangIdentifier{Value: "ballerina"},
		PkgNameComps: []ast.BLangIdentifier{{Value: "lang"}, {Value: "map"}},
		Alias:        &ast.BLangIdentifier{Value: pkgName},
	})
	pkgAlias := &ast.BLangIdentifier{Value: pkgName}
	setPositionIfMissing(pkgAlias, pos)
	name := &ast.BLangIdentifier{Value: "get"}
	setPositionIfMissing(name, pos)
	inv := &ast.BLangInvocation{PkgAlias: pkgAlias}
	inv.Name = name
	inv.ArgExprs = []ast.BLangExpression{mapExpr, keyExpr}
	inv.SetSymbol(symbolRef)
	inv.Ty = returnTy
	setPositionIfMissing(inv, pos)
	return inv
}

// createCloneReadOnlyInvocation builds a `value:cloneReadOnly(<value>)` call whose result has type ty.
func createCloneReadOnlyInvocation(cx *functionContext, value ast.BLangExpression, ty semtypes.SemType, pos diagnostics.Location) *ast.BLangInvocation {
	return createLangLibInvocation(cx, "value", "cloneReadOnly", []ast.BLangExpression{value}, ty, pos)
}

// createLangLibInvocation builds a call to the function name of the lang library lang.<module>, whose result has type
// ty.
func createLangLibInvocation(cx *functionContext, module string, name string, args []ast.BLangExpression, ty semtypes.SemType, pos diagnostics.Location) *ast.BLangInvocation {
	pkgName := "lang." + module
	space, ok := cx.getImportedSymbolSpace(pkgName)
	if !ok {
		cx.internalError(pkgName+" symbol space not found", pos)
		return nil
	}
	symbolRef, ok := space.GetSymbol(name)
	if !ok {
		cx.internalError(pkgName+":"+name+" symbol not found", pos)
		return nil
	}
	cx.addImplicitImport(pkgName, ast.BLangImportPackage{
		OrgName:      newIdentifier("ballerina"),
		PkgNameComps: []ast.BLangIdentifier{{Value: "lang"}, {Value: module}},
		Alias:        newIdentifier(pkgName),
	})
	inv := &ast.BLangInvocation{PkgAlias: newIdentifier(pkgName)}
	inv.Name = newIdentifier(name)
	inv.ArgExprs = args
	inv.SetSymbol(symbolRef)
	inv.Ty = ty
	setPositionIfMissing(inv, pos)
	return inv
}

// mutableStructureType returns the type of a mutable list or mapping with the members of the read-only list or
// mapping type ty, so that lang.value:cloneReadOnly copies a value of that type into a value of type ty.
func mutableStructureType(cx *functionContext, ty semtypes.SemType, pos diagnostics.Location) semtypes.SemType {
	if lat := semtypes.ToListAtomicType(cx.typeEnv(), ty); lat != nil {
		members := lat.InitialMembers()
		for i, cell := range members {
			members[i] = semtypes.CellInnerVal(cell)
		}
		ld := semtypes.NewListDefinition()
		return ld.Define(cx.typeEnv(), members, semtypes.ListFixedLength(lat.FixedLength()), semtypes.ListRest(lat.Rest()))
	}
	if mat := semtypes.ToMappingAtomicType(cx.typeCtx(), ty); mat != nil {
		names := mat.FieldNames()
		fields := make([]semtypes.Field, len(names))
		for i, name := range names {
			fields[i] = semtypes.FieldFrom(name, mat.FieldInnerVal(name), false, mat.IsOptional(cx.typeCtx(), name))
		}
		md := semtypes.NewMappingDefinition()
		return md.Define(cx.typeEnv(), fields, mat.Rest())
	}
	cx.internalError("expected a list or mapping type with a single atom", pos)
	return ty
}

func createNilLiteral(pos diagnostics.Location) *ast.BLangLiteral {
	lit := &ast.BLangLiteral{Value: nil}
	lit.Ty = semtypes.Nil
	setPositionIfMissing(lit, pos)
	return lit
}

// IsMethodValueAccess reports whether the receiver of the non-optional field
// access expr is an object and the member it names is a method in at least one
// object the receiver may hold.
func IsMethodValueAccess(tyCtx semtypes.Context, expr *ast.BLangFieldBaseAccess) bool {
	containerTy := expr.Expr.Type()
	if !semtypes.IsSubtype(tyCtx, containerTy, semtypes.Object) {
		return false
	}
	kind := semtypes.ObjectMemberKind(tyCtx, semtypes.StringConst(expr.Field.GetValue()), containerTy)
	return !semtypes.IsEmpty(tyCtx, semtypes.Intersect(kind, semtypes.StringConst("method")))
}

func createFieldIndexAccess(expr ast.BLangExpression, fieldName string, ty semtypes.SemType, pos diagnostics.Location) *ast.BLangIndexBasedAccess {
	lit := &ast.BLangLiteral{
		Value:         fieldName,
		OriginalValue: fieldName,
	}
	lit.SetPosition(pos)
	lit.Ty = semtypes.String

	indexAccess := &ast.BLangIndexBasedAccess{
		IndexExpr: lit,
	}
	indexAccess.Expr = expr
	indexAccess.SetPosition(pos)
	indexAccess.Ty = ty
	return indexAccess
}

func walkTemplateExpr(cx *functionContext, expr *ast.BLangTemplateExpr) desugaredNode[ast.BLangActionOrExpression] {
	if len(expr.Insertions) == 0 {
		lit := &ast.BLangLiteral{Value: expr.Strings[0], OriginalValue: expr.Strings[0]}
		lit.SetPosition(expr.GetPosition())
		lit.Ty = semtypes.StringConst(expr.Strings[0])
		return desugaredNode[ast.BLangActionOrExpression]{replacementNode: lit}
	}
	for i, ins := range expr.Insertions {
		r := walkExpression(cx, ins)
		expr.Insertions[i] = r.(ast.BLangExpression)
	}
	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkStartAction(cx *functionContext, action *ast.BLangStartAction) desugaredNode[ast.BLangActionOrExpression] {
	callResult := walkExpressionInner(cx, action.Call)
	action.Call = callResult.replacementNode.(ast.Invocable)
	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       callResult.initStmts,
		replacementNode: action,
	}
}

func walkClientResourceAccessAction(cx *functionContext, expr *ast.BLangClientResourceAccessAction) desugaredNode[ast.BLangActionOrExpression] {
	var initStmts []ast.StatementNode
	if expr.Expr != nil {
		result := walkExpression(cx, expr.Expr)
		expr.Expr = result.(ast.BLangExpression)
	}
	for i := range expr.Path {
		seg := &expr.Path[i]
		if seg.Kind != ast.ResourceAccessSegmentComputed {
			continue
		}
		result := walkExpression(cx, seg.Expr)
		seg.Expr = result.(ast.BLangExpression)
	}
	initStmts = append(initStmts, walkInvocationArgs(cx, expr)...)
	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       initStmts,
		replacementNode: expr,
	}
}

func walkXMLFilterExpression(cx *functionContext, expr *ast.BLangXMLFilterExpression) desugaredNode[ast.BLangActionOrExpression] {
	expr.Expression = walkExpression(cx, expr.Expression).(ast.BLangExpression)
	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkXMLTemplateExpr(cx *functionContext, expr *ast.BLangXMLTemplateExpr) desugaredNode[ast.BLangActionOrExpression] {
	for i, ins := range expr.Insertions {
		r := walkExpression(cx, ins)
		insert := r.(ast.BLangExpression)
		if shouldEscapeXMLTemplateInsertion(insert, expr.InsertionKinds[i], cx) {
			insert = escapeXMLTemplateInsertion(cx, insert, expr.InsertionKinds[i])
		}
		expr.Insertions[i] = insert
	}
	expr.Strings = spliceXMLTemplateNamespaces(cx, expr.Strings, expr.NamespaceInsertions)
	plain := &ast.BLangTemplateExpr{Kind: ast.TemplateExprKindXML, Strings: expr.Strings, Insertions: expr.Insertions}
	plain.SetPosition(expr.GetPosition())
	plain.Ty = expr.Type()
	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: plain}
}

func shouldEscapeXMLTemplateInsertion(insert ast.BLangExpression, kind ast.XMLTemplateInsertionKind, cx *functionContext) bool {
	if kind == ast.XMLTemplateInsertionKindAttribute {
		return true
	}
	// content needs to be escaped if they are not xml
	return !semtypes.IsSubtype(semtypes.ContextFrom(cx.typeEnv()), insert.Type(), semtypes.XML)
}

func escapeXMLTemplateInsertion(cx *functionContext, insert ast.BLangExpression, kind ast.XMLTemplateInsertionKind) ast.BLangExpression {
	switch kind {
	case ast.XMLTemplateInsertionKindAttribute:
		return createLangInternalInvocation(cx, "escapeXMLAttribute", semtypes.String, []ast.BLangExpression{insert}, insert.GetPosition())
	case ast.XMLTemplateInsertionKindContent:
		return createLangInternalInvocation(cx, "escapeXMLContent", semtypes.String, []ast.BLangExpression{insert}, insert.GetPosition())
	default:
		cx.internalError("unexpected xml template insert kind", insert.GetPosition())
		return insert
	}
}

type xmlNamespaceDecl struct {
	key string
	uri string
}

func xmlTemplateNamespaceDecls(cx *functionContext, refs []model.SymbolRef) []xmlNamespaceDecl {
	decls := make([]xmlNamespaceDecl, 0, len(refs))
	for _, ref := range refs {
		symbol := cx.getSymbol(ref)
		key, err := model.XMLNamespaceDeclKey(symbol)
		if err != nil {
			cx.internalError(err.Error(), symbol.Location())
			continue
		}
		uri, err := model.XMLNamespaceURI(symbol)
		if err != nil {
			cx.internalError(err.Error(), symbol.Location())
			continue
		}
		decls = append(decls, xmlNamespaceDecl{key: key, uri: uri})
	}
	return decls
}

func spliceXMLTemplateNamespaces(cx *functionContext, parts []string, insertions [][]ast.XMLTemplateNamespaceInsertion) []string {
	if len(insertions) == 0 || len(parts) == 0 {
		return parts
	}
	out := append([]string(nil), parts...)
	for stringIndex, stringInsertions := range insertions {
		if stringIndex >= len(out) || len(stringInsertions) == 0 {
			continue
		}
		ordered := append([]ast.XMLTemplateNamespaceInsertion(nil), stringInsertions...)
		sort.SliceStable(ordered, func(i, j int) bool {
			return ordered[i].Offset > ordered[j].Offset
		})
		for _, insn := range ordered {
			if len(insn.Namespaces) == 0 {
				continue
			}
			part := out[stringIndex]
			if insn.Offset < 0 || insn.Offset > len(part) {
				continue
			}

			namespaces := xmlTemplateNamespaceDecls(cx, insn.Namespaces)
			sort.SliceStable(namespaces, func(i, j int) bool {
				return namespaces[i].key < namespaces[j].key
			})

			var b strings.Builder
			b.WriteString(part[:insn.Offset])
			for _, ns := range namespaces {
				b.WriteByte(' ')
				b.WriteString(ns.key)
				b.WriteString("=\"")
				b.WriteString(values.EscapeXMLAttribute(ns.uri))
				b.WriteByte('"')
			}
			b.WriteString(part[insn.Offset:])
			out[stringIndex] = b.String()
		}
	}
	return out
}

func walkInvocation(cx *functionContext, expr invocable) desugaredNode[ast.BLangActionOrExpression] {
	var initStmts []ast.StatementNode

	if expr.Receiver() != nil {
		result := walkExpression(cx, expr.Receiver())
		expr.SetReceiver(result.(ast.BLangExpression))
	}

	initStmts = append(initStmts, walkInvocationArgs(cx, expr)...)

	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       initStmts,
		replacementNode: expr,
	}
}

func walkInvocationArgs(cx *functionContext, expr invocable) []ast.StatementNode {
	initStmts, args := walkCallArgs(cx, expr.CallArgs(), expr.GetPosition(), func() (model.UntypedFunctionSignature, bool) {
		return cx.functionSignature(expr.ResolvedSymbol())
	})
	expr.SetCallArgs(args)
	return initStmts
}

func walkCallArgs(cx *functionContext, args []ast.BLangExpression, pos diagnostics.Location, fnSig func() (model.UntypedFunctionSignature, bool)) ([]ast.StatementNode, []ast.BLangExpression) {
	if shouldHoistArgs(args) {
		sig, ok := fnSig()
		if !ok {
			cx.internalError("expected function signature to default expressions", pos)
			return nil, args
		}
		return hoistAndAddDefaultInvocations(cx, args, sig, pos)
	}

	initStmts := make([]ast.StatementNode, 0, len(args))
	walkedArgs := make([]ast.BLangExpression, len(args))
	for i, arg := range args {
		result := walkExpression(cx, arg)
		walkedArgs[i] = result.(ast.BLangExpression)
	}
	return initStmts, walkedArgs
}

// If you have default invocations you should hoist the other args to local declarations such that we don't
// invoke operations (such as function calls) twice
func shouldHoistArgs(args []ast.BLangExpression) bool {
	for _, arg := range args {
		if _, ok := arg.(*ast.BLangDefaultArg); ok {
			return true
		}
	}
	return false
}

func hoistAndAddDefaultInvocations(cx *functionContext, args []ast.BLangExpression, fnSig model.UntypedFunctionSignature, pos diagnostics.Location) ([]ast.StatementNode, []ast.BLangExpression) {
	fixedCount := fnSig.FixedParamCount()
	hoistInit := make([]ast.StatementNode, 0, len(args))
	hoistedArgs := make([]ast.BLangExpression, len(args))
	for i := range fixedCount {
		arg := args[i]
		if defaultArg, ok := arg.(*ast.BLangDefaultArg); ok {
			defaultClosureSym := defaultArg.DefaultClosure
			defaultCallSym := defaultClosureSym
			if localSym, ok := cx.defaultClosureVars[defaultClosureSym]; ok {
				defaultCallSym = localSym
			}
			defaultCall := &ast.BLangInvocation{}
			defaultCall.Name = newIdentifier(cx.pkgCtx.compilerCtx.SymbolName(defaultCallSym))
			closureParams := fnSig.DefaultClosureParams(i)
			defaultCall.ArgExprs = make([]ast.BLangExpression, len(closureParams))
			for j, paramIndex := range closureParams {
				defaultCall.ArgExprs[j] = hoistedArgs[paramIndex]
			}
			defaultCall.SetSymbol(defaultCallSym)
			defaultCall.Ty = cx.getSymbol(defaultClosureSym).(model.FunctionSymbol).TypedSignature().ReturnType
			setPositionIfMissing(defaultCall, pos)
			result := walkExpression(cx, defaultCall)
			varDef, varRef := assignToLocal(cx, result.(ast.BLangExpression), pos)
			hoistInit = append(hoistInit, varDef)
			hoistedArgs[i] = varRef
		} else {
			result := walkExpression(cx, arg)
			varDef, varRef := assignToLocal(cx, result.(ast.BLangExpression), arg.GetPosition())
			hoistInit = append(hoistInit, varDef)
			hoistedArgs[i] = varRef
		}
	}
	for i := fixedCount; i < len(args); i++ {
		arg := args[i]
		result := walkExpression(cx, arg)
		hoistedArgs[i] = result.(ast.BLangExpression)
	}

	return hoistInit, hoistedArgs
}

func assignToLocal(cx *functionContext, initExpr ast.BLangActionOrExpression, pos diagnostics.Location) (ast.StatementNode, *ast.BLangVarRef) {
	ty := initExpr.Type()
	tempName, tempSymRef := cx.addDesugardSymbol(ty, model.SymbolKindVariable, pos)
	tempVar := &ast.BLangVariable{Name: newIdentifier(tempName)}
	tempVar.SetInitialExpression(initExpr)
	tempVar.SetSymbol(tempSymRef)
	varDef := &ast.BLangVariableDef{}
	varDef.SetVariable(tempVar)
	setPositionIfMissing(varDef, pos)

	varRef := &ast.BLangVarRef{VariableName: tempVar.Name}
	varRef.SetSymbol(tempSymRef)
	varRef.Ty = ty
	setPositionIfMissing(varRef, pos)
	return varDef, varRef
}

func walkListConstructorExpr(cx *functionContext, expr *ast.BLangListConstructorExpr) desugaredNode[ast.BLangActionOrExpression] {
	for i := range expr.Exprs {
		result := walkExpression(cx, expr.Exprs[i])
		expr.Exprs[i] = result.(ast.BLangExpression)
	}

	if expr.HasSpreadMembers() {
		return desugarListConstructorWithSpread(cx, expr, nil)
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func desugarListConstructorWithSpread(
	cx *functionContext,
	expr *ast.BLangListConstructorExpr,
	initStmts []ast.StatementNode,
) desugaredNode[ast.BLangActionOrExpression] {
	pos := expr.GetPosition()
	emptyList := &ast.BLangListConstructorExpr{Exprs: []ast.BLangExpression{}}
	emptyList.Ty = expr.Type()
	emptyList.AtomicType = semtypes.ListAtomicInner
	isReadonly := semtypes.IsSubtype(cx.typeCtx(), expr.Type(), semtypes.ValReadonly)
	if isReadonly {
		// Members are pushed one at a time, so the list is built mutable and copied into a read-only one at the end.
		emptyList.Ty = mutableStructureType(cx, expr.Type(), pos)
	}
	setPositionIfMissing(emptyList, pos)

	resultDef, resultRef := assignToLocal(cx, emptyList, pos)
	initStmts = append(initStmts, resultDef)

	for i, memberExpr := range expr.Exprs {
		if !expr.IsSpreadMember(i) {
			pushMember := createPushInvocation(cx, resultRef, memberExpr)
			if pushMember == nil {
				return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
			}
			pushStmt := &ast.BLangExpressionStmt{Expr: pushMember}
			setPositionIfMissing(pushStmt, pos)
			initStmts = append(initStmts, pushStmt)
			continue
		}
		initStmts = appendSpreadListPushStmts(cx, initStmts, resultRef, memberExpr, pos)
	}

	if isReadonly {
		return desugaredNode[ast.BLangActionOrExpression]{
			initStmts:       initStmts,
			replacementNode: createCloneReadOnlyInvocation(cx, resultRef, expr.Type(), pos),
		}
	}
	resultRef.Ty = expr.Type()
	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       initStmts,
		replacementNode: resultRef,
	}
}

func appendSpreadListPushStmts(
	cx *functionContext,
	initStmts []ast.StatementNode,
	resultRef *ast.BLangVarRef,
	spreadExpr ast.BLangExpression,
	pos diagnostics.Location,
) []ast.StatementNode {
	spreadDef, spreadRef := assignToLocal(cx, spreadExpr, pos)
	initStmts = append(initStmts, spreadDef)

	lengthRef, ok := createQueryLengthRef(cx, &initStmts, spreadRef, pos)
	if !ok {
		return initStmts
	}
	counterRef := createQueryCounterRef(cx, &initStmts, pos)
	tyCtx := semtypes.ContextFrom(cx.typeEnv())
	elemTy := semtypes.ListProj(tyCtx, spreadExpr.Type(), semtypes.Int)
	spreadAccess := &ast.BLangIndexBasedAccess{
		IndexExpr: counterRef,
	}
	spreadAccess.Expr = spreadRef
	spreadAccess.Ty = elemTy
	setPositionIfMissing(spreadAccess, pos)

	pushMember := createPushInvocation(cx, resultRef, spreadAccess)
	if pushMember == nil {
		return initStmts
	}
	pushStmt := &ast.BLangExpressionStmt{Expr: pushMember}
	setPositionIfMissing(pushStmt, pos)
	bodyStmts := []ast.StatementNode{
		pushStmt,
		createIncrementStmt(counterRef),
	}
	cond := &ast.BLangBinaryExpr{
		LhsExpr: counterRef,
		RhsExpr: lengthRef,
		OpKind:  model.OperatorKind_LESS_THAN,
	}
	cond.Ty = semtypes.Boolean
	whileStmt := &ast.BLangWhile{
		Expr: cond,
		Body: ast.BLangBlockStmt{Stmts: bodyStmts},
	}
	whileStmt.SetScope(cx.currentScope())
	setPositionIfMissing(whileStmt, pos)
	initStmts = append(initStmts, whileStmt)
	return initStmts
}

func walkErrorConstructorExpr(cx *functionContext, expr *ast.BLangErrorConstructorExpr) desugaredNode[ast.BLangActionOrExpression] {
	//nolint:staticcheck // TODO
	if expr.ErrorTypeRef != nil {
		// ErrorTypeRef is a type descriptor, not an expression, so we don't walk it
	}

	for i := range expr.PositionalArgs {
		result := walkExpression(cx, expr.PositionalArgs[i])
		expr.PositionalArgs[i] = result.(ast.BLangExpression)
	}

	for i := range expr.NamedArgs {
		result := walkExpression(cx, expr.NamedArgs[i].Expr)
		expr.NamedArgs[i].Expr = result.(ast.BLangExpression)
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkCheckedExpr(cx *functionContext, expr *ast.BLangCheckedExpr) desugaredNode[ast.BLangActionOrExpression] {
	result := walkExpression(cx, expr.Expr)
	expr.Expr = result
	return desugaredNode[ast.BLangActionOrExpression]{
		replacementNode: expr,
	}
}

func walkCheckPanickedExpr(cx *functionContext, expr *ast.BLangCheckPanickedExpr) desugaredNode[ast.BLangActionOrExpression] {
	result := walkExpression(cx, expr.Expr)
	expr.Expr = result
	return desugaredNode[ast.BLangActionOrExpression]{
		replacementNode: expr,
	}
}

func walkTrapExpr(cx *functionContext, expr *ast.BLangTrapExpr) desugaredNode[ast.BLangActionOrExpression] {
	result := walkExpression(cx, expr.Expr)
	expr.Expr = result
	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkLambdaFunction(cx *functionContext, expr *ast.BLangLambdaFunction) desugaredNode[ast.BLangActionOrExpression] {
	var initStmts []ast.StatementNode
	if expr.Function != nil {
		if cx.pkgCtx.needsDefaultClosures(expr.Function.Symbol()) {
			initStmts = desugarLambdaDefaults(cx, expr.Function)
		}
		expr.Function = desugarNestedFunction(cx, expr.Function)
	}

	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       initStmts,
		replacementNode: expr,
	}
}

// desugarLambdaDefaults creates the default closures of an anonymous function's signature as local closures,
// evaluated with the anonymous function, so that they capture the variables of the enclosing function.
func desugarLambdaDefaults(cx *functionContext, fn *ast.BLangFunction) []ast.StatementNode {
	closures := desugarParamDefaultClosures(cx, fn, fn.Symbol())
	types := desugarSignatureTypeDescs(cx, fn, fn.Scope())
	initStmts := desugarLocalTypeDescDefaults(cx, append(closures, types.functions...))
	for _, field := range types.recordFields {
		initStmts = append(initStmts, desugarRecordFieldDefault(cx, field))
	}
	return initStmts
}

func walkTypeConversionExpr(cx *functionContext, expr *ast.BLangTypeConversionExpr) desugaredNode[ast.BLangActionOrExpression] {
	var initStmts []ast.StatementNode

	if expr.Expression != nil {
		expr.Expression = walkExpression(cx, expr.Expression)
	}
	if fnType, ok := expr.TypeDescriptor.(*ast.BLangFunctionType); ok {
		result := desugarFunctionTypeDesc(cx, fnType, cx.currentScope())
		initStmts = append(initStmts, desugarLocalTypeDescDefaults(cx, result.functions)...)
		for _, field := range result.recordFields {
			initStmts = append(initStmts, desugarRecordFieldDefault(cx, field))
		}
	}

	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       initStmts,
		replacementNode: expr,
	}
}

func walkTypeTestExpr(cx *functionContext, expr *ast.BLangTypeTestExpr) desugaredNode[ast.BLangActionOrExpression] {
	var initStmts []ast.StatementNode

	if expr.Expr != nil {
		result := walkExpression(cx, expr.Expr)
		expr.Expr = result.(ast.BLangExpression)
	}
	if fnType, ok := expr.TestedType.TypeDescriptor.(*ast.BLangFunctionType); ok {
		result := desugarFunctionTypeDesc(cx, fnType, cx.currentScope())
		initStmts = append(initStmts, desugarLocalTypeDescDefaults(cx, result.functions)...)
		for _, field := range result.recordFields {
			initStmts = append(initStmts, desugarRecordFieldDefault(cx, field))
		}
	}

	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       initStmts,
		replacementNode: expr,
	}
}

func walkAnnotAccessExpr(cx *functionContext, expr *ast.BLangAnnotAccessExpr) desugaredNode[ast.BLangActionOrExpression] {
	if expr.Expr != nil {
		result := walkExpression(cx, expr.Expr)
		expr.Expr = result.(ast.BLangExpression)
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func walkArrowFunction(cx *functionContext, expr *ast.BLangArrowFunction) desugaredNode[ast.BLangActionOrExpression] {
	if expr.Body != nil {
		result := walkExpression(cx, expr.Body.Expr.(ast.BLangActionOrExpression))
		expr.Body.Expr = result.(ast.BLangExpression)
	}

	return desugaredNode[ast.BLangActionOrExpression]{
		replacementNode: expr,
	}
}

func walkNewExpression(cx *functionContext, expr *ast.BLangNewExpression) desugaredNode[ast.BLangActionOrExpression] {
	var initStmts []ast.StatementNode
	argsInit, args := walkCallArgs(cx, expr.ArgsExprs, expr.GetPosition(), func() (model.UntypedFunctionSignature, bool) {
		return initFunctionSymbol(cx, expr)
	})
	initStmts = append(initStmts, argsInit...)

	expr.ArgsExprs = args
	return desugaredNode[ast.BLangActionOrExpression]{
		initStmts:       initStmts,
		replacementNode: expr,
	}
}

func initFunctionSymbol(cx *functionContext, expr *ast.BLangNewExpression) (model.UntypedFunctionSignature, bool) {
	if expr.ClassSymbol.IsEmpty() {
		return model.UntypedFunctionSignature{}, false
	}
	atom := semtypes.ToObjectAtomicType(cx.typeCtx(), cx.symbolType(expr.ClassSymbol))
	if atom == nil {
		return model.UntypedFunctionSignature{}, false
	}
	table, ok := cx.pkgCtx.compilerCtx.ObjectMethodTable(atom)
	if !ok {
		return model.UntypedFunctionSignature{}, false
	}
	initRef, ok := table.Methods["init"]
	if !ok {
		return model.UntypedFunctionSignature{}, false
	}
	untypedSig, ok := cx.pkgCtx.compilerCtx.GetFunctionSignature(initRef)
	return untypedSig, ok
}

func walkMappingConstructorExpr(cx *functionContext, expr *ast.BLangMappingConstructorExpr) desugaredNode[ast.BLangActionOrExpression] {
	for _, field := range expr.Fields {
		switch f := field.(type) {
		case *ast.BLangMappingKeyValueField:
			if f.Key.Kind == ast.MappingKeyComputed {
				f.Key.Expr = walkExpression(cx, f.Key.Expr).(ast.BLangExpression)
			}

			result := walkExpression(cx, f.ValueExpr)
			f.ValueExpr = result.(ast.BLangExpression)
		case *ast.BLangMappingSpreadField:
			result := walkExpression(cx, f.Expr)
			f.Expr = result.(ast.BLangExpression)
		}
	}

	return desugaredNode[ast.BLangActionOrExpression]{replacementNode: expr}
}

func createOperandTempVar(cx *functionContext, ty semtypes.SemType, initExpr ast.BLangExpression, pos diagnostics.Location, initStmts []ast.StatementNode) (*ast.BLangIdentifier, model.SymbolRef, []ast.StatementNode) {
	name, symbol := cx.addDesugardSymbol(ty, model.SymbolKindVariable, pos)
	varName := newIdentifier(name)
	tempVar := &ast.BLangVariable{Name: varName}
	tempVar.SetInitialExpression(initExpr)
	tempVar.SetSymbol(symbol)
	varDef := &ast.BLangVariableDef{Var: tempVar}
	setPositionIfMissing(varDef, pos)
	return varName, symbol, append(initStmts, varDef)
}

func createResultAssignment(resultVarName ast.IdentifierNode, resultSymbol model.SymbolRef, resultTy semtypes.SemType, valueExpr ast.BLangActionOrExpression, pos diagnostics.Location) *ast.BLangAssignment {
	varRef := createVarRef(resultVarName, resultSymbol, resultTy)
	assign := &ast.BLangAssignment{VarRef: varRef, Expr: valueExpr}
	setPositionIfMissing(assign, pos)
	return assign
}

func createErrorTypeTest(varName *ast.BLangIdentifier, symbol model.SymbolRef, ty semtypes.SemType, pos diagnostics.Location) *ast.BLangTypeTestExpr {
	ref := createVarRef(varName, symbol, ty)
	setPositionIfMissing(ref, pos)
	typeTest := ast.NewBLangTypeTestExpr(pos, ref, ast.TypeData{Type: semtypes.Error}, false)
	typeTest.Ty = semtypes.Boolean
	return typeTest
}

func createVarRef(varName ast.IdentifierNode, symbol model.SymbolRef, ty semtypes.SemType) *ast.BLangVarRef {
	ref := &ast.BLangVarRef{VariableName: varName}
	ref.SetSymbol(symbol)
	ref.Ty = ty
	return ref
}
