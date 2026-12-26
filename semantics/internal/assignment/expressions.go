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
	"slices"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

const (
	moduleCallMessage = "cannot call or refer to a method, or a function of this module, " +
		"before every module variable is initialized"
	functionValueMessage = "cannot call a function value before every module variable is initialized"
	moduleDefaultMessage = "cannot use a field default of this module before every module variable is initialized"
	annotationMessage    = "cannot access an annotation of a typedesc value before every annotation of this module " +
		"is initialized"
)

// expressionEffect holds the variables that are assigned after an expression, Fx in the proof at normal. No other way of
// leaving an expression matters: break and return leave only statements.
type expressionEffect struct {
	after varSet
}

func (c *checker) expression(before varSet, expr ast.BLangActionOrExpression) expressionEffect {
	after := c.expressionInner(before, expr)
	if ty := expr.Type(); !semtypes.IsZero(ty) && semtypes.IsNever(ty) {
		// neverExpr
		return expressionEffect{after: varSet{}}
	}
	return expressionEffect{after: after}
}

// operands checks expressions that are evaluated in order.
func (c *checker) operands(before varSet, exprs ...ast.BLangActionOrExpression) varSet {
	return expressionOperands(c, before, exprs)
}

func expressionOperands[E ast.BLangActionOrExpression](c *checker, before varSet, exprs []E) varSet {
	after := before
	for _, expr := range exprs {
		after = c.expression(after, expr).after
	}
	return after
}

func (c *checker) expressionInner(before varSet, expr ast.BLangActionOrExpression) varSet {
	switch e := expr.(type) {
	case *ast.BLangLiteral, *ast.BLangNumericLiteral, *ast.BLangConstRef, *ast.BLangTypedescExpr,
		*ast.BLangInferredTypedescDefault, *ast.BLangRequiredDefaultValueExpr, *ast.BLangDefaultArg,
		*ast.BLangWildCardBindingPattern, *ast.BLangXMLPILiteral, *ast.BLangXMLCommentLiteral,
		*ast.BLangXMLTextLiteral:
		// unchanged
		return before
	case *ast.BLangVarRef:
		c.variableReference(before, e)
		return before
	case *ast.BLangGroupExpr:
		return c.expression(before, e.Expression).after
	case *ast.BLangNamedArgsExpression:
		return c.expression(before, e.Expr).after
	case *ast.BLangConfigurableDefaultExpr:
		return c.expression(before, e.Expr).after
	case *ast.BLangBinaryExpr:
		return c.binary(before, e)
	case *ast.BLangNilConditionalExpr:
		// nilConditionalExpr
		after := c.expression(before, e.LhsExpr).after
		c.expression(after, e.RhsExpr)
		return after
	case *ast.BLangTernaryExpr:
		// ternaryConditionalExpr
		cond := c.expression(before, e.Condition).after
		return c.expression(cond, e.ThenExpr).after.intersect(c.expression(cond, e.ElseExpr).after)
	case *ast.BLangCheckedExpr:
		// checkExpr
		return c.expression(before, e.Expr).after
	case *ast.BLangCheckPanickedExpr:
		return c.expression(before, e.Expr).after
	case *ast.BLangTrapExpr:
		// trapExpr
		c.expression(before, e.Expr)
		return before
	case *ast.BLangLambdaFunction:
		// deferred
		c.function(before, e.Function)
		return before
	case *ast.BLangQueryExpr:
		return c.query(before, e)
	case *ast.BLangUnaryExpr:
		return c.expression(before, e.Expr).after
	case *ast.BLangTypeConversionExpr:
		if e.TypeDescriptor != nil {
			c.typeDescriptor(before, e.TypeDescriptor)
		}
		return c.expression(before, e.Expression).after
	case *ast.BLangTypeTestExpr:
		after := c.expression(before, e.Expr).after
		if ty, ok := e.TestedType.TypeDescriptor.(ast.BType); ok {
			c.typeDescriptor(after, ty)
		}
		return after
	case *ast.BLangIndexBasedAccess:
		return c.operands(before, e.Expr, e.IndexExpr)
	case *ast.BLangFieldBaseAccess:
		return c.fieldAccess(before, e)
	case *ast.BLangAnnotAccessExpr:
		return c.annotationAccess(before, e)
	case *ast.BLangListConstructorExpr:
		return expressionOperands(c, before, e.Exprs)
	case *ast.BLangTableConstructorExpr:
		return expressionOperands(c, before, e.Rows)
	case *ast.BLangMappingConstructorExpr:
		return c.mappingConstructor(before, e)
	case *ast.BLangErrorConstructorExpr:
		errors := c.moduleCodeErrors
		after := expressionOperands(c, before, e.PositionalArgs)
		for i := range e.NamedArgs {
			after = c.expression(after, &e.NamedArgs[i]).after
		}
		c.fieldDefaults(after, errors, e, e.FieldDefaults)
		return after
	case *ast.BLangInvocation:
		return c.invocation(before, e)
	case *ast.BLangRemoteMethodCallAction:
		errors := c.moduleCodeErrors
		after := expressionOperands(c, c.expression(before, e.Expr).after, e.ArgExprs)
		c.requireModuleVars(after, errors, e, moduleCallMessage)
		return after
	case *ast.BLangClientResourceAccessAction:
		errors := c.moduleCodeErrors
		after := c.expression(before, e.Expr).after
		for i := range e.Path {
			if segment := e.Path[i].Expr; segment != nil {
				after = c.expression(after, segment).after
			}
		}
		after = expressionOperands(c, after, e.ArgExprs)
		c.requireModuleVars(after, errors, e, moduleCallMessage)
		return after
	case *ast.BLangNewExpression:
		errors := c.moduleCodeErrors
		if e.TypeDescriptor != nil {
			c.typeDescriptor(before, e.TypeDescriptor)
		}
		after := expressionOperands(c, before, e.ArgsExprs)
		if !e.ClassSymbol.IsEmpty() && c.inThisModule(e.ClassSymbol) {
			c.requireModuleVars(after, errors, e, moduleCallMessage)
		}
		return after
	case *ast.BLangStartAction:
		// startHere, startUnknown: the call runs on another strand, so the start completes even if its type is never.
		return c.expressionInner(before, e.Call)
	case *ast.BLangSingleWaitAction:
		return c.expression(before, e.FutureExpr).after
	case *ast.BLangAlternateWaitAction:
		return expressionOperands(c, before, e.FutureExprs)
	case *ast.BLangMultipleWaitAction:
		return expressionOperands(c, before, e.FutureExprs)
	case *ast.BLangTemplateExpr:
		return expressionOperands(c, before, e.Insertions)
	case *ast.BLangXMLTemplateExpr:
		return expressionOperands(c, before, e.Insertions)
	case *ast.BLangXMLSequenceLiteral:
		return expressionOperands(c, before, e.Children)
	case *ast.BLangXMLElementLiteral:
		after := before
		for i := range e.Attrs {
			if value := e.Attrs[i].Value; value != nil {
				after = c.expression(after, value).after
			}
		}
		if e.Content != nil {
			after = c.expression(after, e.Content).after
		}
		return after
	case *ast.BLangXMLFilterExpression:
		return c.expression(before, e.Expression).after
	case *ast.BLangXMLStepExpression:
		return c.xmlStep(before, e)
	case *ast.BLangAlternateWorkerReceive, *ast.BLangArrowFunction, *ast.BLangBadExprOrAction, *ast.BLangCommitExpr,
		*ast.BLangWorkerReceive, *ast.AbstractExpression:
		c.ctx.InternalError("unexpected expression", expr.GetPosition())
	}
	return before
}

func (c *checker) binary(before varSet, e *ast.BLangBinaryExpr) varSet {
	after := c.expression(before, e.LhsExpr).after
	right := c.expression(after, e.RhsExpr).after
	if e.OpKind == model.OperatorKind_AND || e.OpKind == model.OperatorKind_OR {
		// logicalExpr
		return after
	}
	return right
}

// variableReference checks a reference to a variable, a function or self (localRef, moduleRef, externalRef,
// configurableRef, functionReferenceHere, functionReferenceImported, selfRef). A narrowed symbol is checked as the
// variable it narrows.
func (c *checker) variableReference(before varSet, ref *ast.BLangVarRef) {
	sym := c.ctx.UnnarrowedSymbol(ref.Symbol())
	if c.object != nil && sym == c.object.self {
		if before.lacksAnyOf(c.object.all) {
			c.ctx.SemanticError("cannot use 'self' before every field is initialized", ref.GetPosition())
		}
		return
	}
	if !c.vars.contains(before, sym) {
		c.ctx.SemanticError("variable may not be initialized", ref.GetPosition())
	}
	if c.ctx.SymbolKind(sym) == model.SymbolKindFunction && c.inThisModule(sym) {
		c.requireModuleVars(before, c.moduleCodeErrors, ref, moduleCallMessage)
	}
}

// selfField returns the field that e names, if e is `self.x` for a field x (fieldRef).
func (c *checker) selfField(e *ast.BLangFieldBaseAccess) (model.SymbolRef, bool) {
	if e.PkgAlias != nil {
		return model.SymbolRef{}, false
	}
	return c.fieldOfSelf(e.Expr, e.Field.GetValue())
}

// ungrouped returns the expression inside the parentheses around expr, if there are any.
func ungrouped(expr ast.BLangActionOrExpression) ast.BLangActionOrExpression {
	for {
		group, ok := expr.(*ast.BLangGroupExpr)
		if !ok {
			return expr
		}
		expr = group.Expression
	}
}

func (c *checker) fieldOfSelf(object ast.BLangActionOrExpression, name string) (model.SymbolRef, bool) {
	ref, ok := ungrouped(object).(*ast.BLangVarRef)
	if !ok || c.object == nil || c.ctx.UnnarrowedSymbol(ref.Symbol()) != c.object.self {
		return model.SymbolRef{}, false
	}
	field, ok := c.object.byName[name]
	return field, ok
}

func (c *checker) fieldReference(before varSet, field model.SymbolRef, name string, node ast.Node) {
	if !c.vars.contains(before, field) {
		c.ctx.SemanticError("field '"+name+"' may not be initialized", node.GetPosition())
	}
}

func (c *checker) fieldAccess(before varSet, e *ast.BLangFieldBaseAccess) varSet {
	if field, ok := c.selfField(e); ok {
		c.fieldReference(before, field, e.Field.GetValue(), e)
		return before
	}
	errors := c.moduleCodeErrors
	after := c.expression(before, e.Expr).after
	if c.isMethodReference(e) {
		c.requireModuleVars(after, errors, e, moduleCallMessage)
	}
	return after
}

func (c *checker) isMethodReference(e *ast.BLangFieldBaseAccess) bool {
	if e.PkgAlias != nil || !semtypes.IsSubtype(c.tyCtx, e.Expr.Type(), semtypes.Object) {
		return false
	}
	kind := semtypes.ObjectMemberKind(c.tyCtx, semtypes.StringConst(e.Field.GetValue()), e.Expr.Type())
	return !semtypes.IsEmpty(c.tyCtx, semtypes.Intersect(kind, semtypes.StringConst("method")))
}

// annotationAccess checks an annotation access (annotAccessExpr, annotAccessValueExpr). An access on the name of a type
// reads one annotation value, which the initializer that contains the access names, so it is assigned.
func (c *checker) annotationAccess(before varSet, e *ast.BLangAnnotAccessExpr) varSet {
	after := c.expression(before, e.Expr).after
	if ref, ok := e.Expr.(ast.BNodeWithSymbol); ok && c.ctx.SymbolKind(ref.Symbol()) == model.SymbolKindType {
		return after
	}
	if after.lacksAnyOf(c.module.annotations) {
		c.ctx.SemanticError(annotationMessage, e.GetPosition())
	}
	return after
}

func (c *checker) mappingConstructor(before varSet, e *ast.BLangMappingConstructorExpr) varSet {
	errors := c.moduleCodeErrors
	after := before
	omitted := slices.Clone(e.FieldDefaults)
	for _, field := range e.Fields {
		switch field := field.(type) {
		case *ast.BLangMappingKeyValueField:
			if field.Key.Kind == ast.MappingKeyComputed {
				after = c.expression(after, field.Key.Expr).after
			} else if name, ok := common.MappingKeyName(c.ctx, field.Key); ok {
				omitted = slices.DeleteFunc(omitted, func(d model.FieldDefault) bool { return d.FieldName == name })
			}
			after = c.expression(after, field.ValueExpr).after
		case *ast.BLangMappingSpreadField:
			after = c.expression(after, field.Expr).after
			omitted = slices.DeleteFunc(omitted, func(d model.FieldDefault) bool {
				return c.hasField(field.Expr.Type(), d.FieldName)
			})
		default:
			c.ctx.InternalError("unexpected mapping field", e.GetPosition())
		}
	}
	c.fieldDefaults(after, errors, e, omitted)
	return after
}

// hasField reports whether every mapping of type ty has a field called name.
func (c *checker) hasField(ty semtypes.SemType, name string) bool {
	if semtypes.IsSubtype(c.tyCtx, semtypes.Mapping, ty) {
		return false
	}
	return !semtypes.ContainsUndef(semtypes.MappingMemberTypeInner(c.tyCtx, ty, semtypes.StringConst(name)))
}

// fieldDefaults checks the defaults that a mapping or error constructor runs for the fields that it leaves out
// (recordHereWithDefaults, recordImported, recordConstDefaults, errorDefaultsHere, errorDefaultsImported).
func (c *checker) fieldDefaults(before varSet, errorsBefore int, node ast.Node, defaults []model.FieldDefault) {
	for _, d := range defaults {
		if !d.IsConst && c.inThisModule(d.FnRef) {
			c.requireModuleVars(before, errorsBefore, node, moduleDefaultMessage)
			return
		}
	}
}

func (c *checker) invocation(before varSet, e *ast.BLangInvocation) varSet {
	errors := c.moduleCodeErrors
	if e.Expr != nil {
		if field, ok := c.fieldOfSelf(e.Expr, e.Name.GetValue()); ok {
			// functionValueCallExpr: `self.g()` calls the function that the field g holds, and does not pass it self.
			c.fieldReference(before, field, e.Name.GetValue(), e)
			after := expressionOperands(c, before, e.ArgExprs)
			c.requireModuleVars(after, errors, e, functionValueMessage)
			return after
		}
		after := expressionOperands(c, c.expression(before, e.Expr).after, e.ArgExprs)
		// methodCallExpr. The type resolver turned a method call on a value that is not an object or a stream into a call
		// of a language library function, which has no receiver.
		c.requireModuleVars(after, errors, e, moduleCallMessage)
		return after
	}
	after := expressionOperands(c, before, e.ArgExprs)
	sym := c.ctx.UnnarrowedSymbol(e.Symbol())
	switch {
	case c.ctx.SymbolKind(sym) != model.SymbolKindFunction:
		// functionValueCallExpr
		if !c.vars.contains(before, sym) {
			c.ctx.SemanticError("variable may not be initialized", e.GetPosition())
		}
		c.requireModuleVars(after, errors, e, functionValueMessage)
	case c.inThisModule(sym):
		// functionCallHere
		c.requireModuleVars(after, errors, e, moduleCallMessage)
	}
	return after
}

// xmlStep checks an XML step expression. Its extensions run once for each item, possibly never, so what is assigned
// after it is what is assigned after the XML value.
func (c *checker) xmlStep(before varSet, e *ast.BLangXMLStepExpression) varSet {
	after := c.expression(before, e.Expression).after
	current := after
	for _, extension := range e.Extensions {
		switch extension := extension.(type) {
		case *ast.BLangXMLStepIndexExtend:
			current = c.expression(current, extension.Expression).after
		case *ast.BLangXMLStepMethodCallExtend:
			current = expressionOperands(c, current, extension.Invocation.ArgExprs)
		case *ast.BLangXMLStepFilterExtend:
		default:
			c.ctx.InternalError("unexpected xml step extension", extension.GetPosition())
		}
	}
	return after
}

// query checks a query expression. A clause after the first from or join runs once for each member, possibly never, so
// what it assigns does not count after the query. The expressions of limit and collect clauses run once for the whole
// query, so they are checked from what is assigned after the first collection, and what they assign counts.
func (c *checker) query(before varSet, e *ast.BLangQueryExpr) varSet {
	from := e.QueryClauseList[0].(*ast.BLangFromClause)
	after := c.collection(before, from.Collection)
	current := c.iterationVariables(after, from.VariableDefinitionNode)
	for _, clause := range e.QueryClauseList[1:] {
		switch clause := clause.(type) {
		case *ast.BLangLimitClause:
			after = c.expression(after, clause.Expression).after
		case *ast.BLangCollectClause:
			after = c.expression(after, clause.Expression).after
		default:
			current = c.queryClause(current, clause)
		}
	}
	return after
}

// queryClause checks a clause and returns what is assigned before the next one.
func (c *checker) queryClause(before varSet, clause ast.BLangNode) varSet {
	switch clause := clause.(type) {
	case *ast.BLangFromClause:
		// fromClause, fromObject
		return c.iterationVariables(c.collection(before, clause.Collection), clause.VariableDefinitionNode)
	case *ast.BLangJoinClause:
		// joinClause, joinObject
		on := c.expression(before, clause.OnClause.OnExpr).after
		member := c.iterationVariables(c.collection(on, clause.Collection), clause.VariableDefinitionNode)
		equals := c.expression(member, clause.OnClause.EqualsExpr).after
		if clause.IsOuterJoinFlag {
			// The next clause also runs when the joined collection has no member.
			return member
		}
		return equals
	case *ast.BLangLetClause:
		// letClause
		after := before
		for i := range clause.LetVarDeclarations {
			after = c.variableDef(after, &clause.LetVarDeclarations[i])
		}
		return after
	case *ast.BLangWhereClause:
		// whereClause
		return c.expression(before, clause.Expression).after
	case *ast.BLangGroupByClause:
		// groupByClause
		after := before
		for _, key := range clause.GroupingKeyList {
			if key.VariableDef != nil {
				after = c.variableDef(after, key.VariableDef)
			} else {
				after = c.expression(after, key.VariableRef).after
			}
		}
		return after
	case *ast.BLangOrderByClause:
		after := before
		for i := range clause.OrderByKeyList {
			after = c.expression(after, clause.OrderByKeyList[i].Expression).after
		}
		return after
	case *ast.BLangSelectClause:
		return c.expression(before, clause.Expression).after
	case *ast.BLangOnConflictClause:
		return c.expression(before, clause.Expression).after
	default:
		c.ctx.InternalError("unexpected query clause", clause.GetPosition())
		return before
	}
}

// inThisModule reports whether sym is declared in the module being checked. A dependently-typed function is
// instantiated in the module that calls it, but belongs to the module of the function that it instantiates.
func (c *checker) inThisModule(sym model.SymbolRef) bool {
	return c.ctx.SymbolPackage(c.ctx.PolymorphicSymbol(sym)) == c.pkg
}

// requireModuleVars reports node, which runs code that may be of this module, unless every module variable is in before.
// errorsBefore is the value of moduleCodeErrors before the operands of node were checked.
func (c *checker) requireModuleVars(before varSet, errorsBefore int, node ast.Node, message string) {
	if c.moduleCodeErrors == errorsBefore && before.lacksAnyOf(c.module.all) {
		c.ctx.SemanticError(message, node.GetPosition())
		c.moduleCodeErrors++
	}
}
