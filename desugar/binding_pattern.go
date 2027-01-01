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
			pos := field.GetPosition()
			access := createFieldIndexAccess(createVarRef(src.VariableName, src.Symbol(), src.Ty), field.FieldName.GetValue(), field.Type(), pos)
			setPositionIfMissing(access, pos)
			stmts = append(stmts, expandMember(cx, field.Pattern, access, mode)...)
		}
		if p.Rest != nil {
			stmts = append(stmts, bindPatternVariable(cx, p.Rest, p.Rest.Var, p.Rest.Ref, createMappingRestInvocation(cx, src, p), mode))
		}
		return stmts
	default:
		cx.internalError(fmt.Sprintf("unexpected binding pattern: %T", p), p.GetPosition())
		return nil
	}
}

// expandMember returns the statements that bind the variables of p, a member of a list or mapping pattern, from
// access, the member's value: a capture binds it directly, a structured pattern from a temporary holding it.
func expandMember(cx *functionContext, p ast.BindingPatternNode, access *ast.BLangIndexBasedAccess, mode patternMode) []ast.StatementNode {
	switch p := p.(type) {
	case *ast.BLangWildCardBindingPattern:
		return nil
	case *ast.BLangCaptureBindingPattern:
		return []ast.StatementNode{bindPatternVariable(cx, p, p.Var, p.Ref, access, mode)}
	}
	tempDef, tempRef := assignToLocal(cx, access, p.GetPosition())
	return append([]ast.StatementNode{tempDef}, expandPattern(cx, p, tempRef, mode)...)
}

// createListRestInvocation returns `lang.__internal:listRest(src, from, typedesc<T>)`, where T is the type of rest.
func createListRestInvocation(cx *functionContext, src *ast.BLangVarRef, from int, rest *ast.BLangRestBindingPattern) *ast.BLangInvocation {
	index := createIntLiteral(int64(from))
	setPositionIfMissing(index, rest.GetPosition())
	return createRestInvocation(cx, "listRest", src, index, rest)
}

// createMappingRestInvocation returns `lang.__internal:mappingRest(src, ["f1", …], typedesc<T>)`, where f1, … are
// the field names of p and T is the type of its rest.
func createMappingRestInvocation(cx *functionContext, src *ast.BLangVarRef, p *ast.BLangMappingBindingPattern) *ast.BLangInvocation {
	pos := p.Rest.GetPosition()
	names := []ast.BLangExpression{}
	for _, name := range p.FieldNames() {
		names = append(names, createStringLiteral(name, pos))
	}
	ld := semtypes.NewListDefinition()
	keys := &ast.BLangListConstructorExpr{Exprs: names}
	keys.Ty = ld.Define(cx.typeEnv(), nil, semtypes.ListRest(semtypes.String))
	keys.AtomicType = *semtypes.ToListAtomicType(cx.typeEnv(), keys.Ty)
	setPositionIfMissing(keys, pos)
	return createRestInvocation(cx, "mappingRest", src, keys, p.Rest)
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
