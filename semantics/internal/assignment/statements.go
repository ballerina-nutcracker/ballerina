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

package assignment

import (
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// statementEffect holds the variables that are assigned at each way of leaving a statement: Fx in the proof at normal,
// brk and ret. The set for a way that the statement is never left by is universal.
type statementEffect struct {
	after   varSet
	atBreak varSet
	// atReturn leaves out a return whose value is always an error, the exit errRet of the proof.
	atReturn varSet
}

func completes(after varSet) statementEffect {
	return statementEffect{after: after, atBreak: varSet{}, atReturn: varSet{}}
}

// or returns the effect of running either the statement of e or that of o.
func (e statementEffect) or(o statementEffect) statementEffect {
	return statementEffect{
		after:    e.after.intersect(o.after),
		atBreak:  e.atBreak.intersect(o.atBreak),
		atReturn: e.atReturn.intersect(o.atReturn),
	}
}

// statements checks statements that run in order (sequence).
func (c *checker) statements(before varSet, stmts []ast.StatementNode) statementEffect {
	result := completes(before)
	for _, stmt := range stmts {
		effect := c.statement(result.after, stmt)
		result = statementEffect{
			after:    effect.after,
			atBreak:  result.atBreak.intersect(effect.atBreak),
			atReturn: result.atReturn.intersect(effect.atReturn),
		}
	}
	return result
}

func (c *checker) statement(before varSet, stmt ast.StatementNode) statementEffect {
	switch s := stmt.(type) {
	case *ast.BLangXMLNS:
		return completes(before)
	case *ast.BLangBlockStmt:
		return c.statements(before, s.Stmts)
	case *ast.BLangLock:
		return c.statements(before, s.Body.Stmts)
	case *ast.BLangExpressionStmt:
		return completes(c.expression(before, s.Expr).after)
	case *ast.BLangVariableDef:
		return completes(c.variableDef(before, s))
	case *ast.BLangAssignment:
		return completes(c.assignment(before, s))
	case *ast.BLangDestructuringAssignment:
		// destructuringAssignmentStmt
		after := c.expression(before, s.Expr).after
		for _, ref := range ast.BindingPatternRefs(s.Pattern) {
			after = c.vars.union(after, c.ctx.UnnarrowedSymbol(ref.Symbol()))
		}
		return completes(after)
	case *ast.BLangCompoundAssignment:
		return completes(c.compoundAssignment(before, s))
	case *ast.BLangIf:
		// ifElseStmt
		cond := c.expression(before, s.Expr).after
		onTrue, onFalse := branches(s.Expr, cond)
		thenEffect := c.statements(onTrue, s.Body.Stmts)
		if s.ElseStmt == nil {
			return thenEffect.or(completes(onFalse))
		}
		return thenEffect.or(c.statement(onFalse, s.ElseStmt))
	case *ast.BLangMatchStatement:
		return c.match(before, s)
	case *ast.BLangWhile:
		// whileStmt
		cond := c.expression(before, s.Expr).after
		onTrue, onFalse := branches(s.Expr, cond)
		body := c.statements(onTrue, s.Body.Stmts)
		return statementEffect{after: onFalse.intersect(body.atBreak), atBreak: varSet{}, atReturn: body.atReturn}
	case *ast.BLangForeach:
		// foreachStmt, foreachObject
		after := c.collection(before, s.Collection)
		body := c.statements(c.iterationVariables(after, s.VariableDef), s.Body.Stmts)
		return statementEffect{after: after, atBreak: varSet{}, atReturn: body.atReturn}
	case *ast.BLangBreak:
		return statementEffect{after: varSet{}, atBreak: before, atReturn: varSet{}}
	case *ast.BLangContinue:
		return completes(varSet{})
	case *ast.BLangPanic:
		c.expression(before, s.Expr)
		return completes(varSet{})
	case *ast.BLangReturn:
		return statementEffect{after: varSet{}, atBreak: varSet{}, atReturn: c.returnValue(before, s.Expr)}
	default:
		c.ctx.InternalError("unexpected statement", stmt.GetPosition())
		return completes(before)
	}
}

// returnValue checks the expression of a return and returns what is assigned at a return that may not be of an error
// (returnStmt, returnErrorStmt).
func (c *checker) returnValue(before varSet, expr ast.BLangActionOrExpression) varSet {
	after := c.expression(before, expr).after
	if semtypes.IsSubtype(c.tyCtx, expr.Type(), semtypes.Error) {
		return varSet{}
	}
	return after
}

// branches returns what is assigned where cond is true and where it is false, given what is assigned after it. Only the
// literals true and false rule a branch out (condOf).
func branches(cond ast.BLangActionOrExpression, after varSet) (onTrue, onFalse varSet) {
	if literal, ok := cond.(*ast.BLangLiteral); ok {
		if value, ok := literal.Value.(bool); ok {
			if value {
				return after, varSet{}
			}
			return varSet{}, after
		}
	}
	return after, after
}

// variableDef checks a variable declaration (localInitVarDeclStmt, localNoInitVarDeclStmt).
func (c *checker) variableDef(before varSet, def *ast.BLangVariableDef) varSet {
	vars := definedVariables(def)
	declared := c.vars.minus(before, vars...)
	if ty := def.Var.TypeNode(); ty != nil {
		c.typeDescriptor(declared, ty)
	}
	if def.Var.Expr == nil {
		return declared
	}
	return c.vars.union(c.expression(declared, def.Var.Expr).after, vars...)
}

func definedVariables(def *ast.BLangVariableDef) []model.SymbolRef {
	nodes := def.Variables()
	vars := make([]model.SymbolRef, len(nodes))
	for i, v := range nodes {
		vars[i] = v.Symbol()
	}
	return vars
}

// iterationVariables declares the variables that a foreach statement, from clause or join clause binds to each member.
func (c *checker) iterationVariables(before varSet, def *ast.BLangVariableDef) varSet {
	vars := definedVariables(def)
	if ty := def.Var.TypeNode(); ty != nil {
		c.typeDescriptor(c.vars.minus(before, vars...), ty)
	}
	return c.vars.union(before, vars...)
}

func (c *checker) assignment(before varSet, s *ast.BLangAssignment) varSet {
	switch target := s.VarRef.(type) {
	case *ast.BLangWildCardBindingPattern:
		return c.expression(before, s.Expr).after
	case *ast.BLangVarRef:
		// localAssign, moduleAssign
		return c.vars.union(c.expression(before, s.Expr).after, c.ctx.UnnarrowedSymbol(target.Symbol()))
	case *ast.BLangFieldBaseAccess:
		if field, ok := c.selfField(target); ok {
			// fieldAssign
			return c.vars.union(c.expression(before, s.Expr).after, field)
		}
		// memberAssignmentStmt: the value is evaluated before the target.
		return c.assignmentTarget(c.expression(before, s.Expr).after, target)
	case *ast.BLangIndexBasedAccess:
		// memberAssignmentStmt
		return c.assignmentTarget(c.expression(before, s.Expr).after, target)
	default:
		c.ctx.InternalError("unexpected assignment target", s.GetPosition())
		return before
	}
}

func (c *checker) compoundAssignment(before varSet, s *ast.BLangCompoundAssignment) varSet {
	switch target := s.VarRef.(type) {
	case *ast.BLangVarRef:
		// localCompound, moduleCompound
		return c.vars.union(c.operands(before, target, s.Expr), c.ctx.UnnarrowedSymbol(target.Symbol()))
	case *ast.BLangFieldBaseAccess:
		if field, ok := c.selfField(target); ok {
			// fieldCompound
			return c.vars.union(c.operands(before, target, s.Expr), field)
		}
		// memberAssignmentStmt
		return c.assignmentTarget(c.expression(before, s.Expr).after, target)
	case *ast.BLangIndexBasedAccess:
		// memberAssignmentStmt
		return c.assignmentTarget(c.expression(before, s.Expr).after, target)
	default:
		c.ctx.InternalError("unexpected assignment target", s.GetPosition())
		return before
	}
}

// assignmentTarget checks the target of an assignment to a member. Unlike in a member access that is read, the key is
// evaluated before the container.
func (c *checker) assignmentTarget(before varSet, target ast.BLangActionOrExpression) varSet {
	if access, ok := target.(*ast.BLangIndexBasedAccess); ok {
		return c.assignmentTarget(c.expression(before, access.IndexExpr).after, access.Expr)
	}
	if access, ok := target.(*ast.BLangFieldBaseAccess); ok {
		if _, isField := c.selfField(access); !isField {
			return c.assignmentTarget(before, access.Expr)
		}
	}
	return c.expression(before, target).after
}

// match checks a match statement (matchExhaustive, matchNonExhaustive, matchClause). The patterns are constants and
// wildcards, so they declare no variables.
func (c *checker) match(before varSet, s *ast.BLangMatchStatement) statementEffect {
	matched := c.expression(before, s.Expr).after
	result := completes(varSet{})
	for i := range s.MatchClauses {
		clause := &s.MatchClauses[i]
		start := matched
		if clause.Guard != nil {
			start = c.expression(start, clause.Guard).after
		}
		result = result.or(c.statements(start, clause.Body.Stmts))
	}
	if !s.IsExhaustive {
		result.after = matched
	}
	return result
}

// collection checks the collection of a foreach statement, from clause or join clause. Iterating over an object or a
// stream calls methods. A range expression gives an object of the language library, whose methods run no other code.
// The type resolver does not accept a stream here yet, but the rules cover it.
func (c *checker) collection(before varSet, collection ast.BLangActionOrExpression) varSet {
	errors := c.moduleCodeErrors
	after := c.expression(before, collection).after
	source := ungrouped(collection)
	if binary, ok := source.(*ast.BLangBinaryExpr); ok && common.IsRangeExpr(binary) {
		return after
	}
	if semtypes.IsSubtype(c.tyCtx, source.Type(), semtypes.Union(semtypes.Object, semtypes.Stream)) {
		c.requireModuleVars(after, errors, source, moduleCallMessage)
	}
	return after
}
