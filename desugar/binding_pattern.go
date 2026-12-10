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

package desugar

import (
	"fmt"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// patternMode says how expandPattern binds the variables of a pattern.
type patternMode int

const (
	// declarePattern defines each variable of the pattern.
	declarePattern patternMode = iota
	// assignPattern assigns each variable of the pattern, which is already declared, or the variable each capture
	// and rest of a destructuring assignment refers to.
	assignPattern
)

// walkPatternVariableDef lowers a variable definition with a binding pattern: the root definition, already walked,
// followed by the definitions expandPattern generates, walked like user code.
func walkPatternVariableDef(cx *functionContext, stmt *ast.BLangVariableDef, initStmts []ast.StatementNode) desugaredNode[ast.StatementNode] {
	pattern := stmt.Pattern
	stmt.Pattern = nil
	rootRef := createVarRef(stmt.Var.Name, stmt.Var.Symbol(), pattern.Type())
	stmts := append([]ast.StatementNode{stmt}, walkExpandedPattern(cx, pattern, rootRef, declarePattern)...)
	last := len(stmts) - 1
	return desugaredNode[ast.StatementNode]{
		initStmts:       append(initStmts, stmts[:last]...),
		replacementNode: stmts[last],
	}
}

// walkDestructuringAssignment lowers a destructuring assignment: the right-hand side is evaluated once into a
// temporary, from which expandPattern assigns the pattern's variables.
func walkDestructuringAssignment(cx *functionContext, stmt *ast.BLangDestructuringAssignment) desugaredNode[ast.StatementNode] {
	tempDef, tempRef := assignToLocal(cx, stmt.Expr, stmt.GetPosition())
	temp := walkStatement(cx, tempDef)
	stmts := append(temp.initStmts, temp.replacementNode)
	stmts = append(stmts, walkExpandedPattern(cx, stmt.Pattern, tempRef, assignPattern)...)
	last := len(stmts) - 1
	return desugaredNode[ast.StatementNode]{
		initStmts:       stmts[:last],
		replacementNode: stmts[last],
	}
}

// walkExpandedPattern returns the statements expandPattern generates, walked like user code.
func walkExpandedPattern(cx *functionContext, p ast.BindingPatternNode, src *ast.BLangVarRef, mode patternMode) []ast.StatementNode {
	var stmts []ast.StatementNode
	for _, generated := range expandPattern(cx, p, src, mode) {
		result := walkStatement(cx, generated)
		stmts = append(stmts, result.initStmts...)
		stmts = append(stmts, result.replacementNode)
	}
	return stmts
}

// expandPattern returns the statements that bind the variables of p from src, which holds the matched value.
func expandPattern(cx *functionContext, p ast.BindingPatternNode, src *ast.BLangVarRef, mode patternMode) []ast.StatementNode {
	switch p := p.(type) {
	case *ast.BLangCaptureBindingPattern:
		return []ast.StatementNode{bindPatternVariable(cx, p, p.Var, p.Ref, src, mode)}
	case *ast.BLangWildCardBindingPattern:
		return nil
	case *ast.BLangListBindingPattern:
		var stmts []ast.StatementNode
		for i, member := range p.Members {
			access := &ast.BLangIndexBasedAccess{IndexExpr: createIntLiteral(int64(i))}
			access.Expr = createVarRef(src.VariableName, src.Symbol(), src.Ty)
			access.Ty = member.Type()
			setPositionIfMissing(access, member.GetPosition())
			stmts = append(stmts, expandMember(cx, member, access, mode)...)
		}
		if p.Rest != nil {
			stmts = append(stmts, bindPatternVariable(cx, p.Rest, p.Rest.Var, p.Rest.Ref, createListRestInvocation(cx, src, len(p.Members), p.Rest), mode))
		}
		return stmts
	case *ast.BLangMappingBindingPattern:
		var stmts []ast.StatementNode
		for _, field := range p.Fields {
			stmts = append(stmts, expandField(cx, src, field.FieldName.GetValue(), field, field.Pattern, mode)...)
		}
		if p.Rest != nil {
			stmts = append(stmts, bindPatternVariable(cx, p.Rest, p.Rest.Var, p.Rest.Ref, createMappingRestInvocation(cx, src, p.FieldNames(), p.Rest), mode))
		}
		return stmts
	case *ast.BLangErrorBindingPattern:
		stmts := expandErrorPart(cx, src, "message", p.Message, mode)
		if p.Cause != nil {
			stmts = append(stmts, expandErrorPart(cx, src, "cause", p.Cause, mode)...)
		}
		if len(p.Fields) == 0 && p.Rest == nil {
			return stmts
		}
		pos := p.GetPosition()
		value := createVarRef(src.VariableName, src.Symbol(), src.Ty)
		setPositionIfMissing(value, pos)
		detailTy, _ := semtypes.ErrorDetailType(cx.typeCtx(), p.Type())
		detailDef, detailRef := assignToLocal(cx, createLangInternalInvocation(cx, "errorDetail", detailTy, []ast.BLangExpression{value}, pos), pos)
		stmts = append(stmts, detailDef)
		for _, field := range p.Fields {
			stmts = append(stmts, expandField(cx, detailRef, field.ArgName.GetValue(), field, field.BindingPattern, mode)...)
		}
		if p.Rest != nil {
			stmts = append(stmts, bindPatternVariable(cx, p.Rest, p.Rest.Var, p.Rest.Ref, createMappingRestInvocation(cx, detailRef, p.FieldNames(), p.Rest), mode))
		}
		return stmts
	default:
		cx.internalError(fmt.Sprintf("unexpected binding pattern: %T", p), p.GetPosition())
		return nil
	}
}

// expandErrorPart returns the statements that bind the variables of p, the message or cause pattern of an error
// pattern, from `lang.error:<name>(src)`.
func expandErrorPart(cx *functionContext, src *ast.BLangVarRef, name string, p ast.BindingPatternNode, mode patternMode) []ast.StatementNode {
	if _, ok := p.(*ast.BLangWildCardBindingPattern); ok {
		return nil
	}
	pos := p.GetPosition()
	value := createVarRef(src.VariableName, src.Symbol(), src.Ty)
	setPositionIfMissing(value, pos)
	return expandMember(cx, p, createLangLibInvocation(cx, "error", name, []ast.BLangExpression{value}, p.Type(), pos), mode)
}

// expandField returns the statements that bind the variables of p, the pattern of field, which matches the field
// name of the mapping src.
func expandField(cx *functionContext, src *ast.BLangVarRef, name string, field ast.BindingPatternNode, p ast.BindingPatternNode, mode patternMode) []ast.StatementNode {
	pos := field.GetPosition()
	access := createFieldIndexAccess(createVarRef(src.VariableName, src.Symbol(), src.Ty), name, field.Type(), pos)
	setPositionIfMissing(access, pos)
	return expandMember(cx, p, access, mode)
}

// expandMember returns the statements that bind the variables of p, a part of a structured pattern, from value, the
// part's value: a capture binds it directly, a structured pattern from a temporary holding it.
func expandMember(cx *functionContext, p ast.BindingPatternNode, value ast.BLangExpression, mode patternMode) []ast.StatementNode {
	switch p := p.(type) {
	case *ast.BLangWildCardBindingPattern:
		return nil
	case *ast.BLangCaptureBindingPattern:
		return []ast.StatementNode{bindPatternVariable(cx, p, p.Var, p.Ref, value, mode)}
	}
	tempDef, tempRef := assignToLocal(cx, value, p.GetPosition())
	return append([]ast.StatementNode{tempDef}, expandPattern(cx, p, tempRef, mode)...)
}

// createListRestInvocation returns `lang.__internal:listRest(src, from, typedesc<T>)`, where T is the type of rest.
func createListRestInvocation(cx *functionContext, src *ast.BLangVarRef, from int, rest *ast.BLangRestBindingPattern) *ast.BLangInvocation {
	index := createIntLiteral(int64(from))
	setPositionIfMissing(index, rest.GetPosition())
	return createRestInvocation(cx, "listRest", src, index, rest)
}

// createMappingRestInvocation returns `lang.__internal:mappingRest(src, ["f1", …], typedesc<T>)`, where f1, … are
// fieldNames, the field names of the pattern of rest, and T is the type of rest.
func createMappingRestInvocation(cx *functionContext, src *ast.BLangVarRef, fieldNames []string, rest *ast.BLangRestBindingPattern) *ast.BLangInvocation {
	pos := rest.GetPosition()
	names := []ast.BLangExpression{}
	for _, name := range fieldNames {
		names = append(names, createStringLiteral(name, pos))
	}
	ld := semtypes.NewListDefinition()
	keys := &ast.BLangListConstructorExpr{Exprs: names}
	keys.Ty = ld.Define(cx.typeEnv(), nil, semtypes.ListRest(semtypes.String))
	keys.AtomicType = *semtypes.ToListAtomicType(cx.typeEnv(), keys.Ty)
	setPositionIfMissing(keys, pos)
	return createRestInvocation(cx, "mappingRest", src, keys, rest)
}

// createRestInvocation returns `lang.__internal:<name>(src, arg, typedesc<T>)`, where T is the type of rest.
func createRestInvocation(cx *functionContext, name string, src *ast.BLangVarRef, arg ast.BLangExpression, rest *ast.BLangRestBindingPattern) *ast.BLangInvocation {
	pos := rest.GetPosition()
	restTy := rest.Type()
	value := createVarRef(src.VariableName, src.Symbol(), src.Ty)
	setPositionIfMissing(value, pos)
	typedesc := &ast.BLangTypedescExpr{Constraint: restTy}
	typedesc.Ty = semtypes.TypedescContaining(cx.typeEnv(), restTy)
	typedesc.SetPosition(pos)
	return createLangInternalInvocation(cx, name, restTy, []ast.BLangExpression{value, arg, typedesc}, pos)
}

// bindPatternVariable binds the variable of capture or rest pattern p to value: it defines v with value as its
// initializer, or assigns value to v, or to the variable ref refers to when v is nil.
func bindPatternVariable(cx *functionContext, p ast.BindingPatternNode, v *ast.BLangVariable, ref *ast.BLangVarRef, value ast.BLangExpression, mode patternMode) ast.StatementNode {
	if mode == assignPattern {
		if v != nil {
			ref = createVarRef(v.Name, v.Symbol(), cx.symbolType(v.Symbol()))
		}
		assign := &ast.BLangAssignment{VarRef: ref, Expr: value}
		assign.SetPosition(p.GetPosition())
		return assign
	}
	v.SetInitialExpression(value)
	def := &ast.BLangVariableDef{Var: v}
	def.SetPosition(p.GetPosition())
	return def
}
