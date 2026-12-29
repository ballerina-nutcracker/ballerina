// Copyright (c) 2025, WSO2 LLC. (http://www.wso2.com).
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

// Package parser parses Ballerina source code into syntax trees.
package parser

import (
	"errors"
	"math"
	"slices"
	"strings"

	debugcommon "github.com/ballerina-nutcracker/ballerina/common"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/build"
	"github.com/ballerina-nutcracker/ballerina/parser/common"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
	"github.com/ballerina-nutcracker/ballerina/tools/text"
)

type operatorPrecedence uint8

const (
	operatorPrecedenceMemberAccess     operatorPrecedence = iota //  x.k, x.@a, f(x), x.f(y), x[y], x?.k, x.<y>, x/<y>, x/**/<y>, x/*xml-step-extend
	operatorPrecedenceUnary                                      //  (+x), (-x), (~x), (!x), (<T>x), (typeof x),
	operatorPrecedenceExpressionAction                           //  Expression that can also be an action. eg: (check x), (checkpanic x). Same as unary.
	operatorPrecedenceMultiplicative                             //  (x * y), (x / y), (x % y)
	operatorPrecedenceAdditive                                   //  (x + y), (x - y)
	operatorPrecedenceShift                                      //  (x << y), (x >> y), (x >>> y)
	operatorPrecedenceRange                                      //  (x ... y), (x ..< y)
	operatorPrecedenceBinaryCompare                              //  (x < y), (x > y), (x <= y), (x >= y), (x is y)
	operatorPrecedenceEquality                                   //  (x == y), (x != y), (x == y), (x === y), (x !== y)
	operatorPrecedenceBitwiseAnd                                 //  (x & y)
	operatorPrecedenceBitwiseXor                                 //  (x ^ y)
	operatorPrecedenceBitwiseOr                                  //  (x | y)
	operatorPrecedenceLogicalAnd                                 //  (x && y)
	operatorPrecedenceLogicalOr                                  //  (x || y)
	operatorPrecedenceElvisConditional                           //  x ?: y
	operatorPrecedenceConditional                                //  x ? y : z

	operatorPrecedenceAnonFuncOrLet //  (x) => y

	//  Actions cannot reside inside expressions (excluding query-action-or-expr), hence they have the lowest
	//  precedence.
	operatorPrecedenceRemoteCallAction //  (x -> y()),
	operatorPrecedenceAction           //  (start x), ...
	operatorPrecedenceTrap             //  (trap x)

	// A query-action-or-expr or a query-action can have actions in certain clauses.
	operatorPrecedenceQuery //  from x, select x, where x

	operatorPrecedenceDefault //  (start x), ...
)

const defaultOpPrecedence operatorPrecedence = operatorPrecedenceDefault

func (o *operatorPrecedence) isHigherThanOrEqual(other operatorPrecedence, allowActions bool) bool {
	if allowActions {
		if (*o == operatorPrecedenceExpressionAction) && (other == operatorPrecedenceRemoteCallAction) {
			return false
		}
	}
	return uint8(*o) <= uint8(other)
}

type typePrecedence uint8

func (t *typePrecedence) isHigherThanOrEqual(other typePrecedence) bool {
	return uint8(*t) <= uint8(other)
}

const (
	typePrecedenceDistinct        typePrecedence = iota // distinct T
	typePrecedenceArrayOrOptional                       // T[], T?
	typePrecedenceIntersection                          // T1 & T2
	typePrecedenceUnion                                 // T1 | T2
	typePrecedenceDefault                               // function(args) returns T
)

type action uint8

const (
	actionInsert action = iota
	actionRemove
	actionKeep
)

type parserErrorHandler interface {
	SwitchContext(context common.ParserRuleContext)
	GetParentContext() common.ParserRuleContext
	EndContext()
	StartContext(context common.ParserRuleContext)
	Recover(currentCtx common.ParserRuleContext, token build.TransientNode, isCompletion bool) *solution
	GetContextStack() []common.ParserRuleContext
	GetGrandParentContext() common.ParserRuleContext
	ConsumeInvalidToken() build.TransientNode
}

type invalidNodeInfo struct {
	node           build.TransientNode
	diagnosticCode diagnostics.DiagnosticCode
}

type abstractParser struct {
	errorHandler         parserErrorHandler
	tokenReader          *tokenReader
	invalidNodeInfoStack []invalidNodeInfo
	insertedToken        build.TransientNode
	builder              *build.Builder
	ctx                  *context.CompilerContext
	location             diagnostics.Location
}

func (a *abstractParser) internalError(message string) {
	a.ctx.InternalError(message, a.location)
}

func (a *abstractParser) unimplemented(message string) {
	a.ctx.Unimplemented(message, a.location)
}

func newAbstractParserFromTokenReader(tokenReader *tokenReader) abstractParser {
	this := abstractParser{}
	this.invalidNodeInfoStack = make([]invalidNodeInfo, 0)
	this.insertedToken = build.TransientNode{}
	// Default field initializations

	this.tokenReader = tokenReader
	this.builder = tokenReader.builder
	this.errorHandler = nil
	this.ctx = tokenReader.ctx
	this.location = tokenReader.location
	return this
}

func (a *abstractParser) peek() build.TransientNode {
	if a.insertedToken.IsPresent() {
		return a.insertedToken
	}
	return a.tokenReader.Peek()
}

func (a *abstractParser) peekN(n int) build.TransientNode {
	if !a.insertedToken.IsPresent() {
		return a.tokenReader.PeekN(n)
	}
	if n == 1 {
		return a.insertedToken
	}
	if n > 0 {
		n = (n - 1)
	}
	return a.tokenReader.PeekN(n)
}

func (a *abstractParser) consume() build.TransientNode {
	if a.insertedToken.IsPresent() {
		nextToken := a.insertedToken
		a.insertedToken = build.TransientNode{}
		return a.consumeWithInvalidNodesWithToken(nextToken)
	}
	if len(a.invalidNodeInfoStack) == 0 {
		return a.tokenReader.Read()
	}
	return a.consumeWithInvalidNodes()
}

func (a *abstractParser) consumeWithInvalidNodes() build.TransientNode {
	token := a.tokenReader.Read()
	return a.consumeWithInvalidNodesWithToken(token)
}

func (a *abstractParser) consumeWithInvalidNodesWithToken(token build.TransientNode) build.TransientNode {
	newToken := token
	for len(a.invalidNodeInfoStack) > 0 {
		invalidNodeInfo := a.invalidNodeInfoStack[len(a.invalidNodeInfoStack)-1]
		a.invalidNodeInfoStack = a.invalidNodeInfoStack[:len(a.invalidNodeInfoStack)-1]
		newToken = (a.builder.WithLeadingSkipped(newToken, invalidNodeInfo.node,
			invalidNodeInfo.diagnosticCode))
	}
	return newToken
}

func (a *abstractParser) recover(token build.TransientNode, currentCtx common.ParserRuleContext, isCompletion bool) *solution {
	isCompletion = isCompletion || token.Kind() == cst.EOF_TOKEN
	sol := a.errorHandler.Recover(currentCtx, token, isCompletion)
	if sol == nil {
		return &solution{Action: actionKeep, Ctx: currentCtx, TokenKind: cst.EOF_TOKEN, nodes: &solutionNodes{recoveredNode: failedToken(a.builder)}}
	}
	switch sol.Action {
	case actionRemove:
		a.insertedToken = build.TransientNode{}
		a.addInvalidTokenToNextToken(sol.RemovedToken())
	case actionInsert:
		a.insertedToken = (sol.RecoveredNode())
	case actionKeep:
		// Keep the current parser state.
	}
	return sol
}

func (a *abstractParser) insertToken(kind cst.SyntaxKind, context common.ParserRuleContext) {
	a.insertedToken = a.builder.AddDiagnostic(a.builder.MissingToken(kind), context.GetErrorCode())
}

func (a *abstractParser) removeInsertedToken() {
	a.insertedToken = build.TransientNode{}
}

func (a *abstractParser) isInvalidNodeStackEmpty() bool {
	return len(a.invalidNodeInfoStack) == 0
}

func (a *abstractParser) startContext(context common.ParserRuleContext) {
	a.errorHandler.StartContext(context)
}

func (a *abstractParser) endContext() {
	a.errorHandler.EndContext()
}

func (a *abstractParser) getCurrentContext() common.ParserRuleContext {
	return a.errorHandler.GetParentContext()
}

func (a *abstractParser) switchContext(context common.ParserRuleContext) {
	a.errorHandler.SwitchContext(context)
}

func (a *abstractParser) getNextNextToken() build.TransientNode {
	return a.peekN(2)
}

func (a *abstractParser) isNodeListEmpty(node build.TransientNode) bool {
	nodeList, ok := node, node.Kind() == cst.LIST
	if !ok {
		a.internalError("node is not a STNodeList")
		return false
	}
	return (a.builder.ListLen(nodeList) == 0)
}

func (a *abstractParser) cloneWithDiagnosticIfListEmpty(nodeList build.TransientNode, target build.TransientNode, diagnosticCode diagnostics.DiagnosticCode) build.TransientNode {
	if a.isNodeListEmpty(nodeList) {
		return a.builder.AddDiagnostic(target, diagnosticCode)
	}
	return target
}

func (a *abstractParser) updateLastNodeInListWithInvalidNode(nodeList []build.TransientNode, invalidParam build.TransientNode, diagnosticCode diagnostics.DiagnosticCode) []build.TransientNode {
	prevNode := nodeList[len(nodeList)-1]
	nodeList = nodeList[:len(nodeList)-1]
	newNode := a.builder.WithTrailingSkipped(prevNode, invalidParam, diagnosticCode)
	nodeList = append(nodeList, newNode)
	return nodeList
}

func (a *abstractParser) updateFirstNodeInListWithLeadingInvalidNode(nodeList []build.TransientNode, invalidParam build.TransientNode, diagnosticCode diagnostics.DiagnosticCode) {
	a.updateANodeInListWithLeadingInvalidNode(nodeList, 0, invalidParam, diagnosticCode)
}

func (a *abstractParser) updateANodeInListWithLeadingInvalidNode(nodeList []build.TransientNode, indexOfTheNode int, invalidParam build.TransientNode, diagnosticCode diagnostics.DiagnosticCode) {
	node := nodeList[indexOfTheNode]
	newNode := a.builder.WithLeadingSkipped(node, invalidParam, diagnosticCode)
	nodeList[indexOfTheNode] = newNode
}

func (a *abstractParser) invalidateRestAndAddToTrailingMinutiae(node build.TransientNode) build.TransientNode {
	node = a.addInvalidNodeStackToTrailingMinutiae(node)
	for a.peek().Kind() != cst.EOF_TOKEN {
		invalidToken := a.consume()
		node = a.builder.WithTrailingSkipped(node, invalidToken, &common.ERROR_INVALID_TOKEN)
	}
	return node
}

func (a *abstractParser) addInvalidNodeStackToTrailingMinutiae(node build.TransientNode) build.TransientNode {
	for len(a.invalidNodeInfoStack) != 0 {
		invalidNodeInfo := a.invalidNodeInfoStack[len(a.invalidNodeInfoStack)-1]
		a.invalidNodeInfoStack = a.invalidNodeInfoStack[:len(a.invalidNodeInfoStack)-1]
		node = a.builder.WithTrailingSkipped(node, invalidNodeInfo.node, invalidNodeInfo.diagnosticCode)
	}
	return node
}

func (a *abstractParser) addInvalidNodeToNextToken(invalidNode build.TransientNode, diagnosticCode diagnostics.DiagnosticCode) {
	a.invalidNodeInfoStack = append(a.invalidNodeInfoStack, invalidNodeInfo{node: invalidNode, diagnosticCode: diagnosticCode})
}

func (a *abstractParser) addInvalidTokenToNextToken(invalidNode build.TransientNode) {
	a.invalidNodeInfoStack = append(a.invalidNodeInfoStack, invalidNodeInfo{node: invalidNode, diagnosticCode: &common.ERROR_INVALID_TOKEN})
}

type ballerinaParser struct {
	abstractParser
	// The lexers and parsers of XML template content and of documentation strings. Each is
	// created when the file first needs it and reused for every later template or documentation
	// string, which are parsed one at a time.
	xmlLexer            *xmlLexer
	xmlParser           *xmlParser
	documentationLexer  *documentationLexer
	documentationParser *documentationParser
}

func newBallerinaParserFromTokenReader(tokenReader *tokenReader) ballerinaParser {
	this := ballerinaParser{
		tokenReader:          tokenReader,
		invalidNodeInfoStack: make([]invalidNodeInfo, 0),
		insertedToken:        build.TransientNode{},
		builder:              tokenReader.builder,
		ctx:                  tokenReader.ctx,
		location:             tokenReader.location,
	}
	errorHandler := newBallerinaParserErrorHandlerFromTokenReader(this.tokenReader)
	this.errorHandler = &errorHandler
	return this
}

func isParameterizedTypeToken(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.TYPEDESC_KEYWORD, cst.FUTURE_KEYWORD, cst.XML_KEYWORD, cst.ERROR_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) createBuiltinSimpleNameReference(token build.TransientNode) build.TransientNode {
	typeKind := b.getBuiltinTypeSyntaxKind(token.Kind())
	return b.builder.CreateBuiltinSimpleNameReferenceNode(typeKind, token)
}

func isCompoundBinaryOperator(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.PLUS_TOKEN,
		cst.MINUS_TOKEN,
		cst.SLASH_TOKEN,
		cst.ASTERISK_TOKEN,
		cst.BITWISE_AND_TOKEN,
		cst.BITWISE_XOR_TOKEN,
		cst.PIPE_TOKEN,
		cst.DOUBLE_LT_TOKEN,
		cst.DOUBLE_GT_TOKEN,
		cst.TRIPPLE_GT_TOKEN:
		return true
	default:
		return false
	}
}

func isTypeStartingToken(nextTokenKind cst.SyntaxKind, nextNextToken build.TransientNode) bool {
	switch nextTokenKind {
	case cst.IDENTIFIER_TOKEN,
		cst.SERVICE_KEYWORD,
		cst.RECORD_KEYWORD,
		cst.OBJECT_KEYWORD,
		cst.ABSTRACT_KEYWORD,
		cst.CLIENT_KEYWORD,
		cst.OPEN_PAREN_TOKEN,
		cst.MAP_KEYWORD,
		cst.STREAM_KEYWORD,
		cst.TABLE_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.OPEN_BRACKET_TOKEN,
		cst.DISTINCT_KEYWORD,
		cst.ISOLATED_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD,
		cst.TRANSACTION_KEYWORD,
		cst.NATURAL_KEYWORD:
		return true
	default:
		if isParameterizedTypeToken(nextTokenKind) {
			return true
		}
		if isSingletonTypeDescStart(nextTokenKind, nextNextToken) {
			return true
		}
		return isSimpleType(nextTokenKind)
	}
}

func isSimpleType(nodeKind cst.SyntaxKind) bool {
	switch nodeKind {
	case cst.INT_KEYWORD,
		cst.FLOAT_KEYWORD,
		cst.DECIMAL_KEYWORD,
		cst.BOOLEAN_KEYWORD,
		cst.STRING_KEYWORD,
		cst.BYTE_KEYWORD,
		cst.JSON_KEYWORD,
		cst.HANDLE_KEYWORD,
		cst.ANY_KEYWORD,
		cst.ANYDATA_KEYWORD,
		cst.NEVER_KEYWORD,
		cst.VAR_KEYWORD,
		cst.READONLY_KEYWORD:
		return true
	default:
		return false
	}
}

func isPredeclaredPrefix(nodeKind cst.SyntaxKind) bool {
	switch nodeKind {
	case cst.BOOLEAN_KEYWORD,
		cst.DECIMAL_KEYWORD,
		cst.ERROR_KEYWORD,
		cst.FLOAT_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.FUTURE_KEYWORD,
		cst.INT_KEYWORD,
		cst.MAP_KEYWORD,
		cst.NATURAL_KEYWORD,
		cst.OBJECT_KEYWORD,
		cst.STREAM_KEYWORD,
		cst.STRING_KEYWORD,
		cst.TABLE_KEYWORD,
		cst.TRANSACTION_KEYWORD,
		cst.TYPEDESC_KEYWORD,
		cst.XML_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) getBuiltinTypeSyntaxKind(typeKeyword cst.SyntaxKind) cst.SyntaxKind {
	switch typeKeyword {
	case cst.INT_KEYWORD:
		return cst.INT_TYPE_DESC
	case cst.FLOAT_KEYWORD:
		return cst.FLOAT_TYPE_DESC
	case cst.DECIMAL_KEYWORD:
		return cst.DECIMAL_TYPE_DESC
	case cst.BOOLEAN_KEYWORD:
		return cst.BOOLEAN_TYPE_DESC
	case cst.STRING_KEYWORD:
		return cst.STRING_TYPE_DESC
	case cst.BYTE_KEYWORD:
		return cst.BYTE_TYPE_DESC
	case cst.JSON_KEYWORD:
		return cst.JSON_TYPE_DESC
	case cst.HANDLE_KEYWORD:
		return cst.HANDLE_TYPE_DESC
	case cst.ANY_KEYWORD:
		return cst.ANY_TYPE_DESC
	case cst.ANYDATA_KEYWORD:
		return cst.ANYDATA_TYPE_DESC
	case cst.NEVER_KEYWORD:
		return cst.NEVER_TYPE_DESC
	case cst.VAR_KEYWORD:
		return cst.VAR_TYPE_DESC
	case cst.READONLY_KEYWORD:
		return cst.READONLY_TYPE_DESC
	default:
		b.internalError(typeKeyword.StrValue() + "is not a built-in type")
		return cst.NONE
	}
}

func isKeyKeyword(builder *build.Builder, token build.TransientNode) bool {
	return ((token.Kind() == cst.IDENTIFIER_TOKEN) && key == builder.Text(token))
}

func isNaturalKeyword(builder *build.Builder, token build.TransientNode) bool {
	return ((token.Kind() == cst.IDENTIFIER_TOKEN) && natural == (builder.Text(token)))
}

func isEndOfLetVarDeclarations(builder *build.Builder, nextToken build.TransientNode, nextNextToken build.TransientNode) bool {
	tokenKind := nextToken.Kind()
	switch tokenKind {
	case cst.COMMA_TOKEN, cst.AT_TOKEN:
		return false
	case cst.IN_KEYWORD:
		return true
	default:
		return (isGroupOrCollectKeyword(builder, nextToken) || (!isTypeStartingToken(tokenKind, nextNextToken)))
	}
}

func isGroupOrCollectKeyword(builder *build.Builder, nextToken build.TransientNode) bool {
	return (isKeywordMatch(builder, cst.COLLECT_KEYWORD, nextToken) || isKeywordMatch(builder, cst.GROUP_KEYWORD, nextToken))
}

func isKeywordMatch(builder *build.Builder, syntaxKind cst.SyntaxKind, token build.TransientNode) bool {
	return ((token.Kind() == cst.IDENTIFIER_TOKEN) && syntaxKind.StrValue() == (builder.Text(token)))
}

func isSingletonTypeDescStart(tokenKind cst.SyntaxKind, nextNextToken build.TransientNode) bool {
	switch tokenKind {
	case cst.STRING_LITERAL_TOKEN,
		cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.NULL_KEYWORD:
		return true
	case cst.PLUS_TOKEN, cst.MINUS_TOKEN:
		return isIntOrFloat(nextNextToken)
	default:
		return false
	}
}

func isIntOrFloat(token build.TransientNode) bool {
	switch token.Kind() {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		return true
	default:
		return false
	}
}

func isValidBase16LiteralContent(content string) bool {
	hexDigitCount := 0
	charArray := []byte(content)
	for _, c := range charArray {
		switch c {
		case tab,
			newline,
			carriageReturn,
			space:
		default:
			if isHexDigit(c) {
				hexDigitCount++
			} else {
				return false
			}
		}
	}
	return ((hexDigitCount % 2) == 0)
}

func isValidBase64LiteralContent(content string) bool {
	charArray := []byte(content)
	base64CharCount := 0
	paddingCharCount := 0
	for _, c := range charArray {
		switch c {
		case tab,
			newline,
			carriageReturn,
			space:
		case equal:
			paddingCharCount++
		default:
			if isBase64Char(c) {
				if paddingCharCount == 0 {
					base64CharCount++
				} else {
					return false
				}
			} else {
				return false
			}
		}
	}
	if paddingCharCount > 2 {
		return false
	} else if paddingCharCount == 0 {
		return ((base64CharCount % 4) == 0)
	} else {
		return base64CharCount%4 == 4-paddingCharCount
	}
}

func isBase64Char(c byte) bool {
	if ('a' <= c) && (c <= 'z') {
		return true
	}
	if ('A' <= c) && (c <= 'Z') {
		return true
	}
	if (c == '+') || (c == '/') {
		return true
	}
	return isDigit(c)
}

func isHexDigit(c byte) bool {
	if ('a' <= c) && (c <= 'f') {
		return true
	}
	if ('A' <= c) && (c <= 'F') {
		return true
	}
	return isDigit(c)
}

func isDigit(c byte) bool {
	return (('0' <= c) && (c <= '9'))
}

func (b *ballerinaParser) Parse() build.TransientNode {
	return b.parseCompUnit()
}

func (b *ballerinaParser) ParseImports() build.TransientNode {
	return b.parseCompUnitImports()
}

func (b *ballerinaParser) ParseAsStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	stmt := b.parseStatement()
	if (!stmt.IsPresent()) || b.validateStatement(stmt) {
		stmt = b.createMissingSimpleVarDecl(false)
		stmt = b.invalidateRestAndAddToTrailingMinutiae(stmt)
		return stmt
	}
	if stmt.Kind() == cst.NAMED_WORKER_DECLARATION {
		b.addInvalidNodeToNextToken(stmt, &common.ERROR_NAMED_WORKER_NOT_ALLOWED_HERE)
		stmt = b.createMissingSimpleVarDecl(false)
		stmt = b.invalidateRestAndAddToTrailingMinutiae(stmt)
		return stmt
	}
	stmt = b.invalidateRestAndAddToTrailingMinutiae(stmt)
	return stmt
}

func (b *ballerinaParser) ParseAsBlockStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	b.startContext(common.PARSER_RULE_CONTEXT_WHILE_BLOCK)
	blockStmtNode := b.parseBlockNode()
	blockStmtNode = b.invalidateRestAndAddToTrailingMinutiae(blockStmtNode)
	return blockStmtNode
}

func (b *ballerinaParser) ParseAsStatements() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	stmtsNode := b.parseStatements()
	stmtNodeList, ok := stmtsNode, stmtsNode.Kind() == cst.LIST
	if !ok {
		b.internalError("stmtsNode is not a STNodeList")
		return build.TransientNode{}
	}
	stmts := b.builder.Scratch()
	for i := 0; i < (b.builder.ListLen(stmtNodeList) - 1); i++ {
		stmts = append(stmts, b.builder.ListAt(stmtNodeList, i))
	}
	var lastStmt build.TransientNode
	if b.builder.ListLen(stmtNodeList) == 0 {
		lastStmt = b.createMissingSimpleVarDecl(false)
	} else {
		lastStmt = b.builder.ListAt(stmtNodeList, b.builder.ListLen(stmtNodeList)-1)
	}
	lastStmt = b.invalidateRestAndAddToTrailingMinutiae(lastStmt)
	stmts = append(stmts, lastStmt)
	stmtsList := b.builder.List(stmts)
	b.builder.Release(stmts)
	return stmtsList
}

func (b *ballerinaParser) ParseAsExpression() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	expr := b.parseExpression()
	expr = b.invalidateRestAndAddToTrailingMinutiae(expr)
	return expr
}

func (b *ballerinaParser) ParseAsActionOrExpression() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	actionOrExpr := b.parseActionOrExpression()
	actionOrExpr = b.invalidateRestAndAddToTrailingMinutiae(actionOrExpr)
	return actionOrExpr
}

func (b *ballerinaParser) ParseAsModuleMemberDeclaration() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	topLevelNode := b.parseTopLevelNode()
	if !topLevelNode.IsPresent() {
		topLevelNode = b.createMissingSimpleVarDecl(true)
	}
	if topLevelNode.Kind() == cst.IMPORT_DECLARATION {
		temp := topLevelNode
		topLevelNode = b.createMissingSimpleVarDecl(true)
		topLevelNode = b.builder.WithTrailingSkipped(topLevelNode, temp, nil)
	}
	topLevelNode = b.invalidateRestAndAddToTrailingMinutiae(topLevelNode)
	return topLevelNode
}

func (b *ballerinaParser) ParseAsImportDeclaration() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	importDecl := b.parseImportDecl()
	importDecl = b.invalidateRestAndAddToTrailingMinutiae(importDecl)
	return importDecl
}

func (b *ballerinaParser) ParseAsTypeDescriptor() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_MODULE_TYPE_DEFINITION)
	typeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_DEF)
	typeDesc = b.invalidateRestAndAddToTrailingMinutiae(typeDesc)
	return typeDesc
}

func (b *ballerinaParser) ParseAsBindingPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	bindingPattern := b.parseBindingPattern()
	bindingPattern = b.invalidateRestAndAddToTrailingMinutiae(bindingPattern)
	return bindingPattern
}

func (b *ballerinaParser) ParseAsFunctionBodyBlock() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	funcBodyBlock := b.parseFunctionBodyBlock(false)
	funcBodyBlock = b.invalidateRestAndAddToTrailingMinutiae(funcBodyBlock)
	return funcBodyBlock
}

func (b *ballerinaParser) ParseAsObjectMember() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_SERVICE_DECL)
	b.startContext(common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER)
	objectMember := b.parseObjectMember(common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER)
	if !objectMember.IsPresent() {
		objectMember = b.createMissingSimpleObjectField()
	}
	objectMember = b.invalidateRestAndAddToTrailingMinutiae(objectMember)
	return objectMember
}

func (b *ballerinaParser) ParseAsIntermediateClause(allowActions bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	b.startContext(common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION)
	var intermediateClause build.TransientNode
	if !b.isEndOfIntermediateClause(b.peek().Kind()) {
		intermediateClause = b.parseIntermediateClause(true, allowActions)
	}
	if !intermediateClause.IsPresent() {
		intermediateClause = b.createMissingWhereClause()
	}
	if intermediateClause.Kind() == cst.SELECT_CLAUSE {
		temp := intermediateClause
		intermediateClause = b.createMissingWhereClause()
		intermediateClause = b.builder.WithTrailingSkipped(intermediateClause, temp, nil)
	}
	intermediateClause = b.invalidateRestAndAddToTrailingMinutiae(intermediateClause)
	return intermediateClause
}

func (b *ballerinaParser) ParseAsLetVarDeclaration(allowActions bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	b.switchContext(common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION)
	b.switchContext(common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL)
	letVarDeclaration := b.parseLetVarDecl(common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL, true, allowActions)
	letVarDeclaration = b.invalidateRestAndAddToTrailingMinutiae(letVarDeclaration)
	return letVarDeclaration
}

func (b *ballerinaParser) ParseAsAnnotation() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOTATIONS)
	annotation := b.parseAnnotation()
	annotation = b.invalidateRestAndAddToTrailingMinutiae(annotation)
	return annotation
}

func (b *ballerinaParser) ParseAsMarkdownDocumentation() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	markdownDoc := b.parseMarkdownDocumentation()
	if b.builder.SourceText(markdownDoc) == "" {
		missingHash := b.builder.AddDiagnostic(b.builder.MissingToken(cst.HASH_TOKEN),
			&common.WARNING_MISSING_HASH_TOKEN)
		docLine := b.builder.CreateMarkdownDocumentationLineNode(cst.MARKDOWN_DOCUMENTATION_LINE,
			missingHash, b.builder.EmptyList())
		markdownDoc = b.builder.CreateMarkdownDocumentationNode(b.builder.List([]build.TransientNode{docLine}))
	}
	markdownDoc = b.invalidateRestAndAddToTrailingMinutiae(markdownDoc)
	return markdownDoc
}

func (b *ballerinaParser) ParseWithContext(context common.ParserRuleContext) build.TransientNode {
	switch context {
	case common.PARSER_RULE_CONTEXT_COMP_UNIT:
		return b.parseCompUnit()
	case common.PARSER_RULE_CONTEXT_TOP_LEVEL_NODE:
		b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
		return b.parseTopLevelNode()
	case common.PARSER_RULE_CONTEXT_STATEMENT:
		b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
		b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
		return b.parseStatement()
	case common.PARSER_RULE_CONTEXT_EXPRESSION:
		b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
		b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		return b.parseExpression()
	default:
		b.internalError("Cannot start parsing from: " + context.String())
		return build.TransientNode{}
	}
}

func (b *ballerinaParser) parseCompUnit() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	var otherDecls []build.TransientNode
	importDecls := b.builder.Scratch()
	processImports := true
	token := b.peek()
	for token.Kind() != cst.EOF_TOKEN {
		decl := b.parseTopLevelNode()
		if !decl.IsPresent() {
			break
		}
		if decl.Kind() == cst.IMPORT_DECLARATION {
			if processImports {
				importDecls = append(importDecls, decl)
			} else {
				b.updateLastNodeInListWithInvalidNode(otherDecls, decl,
					&common.ERROR_IMPORT_DECLARATION_AFTER_OTHER_DECLARATIONS)
			}
		} else {
			if processImports {
				processImports = false
			}
			otherDecls = append(otherDecls, decl)
		}
		token = b.peek()
	}
	eof := b.consume()
	b.endContext()
	importDeclsList := b.builder.List(importDecls)
	b.builder.Release(importDecls)
	return b.builder.CreateModulePartNode(importDeclsList, b.builder.List(otherDecls), eof)
}

func (b *ballerinaParser) parseCompUnitImports() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	importDecls := b.builder.Scratch()
	for b.peek().Kind() == cst.IMPORT_KEYWORD {
		importDecls = append(importDecls, b.parseImportDecl())
	}
	b.endContext()
	importDeclsList := b.builder.List(importDecls)
	b.builder.Release(importDecls)
	return b.builder.CreateModulePartNode(
		importDeclsList,
		b.builder.EmptyList(),
		b.builder.MissingToken(cst.EOF_TOKEN),
	)
}

func (b *ballerinaParser) parseTopLevelNode() build.TransientNode {
	nextToken := b.peek()
	var metadata build.TransientNode
	switch nextToken.Kind() {
	case cst.EOF_TOKEN:
		return build.TransientNode{}
	case cst.DOCUMENTATION_STRING, cst.AT_TOKEN:
		metadata = b.parseMetaData()
		return b.parseTopLevelNodeWithMetadata(metadata)
	case cst.IMPORT_KEYWORD,
		cst.FINAL_KEYWORD,
		cst.PUBLIC_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.CONST_KEYWORD,
		cst.ANNOTATION_KEYWORD,
		cst.XMLNS_KEYWORD,
		cst.ENUM_KEYWORD,
		cst.CLASS_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD,
		cst.ISOLATED_KEYWORD,
		cst.DISTINCT_KEYWORD,
		cst.CLIENT_KEYWORD,
		cst.READONLY_KEYWORD,
		cst.CONFIGURABLE_KEYWORD,
		cst.SERVICE_KEYWORD:
		metadata = build.TransientNode{}
	case cst.RESOURCE_KEYWORD, cst.REMOTE_KEYWORD:
		b.reportInvalidQualifier(b.consume())
		return b.parseTopLevelNode()
	case cst.IDENTIFIER_TOKEN:
		if b.isModuleVarDeclStart(1) || nextToken.IsMissing() {
			return b.parseModuleVarDecl(build.TransientNode{})
		}
		fallthrough
	default:
		if isTypeStartingToken(nextToken.Kind(), b.getNextNextToken()) && (nextToken.Kind() != cst.IDENTIFIER_TOKEN) {
			metadata = build.TransientNode{}
			break
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TOP_LEVEL_NODE)
		if solution.Action == actionKeep {
			metadata = build.TransientNode{}
			break
		}
		return b.parseTopLevelNode()
	}
	return b.parseTopLevelNodeWithMetadata(metadata)
}

func (b *ballerinaParser) parseTopLevelNodeWithMetadata(metadata build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	var publicQualifier build.TransientNode
	switch nextToken.Kind() {
	case cst.EOF_TOKEN:
		if metadata.IsPresent() {
			metadaNode, ok := metadata, cst.TypeOf(metadata.Kind()) == cst.TypeMetadataNode
			if !ok {
				b.internalError("metadata is not a STMetadataNode")
				return build.TransientNode{}
			}
			metadata = b.addMetadataNotAttachedDiagnostic(metadaNode)
			return b.createMissingSimpleVarDeclInner(metadata, true)
		}
		return build.TransientNode{}
	case cst.PUBLIC_KEYWORD:
		publicQualifier = b.consume()
	case cst.FUNCTION_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.CONST_KEYWORD,
		cst.FINAL_KEYWORD,
		cst.IMPORT_KEYWORD,
		cst.ANNOTATION_KEYWORD,
		cst.XMLNS_KEYWORD,
		cst.ENUM_KEYWORD,
		cst.CLASS_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD,
		cst.ISOLATED_KEYWORD,
		cst.DISTINCT_KEYWORD,
		cst.CLIENT_KEYWORD,
		cst.READONLY_KEYWORD,
		cst.SERVICE_KEYWORD,
		cst.CONFIGURABLE_KEYWORD:
		break
	case cst.RESOURCE_KEYWORD, cst.REMOTE_KEYWORD:
		b.reportInvalidQualifier(b.consume())
		return b.parseTopLevelNodeWithMetadata(metadata)
	case cst.IDENTIFIER_TOKEN:
		if b.isModuleVarDeclStart(1) {
			return b.parseModuleVarDecl(metadata)
		}
		fallthrough
	default:
		if b.isTypeStartingToken(nextToken.Kind()) && (nextToken.Kind() != cst.IDENTIFIER_TOKEN) {
			break
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TOP_LEVEL_NODE_WITHOUT_METADATA)
		if solution.Action == actionKeep {
			publicQualifier = build.TransientNode{}
			break
		}
		return b.parseTopLevelNodeWithMetadata(metadata)
	}
	return b.parseTopLevelNodeWithQualifiers(metadata, publicQualifier)
}

func (b *ballerinaParser) addMetadataNotAttachedDiagnostic(metadata build.TransientNode) build.TransientNode {
	docString := b.builder.MetadataDocumentationString(metadata)
	if docString.IsPresent() {
		docString = b.builder.AddDiagnostic(docString, &common.ERROR_DOCUMENTATION_NOT_ATTACHED_TO_A_CONSTRUCT)
	}
	annotList, ok := b.builder.MetadataAnnotations(metadata), b.builder.MetadataAnnotations(metadata).Kind() == cst.LIST
	if !ok {
		b.internalError("annotations is not a STNodeList")
		return build.TransientNode{}
	}
	annotations := b.addAnnotNotAttachedDiagnostic(annotList)
	return b.builder.CreateMetadataNode(docString, annotations)
}

func (b *ballerinaParser) addAnnotNotAttachedDiagnostic(annotList build.TransientNode) build.TransientNode {
	annotations := b.builder.Scratch()
	for i := range b.builder.ListLen(annotList) {
		annotation := b.builder.ListAt(annotList, i)
		annotations = append(annotations, b.builder.AddDiagnostic(annotation, &common.ERROR_ANNOTATION_NOT_ATTACHED_TO_A_CONSTRUCT))
	}
	list := b.builder.List(annotations)
	b.builder.Release(annotations)
	return list
}

func (b *ballerinaParser) isModuleVarDeclStart(lookahead int) bool {
	nextToken := b.peekN(lookahead + 1)
	switch nextToken.Kind() {
	case cst.EQUAL_TOKEN, // Scenario: foo = . Even though this is not valid, consider this as a var-decl and
		// continue;
		cst.OPEN_BRACKET_TOKEN,  // Scenario foo[] (Array type descriptor with custom type)
		cst.QUESTION_MARK_TOKEN, // Scenario foo? (Optional type descriptor with custom type)
		cst.PIPE_TOKEN,          // Scenario foo | (Union type descriptor with custom type)
		cst.BITWISE_AND_TOKEN,   // Scenario foo & (Intersection type descriptor with custom type)
		cst.OPEN_BRACE_TOKEN,    // Scenario foo{} (mapping-binding-pattern)
		cst.ERROR_KEYWORD,       // Scenario foo error (error-binding-pattern)
		cst.EOF_TOKEN:
		return true
	case cst.IDENTIFIER_TOKEN:
		switch b.peekN(lookahead + 2).Kind() {
		case cst.EQUAL_TOKEN,
			// Scenario: foo bar =
			cst.SEMICOLON_TOKEN,
			// Scenario: foo bar;
			cst.EOF_TOKEN:
			return true
		default:
			return false
		}
	case cst.COLON_TOKEN:
		if lookahead > 1 {
			return false
		}
		switch b.peekN(lookahead + 2).Kind() {
		case cst.IDENTIFIER_TOKEN:
			return b.isModuleVarDeclStart(lookahead + 2)
		case cst.EOF_TOKEN:
			return true
		default:
			return false
		}
	default:
		return false
	}
}

func (b *ballerinaParser) parseImportDecl() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_IMPORT_DECL)
	b.tokenReader.StartMode(parserModeImportMode)
	importKeyword := b.parseImportKeyword()
	identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_IMPORT_ORG_OR_MODULE_NAME)
	importDecl := b.parseImportDeclWithIdentifier(importKeyword, identifier)
	b.tokenReader.EndMode()
	b.endContext()
	return importDecl
}

func (b *ballerinaParser) parseImportKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IMPORT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IMPORT_KEYWORD)
		return b.parseImportKeyword()
	}
}

func (b *ballerinaParser) parseIdentifier(currentCtx common.ParserRuleContext) build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else if token.Kind() == cst.MAP_KEYWORD {
		mapKeyword := b.consume()
		return b.builder.WithoutDiagnostics(b.builder.Rekind(mapKeyword, cst.IDENTIFIER_TOKEN))
	} else {
		b.recoverWithBlockContext(token, currentCtx)
		return b.parseIdentifier(currentCtx)
	}
}

func (b *ballerinaParser) parseImportDeclWithIdentifier(importKeyword build.TransientNode, identifier build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	var orgName build.TransientNode
	var moduleName build.TransientNode
	var alias build.TransientNode
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN:
		slash := b.parseSlashToken()
		orgName = b.builder.CreateImportOrgNameNode(identifier, slash)
		moduleName = b.parseModuleName()
		alias = b.parseImportPrefixDecl()
	case cst.DOT_TOKEN, cst.AS_KEYWORD:
		orgName = build.TransientNode{}
		moduleName = b.parseModuleNameInner(identifier)
		alias = b.parseImportPrefixDecl()
	case cst.SEMICOLON_TOKEN:
		orgName = build.TransientNode{}
		moduleName = b.parseModuleNameInner(identifier)
		alias = build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_IMPORT_DECL_ORG_OR_MODULE_NAME_RHS)
		return b.parseImportDeclWithIdentifier(importKeyword, identifier)
	}
	semicolon := b.parseSemicolon()
	return b.builder.CreateImportDeclarationNode(importKeyword, orgName, moduleName, alias, semicolon)
}

func (b *ballerinaParser) parseSlashToken() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SLASH_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SLASH)
		return b.parseSlashToken()
	}
}

func (b *ballerinaParser) parseDotToken() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.DOT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_DOT)
		return b.parseDotToken()
	}
}

func (b *ballerinaParser) parseModuleName() build.TransientNode {
	moduleNameStart := b.parseIdentifier(common.PARSER_RULE_CONTEXT_IMPORT_MODULE_NAME)
	return b.parseModuleNameInner(moduleNameStart)
}

func (b *ballerinaParser) parseModuleNameInner(moduleNameStart build.TransientNode) build.TransientNode {
	moduleNameParts := b.builder.Scratch()
	moduleNameParts = append(moduleNameParts, moduleNameStart)
	nextToken := b.peek()
	for !b.isEndOfImportDecl(nextToken) {
		moduleNameSeparator := b.parseModuleNameRhs()
		if !moduleNameSeparator.IsPresent() {
			break
		}

		moduleNameParts = append(moduleNameParts, moduleNameSeparator)
		moduleNameParts = append(moduleNameParts, b.parseIdentifier(common.PARSER_RULE_CONTEXT_IMPORT_MODULE_NAME))
		nextToken = b.peek()
	}
	moduleNamePartsList := b.builder.List(moduleNameParts)
	b.builder.Release(moduleNameParts)
	return moduleNamePartsList
}

func (b *ballerinaParser) parseModuleNameRhs() build.TransientNode {
	switch b.peek().Kind() {
	case cst.DOT_TOKEN:
		return b.consume()
	case cst.AS_KEYWORD, cst.SEMICOLON_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_AFTER_IMPORT_MODULE_NAME)
		return b.parseModuleNameRhs()
	}
}

func (b *ballerinaParser) isEndOfImportDecl(nextToken build.TransientNode) bool {
	switch nextToken.Kind() {
	case cst.SEMICOLON_TOKEN,
		cst.PUBLIC_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.ABSTRACT_KEYWORD,
		cst.CONST_KEYWORD,
		cst.EOF_TOKEN,
		cst.SERVICE_KEYWORD,
		cst.IMPORT_KEYWORD,
		cst.FINAL_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD,
		cst.ISOLATED_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseDecimalIntLiteral(context common.ParserRuleContext) build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.DECIMAL_INTEGER_LITERAL_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), context)
		return b.parseDecimalIntLiteral(context)
	}
}

func (b *ballerinaParser) parseImportPrefixDecl() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.AS_KEYWORD:
		asKeyword := b.parseAsKeyword()
		prefix := b.parseImportPrefix()
		return b.builder.CreateImportPrefixNode(asKeyword, prefix)
	case cst.SEMICOLON_TOKEN:
		return build.TransientNode{}
	default:
		if b.isEndOfImportDecl(nextToken) {
			return build.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_IMPORT_PREFIX_DECL)
		return b.parseImportPrefixDecl()
	}
}

func (b *ballerinaParser) parseAsKeyword() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.AS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_AS_KEYWORD)
		return b.parseAsKeyword()
	}
}

func (b *ballerinaParser) parseImportPrefix() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.IDENTIFIER_TOKEN {
		identifier := b.consume()
		if b.isUnderscoreToken(identifier) {
			return b.getUnderscoreKeyword(identifier)
		}
		return identifier
	} else if isPredeclaredPrefix(nextToken.Kind()) {
		preDeclaredPrefix := b.consume()
		return b.builder.WithoutDiagnostics(b.builder.Rekind(preDeclaredPrefix, cst.IDENTIFIER_TOKEN))
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_IMPORT_PREFIX)
		return b.parseImportPrefix()
	}
}

func (b *ballerinaParser) parseTopLevelNodeWithQualifiers(metadata, publicQualifier build.TransientNode) build.TransientNode {
	res, _ := b.parseTopLevelNodeInner(metadata, publicQualifier, nil)
	return res
}

func (b *ballerinaParser) parseTopLevelNodeInner(metadata, publicQualifier build.TransientNode, qualifiers []build.TransientNode) (build.TransientNode, []build.TransientNode) {
	qualifiers = b.parseTopLevelQualifiers(qualifiers)
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.EOF_TOKEN:
		return b.createMissingSimpleVarDeclInnerWithQualifiers(metadata, publicQualifier, qualifiers, true), qualifiers
	case cst.FUNCTION_KEYWORD:
		return b.parseFuncDefOrFuncTypeDesc(metadata, publicQualifier, qualifiers, false, false), qualifiers
	case cst.TYPE_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseModuleTypeDefinition(metadata, publicQualifier), qualifiers
	case cst.CLASS_KEYWORD:
		return b.parseClassDefinition(metadata, publicQualifier, qualifiers), qualifiers
	case cst.LISTENER_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseListenerDeclaration(metadata, publicQualifier), qualifiers
	case cst.CONST_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseConstantDeclaration(metadata, publicQualifier), qualifiers
	case cst.ANNOTATION_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		constKeyword := build.TransientNode{}
		return b.parseAnnotationDeclaration(metadata, publicQualifier, constKeyword), qualifiers
	case cst.IMPORT_KEYWORD:
		b.reportInvalidMetaData(metadata)
		b.reportInvalidQualifier(publicQualifier)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseImportDecl(), qualifiers
	case cst.XMLNS_KEYWORD:
		b.reportInvalidMetaData(metadata)
		b.reportInvalidQualifier(publicQualifier)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseXMLNamespaceDeclaration(true), qualifiers
	case cst.ENUM_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseEnumDeclaration(metadata, publicQualifier), qualifiers
	case cst.RESOURCE_KEYWORD, cst.REMOTE_KEYWORD:
		b.reportInvalidQualifier(b.consume())
		return b.parseTopLevelNodeInner(metadata, publicQualifier, qualifiers)
	case cst.IDENTIFIER_TOKEN:
		if b.isModuleVarDeclStart(1) {
			return b.parseModuleVarDeclInner(metadata, publicQualifier, qualifiers)
		}
		fallthrough
	default:
		if b.isPossibleServiceDecl(qualifiers) {
			return b.parseServiceDeclOrVarDecl(metadata, publicQualifier, qualifiers), qualifiers
		}
		if b.isTypeStartingToken(nextToken.Kind()) && (nextToken.Kind() != cst.IDENTIFIER_TOKEN) {
			return b.parseModuleVarDeclInner(metadata, publicQualifier, qualifiers)
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TOP_LEVEL_NODE_WITHOUT_MODIFIER)
		if solution.Action == actionKeep {
			return b.parseModuleVarDeclInner(metadata, publicQualifier, qualifiers)
		}
		return b.parseTopLevelNodeInner(metadata, publicQualifier, qualifiers)
	}
}

func (b *ballerinaParser) parseModuleVarDecl(metadata build.TransientNode) build.TransientNode {
	var emptyList []build.TransientNode
	publicQualifier := build.TransientNode{}
	res, _ := b.parseVariableDeclInner(metadata, publicQualifier, emptyList, emptyList, true)
	return res
}

func (b *ballerinaParser) parseModuleVarDeclInner(metadata build.TransientNode, publicQualifier build.TransientNode, topLevelQualifiers []build.TransientNode) (build.TransientNode, []build.TransientNode) {
	varDeclQuals, topLevelQualifiers := b.extractVarDeclQualifiers(topLevelQualifiers, true)
	res, _ := b.parseVariableDeclInner(metadata, publicQualifier, varDeclQuals, topLevelQualifiers, true)
	return res, topLevelQualifiers
}

func (b *ballerinaParser) extractVarDeclQualifiers(qualifiers []build.TransientNode, isModuleVar bool) ([]build.TransientNode, []build.TransientNode) {
	var varDeclQualList []build.TransientNode
	initialListSize := len(qualifiers)
	configurableQualIndex := (-1)
	i := 0
	for ; (i < 2) && (i < initialListSize); i++ {
		qualifierKind := qualifiers[0].Kind()
		if (!b.isSyntaxKindInList(varDeclQualList, qualifierKind)) && b.isModuleVarDeclQualifier(qualifierKind) {
			varDeclQualList = append(varDeclQualList, qualifiers[0])
			qualifiers = qualifiers[1:]
			if qualifierKind == cst.CONFIGURABLE_KEYWORD {
				configurableQualIndex = i
			}
			continue
		}
		break
	}
	if isModuleVar && (configurableQualIndex > (-1)) {
		configurableQual := varDeclQualList[configurableQualIndex]
		i := 0
		for ; i < len(varDeclQualList); i++ {
			if i < configurableQualIndex {
				invalidQual := (varDeclQualList[i])
				configurableQual = b.builder.WithLeadingSkipped(configurableQual, invalidQual,
					b.getInvalidQualifierError(invalidQual.Kind()))
			} else if i > configurableQualIndex {
				invalidQual := (varDeclQualList[i])
				configurableQual = b.builder.WithTrailingSkipped(configurableQual, invalidQual,
					b.getInvalidQualifierError(invalidQual.Kind()))
			}
		}
		varDeclQualList = []build.TransientNode{configurableQual}
	}
	return varDeclQualList, qualifiers
}

func (b *ballerinaParser) getInvalidQualifierError(qualifierKind cst.SyntaxKind) *common.DiagnosticErrorCode {
	if qualifierKind == cst.FINAL_KEYWORD {
		return &common.ERROR_CONFIGURABLE_VAR_IMPLICITLY_FINAL
	}
	return &common.ERROR_QUALIFIER_NOT_ALLOWED
}

func (b *ballerinaParser) isModuleVarDeclQualifier(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.FINAL_KEYWORD, cst.ISOLATED_KEYWORD, cst.CONFIGURABLE_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) reportInvalidQualifier(qualifier build.TransientNode) {
	if (qualifier.IsPresent()) && (qualifier.Kind() != cst.NONE) {
		b.addInvalidNodeToNextToken(qualifier, &common.ERROR_INVALID_QUALIFIER)
	}
}

func (b *ballerinaParser) reportInvalidMetaData(metadata build.TransientNode) {
	if (metadata.IsPresent()) && (metadata.Kind() != cst.NONE) {
		b.addInvalidNodeToNextToken(metadata, &common.ERROR_INVALID_METADATA)
	}
}

func (b *ballerinaParser) reportInvalidQualifierList(qualifiers []build.TransientNode) {
	for _, qual := range qualifiers {
		b.addInvalidNodeToNextToken(qual, &common.ERROR_QUALIFIER_NOT_ALLOWED)
	}
}

func (b *ballerinaParser) reportInvalidStatementAnnots(annots build.TransientNode, qualifiers []build.TransientNode) {
	diagnosticErrorCode := common.ERROR_ANNOTATIONS_ATTACHED_TO_STATEMENT
	b.reportInvalidAnnotations(annots, qualifiers, diagnosticErrorCode)
}

func (b *ballerinaParser) reportInvalidExpressionAnnots(annots build.TransientNode, qualifiers []build.TransientNode) {
	diagnosticErrorCode := common.ERROR_ANNOTATIONS_ATTACHED_TO_EXPRESSION
	b.reportInvalidAnnotations(annots, qualifiers, diagnosticErrorCode)
}

func (b *ballerinaParser) reportInvalidAnnotations(annots build.TransientNode, qualifiers []build.TransientNode, errorCode common.DiagnosticErrorCode) {
	if b.isNodeListEmpty(annots) {
		return
	}
	if len(qualifiers) == 0 {
		b.addInvalidNodeToNextToken(annots, &errorCode)
	} else {
		b.updateFirstNodeInListWithLeadingInvalidNode(qualifiers, annots, &errorCode)
	}
}

func (b *ballerinaParser) isTopLevelQualifier(tokenKind cst.SyntaxKind) bool {
	var nextNextToken build.TransientNode
	switch tokenKind {
	case cst.FINAL_KEYWORD, // final-qualifier
		cst.CONFIGURABLE_KEYWORD:
		return true
	case cst.READONLY_KEYWORD:
		nextNextToken = b.getNextNextToken()
		switch nextNextToken.Kind() {
		case cst.CLIENT_KEYWORD,
			cst.SERVICE_KEYWORD,
			cst.DISTINCT_KEYWORD,
			cst.ISOLATED_KEYWORD,
			cst.CLASS_KEYWORD:
			return true
		default:
			return false
		}
	case cst.DISTINCT_KEYWORD:
		nextNextToken = b.getNextNextToken()
		switch nextNextToken.Kind() {
		case cst.CLIENT_KEYWORD,
			cst.SERVICE_KEYWORD,
			cst.READONLY_KEYWORD,
			cst.ISOLATED_KEYWORD,
			cst.CLASS_KEYWORD:
			return true
		default:
			return false
		}
	default:
		return b.isTypeDescQualifier(tokenKind)
	}
}

func (b *ballerinaParser) isTypeDescQualifier(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.TRANSACTIONAL_KEYWORD, // func-type-dec, func-def
		cst.ISOLATED_KEYWORD, // func-type-dec, object-type-desc, func-def, class-def, isolated-final-qual
		cst.CLIENT_KEYWORD,   // object-type-desc, class-def
		cst.ABSTRACT_KEYWORD, // object-type-desc(outdated)
		cst.SERVICE_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) isObjectMemberQualifier(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.REMOTE_KEYWORD, // method-def, method-decl
		cst.RESOURCE_KEYWORD, // resource-method-def
		cst.FINAL_KEYWORD:
		return true
	default:
		return b.isTypeDescQualifier(tokenKind)
	}
}

func (b *ballerinaParser) isExprQualifier(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.TRANSACTIONAL_KEYWORD:
		nextNextToken := b.getNextNextToken()
		switch nextNextToken.Kind() {
		case cst.CLIENT_KEYWORD,
			cst.ABSTRACT_KEYWORD,
			cst.ISOLATED_KEYWORD,
			cst.OBJECT_KEYWORD,
			cst.FUNCTION_KEYWORD:
			return true
		default:
			return false
		}
	default:
		return b.isTypeDescQualifier(tokenKind)
	}
}

func (b *ballerinaParser) parseTopLevelQualifiers(qualifiers []build.TransientNode) []build.TransientNode {
	for b.isTopLevelQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseTypeDescQualifiers(qualifiers []build.TransientNode) []build.TransientNode {
	for b.isTypeDescQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseObjectMemberQualifiers(qualifiers []build.TransientNode) []build.TransientNode {
	for b.isObjectMemberQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseExprQualifiers(qualifiers []build.TransientNode) []build.TransientNode {
	for b.isExprQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseOptionalRelativePath(isObjectMember bool) build.TransientNode {
	var resourcePath build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.DOT_TOKEN, cst.IDENTIFIER_TOKEN, cst.OPEN_BRACKET_TOKEN:
		resourcePath = b.parseRelativeResourcePath()
	case cst.OPEN_PAREN_TOKEN:
		return b.builder.EmptyList()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_RELATIVE_PATH)
		return b.parseOptionalRelativePath(isObjectMember)
	}
	if !isObjectMember {
		b.addInvalidNodeToNextToken(resourcePath, &common.ERROR_RESOURCE_PATH_IN_FUNCTION_DEFINITION)
		return b.builder.EmptyList()
	}
	return resourcePath
}

func (b *ballerinaParser) parseFuncDefOrFuncTypeDesc(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers []build.TransientNode, isObjectMember bool, isObjectTypeDesc bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF_OR_FUNC_TYPE)
	functionKeyword := b.parseFunctionKeyword()
	funcDefOrType := b.parseFunctionKeywordRhs(metadata, visibilityQualifier, qualifiers, functionKeyword,
		isObjectMember, isObjectTypeDesc)
	return funcDefOrType
}

func (b *ballerinaParser) parseFunctionDefinition(metadata build.TransientNode, visibilityQualifier build.TransientNode, resourcePath build.TransientNode, qualifiers []build.TransientNode, functionKeyword build.TransientNode, name build.TransientNode, isObjectMember bool, isObjectTypeDesc bool) build.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	funcSignature := b.parseFuncSignature(false)
	funcDef := b.parseFuncDefOrMethodDeclEnd(metadata, visibilityQualifier, qualifiers, functionKeyword, name,
		resourcePath, funcSignature, isObjectMember, isObjectTypeDesc)
	b.endContext()
	return funcDef
}

func (b *ballerinaParser) parseFuncDefOrFuncTypeDescRhs(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers []build.TransientNode, functionKeyword build.TransientNode, name build.TransientNode, isObjectMember bool, isObjectTypeDesc bool) build.TransientNode {
	switch b.peek().Kind() {
	case cst.OPEN_PAREN_TOKEN,
		cst.DOT_TOKEN,
		cst.IDENTIFIER_TOKEN,
		cst.OPEN_BRACKET_TOKEN:
		resourcePath := b.parseOptionalRelativePath(isObjectMember)
		return b.parseFunctionDefinition(metadata, visibilityQualifier, resourcePath, qualifiers, functionKeyword,
			name, isObjectMember, isObjectTypeDesc)
	case cst.EQUAL_TOKEN,
		cst.SEMICOLON_TOKEN:
		b.endContext()
		extractQualifiersList, qualifiers := b.extractVarDeclOrObjectFieldQualifiers(qualifiers, isObjectMember,
			isObjectTypeDesc)
		typeDesc := b.createFunctionTypeDescriptor(qualifiers, functionKeyword,
			build.TransientNode{}, false)
		if isObjectMember {
			objectFieldQualNodeList := b.builder.List(extractQualifiersList)
			return b.parseObjectFieldRhs(metadata, visibilityQualifier, objectFieldQualNodeList, typeDesc, name,
				isObjectTypeDesc)
		}
		b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		funcTypeName := b.builder.CreateSimpleNameReferenceNode(name)
		refNode, ok := funcTypeName, cst.TypeOf(funcTypeName.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("expected STSimpleNameReferenceNode")
			return build.TransientNode{}
		}
		bindingPattern := b.createCaptureOrWildcardBP(b.builder.SimpleNameReferenceName(refNode))
		typedBindingPattern := b.builder.CreateTypedBindingPatternNode(typeDesc, bindingPattern)
		res, _ := b.parseVarDeclRhsInner(metadata, visibilityQualifier, extractQualifiersList, typedBindingPattern, true)
		return res
	default:
		token := b.peek()
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNC_DEF_OR_TYPE_DESC_RHS)
		return b.parseFuncDefOrFuncTypeDescRhs(metadata, visibilityQualifier, qualifiers, functionKeyword, name,
			isObjectMember, isObjectTypeDesc)
	}
}

func (b *ballerinaParser) parseFunctionKeywordRhs(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers []build.TransientNode, functionKeyword build.TransientNode, isObjectMember bool, isObjectTypeDesc bool) build.TransientNode {
	switch b.peek().Kind() {
	case cst.IDENTIFIER_TOKEN:
		name := b.consume()
		return b.parseFuncDefOrFuncTypeDescRhs(metadata, visibilityQualifier, qualifiers, functionKeyword, name,
			isObjectMember, isObjectTypeDesc)
	case cst.OPEN_PAREN_TOKEN:
		b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		b.startContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN)
		b.startContext(common.PARSER_RULE_CONTEXT_FUNC_TYPE_DESC)
		funcSignature := b.parseFuncSignature(true)
		b.endContext()
		b.endContext()
		return b.parseFunctionTypeDescRhs(metadata, visibilityQualifier, qualifiers, functionKeyword,
			funcSignature, isObjectMember, isObjectTypeDesc)
	default:
		token := b.peek()
		if b.isValidTypeContinuationToken(token) || b.isBindingPatternsStartToken(token.Kind()) {
			return b.parseVarDeclWithFunctionType(metadata, visibilityQualifier, qualifiers, functionKeyword,
				build.TransientNode{}, isObjectMember,
				isObjectTypeDesc, false)
		}
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNCTION_KEYWORD_RHS)
		return b.parseFunctionKeywordRhs(metadata, visibilityQualifier, qualifiers, functionKeyword,
			isObjectMember, isObjectTypeDesc)
	}
}

func (b *ballerinaParser) isBindingPatternsStartToken(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.IDENTIFIER_TOKEN,
		cst.OPEN_BRACKET_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.ERROR_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseFuncDefOrMethodDeclEnd(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifierList []build.TransientNode, functionKeyword build.TransientNode, name build.TransientNode, resourcePath build.TransientNode, funcSignature build.TransientNode, isObjectMember bool, isObjectTypeDesc bool) build.TransientNode {
	if !isObjectMember {
		return b.createFunctionDefinition(metadata, visibilityQualifier, qualifierList, functionKeyword, name,
			funcSignature)
	}
	hasResourcePath := (!b.isNodeListEmpty(resourcePath))
	hasResourceQual := b.isSyntaxKindInList(qualifierList, cst.RESOURCE_KEYWORD)
	if hasResourceQual && (!hasResourcePath) {
		relativePath := b.builder.Scratch()
		relativePath = append(relativePath, b.builder.MissingToken(cst.DOT_TOKEN))
		resourcePath = b.builder.List(relativePath)
		b.builder.Release(relativePath)
		var errorCode common.DiagnosticErrorCode
		if isObjectTypeDesc {
			errorCode = common.ERROR_MISSING_RESOURCE_PATH_IN_RESOURCE_ACCESSOR_DECLARATION
		} else {
			errorCode = common.ERROR_MISSING_RESOURCE_PATH_IN_RESOURCE_ACCESSOR_DEFINITION
		}
		name = b.builder.AddDiagnostic(name, &errorCode)
		hasResourcePath = true
	}
	if hasResourcePath {
		return b.createResourceAccessorDefnOrDecl(metadata, visibilityQualifier, qualifierList, functionKeyword, name,
			resourcePath, funcSignature, isObjectTypeDesc)
	}
	if isObjectTypeDesc {
		return b.createMethodDeclaration(metadata, visibilityQualifier, qualifierList, functionKeyword, name,
			funcSignature)
	} else {
		return b.createMethodDefinition(metadata, visibilityQualifier, qualifierList, functionKeyword, name,
			funcSignature)
	}
}

func (b *ballerinaParser) createFunctionDefinition(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifierList []build.TransientNode, functionKeyword build.TransientNode, name build.TransientNode, funcSignature build.TransientNode) build.TransientNode {
	var validatedList []build.TransientNode
	i := 0
	for ; i < len(qualifierList); i++ {
		qualifier := qualifierList[i]
		nextIndex := (i + 1)
		if b.isSyntaxKindInList(validatedList, qualifier.Kind()) {
			b.updateLastNodeInListWithInvalidNode(validatedList, qualifier,
				&common.ERROR_DUPLICATE_QUALIFIER)
			continue
		}
		if b.isRegularFuncQual(qualifier.Kind()) {
			validatedList = append(validatedList, qualifier)
			continue
		}
		if len(qualifierList) == nextIndex {
			functionKeyword = b.builder.WithLeadingSkipped(functionKeyword, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		} else {
			b.updateANodeInListWithLeadingInvalidNode(qualifierList, nextIndex, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		}
	}
	if visibilityQualifier.IsPresent() {
		validatedList = append([]build.TransientNode{visibilityQualifier}, validatedList...)
	}
	qualifiers := b.builder.List(validatedList)
	resourcePath := b.builder.EmptyList()
	body := b.parseFunctionBody()
	return b.builder.CreateFunctionDefinitionNode(cst.FUNCTION_DEFINITION, metadata, qualifiers,
		functionKeyword, name, resourcePath, funcSignature, body)
}

// validateMemberFuncQualifiers keeps the regular function qualifiers and the given member qualifier,
// attaching the rest as invalid nodes. It reports whether the member qualifier was present.
func (b *ballerinaParser) validateMemberFuncQualifiers(qualifierList []build.TransientNode, functionKeyword build.TransientNode, memberQualifierKind cst.SyntaxKind) ([]build.TransientNode, bool, build.TransientNode) {
	var validatedList []build.TransientNode
	hasMemberQual := false
	for i, qualifier := range qualifierList {
		nextIndex := i + 1
		if b.isSyntaxKindInList(validatedList, qualifier.Kind()) {
			b.updateLastNodeInListWithInvalidNode(validatedList, qualifier,
				&common.ERROR_DUPLICATE_QUALIFIER)
			continue
		}
		if qualifier.Kind() == memberQualifierKind {
			hasMemberQual = true
			validatedList = append(validatedList, qualifier)
			continue
		}
		if b.isRegularFuncQual(qualifier.Kind()) {
			validatedList = append(validatedList, qualifier)
			continue
		}
		if len(qualifierList) == nextIndex {
			functionKeyword = b.builder.WithLeadingSkipped(functionKeyword, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		} else {
			b.updateANodeInListWithLeadingInvalidNode(qualifierList, nextIndex, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		}
	}
	return validatedList, hasMemberQual, functionKeyword
}

func (b *ballerinaParser) validateMethodQualifiers(visibilityQualifier build.TransientNode, qualifierList []build.TransientNode, functionKeyword build.TransientNode) (build.TransientNode, build.TransientNode) {
	validatedList, hasRemoteQual, functionKeyword := b.validateMemberFuncQualifiers(qualifierList, functionKeyword, cst.REMOTE_KEYWORD)
	if visibilityQualifier.IsPresent() {
		if hasRemoteQual {
			b.updateFirstNodeInListWithLeadingInvalidNode(validatedList, visibilityQualifier,
				&common.ERROR_REMOTE_METHOD_HAS_A_VISIBILITY_QUALIFIER)
		} else {
			validatedList = append([]build.TransientNode{visibilityQualifier}, validatedList...)
		}
	}
	return b.builder.List(validatedList), functionKeyword
}

func (b *ballerinaParser) createMethodDefinition(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifierList []build.TransientNode, functionKeyword build.TransientNode, name build.TransientNode, funcSignature build.TransientNode) build.TransientNode {
	qualifiers, functionKeyword := b.validateMethodQualifiers(visibilityQualifier, qualifierList, functionKeyword)
	resourcePath := b.builder.EmptyList()
	body := b.parseFunctionBody()
	return b.builder.CreateFunctionDefinitionNode(cst.OBJECT_METHOD_DEFINITION, metadata, qualifiers,
		functionKeyword, name, resourcePath, funcSignature, body)
}

func (b *ballerinaParser) createMethodDeclaration(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifierList []build.TransientNode, functionKeyword build.TransientNode, name build.TransientNode, funcSignature build.TransientNode) build.TransientNode {
	qualifiers, functionKeyword := b.validateMethodQualifiers(visibilityQualifier, qualifierList, functionKeyword)
	resourcePath := b.builder.EmptyList()
	semicolon := b.parseSemicolon()
	return b.builder.CreateMethodDeclarationNode(cst.METHOD_DECLARATION, metadata, qualifiers,
		functionKeyword, name, resourcePath, funcSignature, semicolon)
}

func (b *ballerinaParser) createResourceAccessorDefnOrDecl(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifierList []build.TransientNode, functionKeyword build.TransientNode, name build.TransientNode, resourcePath build.TransientNode, funcSignature build.TransientNode, isObjectTypeDesc bool) build.TransientNode {
	validatedList, hasResourceQual, functionKeyword := b.validateMemberFuncQualifiers(qualifierList, functionKeyword, cst.RESOURCE_KEYWORD)
	if !hasResourceQual {
		validatedList = append(validatedList, b.builder.MissingToken(cst.RESOURCE_KEYWORD))
		functionKeyword = b.builder.AddDiagnostic(functionKeyword, &common.ERROR_MISSING_RESOURCE_KEYWORD)
	}
	if visibilityQualifier.IsPresent() {
		b.updateFirstNodeInListWithLeadingInvalidNode(validatedList, visibilityQualifier,
			&common.ERROR_QUALIFIER_NOT_ALLOWED)
	}
	qualifiers := b.builder.List(validatedList)
	if isObjectTypeDesc {
		semicolon := b.parseSemicolon()
		return b.builder.CreateMethodDeclarationNode(cst.RESOURCE_ACCESSOR_DECLARATION, metadata,
			qualifiers, functionKeyword, name, resourcePath, funcSignature, semicolon)
	} else {
		body := b.parseFunctionBody()
		return b.builder.CreateFunctionDefinitionNode(cst.RESOURCE_ACCESSOR_DEFINITION, metadata,
			qualifiers, functionKeyword, name, resourcePath, funcSignature, body)
	}
}

func (b *ballerinaParser) parseFuncSignature(isParamNameOptional bool) build.TransientNode {
	openParenthesis := b.parseOpenParenthesis()
	parameters := b.parseParamList(isParamNameOptional)
	closeParenthesis := b.parseCloseParenthesis()
	b.endContext()
	returnTypeDesc := b.parseFuncReturnTypeDescriptor(isParamNameOptional)
	return b.builder.CreateFunctionSignatureNode(openParenthesis, parameters, closeParenthesis, returnTypeDesc)
}

func (b *ballerinaParser) parseFunctionTypeDescRhs(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers []build.TransientNode, functionKeyword build.TransientNode, funcSignature build.TransientNode, isObjectMember bool, isObjectTypeDesc bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACE_TOKEN, cst.EQUAL_TOKEN:
		break
	case cst.SEMICOLON_TOKEN, cst.IDENTIFIER_TOKEN, cst.OPEN_BRACKET_TOKEN:
		fallthrough
	default:
		return b.parseVarDeclWithFunctionType(metadata, visibilityQualifier, qualifiers, functionKeyword,
			funcSignature, isObjectMember, isObjectTypeDesc, true)
	}
	b.switchContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	name := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
		&common.ERROR_MISSING_FUNCTION_NAME)
	fnSig, ok := funcSignature, cst.TypeOf(funcSignature.Kind()) == cst.TypeFunctionSignatureNode
	if !ok {
		b.internalError("expected STFunctionSignatureNode")
		return build.TransientNode{}
	}
	funcSignature = b.validateAndGetFuncParams(fnSig)
	resourcePath := b.builder.EmptyList()
	funcDef := b.parseFuncDefOrMethodDeclEnd(metadata, visibilityQualifier, qualifiers, functionKeyword,
		name, resourcePath, funcSignature, isObjectMember, isObjectTypeDesc)
	b.endContext()
	return funcDef
}

func (b *ballerinaParser) extractVarDeclOrObjectFieldQualifiers(qualifierList []build.TransientNode, isObjectMember bool, isObjectTypeDesc bool) ([]build.TransientNode, []build.TransientNode) {
	if isObjectMember {
		return b.extractObjectFieldQualifiers(qualifierList, isObjectTypeDesc)
	}
	return b.extractVarDeclQualifiers(qualifierList, false)
}

func (b *ballerinaParser) createFunctionTypeDescriptor(qualifierList []build.TransientNode, functionKeyword build.TransientNode, funcSignature build.TransientNode, hasFuncSignature bool) build.TransientNode {
	nodes := b.createFuncTypeQualNodeList(qualifierList, functionKeyword, hasFuncSignature)
	qualifierNodeList := nodes[0]
	functionKeyword = nodes[1]
	return b.builder.CreateFunctionTypeDescriptorNode(qualifierNodeList, functionKeyword, funcSignature)
}

func (b *ballerinaParser) parseVarDeclWithFunctionType(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifierList []build.TransientNode, functionKeyword build.TransientNode, funcSignature build.TransientNode, isObjectMember bool, isObjectTypeDesc bool, hasFuncSignature bool) build.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	extractQualifiersList, qualifierList := b.extractVarDeclOrObjectFieldQualifiers(qualifierList, isObjectMember,
		isObjectTypeDesc)
	typeDesc := b.createFunctionTypeDescriptor(qualifierList, functionKeyword, funcSignature, hasFuncSignature)
	typeDesc = b.parseComplexTypeDescriptor(typeDesc,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
	if isObjectMember {
		b.endContext()
		objectFieldQualNodeList := b.builder.List(extractQualifiersList)
		fieldName := b.parseVariableName()
		return b.parseObjectFieldRhs(metadata, visibilityQualifier, objectFieldQualNodeList, typeDesc, fieldName,
			isObjectTypeDesc)
	}
	typedBindingPattern := b.parseTypedBindingPatternTypeRhs(typeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	res, _ := b.parseVarDeclRhsInner(metadata, visibilityQualifier, extractQualifiersList, typedBindingPattern, true)
	return res
}

func (b *ballerinaParser) validateAndGetFuncParams(signature build.TransientNode) build.TransientNode {
	parameters := b.builder.FunctionSignatureParameters(signature)
	paramCount := b.builder.ListLen(parameters)
	index := 0
	for ; index < paramCount; index++ {
		param := b.builder.ListAt(parameters, index)
		switch param.Kind() {
		case cst.REQUIRED_PARAM:
			if b.isEmpty(b.builder.RequiredParameterParamName(param)) {
				break
			}
			continue
		case cst.DEFAULTABLE_PARAM:
			if b.isEmpty(b.builder.DefaultableParameterParamName(param)) {
				break
			}
			continue
		case cst.REST_PARAM:
			if b.isEmpty(b.builder.RestParameterParamName(param)) {
				break
			}
			continue
		default:
			continue
		}
		break
	}
	if index == paramCount {
		return signature
	}
	updatedParams := b.getUpdatedParamList(parameters, index)
	return b.builder.CreateFunctionSignatureNode(b.builder.FunctionSignatureOpenParenToken(signature), updatedParams,
		b.builder.FunctionSignatureCloseParenToken(signature), b.builder.FunctionSignatureReturnTypeDesc(signature))
}

func (b *ballerinaParser) getUpdatedParamList(parameters build.TransientNode, index int) build.TransientNode {
	paramCount := b.builder.ListLen(parameters)
	newIndex := 0
	newParams := b.builder.Scratch()
	for ; newIndex < index; newIndex++ {
		newParams = append(newParams, b.builder.ListAt(parameters, index))
	}
	for ; newIndex < paramCount; newIndex++ {
		param := b.builder.ListAt(parameters, newIndex)
		paramName := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		switch param.Kind() {
		case cst.REQUIRED_PARAM:
			requiredParam := param
			if b.isEmpty(b.builder.RequiredParameterParamName(requiredParam)) {
				param = b.builder.CreateRequiredParameterNode(b.builder.RequiredParameterAnnotations(requiredParam),
					b.builder.RequiredParameterTypeName(requiredParam), paramName)
			}
		case cst.DEFAULTABLE_PARAM:
			defaultableParam := param
			if b.isEmpty(b.builder.DefaultableParameterParamName(defaultableParam)) {
				param = b.builder.CreateDefaultableParameterNode(b.builder.DefaultableParameterAnnotations(defaultableParam), b.builder.DefaultableParameterTypeName(defaultableParam),
					paramName, b.builder.DefaultableParameterEqualsToken(defaultableParam), b.builder.DefaultableParameterExpression(defaultableParam))
			}
		case cst.REST_PARAM:
			restParam := param
			if b.isEmpty(b.builder.RestParameterParamName(restParam)) {
				param = b.builder.CreateRestParameterNode(b.builder.RestParameterAnnotations(restParam), b.builder.RestParameterTypeName(restParam),
					b.builder.RestParameterEllipsisToken(restParam), paramName)
			}
		default:
		}
		newParams = append(newParams, param)
	}
	newParamsList := b.builder.List(newParams)
	b.builder.Release(newParams)
	return newParamsList
}

func (b *ballerinaParser) isEmpty(node build.TransientNode) bool {
	return !node.IsPresent()
}

func (b *ballerinaParser) parseFunctionKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FUNCTION_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNCTION_KEYWORD)
		return b.parseFunctionKeyword()
	}
}

func (b *ballerinaParser) parseFunctionName() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNC_NAME)
		return b.parseFunctionName()
	}
}

func (b *ballerinaParser) parseArgListOpenParenthesis() build.TransientNode {
	return b.parseOpenParenthesisInner(common.PARSER_RULE_CONTEXT_ARG_LIST_OPEN_PAREN)
}

func (b *ballerinaParser) parseOpenParenthesis() build.TransientNode {
	return b.parseOpenParenthesisInner(common.PARSER_RULE_CONTEXT_OPEN_PARENTHESIS)
}

func (b *ballerinaParser) parseOpenParenthesisInner(ctx common.ParserRuleContext) build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_PAREN_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, ctx)
		return b.parseOpenParenthesisInner(ctx)
	}
}

func (b *ballerinaParser) parseArgListCloseParenthesis() build.TransientNode {
	return b.parseCloseParenthesisInner(common.PARSER_RULE_CONTEXT_ARG_LIST_CLOSE_PAREN)
}

func (b *ballerinaParser) parseCloseParenthesis() build.TransientNode {
	return b.parseCloseParenthesisInner(common.PARSER_RULE_CONTEXT_CLOSE_PARENTHESIS)
}

func (b *ballerinaParser) parseCloseParenthesisInner(ctx common.ParserRuleContext) build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_PAREN_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, ctx)
		return b.parseCloseParenthesisInner(ctx)
	}
}

func (b *ballerinaParser) parseParamList(isParamNameOptional bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_PARAM_LIST)
	token := b.peek()
	if b.isEndOfParametersList(token.Kind()) {
		return b.builder.EmptyList()
	}
	var paramsList []build.TransientNode
	b.startContext(common.PARSER_RULE_CONTEXT_REQUIRED_PARAM)
	firstParam := b.parseParameterInner(cst.REQUIRED_PARAM, isParamNameOptional)
	prevParamKind := firstParam.Kind()
	paramsList = append(paramsList, firstParam)
	paramOrderErrorPresent := false
	token = b.peek()
	for !b.isEndOfParametersList(token.Kind()) {
		paramEnd := b.parseParameterRhs()
		if !paramEnd.IsPresent() {
			break
		}
		b.endContext()
		if prevParamKind == cst.DEFAULTABLE_PARAM {
			b.startContext(common.PARSER_RULE_CONTEXT_DEFAULTABLE_PARAM)
		} else {
			b.startContext(common.PARSER_RULE_CONTEXT_REQUIRED_PARAM)
		}
		param := b.parseParameterInner(prevParamKind, isParamNameOptional)
		if paramOrderErrorPresent {
			b.updateLastNodeInListWithInvalidNode(paramsList, paramEnd, nil)
			b.updateLastNodeInListWithInvalidNode(paramsList, param, nil)
		} else {
			paramOrderError := b.validateParamOrder(param, prevParamKind)
			if paramOrderError == nil {
				paramsList = append(paramsList, paramEnd)
				paramsList = append(paramsList, param)
			} else {
				paramOrderErrorPresent = true
				b.updateLastNodeInListWithInvalidNode(paramsList, paramEnd, nil)
				b.updateLastNodeInListWithInvalidNode(paramsList, param, paramOrderError)
			}
		}
		prevParamKind = param.Kind()
		token = b.peek()
	}
	b.endContext()
	return b.builder.List(paramsList)
}

func (b *ballerinaParser) validateParamOrder(param build.TransientNode, prevParamKind cst.SyntaxKind) diagnostics.DiagnosticCode {
	if prevParamKind == cst.REST_PARAM {
		return &common.ERROR_PARAMETER_AFTER_THE_REST_PARAMETER
	} else if (prevParamKind == cst.DEFAULTABLE_PARAM) && (param.Kind() == cst.REQUIRED_PARAM) {
		return &common.ERROR_REQUIRED_PARAMETER_AFTER_THE_DEFAULTABLE_PARAMETER
	}
	return nil
}

func (b *ballerinaParser) isSyntaxKindInList(nodeList []build.TransientNode, kind cst.SyntaxKind) bool {
	for _, node := range nodeList {
		if node.Kind() == kind {
			return true
		}
	}
	return false
}

func (b *ballerinaParser) isPossibleServiceDecl(nodeList []build.TransientNode) bool {
	if len(nodeList) == 0 {
		return false
	}
	firstElement := nodeList[0]
	switch firstElement.Kind() {
	case cst.SERVICE_KEYWORD:
		return true
	case cst.ISOLATED_KEYWORD:
		return ((len(nodeList) > 1) && (nodeList[1].Kind() == cst.SERVICE_KEYWORD))
	default:
		return false
	}
}

func (b *ballerinaParser) parseParameterRhs() build.TransientNode {
	return b.parseParameterRhsInner(b.peek().Kind())
}

func (b *ballerinaParser) parseParameterRhsInner(tokenKind cst.SyntaxKind) build.TransientNode {
	switch tokenKind {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.CLOSE_PAREN_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_PARAM_END)
		return b.parseParameterRhs()
	}
}

func (b *ballerinaParser) parseParameter(annots build.TransientNode, prevParamKind cst.SyntaxKind, isParamNameOptional bool) build.TransientNode {
	var inclusionSymbol build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ASTERISK_TOKEN:
		inclusionSymbol = b.consume()
	case cst.IDENTIFIER_TOKEN:
		inclusionSymbol = build.TransientNode{}
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			inclusionSymbol = build.TransientNode{}
			break
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_PARAMETER_START_WITHOUT_ANNOTATION)
		if solution.Action == actionKeep {
			inclusionSymbol = b.builder.EmptyList()
			break
		}
		return b.parseParameter(annots, prevParamKind, isParamNameOptional)
	}
	ty := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER)
	return b.parseAfterParamType(prevParamKind, annots, inclusionSymbol, ty, isParamNameOptional)
}

func (b *ballerinaParser) parseParameterInner(prevParamKind cst.SyntaxKind, isParamNameOptional bool) build.TransientNode {
	var annots build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.AT_TOKEN:
		annots = b.parseOptionalAnnotations()
	case cst.ASTERISK_TOKEN, cst.IDENTIFIER_TOKEN:
		annots = b.builder.EmptyList()
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			annots = b.builder.EmptyList()
			break
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_PARAMETER_START)
		if solution.Action == actionKeep {
			annots = b.builder.EmptyList()
			break
		}
		return b.parseParameterInner(prevParamKind, isParamNameOptional)
	}
	return b.parseParameter(annots, prevParamKind, isParamNameOptional)
}

func (b *ballerinaParser) parseAfterParamType(prevParamKind cst.SyntaxKind, annots build.TransientNode, inclusionSymbol build.TransientNode, ty build.TransientNode, isParamNameOptional bool) build.TransientNode {
	var paramName build.TransientNode
	token := b.peek()
	switch token.Kind() {
	case cst.ELLIPSIS_TOKEN:
		if inclusionSymbol.IsPresent() {
			ty = b.builder.WithLeadingSkipped(ty, inclusionSymbol,
				&common.REST_PARAMETER_CANNOT_BE_INCLUDED_RECORD_PARAMETER)
		}
		b.switchContext(common.PARSER_RULE_CONTEXT_REST_PARAM)
		ellipsis := b.parseEllipsis()
		if isParamNameOptional && (b.peek().Kind() != cst.IDENTIFIER_TOKEN) {
			paramName = build.TransientNode{}
		} else {
			paramName = b.parseVariableName()
		}
		return b.builder.CreateRestParameterNode(annots, ty, ellipsis, paramName)
	case cst.IDENTIFIER_TOKEN:
		paramName = b.parseVariableName()
		return b.parseParameterRhsWithAnnots(prevParamKind, annots, inclusionSymbol, ty, paramName)
	case cst.EQUAL_TOKEN:
		if !isParamNameOptional {
			break
		}
		paramName = build.TransientNode{}
		return b.parseParameterRhsWithAnnots(prevParamKind, annots, inclusionSymbol, ty, paramName)
	default:
		if !isParamNameOptional {
			break
		}
		paramName = build.TransientNode{}
		return b.parseParameterRhsWithAnnots(prevParamKind, annots, inclusionSymbol, ty, paramName)
	}
	b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_AFTER_PARAMETER_TYPE)
	return b.parseAfterParamType(prevParamKind, annots, inclusionSymbol, ty, false)
}

func (b *ballerinaParser) parseEllipsis() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ELLIPSIS_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ELLIPSIS)
		return b.parseEllipsis()
	}
}

func (b *ballerinaParser) parseParameterRhsWithAnnots(prevParamKind cst.SyntaxKind, annots build.TransientNode, inclusionSymbol build.TransientNode, ty build.TransientNode, paramName build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	if b.isEndOfParameter(nextToken.Kind()) {
		if inclusionSymbol.IsPresent() {
			return b.builder.CreateIncludedRecordParameterNode(annots, inclusionSymbol, ty, paramName)
		} else {
			return b.builder.CreateRequiredParameterNode(annots, ty, paramName)
		}
	} else if nextToken.Kind() == cst.EQUAL_TOKEN {
		if prevParamKind == cst.REQUIRED_PARAM {
			b.switchContext(common.PARSER_RULE_CONTEXT_DEFAULTABLE_PARAM)
		}
		equal := b.parseAssignOp()
		expr := b.parseInferredTypeDescDefaultOrExpression()
		if inclusionSymbol.IsPresent() {
			ty = b.builder.WithLeadingSkipped(ty, inclusionSymbol,
				&common.ERROR_DEFAULTABLE_PARAMETER_CANNOT_BE_INCLUDED_RECORD_PARAMETER)
		}
		return b.builder.CreateDefaultableParameterNode(annots, ty, paramName, equal, expr)
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_PARAMETER_NAME_RHS)
		return b.parseParameterRhsWithAnnots(prevParamKind, annots, inclusionSymbol, ty, paramName)
	}
}

func (b *ballerinaParser) parseComma() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COMMA_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COMMA)
		return b.parseComma()
	}
}

func (b *ballerinaParser) parseFuncReturnTypeDescriptor(isFuncTypeDesc bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACE_TOKEN,
		cst.EQUAL_TOKEN:
		return build.TransientNode{}
	case cst.RETURNS_KEYWORD:
		break
	case cst.IDENTIFIER_TOKEN:
		if (!isFuncTypeDesc) || b.isSafeMissingReturnsParse() {
			break
		}
		fallthrough
	default:
		nextNextToken := b.getNextNextToken()
		if nextNextToken.Kind() == cst.RETURNS_KEYWORD {
			break
		}
		return build.TransientNode{}
	}
	returnsKeyword := b.parseReturnsKeyword()
	annot := b.parseOptionalAnnotations()
	ty := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RETURN_TYPE_DESC)
	return b.builder.CreateReturnTypeDescriptorNode(returnsKeyword, annot, ty)
}

func (b *ballerinaParser) isSafeMissingReturnsParse() bool {
	for _, context := range b.errorHandler.GetContextStack() {
		if !b.isSafeMissingReturnsParseCtx(context) {
			return false
		}
	}
	return true
}

func (b *ballerinaParser) isSafeMissingReturnsParseCtx(ctx common.ParserRuleContext) bool {
	switch ctx {
	case common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANNOTATION_DECL,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER_IN_GROUPING_KEY,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RECORD_FIELD,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_PARAM,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN,
		common.PARSER_RULE_CONTEXT_VAR_DECL_STARTED_WITH_DENTIFIER,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_PATH_PARAM,
		common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT:
		return false
	default:
		return true
	}
}

func (b *ballerinaParser) parseReturnsKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RETURNS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RETURNS_KEYWORD)
		return b.parseReturnsKeyword()
	}
}

func (b *ballerinaParser) parseTypeDescriptor(context common.ParserRuleContext) build.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, context, false, false, typePrecedenceDefault)
}

func (b *ballerinaParser) parseTypeDescriptorWithPrecedence(context common.ParserRuleContext, precedence typePrecedence) build.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, context, false, false, precedence)
}

func (b *ballerinaParser) parseTypeDescriptorWithQualifier(qualifiers []build.TransientNode, context common.ParserRuleContext) build.TransientNode {
	return b.parseTypeDescriptorWithinContext(qualifiers, context, false, false, typePrecedenceDefault)
}

func (b *ballerinaParser) parseTypeDescriptorInExpression(isInConditionalExpr bool) build.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_EXPRESSION, false, isInConditionalExpr,
		typePrecedenceDefault)
}

func (b *ballerinaParser) parseTypeDescriptorWithoutQualifiers(context common.ParserRuleContext, isTypedBindingPattern bool, isInConditionalExpr bool, precedence typePrecedence) build.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, context, isTypedBindingPattern, isInConditionalExpr, precedence)
}

func (b *ballerinaParser) parseTypeDescriptorWithinContext(qualifiers []build.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool, isInConditionalExpr bool, precedence typePrecedence) build.TransientNode {
	b.startContext(context)
	typeDesc := b.parseTypeDescriptorInner(qualifiers, context, isTypedBindingPattern, isInConditionalExpr,
		precedence)
	b.endContext()
	return typeDesc
}

func (b *ballerinaParser) parseTypeDescriptorInner(qualifiers []build.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool, isInConditionalExpr bool, precedence typePrecedence) build.TransientNode {
	typeDesc := b.parseTypeDescriptorInternal(qualifiers, context, isInConditionalExpr)
	// var is parsed as a built-in simple type. However, since var is not allowed everywhere,
	// validate it here. This is done to give better error messages.
	if ((typeDesc.Kind() == cst.VAR_TYPE_DESC) && (context != common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN)) && (context != common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER_IN_GROUPING_KEY) {
		var missingToken build.TransientNode
		missingToken = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		missingToken = b.builder.WithLeadingSkipped(missingToken, typeDesc,
			&common.ERROR_INVALID_USAGE_OF_VAR)
		typeDesc = b.builder.CreateSimpleNameReferenceNode(missingToken)
	}
	return b.parseComplexTypeDescriptorInternal(typeDesc, context, isTypedBindingPattern, precedence)
}

func (b *ballerinaParser) parseComplexTypeDescriptor(typeDesc build.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool) build.TransientNode {
	b.startContext(context)
	complexTypeDesc := b.parseComplexTypeDescriptorInternal(typeDesc, context, isTypedBindingPattern,
		typePrecedenceDefault)
	b.endContext()
	return complexTypeDesc
}

func (b *ballerinaParser) parseComplexTypeDescriptorInternal(typeDesc build.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool, precedence typePrecedence) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.QUESTION_MARK_TOKEN:
		if precedence.isHigherThanOrEqual(typePrecedenceArrayOrOptional) {
			return typeDesc
		}
		isPossibleOptionalType := true
		nextNextToken := b.getNextNextToken()
		if context == common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_EXPRESSION &&
			(!b.isValidTypeContinuationToken(nextNextToken) ||
				nextNextToken.Kind() == cst.OPEN_BRACKET_TOKEN && !b.isArrayDimension(2)) &&
			b.isValidExprStart(nextNextToken.Kind()) {
			if nextNextToken.Kind() == cst.OPEN_BRACE_TOKEN {
				grandParentCtx := b.errorHandler.GetGrandParentContext()
				isPossibleOptionalType = ((grandParentCtx == common.PARSER_RULE_CONTEXT_IF_BLOCK) || (grandParentCtx == common.PARSER_RULE_CONTEXT_WHILE_BLOCK))
			} else {
				isPossibleOptionalType = false
			}
		}
		if !isPossibleOptionalType {
			return typeDesc
		}
		optionalTypeDes := b.parseOptionalTypeDescriptor(typeDesc)
		return b.parseComplexTypeDescriptorInternal(optionalTypeDes, context, isTypedBindingPattern, precedence)
	case cst.OPEN_BRACKET_TOKEN:
		if isTypedBindingPattern {
			return typeDesc
		}
		if precedence.isHigherThanOrEqual(typePrecedenceArrayOrOptional) {
			return typeDesc
		}
		if context == common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_EXPRESSION && !b.isArrayDimension(1) &&
			b.endsInOptionalArrayTypeDesc(typeDesc) {
			// In `x is int ? [7][i + 1] : 0`, the second bracket is a member access.
			return typeDesc
		}
		arrayTypeDesc := b.parseArrayTypeDescriptor(typeDesc)
		return b.parseComplexTypeDescriptorInternal(arrayTypeDesc, context, false, precedence)
	case cst.PIPE_TOKEN:
		if precedence.isHigherThanOrEqual(typePrecedenceUnion) {
			return typeDesc
		}
		newTypeDesc := b.parseUnionTypeDescriptor(typeDesc, context, isTypedBindingPattern)
		return b.parseComplexTypeDescriptorInternal(newTypeDesc, context, isTypedBindingPattern, precedence)
	case cst.BITWISE_AND_TOKEN:
		if precedence.isHigherThanOrEqual(typePrecedenceIntersection) {
			return typeDesc
		}
		newTypeDesc := b.parseIntersectionTypeDescriptor(typeDesc, context, isTypedBindingPattern)
		return b.parseComplexTypeDescriptorInternal(newTypeDesc, context, isTypedBindingPattern, precedence)
	default:
		return typeDesc
	}
}

func (b *ballerinaParser) isValidTypeContinuationToken(token build.TransientNode) bool {
	switch token.Kind() {
	case cst.QUESTION_MARK_TOKEN, cst.OPEN_BRACKET_TOKEN, cst.PIPE_TOKEN, cst.BITWISE_AND_TOKEN:
		return true
	default:
		return false
	}
}

// isArrayDimension reports whether the open bracket at the given peek index starts an array dimension,
// as in `int[2]`, and not a list constructor or a member access, as in `[x, 1]` and `[x + 1]`.
func (b *ballerinaParser) isArrayDimension(peekIndex int) bool {
	closeBracketIndex := peekIndex + 2
	switch b.peekN(peekIndex + 1).Kind() {
	case cst.CLOSE_BRACKET_TOKEN:
		return true
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN, cst.HEX_INTEGER_LITERAL_TOKEN, cst.ASTERISK_TOKEN:
	case cst.IDENTIFIER_TOKEN:
		if b.peekN(peekIndex+2).Kind() == cst.COLON_TOKEN {
			closeBracketIndex = peekIndex + 4
		}
	default:
		return false
	}
	return b.peekN(closeBracketIndex).Kind() == cst.CLOSE_BRACKET_TOKEN
}

func (b *ballerinaParser) validateForUsageOfVar(typeDesc build.TransientNode) build.TransientNode {
	if typeDesc.Kind() != cst.VAR_TYPE_DESC {
		return typeDesc
	}
	var missingToken build.TransientNode
	missingToken = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	missingToken = b.builder.WithLeadingSkipped(missingToken, typeDesc,
		&common.ERROR_INVALID_USAGE_OF_VAR)
	return b.builder.CreateSimpleNameReferenceNode(missingToken)
}

func (b *ballerinaParser) parseTypeDescriptorInternal(qualifiers []build.TransientNode, context common.ParserRuleContext, isInConditionalExpr bool) build.TransientNode {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	if b.isQualifiedIdentifierPredeclaredPrefix(nextToken.Kind()) {
		return b.parseQualifiedTypeRefOrTypeDesc(qualifiers, isInConditionalExpr)
	}
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseTypeReferenceInner(isInConditionalExpr)
	case cst.RECORD_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseRecordTypeDescriptor()
	case cst.OBJECT_KEYWORD:
		objectTypeQualifiers := b.createObjectTypeQualNodeList(qualifiers)
		return b.parseObjectTypeDescriptor(b.consume(), objectTypeQualifiers)
	case cst.OPEN_PAREN_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseNilOrParenthesisedTypeDesc()
	case cst.MAP_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseMapTypeDescriptor(b.consume())
	case cst.STREAM_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseStreamTypeDescriptor(b.consume())
	case cst.TABLE_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseTableTypeDescriptor(b.consume())
	case cst.FUNCTION_KEYWORD:
		return b.parseFunctionTypeDesc(qualifiers)
	case cst.OPEN_BRACKET_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseTupleTypeDesc()
	case cst.DISTINCT_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		distinctKeyword := b.consume()
		return b.parseDistinctTypeDesc(distinctKeyword, context)
	case cst.TRANSACTION_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseQualifiedIdentWithTransactionPrefix(context)
	default:
		if isParameterizedTypeToken(nextToken.Kind()) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseParameterizedTypeDescriptor(b.consume())
		}
		if isSingletonTypeDescStart(nextToken.Kind(), b.getNextNextToken()) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseSingletonTypeDesc()
		}
		if isSimpleType(nextToken.Kind()) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseSimpleTypeDescriptor()
		}
	}
	recoveryCtx := b.getTypeDescRecoveryCtx(qualifiers)
	solution := b.recoverWithBlockContext(b.peek(), recoveryCtx)
	if solution.Action == actionKeep {
		b.reportInvalidQualifierList(qualifiers)
		return b.parseSingletonTypeDesc()
	}
	return b.parseTypeDescriptorInternal(qualifiers, context, isInConditionalExpr)
}

func (b *ballerinaParser) getTypeDescRecoveryCtx(qualifiers []build.TransientNode) common.ParserRuleContext {
	if len(qualifiers) == 0 {
		return common.PARSER_RULE_CONTEXT_TYPE_DESCRIPTOR
	}
	lastQualifier := b.getLastNodeInList(qualifiers)
	switch lastQualifier.Kind() {
	case cst.ISOLATED_KEYWORD:
		return common.PARSER_RULE_CONTEXT_TYPE_DESC_WITHOUT_ISOLATED
	case cst.TRANSACTIONAL_KEYWORD:
		return common.PARSER_RULE_CONTEXT_FUNC_TYPE_DESC
	default:
		return common.PARSER_RULE_CONTEXT_OBJECT_TYPE_DESCRIPTOR
	}
}

func (b *ballerinaParser) parseQualifiedIdentWithTransactionPrefix(context common.ParserRuleContext) build.TransientNode {
	transactionKeyword := b.consume()
	identifier := b.builder.WithoutDiagnostics(b.builder.Rekind(transactionKeyword, cst.IDENTIFIER_TOKEN))
	colon := b.builder.AddDiagnostic(b.builder.MissingToken(cst.COLON_TOKEN),
		&common.ERROR_MISSING_COLON_TOKEN)
	varOrFuncName := b.parseIdentifier(context)
	return b.createQualifiedNameReferenceNode(identifier, colon, varOrFuncName)
}

func (b *ballerinaParser) parseQualifiedTypeRefOrTypeDesc(qualifiers []build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	preDeclaredPrefix := b.consume()
	nextNextToken := b.getNextNextToken()
	if (preDeclaredPrefix.Kind() == cst.TRANSACTION_KEYWORD) || (nextNextToken.Kind() == cst.IDENTIFIER_TOKEN) {
		b.reportInvalidQualifierList(qualifiers)
		return b.parseQualifiedIdentifierWithPredeclPrefix(preDeclaredPrefix, isInConditionalExpr)
	}
	var context common.ParserRuleContext
	switch preDeclaredPrefix.Kind() {
	case cst.MAP_KEYWORD:
		context = common.PARSER_RULE_CONTEXT_MAP_TYPE_OR_TYPE_REF
	case cst.OBJECT_KEYWORD:
		context = common.PARSER_RULE_CONTEXT_OBJECT_TYPE_OR_TYPE_REF
	case cst.STREAM_KEYWORD:
		context = common.PARSER_RULE_CONTEXT_STREAM_TYPE_OR_TYPE_REF
	case cst.TABLE_KEYWORD:
		context = common.PARSER_RULE_CONTEXT_TABLE_TYPE_OR_TYPE_REF
	default:
		if isParameterizedTypeToken(preDeclaredPrefix.Kind()) {
			context = common.PARSER_RULE_CONTEXT_PARAMETERIZED_TYPE_OR_TYPE_REF
		} else {
			context = common.PARSER_RULE_CONTEXT_TYPE_DESC_RHS_OR_TYPE_REF
		}
	}
	solution := b.recoverWithBlockContext(b.peek(), context)
	if solution.Action == actionKeep {
		b.reportInvalidQualifierList(qualifiers)
		return b.parseQualifiedIdentifierWithPredeclPrefix(preDeclaredPrefix, isInConditionalExpr)
	}
	return b.parseTypeDescStartWithPredeclPrefix(preDeclaredPrefix, qualifiers)
}

func (b *ballerinaParser) parseTypeDescStartWithPredeclPrefix(preDeclaredPrefix build.TransientNode, qualifiers []build.TransientNode) build.TransientNode {
	switch preDeclaredPrefix.Kind() {
	case cst.MAP_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseMapTypeDescriptor(preDeclaredPrefix)
	case cst.OBJECT_KEYWORD:
		objectTypeQualifiers := b.createObjectTypeQualNodeList(qualifiers)
		return b.parseObjectTypeDescriptor(preDeclaredPrefix, objectTypeQualifiers)
	case cst.STREAM_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseStreamTypeDescriptor(preDeclaredPrefix)
	case cst.TABLE_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseTableTypeDescriptor(preDeclaredPrefix)
	default:
		if isParameterizedTypeToken(preDeclaredPrefix.Kind()) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseParameterizedTypeDescriptor(preDeclaredPrefix)
		}
		return b.createBuiltinSimpleNameReference(preDeclaredPrefix)
	}
}

func (b *ballerinaParser) parseQualifiedIdentifierWithPredeclPrefix(preDeclaredPrefix build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	identifier := b.builder.WithoutDiagnostics(b.builder.Rekind(preDeclaredPrefix, cst.IDENTIFIER_TOKEN))
	return b.parseQualifiedIdentifierNode(identifier, isInConditionalExpr)
}

func (b *ballerinaParser) parseDistinctTypeDesc(distinctKeyword build.TransientNode, context common.ParserRuleContext) build.TransientNode {
	typeDesc := b.parseTypeDescriptorWithPrecedence(context, typePrecedenceDistinct)
	return b.builder.CreateDistinctTypeDescriptorNode(distinctKeyword, typeDesc)
}

func (b *ballerinaParser) parseNilOrParenthesisedTypeDesc() build.TransientNode {
	openParen := b.parseOpenParenthesis()
	return b.parseNilOrParenthesisedTypeDescRhs(openParen)
}

func (b *ballerinaParser) parseNilOrParenthesisedTypeDescRhs(openParen build.TransientNode) build.TransientNode {
	var closeParen build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.CLOSE_PAREN_TOKEN:
		closeParen = b.parseCloseParenthesis()
		return b.builder.CreateNilTypeDescriptorNode(openParen, closeParen)
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			typedesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_PARENTHESIS)
			closeParen = b.parseCloseParenthesis()
			return b.builder.CreateParenthesisedTypeDescriptorNode(openParen, typedesc, closeParen)
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_NIL_OR_PARENTHESISED_TYPE_DESC_RHS)
		return b.parseNilOrParenthesisedTypeDescRhs(openParen)
	}
}

func (b *ballerinaParser) parseSimpleTypeInTerminalExpr() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_EXPRESSION)
	simpleTypeDescriptor := b.parseSimpleTypeDescriptor()
	b.endContext()
	return simpleTypeDescriptor
}

func (b *ballerinaParser) parseSimpleTypeDescriptor() build.TransientNode {
	nextToken := b.peek()
	if isSimpleType(nextToken.Kind()) {
		token := b.consume()
		return b.createBuiltinSimpleNameReference(token)
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_SIMPLE_TYPE_DESCRIPTOR)
		return b.parseSimpleTypeDescriptor()
	}
}

func (b *ballerinaParser) parseFunctionBody() build.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.EQUAL_TOKEN:
		return b.parseExternalFunctionBody()
	case cst.OPEN_BRACE_TOKEN:
		return b.parseFunctionBodyBlock(false)
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return b.parseExpressionFuncBody(false, false)
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNC_BODY)
		return b.parseFunctionBody()
	}
}

func (b *ballerinaParser) parseFunctionBodyBlock(isAnonFunc bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	openBrace := b.parseOpenBrace()
	token := b.peek()
	firstStmtList := make([]build.TransientNode, 0)
	workers := b.builder.Scratch()
	secondStmtList := make([]build.TransientNode, 0)
	currentCtx := common.PARSER_RULE_CONTEXT_DEFAULT_WORKER_INIT
	hasNamedWorkers := false
	for !b.isEndOfFuncBodyBlock(token.Kind(), isAnonFunc) {
		stmt := b.parseStatement()
		if !stmt.IsPresent() {
			break
		}
		if b.validateStatement(stmt) {
			continue
		}
		switch currentCtx {
		case common.PARSER_RULE_CONTEXT_DEFAULT_WORKER_INIT:
			if stmt.Kind() != cst.NAMED_WORKER_DECLARATION {
				firstStmtList = append(firstStmtList, stmt)
				break
			}
			currentCtx = common.PARSER_RULE_CONTEXT_NAMED_WORKERS
			hasNamedWorkers = true
			fallthrough
		case common.PARSER_RULE_CONTEXT_NAMED_WORKERS:
			if stmt.Kind() == cst.NAMED_WORKER_DECLARATION {
				workers = append(workers, stmt)
				break
			}
			currentCtx = common.PARSER_RULE_CONTEXT_DEFAULT_WORKER
			fallthrough
		case common.PARSER_RULE_CONTEXT_DEFAULT_WORKER:
			fallthrough
		default:
			if stmt.Kind() == cst.NAMED_WORKER_DECLARATION {
				b.updateLastNodeInListWithInvalidNode(secondStmtList, stmt,
					&common.ERROR_NAMED_WORKER_NOT_ALLOWED_HERE)
				break
			}
			secondStmtList = append(secondStmtList, stmt)
		}
		token = b.peek()
	}
	var namedWorkersList build.TransientNode
	var statements build.TransientNode
	if hasNamedWorkers {
		workerInitStatements := b.builder.List(firstStmtList)
		namedWorkers := b.builder.List(workers)
		b.builder.Release(workers)
		namedWorkersList = b.builder.CreateNamedWorkerDeclarator(workerInitStatements, namedWorkers)
		statements = b.builder.List(secondStmtList)
	} else {
		namedWorkersList = build.TransientNode{}
		statements = b.builder.List(firstStmtList)
	}
	closeBrace := b.parseCloseBrace()
	var semicolon build.TransientNode
	if isAnonFunc {
		semicolon = build.TransientNode{}
	} else {
		semicolon = b.parseOptionalSemicolon()
	}
	b.endContext()
	return b.builder.CreateFunctionBodyBlockNode(openBrace, namedWorkersList, statements, closeBrace,
		semicolon)
}

func (b *ballerinaParser) isEndOfFuncBodyBlock(nextTokenKind cst.SyntaxKind, isAnonFunc bool) bool {
	if isAnonFunc {
		switch nextTokenKind {
		case cst.CLOSE_BRACE_TOKEN, cst.CLOSE_PAREN_TOKEN, cst.CLOSE_BRACKET_TOKEN,
			cst.OPEN_BRACE_TOKEN, cst.SEMICOLON_TOKEN, cst.COMMA_TOKEN,
			cst.PUBLIC_KEYWORD, cst.EOF_TOKEN, cst.EQUAL_TOKEN, cst.BACKTICK_TOKEN:
			return true
		default:
			break
		}
	}
	return b.isEndOfStatements()
}

func (b *ballerinaParser) isEndOfRecordTypeNode() bool {
	return b.isEndOfModuleLevelNode()
}

func (b *ballerinaParser) isEndOfObjectTypeNode() bool {
	return b.isEndOfModuleLevelNodeInner(1, true)
}

func (b *ballerinaParser) isEndOfStatements() bool {
	switch b.peek().Kind() {
	case cst.RESOURCE_KEYWORD:
		return true
	default:
		return b.isEndOfModuleLevelNode()
	}
}

func (b *ballerinaParser) isEndOfModuleLevelNode() bool {
	return b.isEndOfModuleLevelNodeInner(1, false)
}

func (b *ballerinaParser) isEndOfModuleLevelNodeInner(peekIndex int, isObject bool) bool {
	switch b.peekN(peekIndex).Kind() {
	case cst.EOF_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_BRACE_PIPE_TOKEN,
		cst.IMPORT_KEYWORD,
		cst.ANNOTATION_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.CLASS_KEYWORD:
		return true
	case cst.SERVICE_KEYWORD:
		return b.isServiceDeclStart(1)
	case cst.PUBLIC_KEYWORD:
		return ((!isObject) && b.isEndOfModuleLevelNodeInner(peekIndex+1, false))
	case cst.FUNCTION_KEYWORD:
		if isObject {
			return false
		}
		return ((b.peekN(peekIndex+1).Kind() == cst.IDENTIFIER_TOKEN) && (b.peekN(peekIndex+2).Kind() == cst.OPEN_PAREN_TOKEN))
	default:
		return false
	}
}

func (b *ballerinaParser) isEndOfParameter(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.CLOSE_PAREN_TOKEN,
		cst.CLOSE_BRACKET_TOKEN,
		cst.SEMICOLON_TOKEN,
		cst.COMMA_TOKEN,
		cst.RETURNS_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.IF_KEYWORD,
		cst.WHILE_KEYWORD,
		cst.DO_KEYWORD,
		cst.AT_TOKEN:
		return true
	default:
		return b.isEndOfModuleLevelNode()
	}
}

func (b *ballerinaParser) isEndOfParametersList(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.CLOSE_PAREN_TOKEN,
		cst.SEMICOLON_TOKEN,
		cst.RETURNS_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.IF_KEYWORD,
		cst.WHILE_KEYWORD,
		cst.DO_KEYWORD,
		cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return true
	default:
		return b.isEndOfModuleLevelNode()
	}
}

func (b *ballerinaParser) parseStatementStartIdentifier() build.TransientNode {
	return b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_TYPE_NAME_OR_VAR_NAME)
}

func (b *ballerinaParser) parseVariableName() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_VARIABLE_NAME)
		return b.parseVariableName()
	}
}

func (b *ballerinaParser) parseOpenBrace() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_BRACE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OPEN_BRACE)
		return b.parseOpenBrace()
	}
}

func (b *ballerinaParser) parseCloseBrace() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_BRACE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSE_BRACE)
		return b.parseCloseBrace()
	}
}

func (b *ballerinaParser) parseExternalFunctionBody() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_EXTERNAL_FUNC_BODY)
	assign := b.parseAssignOp()
	return b.parseExternalFuncBodyRhs(assign)
}

func (b *ballerinaParser) parseExternalFuncBodyRhs(assign build.TransientNode) build.TransientNode {
	var annotation build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.AT_TOKEN:
		annotation = b.parseAnnotations()
	case cst.EXTERNAL_KEYWORD:
		annotation = b.builder.EmptyList()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_EXTERNAL_FUNC_BODY_OPTIONAL_ANNOTS)
		return b.parseExternalFuncBodyRhs(assign)
	}
	externalKeyword := b.parseExternalKeyword()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateExternalFunctionBodyNode(assign, annotation, externalKeyword, semicolon)
}

func (b *ballerinaParser) parseSemicolon() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SEMICOLON_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SEMICOLON)
		return b.parseSemicolon()
	}
}

func (b *ballerinaParser) parseOptionalSemicolon() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SEMICOLON_TOKEN {
		return b.consume()
	}
	return build.TransientNode{}
}

func (b *ballerinaParser) parseExternalKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.EXTERNAL_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_EXTERNAL_KEYWORD)
		return b.parseExternalKeyword()
	}
}

func (b *ballerinaParser) parseAssignOp() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.EQUAL_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ASSIGN_OP)
		return b.parseAssignOp()
	}
}

func (b *ballerinaParser) parseBinaryOperator() build.TransientNode {
	token := b.peek()
	if b.isBinaryOperator(token.Kind()) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BINARY_OPERATOR)
		return b.parseBinaryOperator()
	}
}

func (b *ballerinaParser) isBinaryOperator(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.PLUS_TOKEN,
		cst.MINUS_TOKEN,
		cst.SLASH_TOKEN,
		cst.ASTERISK_TOKEN,
		cst.GT_TOKEN,
		cst.LT_TOKEN,
		cst.DOUBLE_EQUAL_TOKEN,
		cst.TRIPPLE_EQUAL_TOKEN,
		cst.LT_EQUAL_TOKEN,
		cst.GT_EQUAL_TOKEN,
		cst.NOT_EQUAL_TOKEN,
		cst.NOT_DOUBLE_EQUAL_TOKEN,
		cst.BITWISE_AND_TOKEN,
		cst.BITWISE_XOR_TOKEN,
		cst.PIPE_TOKEN,
		cst.LOGICAL_AND_TOKEN,
		cst.LOGICAL_OR_TOKEN,
		cst.PERCENT_TOKEN,
		cst.DOUBLE_LT_TOKEN,
		cst.DOUBLE_GT_TOKEN,
		cst.TRIPPLE_GT_TOKEN,
		cst.ELLIPSIS_TOKEN,
		cst.DOUBLE_DOT_LT_TOKEN,
		cst.ELVIS_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) getOpPrecedence(binaryOpKind cst.SyntaxKind) operatorPrecedence {
	switch binaryOpKind {
	case cst.ASTERISK_TOKEN, // multiplication
		cst.SLASH_TOKEN, // division
		cst.PERCENT_TOKEN:
		return operatorPrecedenceMultiplicative
	case cst.PLUS_TOKEN, cst.MINUS_TOKEN:
		return operatorPrecedenceAdditive
	case cst.GT_TOKEN,
		cst.LT_TOKEN,
		cst.GT_EQUAL_TOKEN,
		cst.LT_EQUAL_TOKEN,
		cst.IS_KEYWORD,
		cst.NOT_IS_KEYWORD:
		return operatorPrecedenceBinaryCompare
	case cst.DOT_TOKEN,
		cst.OPEN_BRACKET_TOKEN,
		cst.OPEN_PAREN_TOKEN,
		cst.ANNOT_CHAINING_TOKEN,
		cst.OPTIONAL_CHAINING_TOKEN,
		cst.DOT_LT_TOKEN,
		cst.SLASH_LT_TOKEN,
		cst.DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN,
		cst.SLASH_ASTERISK_TOKEN:
		return operatorPrecedenceMemberAccess
	case cst.DOUBLE_EQUAL_TOKEN,
		cst.TRIPPLE_EQUAL_TOKEN,
		cst.NOT_EQUAL_TOKEN,
		cst.NOT_DOUBLE_EQUAL_TOKEN:
		return operatorPrecedenceEquality
	case cst.BITWISE_AND_TOKEN:
		return operatorPrecedenceBitwiseAnd
	case cst.BITWISE_XOR_TOKEN:
		return operatorPrecedenceBitwiseXor
	case cst.PIPE_TOKEN:
		return operatorPrecedenceBitwiseOr
	case cst.LOGICAL_AND_TOKEN:
		return operatorPrecedenceLogicalAnd
	case cst.LOGICAL_OR_TOKEN:
		return operatorPrecedenceLogicalOr
	case cst.RIGHT_ARROW_TOKEN:
		return operatorPrecedenceRemoteCallAction
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return operatorPrecedenceAnonFuncOrLet
	case cst.SYNC_SEND_TOKEN:
		return operatorPrecedenceAction
	case cst.DOUBLE_LT_TOKEN,
		cst.DOUBLE_GT_TOKEN,
		cst.TRIPPLE_GT_TOKEN:
		return operatorPrecedenceShift
	case cst.ELLIPSIS_TOKEN,
		cst.DOUBLE_DOT_LT_TOKEN:
		return operatorPrecedenceRange
	case cst.ELVIS_TOKEN:
		return operatorPrecedenceElvisConditional
	case cst.QUESTION_MARK_TOKEN, cst.COLON_TOKEN:
		return operatorPrecedenceConditional
	default:
		b.internalError("Unsupported binary operator '" + binaryOpKind.StrValue() + "'")
		return operatorPrecedenceDefault
	}
}

func (b *ballerinaParser) getBinaryOperatorKindToInsert(opPrecedenceLevel operatorPrecedence) cst.SyntaxKind {
	switch opPrecedenceLevel {
	case operatorPrecedenceMultiplicative:
		return cst.ASTERISK_TOKEN
	case operatorPrecedenceDefault,
		operatorPrecedenceUnary,
		operatorPrecedenceAction,
		operatorPrecedenceExpressionAction,
		operatorPrecedenceRemoteCallAction,
		operatorPrecedenceAnonFuncOrLet,
		operatorPrecedenceQuery,
		operatorPrecedenceTrap,
		operatorPrecedenceAdditive:
		return cst.PLUS_TOKEN
	case operatorPrecedenceShift:
		return cst.DOUBLE_LT_TOKEN
	case operatorPrecedenceRange:
		return cst.ELLIPSIS_TOKEN
	case operatorPrecedenceBinaryCompare:
		return cst.LT_TOKEN
	case operatorPrecedenceEquality:
		return cst.DOUBLE_EQUAL_TOKEN
	case operatorPrecedenceBitwiseAnd:
		return cst.BITWISE_AND_TOKEN
	case operatorPrecedenceBitwiseXor:
		return cst.BITWISE_XOR_TOKEN
	case operatorPrecedenceBitwiseOr:
		return cst.PIPE_TOKEN
	case operatorPrecedenceLogicalAnd:
		return cst.LOGICAL_AND_TOKEN
	case operatorPrecedenceLogicalOr:
		return cst.LOGICAL_OR_TOKEN
	case operatorPrecedenceElvisConditional:
		return cst.ELVIS_TOKEN
	default:
		b.internalError("Unsupported operator precedence level")
		return cst.NONE
	}
}

func (b *ballerinaParser) getMissingBinaryOperatorContext(opPrecedenceLevel operatorPrecedence) common.ParserRuleContext {
	switch opPrecedenceLevel {
	case operatorPrecedenceMultiplicative:
		return common.PARSER_RULE_CONTEXT_ASTERISK
	case operatorPrecedenceDefault,
		operatorPrecedenceUnary,
		operatorPrecedenceAction,
		operatorPrecedenceExpressionAction,
		operatorPrecedenceRemoteCallAction,
		operatorPrecedenceAnonFuncOrLet,
		operatorPrecedenceQuery,
		operatorPrecedenceTrap,
		operatorPrecedenceAdditive:
		return common.PARSER_RULE_CONTEXT_PLUS_TOKEN
	case operatorPrecedenceShift:
		return common.PARSER_RULE_CONTEXT_DOUBLE_LT
	case operatorPrecedenceRange:
		return common.PARSER_RULE_CONTEXT_ELLIPSIS
	case operatorPrecedenceBinaryCompare:
		return common.PARSER_RULE_CONTEXT_LT_TOKEN
	case operatorPrecedenceEquality:
		return common.PARSER_RULE_CONTEXT_DOUBLE_EQUAL
	case bitwiseAnd:
		return common.PARSER_RULE_CONTEXT_BITWISE_AND_OPERATOR
	case bitwiseXor:
		return common.PARSER_RULE_CONTEXT_BITWISE_XOR
	case operatorPrecedenceBitwiseOr:
		return common.PARSER_RULE_CONTEXT_PIPE
	case operatorPrecedenceLogicalAnd:
		return common.PARSER_RULE_CONTEXT_LOGICAL_AND
	case operatorPrecedenceLogicalOr:
		return common.PARSER_RULE_CONTEXT_LOGICAL_OR
	case operatorPrecedenceElvisConditional:
		return common.PARSER_RULE_CONTEXT_ELVIS
	default:
		b.internalError("Unsupported operator precedence level")
		return common.ParserRuleContext{}
	}
}

func (b *ballerinaParser) parseModuleTypeDefinition(metadata build.TransientNode, qualifier build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MODULE_TYPE_DEFINITION)
	typeKeyword := b.parseTypeKeyword()
	typeName := b.parseTypeName()
	typeDescriptor := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_DEF)
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateTypeDefinitionNode(metadata, qualifier, typeKeyword, typeName, typeDescriptor,
		semicolon)
}

func (b *ballerinaParser) parseClassDefinition(metadata build.TransientNode, qualifier build.TransientNode, qualifiers []build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MODULE_CLASS_DEFINITION)
	classTypeQualifiers := b.createClassTypeQualNodeList(qualifiers)
	classKeyword := b.parseClassKeyword()
	className := b.parseClassName()
	openBrace := b.parseOpenBrace()
	classMembers := b.parseObjectMembers(common.PARSER_RULE_CONTEXT_CLASS_MEMBER)
	closeBrace := b.parseCloseBrace()
	semicolon := b.parseOptionalSemicolon()
	b.endContext()
	return b.builder.CreateClassDefinitionNode(metadata, qualifier, classTypeQualifiers, classKeyword,
		className, openBrace, classMembers, closeBrace, semicolon)
}

func (b *ballerinaParser) isClassTypeQual(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.READONLY_KEYWORD, cst.DISTINCT_KEYWORD, cst.ISOLATED_KEYWORD:
		return true
	default:
		return b.isObjectNetworkQual(tokenKind)
	}
}

func (b *ballerinaParser) isObjectTypeQual(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.ISOLATED_KEYWORD:
		return true
	default:
		return b.isObjectNetworkQual(tokenKind)
	}
}

func (b *ballerinaParser) isObjectNetworkQual(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.SERVICE_KEYWORD, cst.CLIENT_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) createClassTypeQualNodeList(qualifierList []build.TransientNode) build.TransientNode {
	return b.createTypeQualNodeList(qualifierList, b.isClassTypeQual)
}

func (b *ballerinaParser) createObjectTypeQualNodeList(qualifierList []build.TransientNode) build.TransientNode {
	return b.createTypeQualNodeList(qualifierList, b.isObjectTypeQual)
}

func (b *ballerinaParser) createTypeQualNodeList(qualifierList []build.TransientNode, isTypeQual func(cst.SyntaxKind) bool) build.TransientNode {
	var validatedList []build.TransientNode
	hasNetworkQual := false
	i := 0
	for ; i < len(qualifierList); i++ {
		qualifier := qualifierList[i]
		nextIndex := (i + 1)
		if b.isSyntaxKindInList(validatedList, qualifier.Kind()) {
			b.updateLastNodeInListWithInvalidNode(validatedList, qualifier,
				&common.ERROR_DUPLICATE_QUALIFIER)
			continue
		}
		if b.isObjectNetworkQual(qualifier.Kind()) {
			if hasNetworkQual {
				b.updateLastNodeInListWithInvalidNode(validatedList, qualifier,
					&common.ERROR_MORE_THAN_ONE_OBJECT_NETWORK_QUALIFIERS)
			} else {
				validatedList = append(validatedList, qualifier)
				hasNetworkQual = true
			}
			continue
		}
		if isTypeQual(qualifier.Kind()) {
			validatedList = append(validatedList, qualifier)
			continue
		}
		if len(qualifierList) == nextIndex {
			b.addInvalidNodeToNextToken(qualifier, &common.ERROR_QUALIFIER_NOT_ALLOWED)
		} else {
			b.updateANodeInListWithLeadingInvalidNode(qualifierList, nextIndex, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		}
	}
	return b.builder.List(validatedList)
}

func (b *ballerinaParser) parseClassKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLASS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLASS_KEYWORD)
		return b.parseClassKeyword()
	}
}

func (b *ballerinaParser) parseTypeKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TYPE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TYPE_KEYWORD)
		return b.parseTypeKeyword()
	}
}

func (b *ballerinaParser) parseTypeName() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TYPE_NAME)
		return b.parseTypeName()
	}
}

func (b *ballerinaParser) parseClassName() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLASS_NAME)
		return b.parseClassName()
	}
}

func (b *ballerinaParser) parseRecordTypeDescriptor() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RECORD_TYPE_DESCRIPTOR)
	recordKeyword := b.parseRecordKeyword()
	bodyStartDelimiter := b.parseRecordBodyStartDelimiter()
	var recordFields []build.TransientNode
	recordRestDescriptor := build.TransientNode{}
	for !b.isEndOfRecordTypeNode() {
		field := b.parseFieldOrRestDescriptor()
		if !field.IsPresent() {
			break
		}
		if (field.Kind() == cst.RECORD_REST_TYPE) && (bodyStartDelimiter.Kind() == cst.OPEN_BRACE_TOKEN) {
			if len(recordFields) == 0 {
				bodyStartDelimiter = b.builder.WithTrailingSkipped(bodyStartDelimiter, field,
					&common.ERROR_INCLUSIVE_RECORD_TYPE_CANNOT_CONTAIN_REST_FIELD)
			} else {
				b.updateLastNodeInListWithInvalidNode(recordFields, field,
					&common.ERROR_INCLUSIVE_RECORD_TYPE_CANNOT_CONTAIN_REST_FIELD)
			}
			continue
		} else if field.Kind() == cst.RECORD_REST_TYPE {
			recordRestDescriptor = field
			for !b.isEndOfRecordTypeNode() {
				invalidField := b.parseFieldOrRestDescriptor()
				if !invalidField.IsPresent() {
					break
				}
				recordRestDescriptor = b.builder.WithTrailingSkipped(recordRestDescriptor,
					invalidField, &common.ERROR_MORE_RECORD_FIELDS_AFTER_REST_FIELD)
			}
			break
		}
		recordFields = append(recordFields, field)
	}
	fields := b.builder.List(recordFields)
	bodyEndDelimiter := b.parseRecordBodyCloseDelimiter(bodyStartDelimiter.Kind())
	b.endContext()
	return b.builder.CreateRecordTypeDescriptorNode(recordKeyword, bodyStartDelimiter, fields,
		recordRestDescriptor, bodyEndDelimiter)
}

func (b *ballerinaParser) parseRecordBodyStartDelimiter() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACE_PIPE_TOKEN:
		return b.parseClosedRecordBodyStart()
	case cst.OPEN_BRACE_TOKEN:
		return b.parseOpenBrace()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RECORD_BODY_START)
		return b.parseRecordBodyStartDelimiter()
	}
}

func (b *ballerinaParser) parseClosedRecordBodyStart() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_BRACE_PIPE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSED_RECORD_BODY_START)
		return b.parseClosedRecordBodyStart()
	}
}

func (b *ballerinaParser) parseRecordBodyCloseDelimiter(startingDelimeter cst.SyntaxKind) build.TransientNode {
	if startingDelimeter == cst.OPEN_BRACE_PIPE_TOKEN {
		return b.parseClosedRecordBodyEnd()
	}
	return b.parseCloseBrace()
}

func (b *ballerinaParser) parseClosedRecordBodyEnd() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_BRACE_PIPE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSED_RECORD_BODY_END)
		return b.parseClosedRecordBodyEnd()
	}
}

func (b *ballerinaParser) parseRecordKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RECORD_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RECORD_KEYWORD)
		return b.parseRecordKeyword()
	}
}

func (b *ballerinaParser) parseFieldOrRestDescriptor() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_BRACE_PIPE_TOKEN:
		return build.TransientNode{}
	case cst.ASTERISK_TOKEN:
		b.startContext(common.PARSER_RULE_CONTEXT_RECORD_FIELD)
		asterisk := b.consume()
		ty := b.parseTypeReferenceInTypeInclusion()
		semicolonToken := b.parseSemicolon()
		b.endContext()
		return b.builder.CreateTypeReferenceNode(asterisk, ty, semicolonToken)
	case cst.DOCUMENTATION_STRING,
		cst.AT_TOKEN:
		return b.parseRecordField()
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			return b.parseRecordField()
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RECORD_FIELD_OR_RECORD_END)
		return b.parseFieldOrRestDescriptor()
	}
}

func (b *ballerinaParser) parseRecordField() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RECORD_FIELD)
	metadata := b.parseMetaData()
	fieldOrRestDesc := b.parseRecordFieldInner(b.peek(), metadata)
	b.endContext()
	return fieldOrRestDesc
}

func (b *ballerinaParser) parseRecordFieldInner(nextToken build.TransientNode, metadata build.TransientNode) build.TransientNode {
	if nextToken.Kind() != cst.READONLY_KEYWORD {
		ty := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RECORD_FIELD)
		return b.parseFieldOrRestDescriptorRhs(metadata, ty)
	}
	var ty build.TransientNode
	var readOnlyQualifier build.TransientNode
	readOnlyQualifier = b.parseReadonlyKeyword()
	nextToken = b.peek()
	if nextToken.Kind() == cst.IDENTIFIER_TOKEN {
		fieldNameOrTypeDesc := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_RECORD_FIELD_NAME_OR_TYPE_NAME)
		if fieldNameOrTypeDesc.Kind() == cst.QUALIFIED_NAME_REFERENCE {
			ty = fieldNameOrTypeDesc
		} else {
			nextToken = b.peek()
			switch nextToken.Kind() {
			case cst.SEMICOLON_TOKEN, cst.EQUAL_TOKEN:
				ty = b.createBuiltinSimpleNameReference(readOnlyQualifier)
				readOnlyQualifier = build.TransientNode{}
				nameNode, ok := fieldNameOrTypeDesc, cst.TypeOf(fieldNameOrTypeDesc.Kind()) == cst.TypeSimpleNameReferenceNode
				if !ok {
					b.internalError("expected STSimpleNameReferenceNode")
					return build.TransientNode{}
				}
				fieldName := b.builder.SimpleNameReferenceName(nameNode)
				return b.parseFieldDescriptorRhs(metadata, readOnlyQualifier, ty, fieldName)
			default:
				ty = b.parseComplexTypeDescriptor(fieldNameOrTypeDesc,
					common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RECORD_FIELD, false)
			}
		}
	} else if nextToken.Kind() == cst.ELLIPSIS_TOKEN {
		ty = b.createBuiltinSimpleNameReference(readOnlyQualifier)
		return b.parseFieldOrRestDescriptorRhs(metadata, ty)
	} else if b.isTypeStartingToken(nextToken.Kind()) {
		ty = b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RECORD_FIELD)
	} else {
		readOnlyQualifier = b.createBuiltinSimpleNameReference(readOnlyQualifier)
		ty = b.parseComplexTypeDescriptor(readOnlyQualifier, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RECORD_FIELD, false)
		readOnlyQualifier = build.TransientNode{}
	}
	return b.parseIndividualRecordField(metadata, readOnlyQualifier, ty)
}

func (b *ballerinaParser) parseIndividualRecordField(metadata build.TransientNode, readOnlyQualifier build.TransientNode, ty build.TransientNode) build.TransientNode {
	fieldName := b.parseVariableName()
	return b.parseFieldDescriptorRhs(metadata, readOnlyQualifier, ty, fieldName)
}

func (b *ballerinaParser) parseTypeReferenceInTypeInclusion() build.TransientNode {
	typeReference := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_REFERENCE_IN_TYPE_INCLUSION)
	if typeReference.Kind() == cst.SIMPLE_NAME_REFERENCE {
		if typeReference.HasDiagnostics() {
			emptyNameReference := b.builder.CreateSimpleNameReferenceNode(b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN), &common.ERROR_MISSING_IDENTIFIER))
			return emptyNameReference
		}
		return typeReference
	}
	if typeReference.Kind() == cst.QUALIFIED_NAME_REFERENCE {
		return typeReference
	}
	emptyNameReference := b.builder.CreateSimpleNameReferenceNode(b.builder.MissingToken(cst.IDENTIFIER_TOKEN))
	emptyNameReference = b.builder.WithTrailingSkipped(emptyNameReference, typeReference,
		&common.ERROR_ONLY_TYPE_REFERENCE_ALLOWED_AS_TYPE_INCLUSIONS)
	return emptyNameReference
}

func (b *ballerinaParser) parseTypeReference() build.TransientNode {
	return b.parseTypeReferenceInner(false)
}

func (b *ballerinaParser) parseTypeReferenceInner(isInConditionalExpr bool) build.TransientNode {
	return b.parseQualifiedIdentifierInner(common.PARSER_RULE_CONTEXT_TYPE_REFERENCE, isInConditionalExpr)
}

func (b *ballerinaParser) parseQualifiedIdentifier(currentCtx common.ParserRuleContext) build.TransientNode {
	return b.parseQualifiedIdentifierInner(currentCtx, false)
}

func (b *ballerinaParser) parseQualifiedIdentifierInner(currentCtx common.ParserRuleContext, isInConditionalExpr bool) build.TransientNode {
	token := b.peek()
	var typeRefOrPkgRef build.TransientNode
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		typeRefOrPkgRef = b.consume()
	} else if b.isQualifiedIdentifierPredeclaredPrefix(token.Kind()) {
		preDeclaredPrefix := b.consume()
		typeRefOrPkgRef = b.builder.WithoutDiagnostics(b.builder.Rekind(preDeclaredPrefix, cst.IDENTIFIER_TOKEN))
	} else {
		b.recover(token, currentCtx, false)
		if b.peek().Kind() != cst.IDENTIFIER_TOKEN {
			b.addInvalidTokenToNextToken(b.errorHandler.ConsumeInvalidToken())
			return b.parseQualifiedIdentifierInner(currentCtx, isInConditionalExpr)
		}
		typeRefOrPkgRef = b.consume()
	}
	return b.parseQualifiedIdentifierNode(typeRefOrPkgRef, isInConditionalExpr)
}

func (b *ballerinaParser) parseQualifiedIdentifierNode(identifier build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	nextToken := b.peekN(1)
	if nextToken.Kind() != cst.COLON_TOKEN {
		return b.builder.CreateSimpleNameReferenceNode(identifier)
	}
	if isInConditionalExpr && (b.hasTrailingMinutiae(identifier) || b.hasTrailingMinutiae(nextToken)) {
		return b.getSimpleNameRefNode(identifier)
	}
	nextNextToken := b.peekN(2)
	switch nextNextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		colon := b.consume()
		varOrFuncName := b.consume()
		return b.createQualifiedNameReferenceNode(identifier, colon, varOrFuncName)
	case cst.COLON_TOKEN:
		b.addInvalidTokenToNextToken(b.errorHandler.ConsumeInvalidToken())
		return b.parseQualifiedIdentifierNode(identifier, isInConditionalExpr)
	default:
		if (nextNextToken.Kind() == cst.MAP_KEYWORD) && (b.peekN(3).Kind() != cst.LT_TOKEN) {
			colon := b.consume()
			mapKeyword := b.consume()
			refName := b.builder.WithoutDiagnostics(b.builder.Rekind(mapKeyword, cst.IDENTIFIER_TOKEN))
			return b.createQualifiedNameReferenceNode(identifier, colon, refName)
		}
		if isInConditionalExpr {
			return b.getSimpleNameRefNode(identifier)
		}
		colon := b.consume()
		varOrFuncName := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_IDENTIFIER)
		return b.createQualifiedNameReferenceNode(identifier, colon, varOrFuncName)
	}
}

func (b *ballerinaParser) createQualifiedNameReferenceNode(identifier build.TransientNode, colon build.TransientNode, varOrFuncName build.TransientNode) build.TransientNode {
	if b.hasTrailingMinutiae(identifier) || b.hasTrailingMinutiae(colon) {
		colon = b.builder.AddDiagnostic(colon, &common.ERROR_INTERVENING_WHITESPACES_ARE_NOT_ALLOWED)
	}
	return b.builder.CreateQualifiedNameReferenceNode(identifier, colon, varOrFuncName)
}

func (b *ballerinaParser) parseFieldOrRestDescriptorRhs(metadata build.TransientNode, ty build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		b.reportInvalidMetaData(metadata)
		ellipsis := b.parseEllipsis()
		semicolonToken := b.parseSemicolon()
		return b.builder.CreateRecordRestDescriptorNode(ty, ellipsis, semicolonToken)
	case cst.IDENTIFIER_TOKEN:
		readonlyQualifier := build.TransientNode{}
		return b.parseIndividualRecordField(metadata, readonlyQualifier, ty)
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_FIELD_OR_REST_DESCIPTOR_RHS)
		return b.parseFieldOrRestDescriptorRhs(metadata, ty)
	}
}

func (b *ballerinaParser) parseFieldDescriptorRhs(metadata build.TransientNode, readonlyQualifier build.TransientNode, ty build.TransientNode, fieldName build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SEMICOLON_TOKEN:
		questionMarkToken := build.TransientNode{}
		semicolonToken := b.parseSemicolon()
		return b.builder.CreateRecordFieldNode(metadata, readonlyQualifier, ty, fieldName,
			questionMarkToken, semicolonToken)
	case cst.QUESTION_MARK_TOKEN:
		questionMarkToken := b.parseQuestionMark()
		semicolonToken := b.parseSemicolon()
		return b.builder.CreateRecordFieldNode(metadata, readonlyQualifier, ty, fieldName,
			questionMarkToken, semicolonToken)
	case cst.EQUAL_TOKEN:
		equalsToken := b.parseAssignOp()
		expression := b.parseExpression()
		semicolonToken := b.parseSemicolon()
		return b.builder.CreateRecordFieldWithDefaultValueNode(metadata, readonlyQualifier, ty, fieldName,
			equalsToken, expression, semicolonToken)
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_FIELD_DESCRIPTOR_RHS)
		return b.parseFieldDescriptorRhs(metadata, readonlyQualifier, ty, fieldName)
	}
}

func (b *ballerinaParser) parseQuestionMark() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.QUESTION_MARK_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_QUESTION_MARK)
		return b.parseQuestionMark()
	}
}

func (b *ballerinaParser) parseStatements() build.TransientNode {
	return b.parseStatementsInner(nil)
}

func (b *ballerinaParser) parseStatementsInner(stmts []build.TransientNode) build.TransientNode {
	for !b.isEndOfStatements() {
		stmt := b.parseStatement()
		if !stmt.IsPresent() {
			break
		}
		if stmt.Kind() == cst.NAMED_WORKER_DECLARATION {
			b.addInvalidNodeToNextToken(stmt, &common.ERROR_NAMED_WORKER_NOT_ALLOWED_HERE)
			continue
		}
		if b.validateStatement(stmt) {
			continue
		}
		stmts = append(stmts, stmt)
	}
	return b.builder.List(stmts)
}

func (b *ballerinaParser) parseStatement() build.TransientNode {
	nextToken := b.peek()
	annots := b.builder.EmptyList()
	switch nextToken.Kind() {
	case cst.CLOSE_BRACE_TOKEN, cst.EOF_TOKEN:
		return build.TransientNode{}
	case cst.SEMICOLON_TOKEN:
		b.addInvalidTokenToNextToken(b.errorHandler.ConsumeInvalidToken())
		return b.parseStatement()
	case cst.AT_TOKEN:
		annots = b.parseOptionalAnnotations()
	default:
		if b.isStatementStartingToken(nextToken.Kind()) {
			break
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_STATEMENT)
		if solution.Action == actionKeep {
			break
		}
		return b.parseStatement()
	}
	return b.parseStatementWithAnnotataions(annots)
}

func (b *ballerinaParser) validateStatement(statement build.TransientNode) bool {
	switch statement.Kind() {
	case cst.LOCAL_TYPE_DEFINITION_STATEMENT:
		b.addInvalidNodeToNextToken(statement, &common.ERROR_LOCAL_TYPE_DEFINITION_NOT_ALLOWED)
		return true
	case cst.CONST_DECLARATION:
		b.addInvalidNodeToNextToken(statement, &common.ERROR_LOCAL_CONST_DECL_NOT_ALLOWED)
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) getAnnotations(nullbaleAnnot build.TransientNode) build.TransientNode {
	if nullbaleAnnot.IsPresent() {
		return nullbaleAnnot
	}
	return b.builder.EmptyList()
}

func (b *ballerinaParser) parseStatementWithAnnotataions(annots build.TransientNode) build.TransientNode {
	result, _ := b.parseStatementInner(annots, nil)
	return result
}

func (b *ballerinaParser) parseStatementInner(annots build.TransientNode, qualifiers []build.TransientNode) (build.TransientNode, []build.TransientNode) {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	if b.isPredeclaredIdentifier(nextToken.Kind()) {
		return b.parseStmtStartsWithTypeOrExpr(b.getAnnotations(annots), qualifiers), qualifiers
	}
	switch nextToken.Kind() {
	case cst.CLOSE_BRACE_TOKEN,
		cst.EOF_TOKEN:
		publicQualifier := build.TransientNode{}
		return b.createMissingSimpleVarDeclInnerWithQualifiers(b.getAnnotations(annots), publicQualifier, qualifiers, false), qualifiers
	case cst.SEMICOLON_TOKEN:
		b.addInvalidTokenToNextToken(b.errorHandler.ConsumeInvalidToken())
		return b.parseStatementInner(annots, qualifiers)
	case cst.FINAL_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		finalKeyword := b.consume()
		return b.parseVariableDecl(b.getAnnotations(annots), finalKeyword), qualifiers
	case cst.IF_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseIfElseBlock(), qualifiers
	case cst.WHILE_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseWhileStatement(), qualifiers
	case cst.DO_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseDoStatement(), qualifiers
	case cst.PANIC_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parsePanicStatement(), qualifiers
	case cst.CONTINUE_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseContinueStatement(), qualifiers
	case cst.BREAK_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseBreakStatement(), qualifiers
	case cst.RETURN_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseReturnStatement(), qualifiers
	case cst.FAIL_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseFailStatement(), qualifiers
	case cst.TYPE_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseLocalTypeDefinitionStatement(b.getAnnotations(annots)), qualifiers
	case cst.CONST_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseConstantDeclaration(annots, build.TransientNode{}), qualifiers
	case cst.LOCK_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseLockStatement(), qualifiers
	case cst.OPEN_BRACE_TOKEN:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseStatementStartsWithOpenBrace(), qualifiers
	case cst.WORKER_KEYWORD:
		return b.parseNamedWorkerDeclaration(b.getAnnotations(annots), qualifiers), qualifiers
	case cst.FORK_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseForkStatement(), qualifiers
	case cst.FOREACH_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseForEachStatement(), qualifiers
	case cst.START_KEYWORD,
		cst.CHECK_KEYWORD,
		cst.CHECKPANIC_KEYWORD,
		cst.TRAP_KEYWORD,
		cst.FLUSH_KEYWORD,
		cst.LEFT_ARROW_TOKEN,
		cst.WAIT_KEYWORD,
		cst.FROM_KEYWORD,
		cst.COMMIT_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseExpressionStatement(b.getAnnotations(annots)), qualifiers
	case cst.XMLNS_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseXMLNamespaceDeclaration(false), qualifiers
	case cst.TRANSACTION_KEYWORD:
		return b.parseTransactionStmtOrVarDecl(annots, qualifiers, b.consume())
	case cst.RETRY_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseRetryStatement(), qualifiers
	case cst.ROLLBACK_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseRollbackStatement(), qualifiers
	case cst.OPEN_BRACKET_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseStatementStartsWithOpenBracket(b.getAnnotations(annots), false), qualifiers
	case cst.FUNCTION_KEYWORD,
		cst.OPEN_PAREN_TOKEN,
		cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN,
		cst.STRING_KEYWORD,
		cst.XML_KEYWORD:
		return b.parseStmtStartsWithTypeOrExpr(b.getAnnotations(annots), qualifiers), qualifiers
	case cst.MATCH_KEYWORD:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseMatchStatement(), qualifiers
	case cst.ERROR_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseErrorTypeDescOrErrorBP(b.getAnnotations(annots)), qualifiers
	default:
		if b.isValidExpressionStart(nextToken.Kind(), 1) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseStatementStartWithExpr(b.getAnnotations(annots)), qualifiers
		}
		if b.isTypeStartingToken(nextToken.Kind()) {
			publicQualifier := build.TransientNode{}
			res, _ := b.parseVariableDeclInner(b.getAnnotations(annots), publicQualifier, nil, qualifiers,
				false)
			return res, qualifiers
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_STATEMENT_WITHOUT_ANNOTS)
		if solution.Action == actionKeep {
			b.reportInvalidQualifierList(qualifiers)
			finalKeyword := build.TransientNode{}
			return b.parseVariableDecl(b.getAnnotations(annots), finalKeyword), qualifiers
		}
		return b.parseStatementInner(annots, qualifiers)
	}
}

func (b *ballerinaParser) parseVariableDecl(annots build.TransientNode, finalKeyword build.TransientNode) build.TransientNode {
	var typeDescQualifiers []build.TransientNode
	var varDecQualifiers []build.TransientNode
	if finalKeyword.IsPresent() {
		varDecQualifiers = append(varDecQualifiers, finalKeyword)
	}
	publicQualifier := build.TransientNode{}
	res, _ := b.parseVariableDeclInner(annots, publicQualifier, varDecQualifiers, typeDescQualifiers, false)
	return res
}

// Return result, and modified varDeclQuals
func (b *ballerinaParser) parseVariableDeclInner(annots build.TransientNode, publicQualifier build.TransientNode, varDeclQuals []build.TransientNode, typeDescQualifiers []build.TransientNode, isModuleVar bool) (build.TransientNode, []build.TransientNode) {
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	typeBindingPattern := b.parseTypedBindingPatternInner(typeDescQualifiers,
		common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	return b.parseVarDeclRhsInner(annots, publicQualifier, varDeclQuals, typeBindingPattern, isModuleVar)
}

// Return result, and modified qualifiers
func (b *ballerinaParser) parseVarDeclTypeDescRhs(typeDesc build.TransientNode, metadata build.TransientNode, qualifiers []build.TransientNode, isTypedBindingPattern bool, isModuleVar bool) (build.TransientNode, []build.TransientNode) {
	publicQualifier := build.TransientNode{}
	return b.parseVarDeclTypeDescRhsInner(typeDesc, metadata, publicQualifier, qualifiers, isTypedBindingPattern,
		isModuleVar)
}

// Return result, and modified qualifiers
func (b *ballerinaParser) parseVarDeclTypeDescRhsInner(typeDesc build.TransientNode, metadata build.TransientNode, publicQual build.TransientNode, qualifiers []build.TransientNode, isTypedBindingPattern bool, isModuleVar bool) (build.TransientNode, []build.TransientNode) {
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	typeDesc = b.parseComplexTypeDescriptor(typeDesc,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, isTypedBindingPattern)
	typedBindingPattern := b.parseTypedBindingPatternTypeRhs(typeDesc,
		common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	return b.parseVarDeclRhsInner(metadata, publicQual, qualifiers, typedBindingPattern, isModuleVar)
}

// Return result, and modified varDeclQuals
func (b *ballerinaParser) parseVarDeclRhs(metadata build.TransientNode, typedBindingPattern build.TransientNode) (build.TransientNode, []build.TransientNode) {
	publicQualifier := build.TransientNode{}
	return b.parseVarDeclRhsInner(metadata, publicQualifier, nil, typedBindingPattern, false)
}

// Return result, and modified varDeclQuals
func (b *ballerinaParser) parseVarDeclRhsInner(metadata build.TransientNode, publicQualifier build.TransientNode, varDeclQuals []build.TransientNode, typedBindingPattern build.TransientNode, isModuleVar bool) (build.TransientNode, []build.TransientNode) {
	var assign build.TransientNode
	var expr build.TransientNode
	var semicolon build.TransientNode
	hasVarInit := false
	isConfigurable := isModuleVar && b.isSyntaxKindInList(varDeclQuals, cst.CONFIGURABLE_KEYWORD)

	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.EQUAL_TOKEN:
		assign = b.parseAssignOp()
		if isModuleVar {
			if isConfigurable {
				expr = b.parseConfigurableVarDeclRhs()
			} else {
				expr = b.parseExpression()
			}
		} else {
			expr = b.parseActionOrExpression()
		}
		semicolon = b.parseSemicolon()
		hasVarInit = true
	case cst.SEMICOLON_TOKEN:
		assign = build.TransientNode{}
		expr = build.TransientNode{}
		semicolon = b.parseSemicolon()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT_RHS)
		return b.parseVarDeclRhsInner(metadata, publicQualifier, varDeclQuals, typedBindingPattern, isModuleVar)
	}
	b.endContext()
	if !hasVarInit {
		typedBindingPatternNode, ok := typedBindingPattern, cst.TypeOf(typedBindingPattern.Kind()) == cst.TypeTypedBindingPatternNode
		if !ok {
			b.internalError("expected STTypedBindingPatternNode")
			return build.TransientNode{}, nil
		}
		bindingPatternKind := b.builder.TypedBindingPatternBindingPattern(typedBindingPatternNode).Kind()
		if bindingPatternKind != cst.CAPTURE_BINDING_PATTERN {
			assign = b.builder.AddDiagnostic(b.builder.MissingToken(cst.EQUAL_TOKEN),
				&common.ERROR_VARIABLE_DECL_HAVING_BP_MUST_BE_INITIALIZED)
			identifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
			expr = b.builder.CreateSimpleNameReferenceNode(identifier)
		}
	}
	if isModuleVar {
		return b.createModuleVarDeclaration(metadata, publicQualifier, varDeclQuals, typedBindingPattern, assign,
			expr, semicolon, isConfigurable, hasVarInit)
	}
	var finalKeyword build.TransientNode
	if len(varDeclQuals) == 0 {
		finalKeyword = build.TransientNode{}
	} else {
		finalKeyword = varDeclQuals[0]
	}
	if metadata.Kind() != cst.LIST {
		b.internalError("assertion failed")
		return build.TransientNode{}, nil
	}
	return b.builder.CreateVariableDeclarationNode(metadata, finalKeyword, typedBindingPattern, assign,
		expr, semicolon), varDeclQuals
}

func (b *ballerinaParser) parseConfigurableVarDeclRhs() build.TransientNode {
	var expr build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.QUESTION_MARK_TOKEN:
		expr = b.builder.CreateRequiredExpressionNode(b.consume())
	default:
		if b.isValidExprStart(nextToken.Kind()) {
			expr = b.parseExpression()
			break
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_CONFIG_VAR_DECL_RHS)
		return b.parseConfigurableVarDeclRhs()
	}
	return expr
}

func (b *ballerinaParser) createModuleVarDeclaration(metadata build.TransientNode, publicQualifier build.TransientNode, varDeclQuals []build.TransientNode, typedBindingPattern build.TransientNode, assign build.TransientNode, expr build.TransientNode, semicolon build.TransientNode, isConfigurable bool, hasVarInit bool) (build.TransientNode, []build.TransientNode) {
	if hasVarInit || len(varDeclQuals) == 0 {
		return b.createModuleVarDeclarationInner(metadata, publicQualifier, varDeclQuals, typedBindingPattern, assign,
			expr, semicolon), varDeclQuals
	}
	if isConfigurable {
		return b.createConfigurableModuleVarDeclWithMissingInitializer(metadata, publicQualifier, varDeclQuals,
			typedBindingPattern, semicolon), varDeclQuals
	}
	lastQualifier := b.getLastNodeInList(varDeclQuals)
	if lastQualifier.Kind() == cst.ISOLATED_KEYWORD {
		lastQualifier = varDeclQuals[len(varDeclQuals)-1]
		varDeclQuals = varDeclQuals[:len(varDeclQuals)-1]
		typedBindingPattern = b.modifyTypedBindingPatternWithIsolatedQualifier(typedBindingPattern, lastQualifier)
	}
	return b.createModuleVarDeclarationInner(metadata, publicQualifier, varDeclQuals, typedBindingPattern, assign, expr,
		semicolon), varDeclQuals
}

func (b *ballerinaParser) createConfigurableModuleVarDeclWithMissingInitializer(metadata build.TransientNode, publicQualifier build.TransientNode, varDeclQuals []build.TransientNode, typedBindingPattern build.TransientNode, semicolon build.TransientNode) build.TransientNode {
	var assign build.TransientNode
	assign = b.builder.MissingToken(cst.EQUAL_TOKEN)
	assign = b.builder.AddDiagnostic(assign, &common.ERROR_CONFIGURABLE_VARIABLE_MUST_BE_INITIALIZED_OR_REQUIRED)
	questionMarkToken := b.builder.MissingToken(cst.QUESTION_MARK_TOKEN)
	expr := b.builder.CreateRequiredExpressionNode(questionMarkToken)
	return b.createModuleVarDeclarationInner(metadata, publicQualifier, varDeclQuals, typedBindingPattern, assign, expr,
		semicolon)
}

func (b *ballerinaParser) createModuleVarDeclarationInner(metadata build.TransientNode, publicQualifier build.TransientNode, varDeclQuals []build.TransientNode, typedBindingPattern build.TransientNode, assign build.TransientNode, expr build.TransientNode, semicolon build.TransientNode) build.TransientNode {
	if publicQualifier.IsPresent() {
		typedBindingPatternNode, ok := typedBindingPattern, cst.TypeOf(typedBindingPattern.Kind()) == cst.TypeTypedBindingPatternNode
		if !ok {
			b.internalError("expected STTypedBindingPatternNode")
			return build.TransientNode{}
		}
		if b.builder.TypedBindingPatternTypeDescriptor(typedBindingPatternNode).Kind() == cst.VAR_TYPE_DESC {
			if len(varDeclQuals) != 0 {
				b.updateFirstNodeInListWithLeadingInvalidNode(varDeclQuals, publicQualifier,
					&common.ERROR_VARIABLE_DECLARED_WITH_VAR_CANNOT_BE_PUBLIC)
			} else {
				typedBindingPattern = b.builder.WithLeadingSkipped(typedBindingPattern,
					publicQualifier, &common.ERROR_VARIABLE_DECLARED_WITH_VAR_CANNOT_BE_PUBLIC)
			}
			publicQualifier = build.TransientNode{}
		} else if b.isSyntaxKindInList(varDeclQuals, cst.ISOLATED_KEYWORD) {
			b.updateFirstNodeInListWithLeadingInvalidNode(varDeclQuals, publicQualifier,
				&common.ERROR_ISOLATED_VAR_CANNOT_BE_DECLARED_AS_PUBLIC)
			publicQualifier = build.TransientNode{}
		}
	}
	varDeclQualifiersNode := b.builder.List(varDeclQuals)
	return b.builder.CreateModuleVariableDeclarationNode(metadata, publicQualifier, varDeclQualifiersNode,
		typedBindingPattern, assign, expr, semicolon)
}

func (b *ballerinaParser) createMissingSimpleVarDecl(isModuleVar bool) build.TransientNode {
	var metadata build.TransientNode
	if isModuleVar {
		metadata = build.TransientNode{}
	} else {
		metadata = b.builder.EmptyList()
	}
	return b.createMissingSimpleVarDeclInner(metadata, isModuleVar)
}

func (b *ballerinaParser) createMissingSimpleVarDeclInner(metadata build.TransientNode, isModuleVar bool) build.TransientNode {
	publicQualifier := build.TransientNode{}
	return b.createMissingSimpleVarDeclInnerWithQualifiers(metadata, publicQualifier, nil, isModuleVar)
}

func (b *ballerinaParser) createMissingSimpleVarDeclInnerWithQualifiers(metadata build.TransientNode, publicQualifier build.TransientNode, qualifiers []build.TransientNode, isModuleVar bool) build.TransientNode {
	emptyNode := build.TransientNode{}
	simpleTypeDescIdentifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
		&common.ERROR_MISSING_TYPE_DESC)
	identifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
		&common.ERROR_MISSING_VARIABLE_NAME)
	simpleNameRef := b.builder.CreateSimpleNameReferenceNode(simpleTypeDescIdentifier)
	semicolon := b.builder.AddDiagnostic(b.builder.MissingToken(cst.SEMICOLON_TOKEN),
		&common.ERROR_MISSING_SEMICOLON_TOKEN)
	captureBP := b.builder.CreateCaptureBindingPatternNode(identifier)
	typedBindingPattern := b.builder.CreateTypedBindingPatternNode(simpleNameRef, captureBP)
	if isModuleVar {
		varDeclQuals, qualifiers := b.extractVarDeclQualifiers(qualifiers, true)
		typedBindingPattern = b.modifyNodeWithInvalidTokenList(qualifiers, typedBindingPattern)
		if b.isSyntaxKindInList(varDeclQuals, cst.CONFIGURABLE_KEYWORD) {
			return b.createConfigurableModuleVarDeclWithMissingInitializer(metadata, publicQualifier, varDeclQuals,
				typedBindingPattern, semicolon)
		}
		varDeclQualNodeList := b.builder.List(varDeclQuals)
		return b.builder.CreateModuleVariableDeclarationNode(metadata, publicQualifier, varDeclQualNodeList,
			typedBindingPattern, emptyNode, emptyNode, semicolon)
	}
	typedBindingPattern = b.modifyNodeWithInvalidTokenList(qualifiers, typedBindingPattern)
	return b.builder.CreateVariableDeclarationNode(metadata, emptyNode, typedBindingPattern, emptyNode,
		emptyNode, semicolon)
}

func (b *ballerinaParser) createMissingWhereClause() build.TransientNode {
	whereKeyword := b.builder.AddDiagnostic(b.builder.MissingToken(cst.WHERE_KEYWORD),
		&common.ERROR_MISSING_WHERE_KEYWORD)
	missingIdentifier := b.builder.AddDiagnostic(b.builder.MissingToken(
		cst.IDENTIFIER_TOKEN), &common.ERROR_MISSING_EXPRESSION)
	missingExpr := b.builder.CreateSimpleNameReferenceNode(missingIdentifier)
	return b.builder.CreateWhereClauseNode(whereKeyword, missingExpr)
}

func (b *ballerinaParser) createMissingSimpleObjectFieldInner(metadata build.TransientNode, qualifiers []build.TransientNode, isObjectTypeDesc bool) (build.TransientNode, []build.TransientNode) {
	emptyNode := build.TransientNode{}
	simpleTypeDescIdentifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
		&common.ERROR_MISSING_TYPE_DESC)
	simpleNameRef := b.builder.CreateSimpleNameReferenceNode(simpleTypeDescIdentifier)
	identifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
		&common.ERROR_MISSING_FIELD_NAME)
	semicolon := b.builder.AddDiagnostic(b.builder.MissingToken(cst.SEMICOLON_TOKEN),
		&common.ERROR_MISSING_SEMICOLON_TOKEN)
	objectFieldQualifiers, qualifiers := b.extractObjectFieldQualifiers(qualifiers, isObjectTypeDesc)
	objectFieldQualNodeList := b.builder.List(objectFieldQualifiers)
	simpleNameRef = b.modifyNodeWithInvalidTokenList(qualifiers, simpleNameRef)
	metadataNode, ok := metadata, cst.TypeOf(metadata.Kind()) == cst.TypeMetadataNode
	if !ok {
		b.internalError("expected STMetadataNode")
		return build.TransientNode{}, nil
	}
	if metadata.IsPresent() {
		metadata = b.addMetadataNotAttachedDiagnostic(metadataNode)
	}
	return b.builder.CreateObjectFieldNode(metadata, emptyNode, objectFieldQualNodeList,
		simpleNameRef, identifier, emptyNode, emptyNode, semicolon), qualifiers
}

func (b *ballerinaParser) createMissingSimpleObjectField() build.TransientNode {
	metadata := build.TransientNode{}
	res, _ := b.createMissingSimpleObjectFieldInner(metadata, nil, false)
	return res
}

func (b *ballerinaParser) modifyNodeWithInvalidTokenList(qualifiers []build.TransientNode, node build.TransientNode) build.TransientNode {
	i := (len(qualifiers) - 1)
	for ; i >= 0; i-- {
		qualifier := qualifiers[i]
		node = b.builder.WithLeadingSkipped(node, qualifier, nil)
	}
	return node
}

func (b *ballerinaParser) modifyTypedBindingPatternWithIsolatedQualifier(typedBindingPattern build.TransientNode, isolatedQualifier build.TransientNode) build.TransientNode {
	typedBindingPatternNode, ok := typedBindingPattern, cst.TypeOf(typedBindingPattern.Kind()) == cst.TypeTypedBindingPatternNode
	if !ok {
		b.internalError("expected STTypedBindingPatternNode")
		return build.TransientNode{}
	}
	typeDescriptor := b.builder.TypedBindingPatternTypeDescriptor(typedBindingPatternNode)
	bindingPattern := b.builder.TypedBindingPatternBindingPattern(typedBindingPatternNode)
	switch typeDescriptor.Kind() {
	case cst.OBJECT_TYPE_DESC:
		typeDescriptor = b.modifyObjectTypeDescWithALeadingQualifier(typeDescriptor, isolatedQualifier)
	case cst.FUNCTION_TYPE_DESC:
		typeDescriptor = b.modifyFuncTypeDescWithALeadingQualifier(typeDescriptor, isolatedQualifier)
	default:
		typeDescriptor = b.builder.WithLeadingSkipped(typeDescriptor, isolatedQualifier,
			&common.ERROR_QUALIFIER_NOT_ALLOWED)
	}
	return b.builder.CreateTypedBindingPatternNode(typeDescriptor, bindingPattern)
}

func (b *ballerinaParser) modifyObjectTypeDescWithALeadingQualifier(objectTypeDesc build.TransientNode, newQualifier build.TransientNode) build.TransientNode {
	objectTypeDescriptorNode, ok := objectTypeDesc, cst.TypeOf(objectTypeDesc.Kind()) == cst.TypeObjectTypeDescriptorNode
	if !ok {
		b.internalError("expected STObjectTypeDescriptorNode")
		return build.TransientNode{}
	}

	qualifierList, ok := b.builder.ObjectTypeDescriptorObjectTypeQualifiers(objectTypeDescriptorNode), b.builder.ObjectTypeDescriptorObjectTypeQualifiers(objectTypeDescriptorNode).Kind() == cst.LIST
	if !ok {
		b.internalError("expected STNodeList")
		return build.TransientNode{}
	}
	newObjectTypeQualifiers := b.modifyNodeListWithALeadingQualifier(qualifierList, newQualifier)
	return b.builder.CreateObjectTypeDescriptorNode(newObjectTypeQualifiers, b.builder.ObjectTypeDescriptorObjectKeyword(objectTypeDescriptorNode),
		b.builder.ObjectTypeDescriptorOpenBrace(objectTypeDescriptorNode), b.builder.ObjectTypeDescriptorMembers(objectTypeDescriptorNode),
		b.builder.ObjectTypeDescriptorCloseBrace(objectTypeDescriptorNode))
}

func (b *ballerinaParser) modifyFuncTypeDescWithALeadingQualifier(funcTypeDesc build.TransientNode, newQualifier build.TransientNode) build.TransientNode {
	funcTypeDescriptorNode, ok := funcTypeDesc, cst.TypeOf(funcTypeDesc.Kind()) == cst.TypeFunctionTypeDescriptorNode
	if !ok {
		b.internalError("expected STFunctionTypeDescriptorNode")
		return build.TransientNode{}
	}
	qualifierList := b.builder.FunctionTypeDescriptorQualifierList(funcTypeDescriptorNode)
	newfuncTypeQualifiers := b.modifyNodeListWithALeadingQualifier(qualifierList, newQualifier)
	return b.builder.CreateFunctionTypeDescriptorNode(newfuncTypeQualifiers, b.builder.FunctionTypeDescriptorFunctionKeyword(funcTypeDescriptorNode),
		b.builder.FunctionTypeDescriptorFunctionSignature(funcTypeDescriptorNode))
}

func (b *ballerinaParser) modifyNodeListWithALeadingQualifier(qualifiers build.TransientNode, newQualifier build.TransientNode) build.TransientNode {
	var newQualifierList []build.TransientNode
	newQualifierList = append(newQualifierList, newQualifier)
	qualifierNodeList, ok := qualifiers, qualifiers.Kind() == cst.LIST
	if !ok {
		b.internalError("expected STNodeList")
		return build.TransientNode{}
	}
	i := 0
	for ; i < b.builder.ListLen(qualifierNodeList); i++ {
		qualifier := b.builder.ListAt(qualifierNodeList, i)
		if qualifier.Kind() == newQualifier.Kind() {
			b.updateLastNodeInListWithInvalidNode(newQualifierList, qualifier,
				&common.ERROR_DUPLICATE_QUALIFIER)
		} else {
			newQualifierList = append(newQualifierList, qualifier)
		}
	}
	return b.builder.List(newQualifierList)
}

func (b *ballerinaParser) parseAssignmentStmtRhs(lvExpr build.TransientNode) build.TransientNode {
	assign := b.parseAssignOp()
	expr := b.parseActionOrExpression()
	semicolon := b.parseSemicolon()
	b.endContext()
	if lvExpr.Kind() == cst.ERROR_CONSTRUCTOR {
		errConstructor := lvExpr
		if b.isPossibleErrorBindingPattern(errConstructor) {
			lvExpr = b.getBindingPattern(lvExpr, false)
		}
	}
	if b.isWildcardBP(lvExpr) {
		lvExpr = b.getWildcardBindingPattern(lvExpr)
	}
	lvExprValid := b.isValidLVExpr(lvExpr)
	if !lvExprValid {
		identifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		simpleNameRef := b.builder.CreateSimpleNameReferenceNode(identifier)
		lvExpr = b.builder.WithLeadingSkipped(simpleNameRef, lvExpr,
			&common.ERROR_INVALID_EXPR_IN_ASSIGNMENT_LHS)
	}
	return b.builder.CreateAssignmentStatementNode(lvExpr, assign, expr, semicolon)
}

func (b *ballerinaParser) parseExpression() build.TransientNode {
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, true, false)
}

func (b *ballerinaParser) parseActionOrExpression() build.TransientNode {
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, true, true)
}

func (b *ballerinaParser) parseActionOrExpressionInLhs(annots build.TransientNode) build.TransientNode {
	return b.parseExpressionInner(operatorPrecedenceDefault, annots, false, true, false)
}

func (b *ballerinaParser) parseExpressionPossibleRhsExpr() build.TransientNode {
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, false, false)
}

func (b *ballerinaParser) isValidLVExpr(expression build.TransientNode) bool {
	switch expression.Kind() {
	case cst.SIMPLE_NAME_REFERENCE,
		cst.QUALIFIED_NAME_REFERENCE,
		cst.LIST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.ERROR_BINDING_PATTERN,
		cst.WILDCARD_BINDING_PATTERN:
		return true
	case cst.FIELD_ACCESS:
		return b.isValidLVMemberExpr(b.builder.FieldAccessExpressionExpression(expression))
	case cst.INDEXED_EXPRESSION:
		return b.isValidLVMemberExpr(b.builder.IndexedExpressionContainerExpression(expression))
	default:
		return expression.IsMissing()
	}
}

func (b *ballerinaParser) isValidLVMemberExpr(expression build.TransientNode) bool {
	switch expression.Kind() {
	case cst.SIMPLE_NAME_REFERENCE,
		cst.QUALIFIED_NAME_REFERENCE:
		return true
	case cst.FIELD_ACCESS:
		return b.isValidLVMemberExpr(b.builder.FieldAccessExpressionExpression(expression))
	case cst.INDEXED_EXPRESSION:
		return b.isValidLVMemberExpr(b.builder.IndexedExpressionContainerExpression(expression))
	case cst.BRACED_EXPRESSION:
		return b.isValidLVMemberExpr(b.builder.BracedExpressionExpression(expression))
	default:
		return expression.IsMissing()
	}
}

func (b *ballerinaParser) parseExpressionWithPrecedence(precedenceLevel operatorPrecedence, isRhsExpr bool, allowActions bool) build.TransientNode {
	return b.parseExpressionWithConditional(precedenceLevel, isRhsExpr, allowActions, false)
}

func (b *ballerinaParser) parseExpressionWithConditional(precedenceLevel operatorPrecedence, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	return b.parseExpressionWithMatchGuard(precedenceLevel, isRhsExpr, allowActions, false, isInConditionalExpr)
}

func (b *ballerinaParser) parseExpressionWithMatchGuard(precedenceLevel operatorPrecedence, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) build.TransientNode {
	expr := b.parseTerminalExpression(isRhsExpr, allowActions, isInConditionalExpr)
	return b.parseExpressionRhsInner(precedenceLevel, expr, isRhsExpr, allowActions, isInMatchGuard, isInConditionalExpr)
}

func (b *ballerinaParser) invalidateActionAndGetMissingExpr(node build.TransientNode) build.TransientNode {
	var identifier build.TransientNode
	identifier = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	identifier = b.builder.WithTrailingSkipped(identifier, node, &common.ERROR_EXPRESSION_EXPECTED_ACTION_FOUND)
	return b.builder.CreateSimpleNameReferenceNode(identifier)
}

func (b *ballerinaParser) parseExpressionInner(precedenceLevel operatorPrecedence, annots build.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	expr := b.parseTerminalExpressionWithAnnotations(annots, isRhsExpr, allowActions, isInConditionalExpr)
	return b.parseExpressionRhsInner(precedenceLevel, expr, isRhsExpr, allowActions, false, isInConditionalExpr)
}

func (b *ballerinaParser) parseTerminalExpression(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	annots := b.builder.EmptyList()
	if b.peek().Kind() == cst.AT_TOKEN {
		annots = b.parseOptionalAnnotations()
	}
	return b.parseTerminalExpressionWithAnnotations(annots, isRhsExpr, allowActions, isInConditionalExpr)
}

func (b *ballerinaParser) parseTerminalExpressionWithAnnotations(annots build.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	return b.parseTerminalExpressionInner(annots, nil, isRhsExpr, allowActions, isInConditionalExpr)
}

func (b *ballerinaParser) parseTerminalExpressionInner(annots build.TransientNode, qualifiers []build.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	qualifiers = b.parseExprQualifiers(qualifiers)
	nextToken := b.peek()
	annotNodeList := annots
	if (b.builder.ListLen(annotNodeList) != 0) && (!b.isAnnotAllowedExprStart(nextToken)) {
		annots = b.addAnnotNotAttachedDiagnostic(annotNodeList)
		qualifierNodeList := b.createObjectTypeQualNodeList(qualifiers)
		return b.createMissingObjectConstructor(annots, qualifierNodeList)
	}
	b.validateExprAnnotsAndQualifiers(nextToken, annots, qualifiers)
	if b.isQualifiedIdentifierPredeclaredPrefix(nextToken.Kind()) {
		return b.parseQualifiedIdentifierOrExpression(isInConditionalExpr, isRhsExpr, allowActions)
	}
	switch nextToken.Kind() {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		return b.parseBasicLiteral()
	case cst.OPEN_PAREN_TOKEN:
		return b.parseBracedExpression(isRhsExpr, allowActions)
	case cst.CHECK_KEYWORD,
		cst.CHECKPANIC_KEYWORD:
		return b.parseCheckExpression(isRhsExpr, allowActions, isInConditionalExpr)
	case cst.OPEN_BRACE_TOKEN:
		return b.parseMappingConstructorExpr()
	case cst.TYPEOF_KEYWORD:
		return b.parseTypeofExpression(isRhsExpr, isInConditionalExpr)
	case cst.PLUS_TOKEN, cst.MINUS_TOKEN, cst.NEGATION_TOKEN, cst.EXCLAMATION_MARK_TOKEN:
		return b.parseUnaryExpression(isRhsExpr, isInConditionalExpr)
	case cst.TRAP_KEYWORD:
		return b.parseTrapExpression(isRhsExpr, allowActions, isInConditionalExpr)
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseListConstructorExpr()
	case cst.LT_TOKEN:
		return b.parseTypeCastExpr(isRhsExpr, allowActions, isInConditionalExpr)
	case cst.TABLE_KEYWORD, cst.STREAM_KEYWORD, cst.FROM_KEYWORD, cst.MAP_KEYWORD:
		return b.parseTableConstructorOrQuery(isRhsExpr, allowActions)
	case cst.ERROR_KEYWORD:
		return b.parseErrorConstructorExpr(b.consume())
	case cst.LET_KEYWORD:
		return b.parseLetExpression(isRhsExpr, isInConditionalExpr)
	case cst.BACKTICK_TOKEN:
		return b.parseTemplateExpression()
	case cst.OBJECT_KEYWORD:
		return b.parseObjectConstructorExpression(annots, qualifiers)
	case cst.XML_KEYWORD:
		return b.parseXMLTemplateExpression()
	case cst.RE_KEYWORD:
		return b.parseRegExpTemplateExpression()
	case cst.STRING_KEYWORD:
		nextNextToken := b.getNextNextToken()
		if nextNextToken.Kind() == cst.BACKTICK_TOKEN {
			return b.parseStringTemplateExpression()
		}
		return b.parseSimpleTypeInTerminalExpr()
	case cst.FUNCTION_KEYWORD:
		return b.parseExplicitFunctionExpression(annots, qualifiers, isRhsExpr)
	case cst.NEW_KEYWORD:
		return b.parseNewExpression()
	case cst.START_KEYWORD:
		return b.parseStartAction(annots)
	case cst.FLUSH_KEYWORD:
		return b.parseFlushAction()
	case cst.LEFT_ARROW_TOKEN:
		return b.parseReceiveAction()
	case cst.WAIT_KEYWORD:
		return b.parseWaitAction()
	case cst.COMMIT_KEYWORD:
		return b.parseCommitAction()
	case cst.TRANSACTIONAL_KEYWORD:
		return b.parseTransactionalExpression()
	case cst.BASE16_KEYWORD,
		cst.BASE64_KEYWORD:
		return b.parseByteArrayLiteral()
	case cst.TRANSACTION_KEYWORD:
		return b.parseQualifiedIdentWithTransactionPrefix(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
	case cst.IDENTIFIER_TOKEN:
		if b.isNaturalKeyword(nextToken) && (b.getNextNextToken().Kind() == cst.OPEN_BRACE_TOKEN) {
			return b.parseNaturalExpression()
		}
		return b.parseQualifiedIdentifierInner(common.PARSER_RULE_CONTEXT_VARIABLE_REF, isInConditionalExpr)
	case cst.CONST_KEYWORD:
		if b.isNaturalKeyword(b.getNextNextToken()) {
			return b.parseNaturalExpression()
		}
		fallthrough
	default:
		if b.isSimpleTypeInExpression(nextToken.Kind()) {
			return b.parseSimpleTypeInTerminalExpr()
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_TERMINAL_EXPRESSION)
		return b.parseTerminalExpressionInner(annots, qualifiers, isRhsExpr, allowActions, isInConditionalExpr)
	}
}

func (b *ballerinaParser) parseNaturalExpression() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NATURAL_EXPRESSION)
	var optionalConstKeyword build.TransientNode
	if b.peek().Kind() == cst.CONST_KEYWORD {
		optionalConstKeyword = b.consume()
	} else {
		optionalConstKeyword = build.TransientNode{}
	}
	naturalKeyword := b.parseNaturalKeyword()
	optionalParenthesizedArgList := b.parseOptionalParenthesizedArgList()
	return b.parseNaturalExprBody(optionalConstKeyword, naturalKeyword, optionalParenthesizedArgList)
}

func (b *ballerinaParser) parseNaturalExprBody(optionalConstKeyword build.TransientNode, naturalKeyword build.TransientNode, optionalParenthesizedArgList build.TransientNode) build.TransientNode {
	openBrace := b.parseOpenBrace()
	if openBrace.IsMissing() {
		b.endContext()
		return b.createMissingNaturalExpressionNode(optionalConstKeyword, naturalKeyword,
			optionalParenthesizedArgList)
	}
	b.tokenReader.StartMode(parserModePrompt)
	prompt := b.parsePromptContent()
	closeBrace := b.parseCloseBrace()
	if b.tokenReader.GetCurrentMode() == parserModePrompt {
		b.tokenReader.EndMode()
	}
	b.endContext()
	return b.builder.CreateNaturalExpressionNode(optionalConstKeyword, naturalKeyword,
		optionalParenthesizedArgList, openBrace, prompt, closeBrace)
}

func (b *ballerinaParser) createMissingNaturalExpressionNode(optionalConstKeyword build.TransientNode, naturalKeyword build.TransientNode, optionalParenthesizedArgList build.TransientNode) build.TransientNode {
	openBrace := b.builder.MissingToken(cst.OPEN_BRACE_TOKEN)
	closeBrace := b.builder.MissingToken(cst.CLOSE_BRACE_TOKEN)
	prompt := b.builder.EmptyList()
	naturalExpr := b.builder.CreateNaturalExpressionNode(optionalConstKeyword, naturalKeyword,
		optionalParenthesizedArgList, openBrace, prompt, closeBrace)
	naturalExpr = b.builder.AddDiagnostic(naturalExpr, &common.ERROR_MISSING_NATURAL_PROMPT_BLOCK)
	return naturalExpr
}

func (b *ballerinaParser) parseOptionalParenthesizedArgList() build.TransientNode {
	if b.peek().Kind() == cst.OPEN_PAREN_TOKEN {
		return b.parseParenthesizedArgList()
	}
	return build.TransientNode{}
}

func (b *ballerinaParser) parsePromptContent() build.TransientNode {
	items := b.builder.Scratch()
	nextToken := b.peek()
	for !b.isEndOfPromptContent(nextToken.Kind()) {
		contentItem := b.parsePromptItem()
		items = append(items, contentItem)
		nextToken = b.peek()
	}
	itemsList := b.builder.List(items)
	b.builder.Release(items)
	return itemsList
}

func (b *ballerinaParser) isEndOfPromptContent(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACE_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parsePromptItem() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.INTERPOLATION_START_TOKEN {
		return b.parseInterpolation()
	}
	if nextToken.Kind() != cst.PROMPT_CONTENT {
		nextToken = b.consume()
		return b.builder.WithoutDiagnostics(b.builder.Rekind(nextToken, cst.PROMPT_CONTENT))
	}
	return b.consume()
}

func (b *ballerinaParser) createMissingObjectConstructor(annots build.TransientNode, qualifierNodeList build.TransientNode) build.TransientNode {
	objectKeyword := b.builder.MissingToken(cst.OBJECT_KEYWORD)
	openBrace := b.builder.MissingToken(cst.OPEN_BRACE_TOKEN)
	closeBrace := b.builder.MissingToken(cst.CLOSE_BRACE_TOKEN)
	objConstructor := b.builder.CreateObjectConstructorExpressionNode(annots, qualifierNodeList,
		objectKeyword, build.TransientNode{}, openBrace, b.builder.EmptyList(),
		closeBrace)
	objConstructor = b.builder.AddDiagnostic(objConstructor, &common.ERROR_MISSING_OBJECT_CONSTRUCTOR_EXPRESSION)
	return objConstructor
}

func (b *ballerinaParser) parseQualifiedIdentifierOrExpression(isInConditionalExpr bool, isRhsExpr bool, allowActions bool) build.TransientNode {
	preDeclaredPrefix := b.consume()
	nextNextToken := b.getNextNextToken()
	if (nextNextToken.Kind() == cst.IDENTIFIER_TOKEN) && (!isKeyKeyword(b.builder, nextNextToken)) {
		return b.parseQualifiedIdentifierWithPredeclPrefix(preDeclaredPrefix, isInConditionalExpr)
	}
	var context common.ParserRuleContext
	switch preDeclaredPrefix.Kind() {
	case cst.TABLE_KEYWORD:
		context = common.PARSER_RULE_CONTEXT_TABLE_CONS_OR_QUERY_EXPR_OR_VAR_REF
	case cst.STREAM_KEYWORD:
		context = common.PARSER_RULE_CONTEXT_QUERY_EXPR_OR_VAR_REF
	case cst.ERROR_KEYWORD:
		context = common.PARSER_RULE_CONTEXT_ERROR_CONS_EXPR_OR_VAR_REF
	default:
		return b.parseQualifiedIdentifierWithPredeclPrefix(preDeclaredPrefix, isInConditionalExpr)
	}
	solution := b.recoverWithBlockContext(b.peek(), context)
	if solution.Action == actionKeep {
		return b.parseQualifiedIdentifierWithPredeclPrefix(preDeclaredPrefix, isInConditionalExpr)
	}
	if preDeclaredPrefix.Kind() == cst.ERROR_KEYWORD {
		return b.parseErrorConstructorExpr(preDeclaredPrefix)
	}
	b.startContext(common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR_OR_QUERY_EXPRESSION)
	var tableOrQuery build.TransientNode
	if preDeclaredPrefix.Kind() == cst.STREAM_KEYWORD {
		queryConstructType := b.parseQueryConstructType(preDeclaredPrefix, build.TransientNode{})
		tableOrQuery = b.parseQueryExprRhs(queryConstructType, isRhsExpr, allowActions)
	} else {
		tableOrQuery = b.parseTableConstructorOrQueryWithKeyword(preDeclaredPrefix, isRhsExpr, allowActions)
	}
	b.endContext()
	return tableOrQuery
}

func (b *ballerinaParser) validateExprAnnotsAndQualifiers(nextToken build.TransientNode, annots build.TransientNode, qualifiers []build.TransientNode) {
	switch nextToken.Kind() {
	case cst.START_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
	case cst.FUNCTION_KEYWORD, cst.OBJECT_KEYWORD, cst.AT_TOKEN:
		break
	default:
		if b.isValidExprStart(nextToken.Kind()) {
			b.reportInvalidExpressionAnnots(annots, qualifiers)
			b.reportInvalidQualifierList(qualifiers)
		}
	}
}

func (b *ballerinaParser) isAnnotAllowedExprStart(nextToken build.TransientNode) bool {
	switch nextToken.Kind() {
	case cst.START_KEYWORD, cst.FUNCTION_KEYWORD, cst.OBJECT_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) isValidExprStart(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN,
		cst.IDENTIFIER_TOKEN,
		cst.OPEN_PAREN_TOKEN,
		cst.CHECK_KEYWORD,
		cst.CHECKPANIC_KEYWORD,
		cst.OPEN_BRACE_TOKEN,
		cst.TYPEOF_KEYWORD,
		cst.PLUS_TOKEN,
		cst.MINUS_TOKEN,
		cst.NEGATION_TOKEN,
		cst.EXCLAMATION_MARK_TOKEN,
		cst.TRAP_KEYWORD,
		cst.OPEN_BRACKET_TOKEN,
		cst.LT_TOKEN,
		cst.TABLE_KEYWORD,
		cst.STREAM_KEYWORD,
		cst.FROM_KEYWORD,
		cst.ERROR_KEYWORD,
		cst.LET_KEYWORD,
		cst.BACKTICK_TOKEN,
		cst.XML_KEYWORD,
		cst.RE_KEYWORD,
		cst.STRING_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.AT_TOKEN,
		cst.NEW_KEYWORD,
		cst.START_KEYWORD,
		cst.FLUSH_KEYWORD,
		cst.LEFT_ARROW_TOKEN,
		cst.WAIT_KEYWORD,
		cst.COMMIT_KEYWORD,
		cst.SERVICE_KEYWORD,
		cst.BASE16_KEYWORD,
		cst.BASE64_KEYWORD,
		cst.ISOLATED_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD,
		cst.CLIENT_KEYWORD,
		cst.NATURAL_KEYWORD,
		cst.OBJECT_KEYWORD:
		return true
	default:
		if isPredeclaredPrefix(tokenKind) {
			return true
		}
		return b.isSimpleTypeInExpression(tokenKind)
	}
}

func (b *ballerinaParser) parseNewExpression() build.TransientNode {
	new := b.parseNewKeyword()
	return b.parseNewKeywordRhs(new)
}

func (b *ballerinaParser) parseNewKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.NEW_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_NEW_KEYWORD)
		return b.parseNewKeyword()
	}
}

func (b *ballerinaParser) parseNewKeywordRhs(new build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.OPEN_PAREN_TOKEN {
		return b.parseImplicitNewExpr(new)
	}
	if b.isClassDescriptorStartToken(nextToken.Kind()) {
		return b.parseExplicitNewExpr(new)
	}
	return b.createImplicitNewExpr(new, build.TransientNode{})
}

func (b *ballerinaParser) isClassDescriptorStartToken(tokenKind cst.SyntaxKind) bool {
	return ((tokenKind == cst.STREAM_KEYWORD) || b.isPredeclaredIdentifier(tokenKind))
}

func (b *ballerinaParser) parseExplicitNewExpr(new build.TransientNode) build.TransientNode {
	typeDescriptor := b.parseClassDescriptor()
	parenthesizedArgsList := b.parseParenthesizedArgList()
	return b.builder.CreateExplicitNewExpressionNode(new, typeDescriptor, parenthesizedArgsList)
}

func (b *ballerinaParser) parseClassDescriptor() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CLASS_DESCRIPTOR_IN_NEW_EXPR)
	var classDescriptor build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.STREAM_KEYWORD:
		classDescriptor = b.parseStreamTypeDescriptor(b.consume())
	default:
		if b.isPredeclaredIdentifier(nextToken.Kind()) {
			classDescriptor = b.parseTypeReference()
			break
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_CLASS_DESCRIPTOR)
		return b.parseClassDescriptor()
	}
	b.endContext()
	return classDescriptor
}

func (b *ballerinaParser) parseImplicitNewExpr(new build.TransientNode) build.TransientNode {
	parenthesizedArgList := b.parseParenthesizedArgList()
	return b.createImplicitNewExpr(new, parenthesizedArgList)
}

func (b *ballerinaParser) createImplicitNewExpr(new build.TransientNode, parenthesizedArgList build.TransientNode) build.TransientNode {
	return b.builder.CreateImplicitNewExpressionNode(new, parenthesizedArgList)
}

func (b *ballerinaParser) parseParenthesizedArgList() build.TransientNode {
	openParan := b.parseArgListOpenParenthesis()
	arguments := b.parseArgsList()
	closeParan := b.parseArgListCloseParenthesis()
	return b.builder.CreateParenthesizedArgList(openParan, arguments, closeParan)
}

func (b *ballerinaParser) parseExpressionRhs(lhsExpr build.TransientNode, isRhsExpr bool, allowActions bool) build.TransientNode {
	return b.parseExpressionRhsInner(defaultOpPrecedence, lhsExpr, isRhsExpr, allowActions, false, false)
}

func (b *ballerinaParser) parseExpressionRhsInner(currentPrecedenceLevel operatorPrecedence, lhsExpr build.TransientNode, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) build.TransientNode {
	actionOrExpression := b.parseExpressionRhsInternal(currentPrecedenceLevel, lhsExpr, isRhsExpr, allowActions,
		isInMatchGuard, isInConditionalExpr)
	if ((!allowActions) && b.isAction(actionOrExpression)) && (actionOrExpression.Kind() != cst.BRACED_ACTION) {
		actionOrExpression = b.invalidateActionAndGetMissingExpr(actionOrExpression)
	}
	return actionOrExpression
}

func (b *ballerinaParser) parseExpressionRhsInternal(currentPrecedenceLevel operatorPrecedence, lhsExpr build.TransientNode, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.COLON_TOKEN &&
		!currentPrecedenceLevel.isHigherThanOrEqual(operatorPrecedenceConditional, allowActions) &&
		!b.isAction(lhsExpr) && !b.isInConditionalMiddleExpr() && b.canStartConditionalExpr(lhsExpr) {
		colon := b.parseColon()
		endExpr := b.parseExpressionWithConditional(operatorPrecedenceAnonFuncOrLet, true, false, true)
		return b.parseExpressionRhsInternal(currentPrecedenceLevel, b.addConditionalExprEnd(lhsExpr, colon, endExpr),
			isRhsExpr, allowActions, isInMatchGuard, isInConditionalExpr)
	}
	if b.isAction(lhsExpr) || b.isEndOfActionOrExpression(nextToken, isRhsExpr, isInMatchGuard) {
		return lhsExpr
	}
	nextTokenKind := nextToken.Kind()
	if !b.isValidExprRhsStart(nextTokenKind, lhsExpr.Kind()) {
		return b.recoverExpressionRhs(currentPrecedenceLevel, lhsExpr, isRhsExpr, allowActions, isInMatchGuard,
			isInConditionalExpr)
	}
	if (nextTokenKind == cst.GT_TOKEN) && (b.peekN(2).Kind() == cst.GT_TOKEN) {
		if b.peekN(3).Kind() == cst.GT_TOKEN {
			nextTokenKind = cst.TRIPPLE_GT_TOKEN
		} else {
			nextTokenKind = cst.DOUBLE_GT_TOKEN
		}
	}
	nextOperatorPrecedence := b.getOpPrecedence(nextTokenKind)
	if currentPrecedenceLevel.isHigherThanOrEqual(nextOperatorPrecedence, allowActions) {
		return lhsExpr
	}
	var newLhsExpr build.TransientNode
	var operator build.TransientNode
	switch nextTokenKind {
	case cst.OPEN_PAREN_TOKEN:
		newLhsExpr = b.parseFuncCallOrNaturalExpr(lhsExpr)
	case cst.OPEN_BRACKET_TOKEN:
		newLhsExpr = b.parseMemberAccessExpr(lhsExpr, isRhsExpr)
	case cst.DOT_TOKEN:
		newLhsExpr = b.parseFieldAccessOrMethodCall(lhsExpr, isInConditionalExpr)
	case cst.IS_KEYWORD,
		cst.NOT_IS_KEYWORD:
		newLhsExpr = b.parseTypeTestExpression(lhsExpr, isInConditionalExpr)
		// A later `y : 0` can end a conditional expression, so it must not be read as a qualified
		// identifier.
		isInConditionalExpr = isInConditionalExpr ||
			b.endsInOptionalArrayTypeDesc(b.builder.TypeTestExpressionTypeDescriptor(newLhsExpr))
	case cst.RIGHT_ARROW_TOKEN:
		newLhsExpr = b.parseRemoteMethodCallOrClientResourceAccessOrAsyncSendAction(lhsExpr, isRhsExpr,
			isInMatchGuard)
	case cst.SYNC_SEND_TOKEN:
		newLhsExpr = b.parseSyncSendAction(lhsExpr)
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		newLhsExpr = b.parseImplicitAnonFuncWithParams(lhsExpr, isRhsExpr)
	case cst.ANNOT_CHAINING_TOKEN:
		newLhsExpr = b.parseAnnotAccessExpression(lhsExpr, isInConditionalExpr)
	case cst.OPTIONAL_CHAINING_TOKEN:
		newLhsExpr = b.parseOptionalFieldAccessExpression(lhsExpr, isInConditionalExpr)
	case cst.QUESTION_MARK_TOKEN:
		newLhsExpr = b.parseConditionalExpression(lhsExpr, isInConditionalExpr)
	case cst.DOT_LT_TOKEN:
		newLhsExpr = b.parseXMLFilterExpression(lhsExpr)
	case cst.SLASH_LT_TOKEN,
		cst.DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN,
		cst.SLASH_ASTERISK_TOKEN:
		newLhsExpr = b.parseXMLStepExpression(lhsExpr)
	default:
		if (nextTokenKind == cst.SLASH_TOKEN) && (b.peekN(2).Kind() == cst.LT_TOKEN) {
			expectedNodeType := b.getExpectedNodeKind(3)
			if expectedNodeType == cst.XML_STEP_EXPRESSION {
				newLhsExpr = b.createXMLStepExpression(lhsExpr)
				break
			}
		}
		switch nextTokenKind {
		case cst.DOUBLE_GT_TOKEN:
			operator = b.parseSignedRightShiftToken()
		case cst.TRIPPLE_GT_TOKEN:
			operator = b.parseUnsignedRightShiftToken()
		default:
			operator = b.parseBinaryOperator()
		}
		rhsExpr := b.parseExpressionWithConditional(nextOperatorPrecedence, isRhsExpr, false, isInConditionalExpr)
		newLhsExpr = b.builder.CreateBinaryExpressionNode(cst.BINARY_EXPRESSION, lhsExpr, operator,
			rhsExpr)
		isInConditionalExpr = isInConditionalExpr ||
			!b.isEndOfActionOrExpression(b.peek(), isRhsExpr, isInMatchGuard) && b.canStartConditionalExpr(rhsExpr)
	}
	return b.parseExpressionRhsInternal(currentPrecedenceLevel, newLhsExpr, isRhsExpr, allowActions, isInMatchGuard,
		isInConditionalExpr)
}

func (b *ballerinaParser) recoverExpressionRhs(currentPrecedenceLevel operatorPrecedence, lhsExpr build.TransientNode, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) build.TransientNode {
	token := b.peek()
	lhsExprKind := lhsExpr.Kind()
	var solution *solution
	if (lhsExprKind == cst.QUALIFIED_NAME_REFERENCE) || (lhsExprKind == cst.SIMPLE_NAME_REFERENCE) {
		solution = b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_VARIABLE_REF_RHS)
	} else {
		solution = b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_EXPRESSION_RHS)
	}
	if solution.Action == actionRemove {
		return b.parseExpressionRhsInner(currentPrecedenceLevel, lhsExpr, isRhsExpr, allowActions, isInMatchGuard,
			isInConditionalExpr)
	}
	if solution.Ctx == common.PARSER_RULE_CONTEXT_BINARY_OPERATOR {
		binaryOpKind := b.getBinaryOperatorKindToInsert(currentPrecedenceLevel)
		binaryOpContext := b.getMissingBinaryOperatorContext(currentPrecedenceLevel)
		b.insertToken(binaryOpKind, binaryOpContext)
	}
	return b.parseExpressionRhsInternal(currentPrecedenceLevel, lhsExpr, isRhsExpr, allowActions, isInMatchGuard,
		isInConditionalExpr)
}

func (b *ballerinaParser) createXMLStepExpression(lhsExpr build.TransientNode) build.TransientNode {
	var newLhsExpr build.TransientNode
	slashToken := b.parseSlashToken()
	ltToken := b.parseLTToken()
	var slashLT build.TransientNode
	if b.hasTrailingMinutiae(slashToken) || b.hasLeadingMinutiae(ltToken) {
		slashLT = b.builder.AddDiagnostic(b.builder.MissingToken(cst.SLASH_LT_TOKEN),
			&common.ERROR_INVALID_WHITESPACE_IN_SLASH_LT_TOKEN)
		slashLT = b.builder.WithLeadingSkipped(slashLT, slashToken, nil)
		slashLT = b.builder.WithLeadingSkipped(slashLT, ltToken, nil)
	} else {
		slashLT = b.builder.Merge(cst.SLASH_LT_TOKEN, slashToken, ltToken)
	}
	namePattern := b.parseXMLNamePatternChain(slashLT)
	xmlStepExtends := b.parseXMLStepExtends()
	newLhsExpr = b.builder.CreateXMLStepExpressionNode(lhsExpr, namePattern, xmlStepExtends)
	return newLhsExpr
}

func (b *ballerinaParser) getExpectedNodeKind(lookahead int) cst.SyntaxKind {
	nextToken := b.peekN(lookahead)
	switch nextToken.Kind() {
	case cst.ASTERISK_TOKEN:
		return cst.XML_STEP_EXPRESSION
	case cst.GT_TOKEN:
		break
	case cst.PIPE_TOKEN:
		return b.getExpectedNodeKind(lookahead + 1)
	case cst.IDENTIFIER_TOKEN:
		nextToken = b.peekN(lookahead + 1)
		switch nextToken.Kind() {
		case cst.GT_TOKEN:
			break
		case cst.PIPE_TOKEN:
			return b.getExpectedNodeKind(lookahead + 1)
		case cst.COLON_TOKEN:
			nextToken = b.peekN(lookahead + 2)
			switch nextToken.Kind() {
			case cst.ASTERISK_TOKEN, cst.GT_TOKEN:
				return cst.XML_STEP_EXPRESSION
			case cst.IDENTIFIER_TOKEN:
				nextToken = b.peekN(lookahead + 3)
				if nextToken.Kind() == cst.PIPE_TOKEN {
					return b.getExpectedNodeKind(lookahead + 1)
				}
			default:
				return cst.TYPE_CAST_EXPRESSION
			}
		default:
			return cst.TYPE_CAST_EXPRESSION
		}
	default:
		return cst.TYPE_CAST_EXPRESSION
	}
	nextToken = b.peekN(lookahead + 1)
	switch nextToken.Kind() {
	case cst.OPEN_BRACKET_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.PLUS_TOKEN,
		cst.MINUS_TOKEN,
		cst.FROM_KEYWORD,
		cst.LET_KEYWORD:
		return cst.XML_STEP_EXPRESSION
	default:
		if b.isValidExpressionStart(nextToken.Kind(), lookahead) {
			break
		}
		return cst.XML_STEP_EXPRESSION
	}
	return cst.TYPE_CAST_EXPRESSION
}

// hasTrailingNewLine reports whether the trailing minutiae of token contain an end of line.
func (b *ballerinaParser) hasTrailingNewLine(token build.TransientNode) bool {
	source := b.builder.SourceText(token)
	return strings.ContainsAny(source[len(source)-token.TrailingWidth():], "\r\n")
}

func (b *ballerinaParser) hasTrailingMinutiae(node build.TransientNode) bool {
	return node.TrailingWidth() > 0
}

func (b *ballerinaParser) hasLeadingMinutiae(node build.TransientNode) bool {
	return node.LeadingWidth() > 0
}

func (b *ballerinaParser) isValidExprRhsStart(tokenKind cst.SyntaxKind, precedingNodeKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.OPEN_PAREN_TOKEN:
		return ((precedingNodeKind == cst.QUALIFIED_NAME_REFERENCE) || (precedingNodeKind == cst.SIMPLE_NAME_REFERENCE))
	case cst.DOT_TOKEN,
		cst.OPEN_BRACKET_TOKEN,
		cst.IS_KEYWORD,
		cst.RIGHT_ARROW_TOKEN,
		cst.RIGHT_DOUBLE_ARROW_TOKEN,
		cst.SYNC_SEND_TOKEN,
		cst.ANNOT_CHAINING_TOKEN,
		cst.OPTIONAL_CHAINING_TOKEN,
		cst.COLON_TOKEN,
		cst.DOT_LT_TOKEN,
		cst.SLASH_LT_TOKEN,
		cst.DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN,
		cst.SLASH_ASTERISK_TOKEN,
		cst.NOT_IS_KEYWORD:
		return true
	case cst.QUESTION_MARK_TOKEN:
		return ((b.getNextNextToken().Kind() != cst.EQUAL_TOKEN) && (b.peekN(3).Kind() != cst.EQUAL_TOKEN))
	default:
		return b.isBinaryOperator(tokenKind)
	}
}

func (b *ballerinaParser) parseMemberAccessExpr(lhsExpr build.TransientNode, isRhsExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MEMBER_ACCESS_KEY_EXPR)
	openBracket := b.parseOpenBracket()
	keyExpr := b.parseMemberAccessKeyExprs(isRhsExpr)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	if isRhsExpr {
		listKeyExprNode, ok := keyExpr, keyExpr.Kind() == cst.LIST
		if !ok {
			b.internalError("expected STNodeList")
			return build.TransientNode{}
		}
		if b.builder.ListLen(listKeyExprNode) == 0 {
			missingVarRef := b.builder.CreateSimpleNameReferenceNode(b.builder.MissingToken(cst.IDENTIFIER_TOKEN))
			keyExpr = b.builder.List([]build.TransientNode{missingVarRef})
			closeBracket = b.builder.AddDiagnostic(closeBracket, &common.ERROR_MISSING_KEY_EXPR_IN_MEMBER_ACCESS_EXPR)
		}
	}
	return b.builder.CreateIndexedExpressionNode(lhsExpr, openBracket, keyExpr, closeBracket)
}

func (b *ballerinaParser) parseMemberAccessKeyExprs(isRhsExpr bool) build.TransientNode {
	exprList := b.builder.Scratch()
	var keyExpr build.TransientNode
	var keyExprEnd build.TransientNode
	for !b.isEndOfTypeList(b.peek().Kind()) {
		keyExpr = b.parseKeyExpr(isRhsExpr)
		exprList = append(exprList, keyExpr)
		keyExprEnd = b.parseMemberAccessKeyExprEnd()
		if !keyExprEnd.IsPresent() {
			break
		}
		exprList = append(exprList, keyExprEnd)
	}
	exprListList := b.builder.List(exprList)
	b.builder.Release(exprList)
	return exprListList
}

func (b *ballerinaParser) parseKeyExpr(isRhsExpr bool) build.TransientNode {
	if (!isRhsExpr) && (b.peek().Kind() == cst.ASTERISK_TOKEN) {
		return b.builder.CreateBasicLiteralNode(cst.ASTERISK_LITERAL, b.consume())
	}
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, isRhsExpr, false)
}

func (b *ballerinaParser) parseMemberAccessKeyExprEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_MEMBER_ACCESS_KEY_EXPR_END)
		return b.parseMemberAccessKeyExprEnd()
	}
}

func (b *ballerinaParser) parseCloseBracket() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_BRACKET_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSE_BRACKET)
		return b.parseCloseBracket()
	}
}

func (b *ballerinaParser) parseFieldAccessOrMethodCall(lhsExpr build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	dotToken := b.parseDotToken()
	if b.isSpecialMethodName(b.peek()) {
		methodName := b.getKeywordAsSimpleNameRef()
		openParen := b.parseArgListOpenParenthesis()
		args := b.parseArgsList()
		closeParen := b.parseArgListCloseParenthesis()
		return b.builder.CreateMethodCallExpressionNode(lhsExpr, dotToken, methodName, openParen, args,
			closeParen)
	}
	fieldOrMethodName := b.parseFieldAccessIdentifier(isInConditionalExpr)
	if fieldOrMethodName.Kind() == cst.QUALIFIED_NAME_REFERENCE {
		return b.builder.CreateFieldAccessExpressionNode(lhsExpr, dotToken, fieldOrMethodName)
	}
	nextToken := b.peek()
	if nextToken.Kind() == cst.OPEN_PAREN_TOKEN {
		openParen := b.parseArgListOpenParenthesis()
		args := b.parseArgsList()
		closeParen := b.parseArgListCloseParenthesis()
		return b.builder.CreateMethodCallExpressionNode(lhsExpr, dotToken, fieldOrMethodName, openParen, args,
			closeParen)
	}
	return b.builder.CreateFieldAccessExpressionNode(lhsExpr, dotToken, fieldOrMethodName)
}

func (b *ballerinaParser) getKeywordAsSimpleNameRef() build.TransientNode {
	mapKeyword := b.consume()
	var methodName build.TransientNode
	methodName = b.builder.WithoutDiagnostics(b.builder.Rekind(mapKeyword, cst.IDENTIFIER_TOKEN))
	methodName = b.builder.CreateSimpleNameReferenceNode(methodName)
	return methodName
}

func (b *ballerinaParser) parseBracedExpression(isRhsExpr bool, allowActions bool) build.TransientNode {
	openParen := b.parseOpenParenthesis()
	if b.peek().Kind() == cst.CLOSE_PAREN_TOKEN {
		return b.builder.CreateNilLiteralNode(openParen, b.consume())
	}
	b.startContext(common.PARSER_RULE_CONTEXT_BRACED_EXPR_OR_ANON_FUNC_PARAMS)
	var expr build.TransientNode
	if allowActions {
		expr = b.parseExpressionWithPrecedence(defaultOpPrecedence, isRhsExpr, true)
	} else {
		expr = b.parseExpressionWithPrecedence(defaultOpPrecedence, isRhsExpr, false)
	}
	return b.parseBracedExprOrAnonFuncParamRhs(openParen, expr, isRhsExpr)
}

func (b *ballerinaParser) parseBracedExprOrAnonFuncParamRhs(openParen build.TransientNode, expr build.TransientNode, isRhsExpr bool) build.TransientNode {
	nextToken := b.peek()
	if expr.Kind() == cst.SIMPLE_NAME_REFERENCE {
		switch nextToken.Kind() {
		case cst.CLOSE_PAREN_TOKEN:
			break
		case cst.COMMA_TOKEN:
			return b.parseImplicitAnonFuncWithOpenParenAndFirstParam(openParen, expr, isRhsExpr)
		default:
			b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_BRACED_EXPR_OR_ANON_FUNC_PARAM_RHS)
			return b.parseBracedExprOrAnonFuncParamRhs(openParen, expr, isRhsExpr)
		}
	}
	closeParen := b.parseCloseParenthesis()
	b.endContext()
	if b.isAction(expr) {
		return b.builder.CreateBracedExpressionNode(cst.BRACED_ACTION, openParen, expr, closeParen)
	}
	return b.builder.CreateBracedExpressionNode(cst.BRACED_EXPRESSION, openParen, expr, closeParen)
}

func (b *ballerinaParser) isAction(node build.TransientNode) bool {
	switch node.Kind() {
	case cst.REMOTE_METHOD_CALL_ACTION,
		cst.BRACED_ACTION,
		cst.CHECK_ACTION,
		cst.START_ACTION,
		cst.TRAP_ACTION,
		cst.FLUSH_ACTION,
		cst.ASYNC_SEND_ACTION,
		cst.SYNC_SEND_ACTION,
		cst.RECEIVE_ACTION,
		cst.WAIT_ACTION,
		cst.QUERY_ACTION,
		cst.COMMIT_ACTION,
		cst.CLIENT_RESOURCE_ACCESS_ACTION:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) isEndOfActionOrExpression(nextToken build.TransientNode, isRhsExpr bool, isInMatchGuard bool) bool {
	tokenKind := nextToken.Kind()
	if !isRhsExpr {
		if b.isCompoundAssignment(tokenKind) {
			return true
		}
		if isInMatchGuard && (tokenKind == cst.RIGHT_DOUBLE_ARROW_TOKEN) {
			return true
		}
	}
	switch tokenKind {
	case cst.EOF_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.CLOSE_BRACKET_TOKEN,
		cst.SEMICOLON_TOKEN,
		cst.COMMA_TOKEN,
		cst.PUBLIC_KEYWORD,
		cst.CONST_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.RESOURCE_KEYWORD,
		cst.EQUAL_TOKEN,
		cst.DOCUMENTATION_STRING,
		cst.AT_TOKEN,
		cst.AS_KEYWORD,
		cst.IN_KEYWORD,
		cst.FROM_KEYWORD,
		cst.WHERE_KEYWORD,
		cst.LET_KEYWORD,
		cst.SELECT_KEYWORD,
		cst.DO_KEYWORD,
		cst.COLON_TOKEN,
		cst.ON_KEYWORD,
		cst.CONFLICT_KEYWORD,
		cst.LIMIT_KEYWORD,
		cst.JOIN_KEYWORD,
		cst.OUTER_KEYWORD,
		cst.ORDER_KEYWORD,
		cst.BY_KEYWORD,
		cst.ASCENDING_KEYWORD,
		cst.DESCENDING_KEYWORD,
		cst.EQUALS_KEYWORD,
		cst.TYPE_KEYWORD:
		return true
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return isInMatchGuard
	case cst.IDENTIFIER_TOKEN:
		return isGroupOrCollectKeyword(b.builder, nextToken)
	default:
		return isSimpleType(tokenKind)
	}
}

func (b *ballerinaParser) parseBasicLiteral() build.TransientNode {
	literalToken := b.consume()
	return b.parseBasicLiteralInner(literalToken)
}

func (b *ballerinaParser) parseBasicLiteralInner(literalToken build.TransientNode) build.TransientNode {
	var nodeKind cst.SyntaxKind
	switch literalToken.Kind() {
	case cst.NULL_KEYWORD:
		nodeKind = cst.NULL_LITERAL
	case cst.TRUE_KEYWORD, cst.FALSE_KEYWORD:
		nodeKind = cst.BOOLEAN_LITERAL
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		nodeKind = cst.NUMERIC_LITERAL
	case cst.STRING_LITERAL_TOKEN:
		nodeKind = cst.STRING_LITERAL
	case cst.ASTERISK_TOKEN:
		nodeKind = cst.ASTERISK_LITERAL
	default:
		nodeKind = literalToken.Kind()
	}
	return b.builder.CreateBasicLiteralNode(nodeKind, literalToken)
}

func (b *ballerinaParser) parseFuncCallOrNaturalExpr(identifier build.TransientNode) build.TransientNode {
	openParen := b.parseArgListOpenParenthesis()
	args := b.parseArgsList()
	closeParen := b.parseArgListCloseParenthesis()
	if (b.peek().Kind() == cst.OPEN_BRACE_TOKEN) && b.isNaturalKeyword(identifier) {
		nameRef, ok := identifier, cst.TypeOf(identifier.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("expected STSimpleNameReferenceNode")
			return build.TransientNode{}
		}
		return b.parseNaturalExpressionInner(nameRef, openParen, args, closeParen)
	}
	return b.builder.CreateFunctionCallExpressionNode(identifier, openParen, args, closeParen)
}

func (b *ballerinaParser) parseNaturalExpressionInner(nameRef build.TransientNode, openParen build.TransientNode, args build.TransientNode, closeParen build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NATURAL_EXPRESSION)
	optionalConstKeyword := build.TransientNode{}
	naturalKeyword := b.getNaturalKeyword((b.builder.SimpleNameReferenceName(nameRef)))
	parenthesizedArgList := b.builder.CreateParenthesizedArgList(openParen, args, closeParen)
	return b.parseNaturalExprBody(optionalConstKeyword, naturalKeyword, parenthesizedArgList)
}

func (b *ballerinaParser) parseErrorBindingPatternOrErrorConstructor() build.TransientNode {
	return b.parseErrorConstructorExprAmbiguous(true)
}

func (b *ballerinaParser) parseErrorConstructorExpr(error build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_CONSTRUCTOR)
	return b.parseErrorConstructorExprInner(error, false)
}

func (b *ballerinaParser) parseErrorConstructorExprAmbiguous(isAmbiguous bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_CONSTRUCTOR)
	error := b.parseErrorKeyword()
	return b.parseErrorConstructorExprInner(error, isAmbiguous)
}

func (b *ballerinaParser) parseErrorConstructorExprInner(error build.TransientNode, isAmbiguous bool) build.TransientNode {
	typeReference := b.parseErrorTypeReference()
	openParen := b.parseArgListOpenParenthesis()
	functionArgs := b.parseArgsList()
	var errorArgs build.TransientNode
	if isAmbiguous {
		errorArgs = functionArgs
	} else {
		errorArgs = b.getErrorArgList(functionArgs)
	}
	closeParen := b.parseArgListCloseParenthesis()
	b.endContext()
	openParen = b.cloneWithDiagnosticIfListEmpty(errorArgs, openParen,
		&common.ERROR_MISSING_ARG_WITHIN_PARENTHESIS)
	return b.builder.CreateErrorConstructorExpressionNode(error, typeReference, openParen, errorArgs,
		closeParen)
}

func (b *ballerinaParser) parseErrorTypeReference() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		return build.TransientNode{}
	default:
		if b.isPredeclaredIdentifier(nextToken.Kind()) {
			return b.parseTypeReference()
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_ERROR_CONSTRUCTOR_RHS)
		return b.parseErrorTypeReference()
	}
}

func (b *ballerinaParser) getErrorArgList(functionArgs build.TransientNode) build.TransientNode {
	argList, ok := functionArgs, functionArgs.Kind() == cst.LIST
	if !ok {
		b.internalError("expected *build.TransientNode")
		return build.TransientNode{}
	}
	if b.builder.ListLen(argList) == 0 {
		return argList
	}
	var errorArgList []build.TransientNode
	arg := b.builder.ListAt(argList, 0)
	switch arg.Kind() {
	case cst.POSITIONAL_ARG:
		errorArgList = append(errorArgList, arg)
	case cst.NAMED_ARG:
		arg = b.builder.AddDiagnostic(arg, &common.ERROR_MISSING_ERROR_MESSAGE_IN_ERROR_CONSTRUCTOR)
		errorArgList = append(errorArgList, arg)
	default:
		arg = b.builder.AddDiagnostic(arg, &common.ERROR_MISSING_ERROR_MESSAGE_IN_ERROR_CONSTRUCTOR)
		arg = b.builder.AddDiagnostic(arg, &common.ERROR_REST_ARG_IN_ERROR_CONSTRUCTOR)
		errorArgList = append(errorArgList, arg)
	}
	diagnosticErrorCode := &common.ERROR_REST_ARG_IN_ERROR_CONSTRUCTOR
	hasPositionalArg := false
	var leadingComma build.TransientNode
	i := 1
	for ; i < b.builder.ListLen(argList); i = i + 2 {
		leadingComma = b.builder.ListAt(argList, i)
		arg = b.builder.ListAt(argList, i+1)
		if arg.Kind() == cst.NAMED_ARG {
			errorArgList = append(errorArgList, leadingComma, arg)
			continue
		}
		if arg.Kind() == cst.POSITIONAL_ARG {
			if !hasPositionalArg {
				errorArgList = append(errorArgList, leadingComma, arg)
				hasPositionalArg = true
				continue
			}
			diagnosticErrorCode = &common.ERROR_ADDITIONAL_POSITIONAL_ARG_IN_ERROR_CONSTRUCTOR
		}
		b.updateLastNodeInListWithInvalidNode(errorArgList, leadingComma, nil)
		b.updateLastNodeInListWithInvalidNode(errorArgList, arg, diagnosticErrorCode)
	}
	return b.builder.List(errorArgList)
}

func (b *ballerinaParser) parseArgsList() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ARG_LIST)
	token := b.peek()
	if b.isEndOfParametersList(token.Kind()) {
		args := b.builder.EmptyList()
		b.endContext()
		return args
	}
	firstArg := b.parseArgument()
	argsList := b.parseArgList(firstArg)
	b.endContext()
	return argsList
}

func (b *ballerinaParser) parseArgList(firstArg build.TransientNode) build.TransientNode {
	var argsList []build.TransientNode
	argsList = append(argsList, firstArg)
	lastValidArgKind := firstArg.Kind()
	nextToken := b.peek()
	for !b.isEndOfParametersList(nextToken.Kind()) {
		argEnd := b.parseArgEnd()
		if !argEnd.IsPresent() {
			break
		}
		curArg := b.parseArgument()
		errorCode := b.validateArgumentOrder(lastValidArgKind, curArg.Kind())
		if errorCode == nil {
			argsList = append(argsList, argEnd, curArg)
			lastValidArgKind = curArg.Kind()
		} else if errorCode == &common.ERROR_NAMED_ARG_FOLLOWED_BY_POSITIONAL_ARG {
			posArg, ok := curArg, cst.TypeOf(curArg.Kind()) == cst.TypePositionalArgumentNode
			if !ok {
				b.internalError("parseArgList: expected STPositionalArgumentNode")
				return build.TransientNode{}
			}
			if b.builder.PositionalArgumentExpression(posArg).Kind() == cst.SIMPLE_NAME_REFERENCE {
				missingEqual := b.builder.MissingToken(cst.EQUAL_TOKEN)
				missingIdentifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
				nameRef := b.builder.CreateSimpleNameReferenceNode(missingIdentifier)
				expr := b.builder.PositionalArgumentExpression(posArg)
				simpleNameExpr, ok := expr, cst.TypeOf(expr.Kind()) == cst.TypeSimpleNameReferenceNode
				if !ok {
					b.internalError("parseArgList: expected STSimpleNameReferenceNode")
					return build.TransientNode{}
				}
				if b.builder.SimpleNameReferenceName(simpleNameExpr).IsMissing() {
					errorCode = &common.ERROR_MISSING_NAMED_ARG
					expr = nameRef
				}
				curArg = b.builder.CreateNamedArgumentNode(expr, missingEqual, nameRef)
				curArg = b.builder.AddDiagnostic(curArg, errorCode)
				argsList = append(argsList, argEnd, curArg)
			} else {
				argsList = b.updateLastNodeInListWithInvalidNode(argsList, argEnd, nil)
				argsList = b.updateLastNodeInListWithInvalidNode(argsList, curArg, errorCode)
			}
		} else {
			argsList = b.updateLastNodeInListWithInvalidNode(argsList, argEnd, nil)
			argsList = b.updateLastNodeInListWithInvalidNode(argsList, curArg, errorCode)
		}
		nextToken = b.peek()
	}
	return b.builder.List(argsList)
}

func (b *ballerinaParser) validateArgumentOrder(prevArgKind cst.SyntaxKind, curArgKind cst.SyntaxKind) *common.DiagnosticErrorCode {
	var errorCode *common.DiagnosticErrorCode
	switch prevArgKind {
	case cst.POSITIONAL_ARG:
		// Positional args can be followed by any type of arg - no error
		errorCode = nil
	case cst.NAMED_ARG:
		// Named args cannot be followed by positional args
		if curArgKind == cst.POSITIONAL_ARG {
			errorCode = &common.ERROR_NAMED_ARG_FOLLOWED_BY_POSITIONAL_ARG
		}
	case cst.REST_ARG:
		errorCode = &common.ERROR_REST_ARG_FOLLOWED_BY_ANOTHER_ARG
	default:
		b.internalError("Invalid st.SyntaxKind in an argument")
		return nil
	}
	return errorCode
}

func (b *ballerinaParser) parseArgEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_PAREN_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ARG_END)
		return b.parseArgEnd()
	}
}

func (b *ballerinaParser) parseArgument() build.TransientNode {
	var arg build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		ellipsis := b.consume()
		expr := b.parseExpression()
		arg = b.builder.CreateRestArgumentNode(ellipsis, expr)
	case cst.IDENTIFIER_TOKEN:
		arg = b.parseNamedOrPositionalArg()
	default:
		if b.isValidExprStart(nextToken.Kind()) {
			expr := b.parseExpression()
			arg = b.builder.CreatePositionalArgumentNode(expr)
			break
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ARG_START)
		return b.parseArgument()
	}
	return arg
}

func (b *ballerinaParser) parseNamedOrPositionalArg() build.TransientNode {
	argNameOrExpr := b.parseTerminalExpression(true, false, false)
	secondToken := b.peek()
	switch secondToken.Kind() {
	case cst.EQUAL_TOKEN:
		if argNameOrExpr.Kind() != cst.SIMPLE_NAME_REFERENCE {
			break
		}
		equal := b.parseAssignOp()
		valExpr := b.parseExpression()
		return b.builder.CreateNamedArgumentNode(argNameOrExpr, equal, valExpr)
	case cst.COMMA_TOKEN, cst.CLOSE_PAREN_TOKEN:
		return b.builder.CreatePositionalArgumentNode(argNameOrExpr)
	default:
		// Continue parsing the expression below.
	}
	argNameOrExpr = b.parseExpressionRhs(argNameOrExpr, true, false)
	return b.builder.CreatePositionalArgumentNode(argNameOrExpr)
}

func (b *ballerinaParser) parseObjectTypeDescriptor(objectKeyword build.TransientNode, objectTypeQualifiers build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_OBJECT_TYPE_DESCRIPTOR)
	openBrace := b.parseOpenBrace()
	objectMemberDescriptors := b.parseObjectMembers(common.PARSER_RULE_CONTEXT_OBJECT_TYPE_MEMBER)
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateObjectTypeDescriptorNode(objectTypeQualifiers, objectKeyword, openBrace,
		objectMemberDescriptors, closeBrace)
}

func (b *ballerinaParser) parseObjectConstructorExpression(annots build.TransientNode, qualifiers []build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR)
	objectTypeQualifier := b.createObjectTypeQualNodeList(qualifiers)
	objectKeyword := b.parseObjectKeyword()
	typeReference := b.parseObjectConstructorTypeReference()
	openBrace := b.parseOpenBrace()
	objectMembers := b.parseObjectMembers(common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER)
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateObjectConstructorExpressionNode(annots,
		objectTypeQualifier, objectKeyword, typeReference, openBrace, objectMembers, closeBrace)
}

func (b *ballerinaParser) parseObjectConstructorTypeReference() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACE_TOKEN:
		return build.TransientNode{}
	default:
		if b.isPredeclaredIdentifier(nextToken.Kind()) {
			return b.parseTypeReference()
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_TYPE_REF)
		return b.parseObjectConstructorTypeReference()
	}
}

func (b *ballerinaParser) isPredeclaredIdentifier(tokenKind cst.SyntaxKind) bool {
	return ((tokenKind == cst.IDENTIFIER_TOKEN) || b.isQualifiedIdentifierPredeclaredPrefix(tokenKind))
}

func (b *ballerinaParser) parseObjectKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OBJECT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OBJECT_KEYWORD)
		return b.parseObjectKeyword()
	}
}

func (b *ballerinaParser) parseObjectMembers(context common.ParserRuleContext) build.TransientNode {
	objectMembers := b.builder.Scratch()
	for !b.isEndOfObjectTypeNode() {
		b.startContext(context)
		member := b.parseObjectMember(context)
		b.endContext()
		if !member.IsPresent() {
			break
		}
		if (context == common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER) && (member.Kind() == cst.TYPE_REFERENCE) {
			b.addInvalidNodeToNextToken(member, &common.ERROR_TYPE_INCLUSION_IN_OBJECT_CONSTRUCTOR)
		} else {
			objectMembers = append(objectMembers, member)
		}
	}
	objectMembersList := b.builder.List(objectMembers)
	b.builder.Release(objectMembers)
	return objectMembersList
}

func (b *ballerinaParser) parseObjectMember(context common.ParserRuleContext) build.TransientNode {
	var metadata build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.EOF_TOKEN,
		cst.CLOSE_BRACE_TOKEN:
		return build.TransientNode{}
	case cst.ASTERISK_TOKEN,
		cst.PUBLIC_KEYWORD,
		cst.PRIVATE_KEYWORD,
		cst.FINAL_KEYWORD,
		cst.REMOTE_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD,
		cst.ISOLATED_KEYWORD,
		cst.RESOURCE_KEYWORD:
		metadata = build.TransientNode{}
	case cst.DOCUMENTATION_STRING,
		cst.AT_TOKEN:
		metadata = b.parseMetaData()
	case cst.RETURN_KEYWORD:
		b.addInvalidNodeToNextToken(b.consume(), &common.ERROR_INVALID_TOKEN)
		return b.parseObjectMember(context)
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			metadata = build.TransientNode{}
			break
		}
		var recoveryCtx common.ParserRuleContext
		if context == common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER {
			recoveryCtx = common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER_START
		} else {
			recoveryCtx = common.PARSER_RULE_CONTEXT_CLASS_MEMBER_OR_OBJECT_MEMBER_START
		}
		solution := b.recoverWithBlockContext(b.peek(), recoveryCtx)
		if solution.Action == actionKeep {
			metadata = build.TransientNode{}
			break
		}
		return b.parseObjectMember(context)
	}
	return b.parseObjectMemberWithoutMeta(metadata, context)
}

func (b *ballerinaParser) parseObjectMemberWithoutMeta(metadata build.TransientNode, context common.ParserRuleContext) build.TransientNode {
	isObjectTypeDesc := (context == common.PARSER_RULE_CONTEXT_OBJECT_TYPE_MEMBER)
	var recoveryCtx common.ParserRuleContext
	if context == common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER {
		recoveryCtx = common.PARSER_RULE_CONTEXT_OBJECT_CONS_MEMBER_WITHOUT_META
	} else {
		recoveryCtx = common.PARSER_RULE_CONTEXT_CLASS_MEMBER_OR_OBJECT_MEMBER_WITHOUT_META
	}
	res, _ := b.parseObjectMemberWithoutMetaInner(metadata, nil, recoveryCtx, isObjectTypeDesc)
	return res
}

func (b *ballerinaParser) parseObjectMemberWithoutMetaInner(metadata build.TransientNode, qualifiers []build.TransientNode, recoveryCtx common.ParserRuleContext, isObjectTypeDesc bool) (build.TransientNode, []build.TransientNode) {
	qualifiers = b.parseObjectMemberQualifiers(qualifiers)
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.EOF_TOKEN,
		cst.CLOSE_BRACE_TOKEN:
		if (metadata.IsPresent()) || (len(qualifiers) > 0) {
			return b.createMissingSimpleObjectFieldInner(metadata, qualifiers, isObjectTypeDesc)
		}
		return build.TransientNode{}, nil
	case cst.PUBLIC_KEYWORD,
		cst.PRIVATE_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		var visibilityQualifier build.TransientNode
		visibilityQualifier = b.consume()
		if isObjectTypeDesc && (visibilityQualifier.Kind() == cst.PRIVATE_KEYWORD) {
			b.addInvalidNodeToNextToken(visibilityQualifier,
				&common.ERROR_PRIVATE_QUALIFIER_IN_OBJECT_MEMBER_DESCRIPTOR)
			visibilityQualifier = build.TransientNode{}
		}
		return b.parseObjectMethodOrField(metadata, visibilityQualifier, isObjectTypeDesc), qualifiers
	case cst.FUNCTION_KEYWORD:
		visibilityQualifier := build.TransientNode{}
		return b.parseObjectMethodOrFuncTypeDesc(metadata, visibilityQualifier, qualifiers, isObjectTypeDesc), qualifiers
	case cst.ASTERISK_TOKEN:
		b.reportInvalidMetaData(metadata)
		b.reportInvalidQualifierList(qualifiers)
		asterisk := b.consume()
		ty := b.parseTypeReferenceInTypeInclusion()
		semicolonToken := b.parseSemicolon()
		return b.builder.CreateTypeReferenceNode(asterisk, ty, semicolonToken), qualifiers
	case cst.IDENTIFIER_TOKEN:
		if b.isObjectFieldStart() || nextToken.IsMissing() {
			return b.parseObjectField(metadata, build.TransientNode{}, qualifiers, isObjectTypeDesc)
		}
		if b.isObjectMethodStart(b.getNextNextToken()) {
			b.addInvalidTokenToNextToken(b.errorHandler.ConsumeInvalidToken())
			return b.parseObjectMemberWithoutMetaInner(metadata, qualifiers, recoveryCtx, isObjectTypeDesc)
		}
		fallthrough
	default:
		if b.isTypeStartingToken(nextToken.Kind()) && (nextToken.Kind() != cst.IDENTIFIER_TOKEN) {
			return b.parseObjectField(metadata, build.TransientNode{}, qualifiers, isObjectTypeDesc)
		}
		solution := b.recoverWithBlockContext(b.peek(), recoveryCtx)
		if solution.Action == actionKeep {
			return b.parseObjectField(metadata, build.TransientNode{}, qualifiers, isObjectTypeDesc)
		}
		return b.parseObjectMemberWithoutMetaInner(metadata, qualifiers, recoveryCtx, isObjectTypeDesc)
	}
}

func (b *ballerinaParser) isObjectFieldStart() bool {
	nextNextToken := b.getNextNextToken()
	switch nextNextToken.Kind() {
	case cst.ERROR_KEYWORD, // error-binding-pattern not allowed in fields
		cst.OPEN_BRACE_TOKEN:
		return false
	case cst.CLOSE_BRACE_TOKEN:
		return true
	default:
		return b.isModuleVarDeclStart(1)
	}
}

func (b *ballerinaParser) isObjectMethodStart(token build.TransientNode) bool {
	switch token.Kind() {
	case cst.FUNCTION_KEYWORD,
		cst.REMOTE_KEYWORD,
		cst.RESOURCE_KEYWORD,
		cst.ISOLATED_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseObjectMethodOrField(metadata build.TransientNode, visibilityQualifier build.TransientNode, isObjectTypeDesc bool) build.TransientNode {
	result, _ := b.parseObjectMethodOrFieldInner(metadata, visibilityQualifier, nil, isObjectTypeDesc)
	return result
}

func (b *ballerinaParser) parseObjectMethodOrFieldInner(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers []build.TransientNode, isObjectTypeDesc bool) (build.TransientNode, []build.TransientNode) {
	qualifiers = b.parseObjectMemberQualifiers(qualifiers)
	nextToken := b.peekN(1)
	nextNextToken := b.peekN(2)
	switch nextToken.Kind() {
	case cst.FUNCTION_KEYWORD:
		return b.parseObjectMethodOrFuncTypeDesc(metadata, visibilityQualifier, qualifiers, isObjectTypeDesc), qualifiers
	case cst.IDENTIFIER_TOKEN:
		if nextNextToken.Kind() != cst.OPEN_PAREN_TOKEN {
			return b.parseObjectField(metadata, visibilityQualifier, qualifiers, isObjectTypeDesc)
		}
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			return b.parseObjectField(metadata, visibilityQualifier, qualifiers, isObjectTypeDesc)
		}
	}
	b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_OBJECT_FUNC_OR_FIELD_WITHOUT_VISIBILITY)
	return b.parseObjectMethodOrFieldInner(metadata, visibilityQualifier, qualifiers, isObjectTypeDesc)
}

func (b *ballerinaParser) parseObjectField(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers []build.TransientNode, isObjectTypeDesc bool) (build.TransientNode, []build.TransientNode) {
	objectFieldQualifiers, qualifiers := b.extractObjectFieldQualifiers(qualifiers, isObjectTypeDesc)
	objectFieldQualNodeList := b.builder.List(objectFieldQualifiers)
	ty := b.parseTypeDescriptorWithQualifier(qualifiers, common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER)
	fieldName := b.parseVariableName()
	return b.parseObjectFieldRhs(metadata, visibilityQualifier, objectFieldQualNodeList, ty, fieldName,
		isObjectTypeDesc), qualifiers
}

func (b *ballerinaParser) extractObjectFieldQualifiers(qualifiers []build.TransientNode, isObjectTypeDesc bool) ([]build.TransientNode, []build.TransientNode) {
	var objectFieldQualifiers []build.TransientNode
	if len(qualifiers) != 0 && (!isObjectTypeDesc) {
		firstQualifier := qualifiers[0]
		if firstQualifier.Kind() == cst.FINAL_KEYWORD {
			objectFieldQualifiers = append(objectFieldQualifiers, qualifiers[0])
			qualifiers = qualifiers[1:]
		}
	}
	return objectFieldQualifiers, qualifiers
}

func (b *ballerinaParser) parseObjectFieldRhs(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers build.TransientNode, ty build.TransientNode, fieldName build.TransientNode, isObjectTypeDesc bool) build.TransientNode {
	nextToken := b.peek()
	var equalsToken build.TransientNode
	var expression build.TransientNode
	var semicolonToken build.TransientNode
	switch nextToken.Kind() {
	case cst.SEMICOLON_TOKEN:
		equalsToken = build.TransientNode{}
		expression = build.TransientNode{}
		semicolonToken = b.parseSemicolon()
	case cst.EQUAL_TOKEN:
		equalsToken = b.parseAssignOp()
		expression = b.parseExpression()
		semicolonToken = b.parseSemicolon()
		if isObjectTypeDesc {
			fieldName = b.builder.WithTrailingSkipped(fieldName, equalsToken,
				&common.ERROR_FIELD_INITIALIZATION_NOT_ALLOWED_IN_OBJECT_TYPE)
			fieldName = b.builder.WithTrailingSkipped(fieldName, expression, nil)
			equalsToken = build.TransientNode{}
			expression = build.TransientNode{}
		}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_OBJECT_FIELD_RHS)
		return b.parseObjectFieldRhs(metadata, visibilityQualifier, qualifiers, ty, fieldName,
			isObjectTypeDesc)
	}
	return b.builder.CreateObjectFieldNode(metadata, visibilityQualifier, qualifiers, ty, fieldName,
		equalsToken, expression, semicolonToken)
}

func (b *ballerinaParser) parseObjectMethodOrFuncTypeDesc(metadata build.TransientNode, visibilityQualifier build.TransientNode, qualifiers []build.TransientNode, isObjectTypeDesc bool) build.TransientNode {
	return b.parseFuncDefOrFuncTypeDesc(metadata, visibilityQualifier, qualifiers, true, isObjectTypeDesc)
}

func (b *ballerinaParser) parseRelativeResourcePath() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RELATIVE_RESOURCE_PATH)
	var pathElementList []build.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.DOT_TOKEN {
		pathElementList = append(pathElementList, b.consume())
		b.endContext()
		return b.builder.List(pathElementList)
	}
	pathSegment := b.parseResourcePathSegment(true)
	pathElementList = append(pathElementList, pathSegment)
	var leadingSlash build.TransientNode
	for !b.isEndRelativeResourcePath(nextToken.Kind()) {
		leadingSlash = b.parseRelativeResourcePathEnd()
		if !leadingSlash.IsPresent() {
			break
		}
		pathElementList = append(pathElementList, leadingSlash)
		pathSegment = b.parseResourcePathSegment(false)
		pathElementList = append(pathElementList, pathSegment)
		nextToken = b.peek()
	}
	b.endContext()
	return b.createResourcePathNodeList(pathElementList)
}

func (b *ballerinaParser) isEndRelativeResourcePath(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.EOF_TOKEN, cst.OPEN_PAREN_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) createResourcePathNodeList(pathElementList []build.TransientNode) build.TransientNode {
	if len(pathElementList) == 0 {
		return b.builder.EmptyList()
	}
	var validatedList []build.TransientNode
	firstElement := pathElementList[0]
	validatedList = append(validatedList, firstElement)
	hasRestPram := (firstElement.Kind() == cst.RESOURCE_PATH_REST_PARAM)
	i := 1
	for ; i < len(pathElementList); i = i + 2 {
		leadingSlash := pathElementList[i]
		pathSegment := pathElementList[i+1]
		if hasRestPram {
			b.updateLastNodeInListWithInvalidNode(validatedList, leadingSlash, nil)
			b.updateLastNodeInListWithInvalidNode(validatedList, pathSegment,
				&common.ERROR_RESOURCE_PATH_SEGMENT_NOT_ALLOWED_AFTER_REST_PARAM)
			continue
		}
		hasRestPram = (pathSegment.Kind() == cst.RESOURCE_PATH_REST_PARAM)
		validatedList = append(validatedList, leadingSlash)
		validatedList = append(validatedList, pathSegment)
	}
	return b.builder.List(validatedList)
}

func (b *ballerinaParser) parseResourcePathSegment(isFirstSegment bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		if ((isFirstSegment && nextToken.IsMissing()) && b.isInvalidNodeStackEmpty()) && (b.getNextNextToken().Kind() == cst.SLASH_TOKEN) {
			b.removeInsertedToken()
			return b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
				&common.ERROR_RESOURCE_PATH_CANNOT_BEGIN_WITH_SLASH)
		}
		return b.consume()
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseResourcePathParameter()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RESOURCE_PATH_SEGMENT)
		return b.parseResourcePathSegment(isFirstSegment)
	}
}

func (b *ballerinaParser) parseResourcePathParameter() build.TransientNode {
	openBracket := b.parseOpenBracket()
	annots := b.parseOptionalAnnotations()
	ty := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_PATH_PARAM)
	ellipsis := b.parseOptionalEllipsis()
	paramName := b.parseOptionalPathParamName()
	closeBracket := b.parseCloseBracket()
	var pathPramKind cst.SyntaxKind
	if !ellipsis.IsPresent() {
		pathPramKind = cst.RESOURCE_PATH_SEGMENT_PARAM
	} else {
		pathPramKind = cst.RESOURCE_PATH_REST_PARAM
	}
	return b.builder.CreateResourcePathParameterNode(pathPramKind, openBracket, annots, ty, ellipsis,
		paramName, closeBracket)
}

func (b *ballerinaParser) parseOptionalPathParamName() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return b.consume()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_PATH_PARAM_NAME)
		return b.parseOptionalPathParamName()
	}
}

func (b *ballerinaParser) parseOptionalEllipsis() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.consume()
	case cst.IDENTIFIER_TOKEN, cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_PATH_PARAM_ELLIPSIS)
		return b.parseOptionalEllipsis()
	}
}

func (b *ballerinaParser) parseRelativeResourcePathEnd() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN, cst.EOF_TOKEN:
		return build.TransientNode{}
	case cst.SLASH_TOKEN:
		return b.consume()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RELATIVE_RESOURCE_PATH_END)
		return b.parseRelativeResourcePathEnd()
	}
}

func (b *ballerinaParser) parseIfElseBlock() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_IF_BLOCK)
	ifKeyword := b.parseIfKeyword()
	condition := b.parseExpression()
	ifBody := b.parseBlockNode()
	b.endContext()
	elseBody := b.parseElseBlock()
	return b.builder.CreateIfElseStatementNode(ifKeyword, condition, ifBody, elseBody)
}

func (b *ballerinaParser) parseIfKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IF_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IF_KEYWORD)
		return b.parseIfKeyword()
	}
}

func (b *ballerinaParser) parseElseKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ELSE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ELSE_KEYWORD)
		return b.parseElseKeyword()
	}
}

func (b *ballerinaParser) parseBlockNode() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
	openBrace := b.parseOpenBrace()
	stmts := b.parseStatements()
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateBlockStatementNode(openBrace, stmts, closeBrace)
}

func (b *ballerinaParser) parseElseBlock() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() != cst.ELSE_KEYWORD {
		return build.TransientNode{}
	}
	elseKeyword := b.parseElseKeyword()
	elseBody := b.parseElseBody()
	return b.builder.CreateElseBlockNode(elseKeyword, elseBody)
}

func (b *ballerinaParser) parseElseBody() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IF_KEYWORD:
		return b.parseIfElseBlock()
	case cst.OPEN_BRACE_TOKEN:
		return b.parseBlockNode()
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ELSE_BODY)
		return b.parseElseBody()
	}
}

func (b *ballerinaParser) parseDoStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_DO_BLOCK)
	doKeyword := b.parseDoKeyword()
	doBody := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateDoStatementNode(doKeyword, doBody, onFailClause)
}

func (b *ballerinaParser) parseWhileStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_WHILE_BLOCK)
	whileKeyword := b.parseWhileKeyword()
	condition := b.parseExpression()
	whileBody := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateWhileStatementNode(whileKeyword, condition, whileBody, onFailClause)
}

func (b *ballerinaParser) parseWhileKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.WHILE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_WHILE_KEYWORD)
		return b.parseWhileKeyword()
	}
}

func (b *ballerinaParser) parsePanicStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_PANIC_STMT)
	panicKeyword := b.parsePanicKeyword()
	expression := b.parseExpression()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreatePanicStatementNode(panicKeyword, expression, semicolon)
}

func (b *ballerinaParser) parsePanicKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.PANIC_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_PANIC_KEYWORD)
		return b.parsePanicKeyword()
	}
}

func (b *ballerinaParser) parseCheckExpression(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	checkingKeyword := b.parseCheckingKeyword()
	expr := b.parseExpressionWithConditional(operatorPrecedenceExpressionAction, isRhsExpr, allowActions, isInConditionalExpr)
	if b.isAction(expr) {
		return b.builder.CreateCheckExpressionNode(cst.CHECK_ACTION, checkingKeyword, expr)
	} else {
		return b.builder.CreateCheckExpressionNode(cst.CHECK_EXPRESSION, checkingKeyword, expr)
	}
}

func (b *ballerinaParser) parseCheckingKeyword() build.TransientNode {
	token := b.peek()
	if (token.Kind() == cst.CHECK_KEYWORD) || (token.Kind() == cst.CHECKPANIC_KEYWORD) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CHECKING_KEYWORD)
		return b.parseCheckingKeyword()
	}
}

func (b *ballerinaParser) parseContinueStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CONTINUE_STATEMENT)
	continueKeyword := b.parseContinueKeyword()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateContinueStatementNode(continueKeyword, semicolon)
}

func (b *ballerinaParser) parseContinueKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CONTINUE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CONTINUE_KEYWORD)
		return b.parseContinueKeyword()
	}
}

func (b *ballerinaParser) parseFailStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FAIL_STATEMENT)
	failKeyword := b.parseFailKeyword()
	expr := b.parseExpression()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateFailStatementNode(failKeyword, expr, semicolon)
}

func (b *ballerinaParser) parseFailKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FAIL_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FAIL_KEYWORD)
		return b.parseFailKeyword()
	}
}

func (b *ballerinaParser) parseReturnStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RETURN_STMT)
	returnKeyword := b.parseReturnKeyword()
	returnRhs := b.parseReturnStatementRhs(returnKeyword)
	b.endContext()
	return returnRhs
}

func (b *ballerinaParser) parseReturnKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RETURN_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RETURN_KEYWORD)
		return b.parseReturnKeyword()
	}
}

func (b *ballerinaParser) parseBreakStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BREAK_STATEMENT)
	breakKeyword := b.parseBreakKeyword()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateBreakStatementNode(breakKeyword, semicolon)
}

func (b *ballerinaParser) parseBreakKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BREAK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BREAK_KEYWORD)
		return b.parseBreakKeyword()
	}
}

func (b *ballerinaParser) parseReturnStatementRhs(returnKeyword build.TransientNode) build.TransientNode {
	var expr build.TransientNode
	token := b.peek()
	switch token.Kind() {
	case cst.SEMICOLON_TOKEN:
		expr = build.TransientNode{}
	default:
		expr = b.parseActionOrExpression()
	}
	semicolon := b.parseSemicolon()
	return b.builder.CreateReturnStatementNode(returnKeyword, expr, semicolon)
}

func (b *ballerinaParser) parseMappingConstructorExpr() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR)
	openBrace := b.parseOpenBrace()
	fields := b.parseMappingConstructorFields()
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateMappingConstructorExpressionNode(openBrace, fields, closeBrace)
}

func (b *ballerinaParser) parseMappingConstructorFields() build.TransientNode {
	nextToken := b.peek()
	if b.isEndOfMappingConstructor(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	var fields []build.TransientNode
	field := b.parseMappingField(common.PARSER_RULE_CONTEXT_FIRST_MAPPING_FIELD)
	if field.IsPresent() {
		fields = append(fields, field)
	}
	return b.finishParseMappingConstructorFields(fields)
}

func (b *ballerinaParser) finishParseMappingConstructorFields(fields []build.TransientNode) build.TransientNode {
	var nextToken build.TransientNode
	var mappingFieldEnd build.TransientNode
	nextToken = b.peek()
	for !b.isEndOfMappingConstructor(nextToken.Kind()) {
		mappingFieldEnd = b.parseMappingFieldEnd()
		if !mappingFieldEnd.IsPresent() {
			break
		}
		fields = append(fields, mappingFieldEnd)
		field := b.parseMappingField(common.PARSER_RULE_CONTEXT_MAPPING_FIELD)
		fields = append(fields, field)
		nextToken = b.peek()
	}
	return b.builder.List(fields)
}

func (b *ballerinaParser) parseMappingFieldEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_MAPPING_FIELD_END)
		return b.parseMappingFieldEnd()
	}
}

func (b *ballerinaParser) isEndOfMappingConstructor(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.IDENTIFIER_TOKEN, cst.READONLY_KEYWORD:
		return false
	case cst.EOF_TOKEN,
		cst.DOCUMENTATION_STRING,
		cst.AT_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.SEMICOLON_TOKEN,
		cst.PUBLIC_KEYWORD,
		cst.PRIVATE_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.RETURNS_KEYWORD,
		cst.SERVICE_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.CONST_KEYWORD,
		cst.FINAL_KEYWORD,
		cst.RESOURCE_KEYWORD:
		return true
	default:
		return isSimpleType(tokenKind)
	}
}

func (b *ballerinaParser) parseMappingField(fieldContext common.ParserRuleContext) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		readonlyKeyword := build.TransientNode{}
		return b.parseSpecificFieldWithOptionalValue(readonlyKeyword)
	case cst.STRING_LITERAL_TOKEN:
		readonlyKeyword := build.TransientNode{}
		return b.parseQualifiedSpecificField(readonlyKeyword)
	case cst.READONLY_KEYWORD:
		readonlyKeyword := b.parseReadonlyKeyword()
		return b.parseSpecificField(readonlyKeyword)
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseComputedField()
	case cst.ELLIPSIS_TOKEN:
		ellipsis := b.parseEllipsis()
		expr := b.parseExpression()
		return b.builder.CreateSpreadFieldNode(ellipsis, expr)
	case cst.CLOSE_BRACE_TOKEN:
		if fieldContext == common.PARSER_RULE_CONTEXT_FIRST_MAPPING_FIELD {
			return build.TransientNode{}
		}
		fallthrough
	default:
		b.recoverWithBlockContext(nextToken, fieldContext)
		return b.parseMappingField(fieldContext)
	}
}

func (b *ballerinaParser) parseSpecificField(readonlyKeyword build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.STRING_LITERAL_TOKEN:
		return b.parseQualifiedSpecificField(readonlyKeyword)
	case cst.IDENTIFIER_TOKEN:
		return b.parseSpecificFieldWithOptionalValue(readonlyKeyword)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_SPECIFIC_FIELD)
		return b.parseSpecificField(readonlyKeyword)
	}
}

func (b *ballerinaParser) parseQualifiedSpecificField(readonlyKeyword build.TransientNode) build.TransientNode {
	key := b.parseStringLiteral()
	colon := b.parseColon()
	valueExpr := b.parseExpression()
	return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
}

func (b *ballerinaParser) parseSpecificFieldWithOptionalValue(readonlyKeyword build.TransientNode) build.TransientNode {
	key := b.parseIdentifier(common.PARSER_RULE_CONTEXT_MAPPING_FIELD_NAME)
	return b.parseSpecificFieldRhs(readonlyKeyword, key)
}

func (b *ballerinaParser) parseSpecificFieldRhs(readonlyKeyword build.TransientNode, key build.TransientNode) build.TransientNode {
	var colon build.TransientNode
	var valueExpr build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COLON_TOKEN:
		colon = b.parseColon()
		valueExpr = b.parseExpression()
	case cst.COMMA_TOKEN:
		colon = build.TransientNode{}
		valueExpr = build.TransientNode{}
	default:
		if b.isEndOfMappingConstructor(nextToken.Kind()) {
			colon = build.TransientNode{}
			valueExpr = build.TransientNode{}
			break
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_SPECIFIC_FIELD_RHS)
		return b.parseSpecificFieldRhs(readonlyKeyword, key)
	}
	return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
}

func (b *ballerinaParser) parseStringLiteral() build.TransientNode {
	token := b.peek()
	var stringLiteral build.TransientNode
	if token.Kind() == cst.STRING_LITERAL_TOKEN {
		stringLiteral = b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_STRING_LITERAL_TOKEN)
		return b.parseStringLiteral()
	}
	return b.parseBasicLiteralInner(stringLiteral)
}

func (b *ballerinaParser) parseColon() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COLON_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COLON)
		return b.parseColon()
	}
}

func (b *ballerinaParser) parseReadonlyKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.READONLY_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_READONLY_KEYWORD)
		return b.parseReadonlyKeyword()
	}
}

func (b *ballerinaParser) parseComputedField() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMPUTED_FIELD_NAME)
	openBracket := b.parseOpenBracket()
	fieldNameExpr := b.parseExpression()
	closeBracket := b.parseCloseBracket()
	b.endContext()
	colon := b.parseColon()
	valueExpr := b.parseExpression()
	return b.builder.CreateComputedNameFieldNode(openBracket, fieldNameExpr, closeBracket, colon, valueExpr)
}

func (b *ballerinaParser) parseOpenBracket() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_BRACKET_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OPEN_BRACKET)
		return b.parseOpenBracket()
	}
}

func (b *ballerinaParser) parseCompoundAssignmentStmtRhs(lvExpr build.TransientNode) build.TransientNode {
	binaryOperator := b.parseCompoundBinaryOperator()
	equalsToken := b.parseAssignOp()
	expr := b.parseActionOrExpression()
	semicolon := b.parseSemicolon()
	b.endContext()
	lvExprValid := b.isValidLVExpr(lvExpr)
	if !lvExprValid {
		identifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		simpleNameRef := b.builder.CreateSimpleNameReferenceNode(identifier)
		lvExpr = b.builder.WithLeadingSkipped(simpleNameRef, lvExpr,
			&common.ERROR_INVALID_EXPR_IN_COMPOUND_ASSIGNMENT_LHS)
	}
	return b.builder.CreateCompoundAssignmentStatementNode(lvExpr, binaryOperator, equalsToken, expr,
		semicolon)
}

func (b *ballerinaParser) parseCompoundBinaryOperator() build.TransientNode {
	token := b.peek()
	if b.isCompoundAssignment(token.Kind()) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COMPOUND_BINARY_OPERATOR)
		return b.parseCompoundBinaryOperator()
	}
}

func (b *ballerinaParser) parseServiceDeclOrVarDecl(metadata build.TransientNode, publicQualifier build.TransientNode, qualifiers []build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_SERVICE_DECL)
	serviceDeclQualList, qualifiers := b.extractServiceDeclQualifiers(qualifiers)
	serviceKeyword, qualifiers := b.extractServiceKeyword(qualifiers)
	typeDesc := b.parseServiceDeclTypeDescriptor(qualifiers)
	if (typeDesc.IsPresent()) && (typeDesc.Kind() == cst.OBJECT_TYPE_DESC) {
		return b.finishParseServiceDeclOrVarDecl(metadata, publicQualifier, serviceDeclQualList, serviceKeyword,
			typeDesc)
	} else {
		return b.parseServiceDecl(metadata, publicQualifier, serviceDeclQualList, serviceKeyword, typeDesc)
	}
}

func (b *ballerinaParser) finishParseServiceDeclOrVarDecl(metadata build.TransientNode, publicQualifier build.TransientNode, serviceDeclQualList []build.TransientNode, serviceKeyword build.TransientNode, typeDesc build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN, cst.ON_KEYWORD:
		return b.parseServiceDecl(metadata, publicQualifier, serviceDeclQualList, serviceKeyword, typeDesc)
	case cst.OPEN_BRACKET_TOKEN,
		cst.IDENTIFIER_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.ERROR_KEYWORD:
		b.endContext()
		typeDesc = b.modifyObjectTypeDescWithALeadingQualifier(typeDesc, serviceKeyword)
		if len(serviceDeclQualList) != 0 {
			isolatedQualifier := serviceDeclQualList[0]
			typeDesc = b.modifyObjectTypeDescWithALeadingQualifier(typeDesc, isolatedQualifier)
		}
		res, _ := b.parseVarDeclTypeDescRhsInner(typeDesc, metadata, publicQualifier, nil, true, true)
		return res
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_SERVICE_DECL_OR_VAR_DECL)
		return b.finishParseServiceDeclOrVarDecl(metadata, publicQualifier, serviceDeclQualList, serviceKeyword,
			typeDesc)
	}
}

func (b *ballerinaParser) extractServiceDeclQualifiers(qualifierList []build.TransientNode) ([]build.TransientNode, []build.TransientNode) {
	var validatedList []build.TransientNode
	i := 0
	for ; i < len(qualifierList); i++ {
		qualifier := qualifierList[i]
		nextIndex := (i + 1)
		if qualifier.Kind() == cst.SERVICE_KEYWORD {
			qualifierList = qualifierList[i:]
			break
		}
		if b.isSyntaxKindInList(validatedList, qualifier.Kind()) {
			b.updateLastNodeInListWithInvalidNode(validatedList, qualifier,
				&common.ERROR_DUPLICATE_QUALIFIER)
			continue
		}
		if qualifier.Kind() == cst.ISOLATED_KEYWORD {
			validatedList = append(validatedList, qualifier)
			continue
		}
		if len(qualifierList) == nextIndex {
			b.addInvalidNodeToNextToken(qualifier, &common.ERROR_QUALIFIER_NOT_ALLOWED)
		} else {
			b.updateANodeInListWithLeadingInvalidNode(qualifierList, nextIndex, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		}
	}
	return validatedList, qualifierList
}

func (b *ballerinaParser) extractServiceKeyword(qualifierList []build.TransientNode) (build.TransientNode, []build.TransientNode) {
	if len(qualifierList) == 0 {
		b.internalError("assertion failed")
		return build.TransientNode{}, nil
	}
	serviceKeyword := qualifierList[0]
	qualifierList = qualifierList[1:]
	if serviceKeyword.Kind() != cst.SERVICE_KEYWORD {
		b.internalError("assertion failed")
		return build.TransientNode{}, nil
	}
	return serviceKeyword, qualifierList
}

func (b *ballerinaParser) parseServiceDecl(metadata build.TransientNode, publicQualifier build.TransientNode, qualList []build.TransientNode, serviceKeyword build.TransientNode, serviceType build.TransientNode) build.TransientNode {
	if publicQualifier.IsPresent() {
		if len(qualList) != 0 {
			b.updateFirstNodeInListWithLeadingInvalidNode(qualList, publicQualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		} else {
			serviceKeyword = b.builder.WithLeadingSkipped(serviceKeyword, publicQualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		}
	}
	qualNodeList := b.builder.List(qualList)
	resourcePath := b.parseOptionalAbsolutePathOrStringLiteral()
	onKeyword := b.parseOnKeyword()
	expressionList := b.parseListeners()
	openBrace := b.parseOpenBrace()
	objectMembers := b.parseObjectMembers(common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER)
	closeBrace := b.parseCloseBrace()
	semicolon := b.parseOptionalSemicolon()
	onKeyword = b.cloneWithDiagnosticIfListEmpty(expressionList, onKeyword, &common.ERROR_MISSING_EXPRESSION)
	b.endContext()
	return b.builder.CreateServiceDeclarationNode(metadata, qualNodeList, serviceKeyword, serviceType,
		resourcePath, onKeyword, expressionList, openBrace, objectMembers, closeBrace, semicolon)
}

func (b *ballerinaParser) parseServiceDeclTypeDescriptor(qualifiers []build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN,
		cst.ON_KEYWORD,
		cst.STRING_LITERAL_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return build.TransientNode{}
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			return b.parseTypeDescriptorWithQualifier(qualifiers, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_SERVICE)
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_SERVICE_DECL_TYPE)
		return b.parseServiceDeclTypeDescriptor(qualifiers)
	}
}

func (b *ballerinaParser) parseOptionalAbsolutePathOrStringLiteral() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN:
		return b.parseAbsoluteResourcePath()
	case cst.STRING_LITERAL_TOKEN:
		stringLiteralToken := b.consume()
		stringLiteralNode := b.parseBasicLiteralInner(stringLiteralToken)
		return b.builder.List([]build.TransientNode{stringLiteralNode})
	case cst.ON_KEYWORD:
		return b.builder.EmptyList()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_ABSOLUTE_PATH)
		return b.parseOptionalAbsolutePathOrStringLiteral()
	}
}

func (b *ballerinaParser) parseAbsoluteResourcePath() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ABSOLUTE_RESOURCE_PATH)
	identifierList := b.builder.Scratch()
	nextToken := b.peek()
	var leadingSlash build.TransientNode
	isInitialSlash := true
	for !b.isEndAbsoluteResourcePath(nextToken.Kind()) {
		leadingSlash = b.parseAbsoluteResourcePathEnd(isInitialSlash)
		if !leadingSlash.IsPresent() {
			break
		}
		identifierList = append(identifierList, leadingSlash)
		nextToken = b.peek()
		if isInitialSlash && (nextToken.Kind() == cst.ON_KEYWORD) {
			break
		}
		isInitialSlash = false
		leadingSlash = b.parseIdentifier(common.PARSER_RULE_CONTEXT_IDENTIFIER)
		identifierList = append(identifierList, leadingSlash)
		nextToken = b.peek()
	}
	b.endContext()
	identifierListList := b.builder.List(identifierList)
	b.builder.Release(identifierList)
	return identifierListList
}

func (b *ballerinaParser) isEndAbsoluteResourcePath(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.EOF_TOKEN, cst.ON_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseAbsoluteResourcePathEnd(isInitialSlash bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ON_KEYWORD, cst.EOF_TOKEN:
		return build.TransientNode{}
	case cst.SLASH_TOKEN:
		return b.consume()
	default:
		var context common.ParserRuleContext
		if isInitialSlash {
			context = common.PARSER_RULE_CONTEXT_OPTIONAL_ABSOLUTE_PATH
		} else {
			context = common.PARSER_RULE_CONTEXT_ABSOLUTE_RESOURCE_PATH_END
		}
		b.recoverWithBlockContext(nextToken, context)
		return b.parseAbsoluteResourcePathEnd(isInitialSlash)
	}
}

// MIGRATION-NOTE: this is used only recursively in Ballerina parser as well, left as is for now.
func (b *ballerinaParser) parseServiceKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SERVICE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SERVICE_KEYWORD)
		return b.parseServiceKeyword()
	}
}

func (b *ballerinaParser) isCompoundAssignment(tokenKind cst.SyntaxKind) bool {
	return (isCompoundBinaryOperator(tokenKind) && (b.getNextNextToken().Kind() == cst.EQUAL_TOKEN))
}

func (b *ballerinaParser) parseOnKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ON_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ON_KEYWORD)
		return b.parseOnKeyword()
	}
}

func (b *ballerinaParser) parseListeners() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LISTENERS_LIST)
	listeners := b.parseSeparatedFieldList(b.isEndOfListeners, b.parseExpression, b.parseListenersMemberEnd)
	b.endContext()
	return listeners
}

func (b *ballerinaParser) isEndOfListeners(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.OPEN_BRACE_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseListenersMemberEnd() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.OPEN_BRACE_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_LISTENERS_LIST_END)
		return b.parseListenersMemberEnd()
	}
}

func (b *ballerinaParser) isServiceDeclStart(lookahead int) bool {
	switch b.peekN(lookahead + 1).Kind() {
	case cst.IDENTIFIER_TOKEN:
		tokenAfterIdentifier := b.peekN(lookahead + 2).Kind()
		switch tokenAfterIdentifier {
		case cst.ON_KEYWORD,
			// service foo on ...
			cst.OPEN_BRACE_TOKEN:
			return true
		case cst.EQUAL_TOKEN,
			// service foo = ...
			cst.SEMICOLON_TOKEN,
			// service foo;
			cst.QUESTION_MARK_TOKEN:
			return false
		default:
			return false
		}
	case cst.ON_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseListenerDeclaration(metadata build.TransientNode, qualifier build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LISTENER_DECL)
	listenerKeyword := b.parseListenerKeyword()
	if b.peek().Kind() == cst.IDENTIFIER_TOKEN {
		listenerDecl := b.parseConstantOrListenerDeclWithOptionalType(metadata, qualifier, listenerKeyword, true)
		b.endContext()
		return listenerDecl
	}
	typeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER)
	variableName := b.parseVariableName()
	equalsToken := b.parseAssignOp()
	initializer := b.parseExpression()
	semicolonToken := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateListenerDeclarationNode(metadata, qualifier, listenerKeyword, typeDesc, variableName,
		equalsToken, initializer, semicolonToken)
}

func (b *ballerinaParser) parseListenerKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LISTENER_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LISTENER_KEYWORD)
		return b.parseListenerKeyword()
	}
}

func (b *ballerinaParser) parseConstantDeclaration(metadata build.TransientNode, qualifier build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CONSTANT_DECL)
	constKeyword := b.parseConstantKeyword()
	return b.parseConstDecl(metadata, qualifier, constKeyword)
}

func (b *ballerinaParser) parseConstDecl(metadata build.TransientNode, qualifier build.TransientNode, constKeyword build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ANNOTATION_KEYWORD:
		b.endContext()
		return b.parseAnnotationDeclaration(metadata, qualifier, constKeyword)
	case cst.IDENTIFIER_TOKEN:
		constantDecl := b.parseConstantOrListenerDeclWithOptionalType(metadata, qualifier, constKeyword, false)
		b.endContext()
		return constantDecl
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			break
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_CONST_DECL_TYPE)
		return b.parseConstDecl(metadata, qualifier, constKeyword)
	}
	typeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER)
	variableName := b.parseVariableName()
	equalsToken := b.parseAssignOp()
	initializer := b.parseExpression()
	semicolonToken := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateConstantDeclarationNode(metadata, qualifier, constKeyword, typeDesc, variableName,
		equalsToken, initializer, semicolonToken)
}

func (b *ballerinaParser) parseConstantOrListenerDeclWithOptionalType(metadata build.TransientNode, qualifier build.TransientNode, constKeyword build.TransientNode, isListener bool) build.TransientNode {
	varNameOrTypeName := b.parseStatementStartIdentifier()
	return b.parseConstantOrListenerDeclRhs(metadata, qualifier, constKeyword, varNameOrTypeName, isListener)
}

func (b *ballerinaParser) parseConstantOrListenerDeclRhs(metadata build.TransientNode, qualifier build.TransientNode, keyword build.TransientNode, typeOrVarName build.TransientNode, isListener bool) build.TransientNode {
	if typeOrVarName.Kind() == cst.QUALIFIED_NAME_REFERENCE {
		ty := typeOrVarName
		variableName := b.parseVariableName()
		return b.parseListenerOrConstRhs(metadata, qualifier, keyword, isListener, ty, variableName)
	}
	var ty build.TransientNode
	var variableName build.TransientNode
	switch b.peek().Kind() {
	case cst.IDENTIFIER_TOKEN:
		ty = typeOrVarName
		variableName = b.parseVariableName()
	case cst.EQUAL_TOKEN:
		simpleNameNode, ok := typeOrVarName, cst.TypeOf(typeOrVarName.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("parseConstantOrListenerDeclRhs: expected STSimpleNameReferenceNode")
			return build.TransientNode{}
		}
		variableName = b.builder.SimpleNameReferenceName(simpleNameNode)
		ty = build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_CONST_DECL_RHS)
		return b.parseConstantOrListenerDeclRhs(metadata, qualifier, keyword, typeOrVarName, isListener)
	}
	return b.parseListenerOrConstRhs(metadata, qualifier, keyword, isListener, ty, variableName)
}

func (b *ballerinaParser) parseListenerOrConstRhs(metadata build.TransientNode, qualifier build.TransientNode, keyword build.TransientNode, isListener bool, ty build.TransientNode, variableName build.TransientNode) build.TransientNode {
	equalsToken := b.parseAssignOp()
	initializer := b.parseExpression()
	semicolonToken := b.parseSemicolon()
	if isListener {
		return b.builder.CreateListenerDeclarationNode(metadata, qualifier, keyword, ty, variableName,
			equalsToken, initializer, semicolonToken)
	}
	return b.builder.CreateConstantDeclarationNode(metadata, qualifier, keyword, ty, variableName,
		equalsToken, initializer, semicolonToken)
}

func (b *ballerinaParser) parseConstantKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CONST_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CONST_KEYWORD)
		return b.parseConstantKeyword()
	}
}

func (b *ballerinaParser) parseTypeofExpression(isRhsExpr bool, isInConditionalExpr bool) build.TransientNode {
	typeofKeyword := b.parseTypeofKeyword()
	expr := b.parseExpressionWithConditional(operatorPrecedenceUnary, isRhsExpr, false, isInConditionalExpr)
	return b.builder.CreateTypeofExpressionNode(typeofKeyword, expr)
}

func (b *ballerinaParser) parseTypeofKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TYPEOF_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TYPEOF_KEYWORD)
		return b.parseTypeofKeyword()
	}
}

func (b *ballerinaParser) parseOptionalTypeDescriptor(typeDescriptorNode build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_OPTIONAL_TYPE_DESCRIPTOR)
	questionMarkToken := b.parseQuestionMark()
	b.endContext()
	return b.createOptionalTypeDesc(typeDescriptorNode, questionMarkToken)
}

func (b *ballerinaParser) createOptionalTypeDesc(typeDescNode build.TransientNode, questionMarkToken build.TransientNode) build.TransientNode {
	if typeDescNode.Kind() == cst.UNION_TYPE_DESC {
		unionTypeDesc := typeDescNode
		middleTypeDesc := b.createOptionalTypeDesc(b.builder.UnionTypeDescriptorRightTypeDesc(unionTypeDesc), questionMarkToken)
		typeDescNode = b.mergeTypesWithUnion(b.builder.UnionTypeDescriptorLeftTypeDesc(unionTypeDesc), b.builder.UnionTypeDescriptorPipeToken(unionTypeDesc), middleTypeDesc)
	} else if typeDescNode.Kind() == cst.INTERSECTION_TYPE_DESC {
		intersectionTypeDesc := typeDescNode
		middleTypeDesc := b.createOptionalTypeDesc(b.builder.IntersectionTypeDescriptorRightTypeDesc(intersectionTypeDesc), questionMarkToken)
		typeDescNode = b.mergeTypesWithIntersection(b.builder.IntersectionTypeDescriptorLeftTypeDesc(intersectionTypeDesc),
			b.builder.IntersectionTypeDescriptorBitwiseAndToken(intersectionTypeDesc), middleTypeDesc)
	} else {
		typeDescNode = b.validateForUsageOfVar(typeDescNode)
		typeDescNode = b.builder.CreateOptionalTypeDescriptorNode(typeDescNode, questionMarkToken)
	}
	return typeDescNode
}

func (b *ballerinaParser) parseUnaryExpression(isRhsExpr bool, isInConditionalExpr bool) build.TransientNode {
	unaryOperator := b.parseUnaryOperator()
	expr := b.parseExpressionWithConditional(operatorPrecedenceUnary, isRhsExpr, false, isInConditionalExpr)
	return b.builder.CreateUnaryExpressionNode(unaryOperator, expr)
}

func (b *ballerinaParser) parseUnaryOperator() build.TransientNode {
	token := b.peek()
	if b.isUnaryOperator(token.Kind()) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_UNARY_OPERATOR)
		return b.parseUnaryOperator()
	}
}

func (b *ballerinaParser) isUnaryOperator(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.PLUS_TOKEN, cst.MINUS_TOKEN, cst.NEGATION_TOKEN, cst.EXCLAMATION_MARK_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseArrayTypeDescriptor(memberTypeDesc build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ARRAY_TYPE_DESCRIPTOR)
	openBracketToken := b.parseOpenBracket()
	arrayLengthNode := b.parseArrayLength()
	closeBracketToken := b.parseCloseBracket()
	b.endContext()
	return b.createArrayTypeDesc(memberTypeDesc, openBracketToken, arrayLengthNode, closeBracketToken)
}

func (b *ballerinaParser) createArrayTypeDesc(memberTypeDesc build.TransientNode, openBracketToken build.TransientNode, arrayLengthNode build.TransientNode, closeBracketToken build.TransientNode) build.TransientNode {
	memberTypeDesc = b.validateForUsageOfVar(memberTypeDesc)
	if arrayLengthNode.IsPresent() {
		switch arrayLengthNode.Kind() {
		case cst.ASTERISK_LITERAL,
			cst.SIMPLE_NAME_REFERENCE,
			cst.QUALIFIED_NAME_REFERENCE:
			break
		case cst.NUMERIC_LITERAL:
			numericLiteralKind := b.builder.BasicLiteralLiteralToken(arrayLengthNode).Kind()
			if (numericLiteralKind == cst.DECIMAL_INTEGER_LITERAL_TOKEN) || (numericLiteralKind == cst.HEX_INTEGER_LITERAL_TOKEN) {
				break
			}
		default:
			openBracketToken = b.builder.WithTrailingSkipped(openBracketToken,
				arrayLengthNode, &common.ERROR_INVALID_ARRAY_LENGTH)
			arrayLengthNode = build.TransientNode{}
		}
	}
	arrayDimensions := b.builder.Scratch()
	if memberTypeDesc.Kind() == cst.ARRAY_TYPE_DESC {
		innerArrayType := memberTypeDesc
		innerArrayDimensions := b.builder.ArrayTypeDescriptorDimensions(innerArrayType)
		dimensionCount := b.builder.ListLen(innerArrayDimensions)
		i := 0
		for ; i < dimensionCount; i++ {
			arrayDimensions = append(arrayDimensions, b.builder.ListAt(innerArrayDimensions, i))
		}
		memberTypeDesc = b.builder.ArrayTypeDescriptorMemberTypeDesc(innerArrayType)
	}
	arrayDimension := b.builder.CreateArrayDimensionNode(openBracketToken, arrayLengthNode,
		closeBracketToken)
	arrayDimensions = append(arrayDimensions, arrayDimension)
	arrayDimensionNodeList := b.builder.List(arrayDimensions)
	b.builder.Release(arrayDimensions)
	return b.builder.CreateArrayTypeDescriptorNode(memberTypeDesc, arrayDimensionNodeList)
}

func (b *ballerinaParser) parseArrayLength() build.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.ASTERISK_TOKEN:
		return b.parseBasicLiteral()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	case cst.IDENTIFIER_TOKEN:
		return b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_ARRAY_LENGTH)
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ARRAY_LENGTH)
		return b.parseArrayLength()
	}
}

func (b *ballerinaParser) parseOptionalAnnotations() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOTATIONS)
	annotList := b.builder.Scratch()
	nextToken := b.peek()
	for nextToken.Kind() == cst.AT_TOKEN {
		annotList = append(annotList, b.parseAnnotation())
		nextToken = b.peek()
	}
	b.endContext()
	annotListList := b.builder.List(annotList)
	b.builder.Release(annotList)
	return annotListList
}

func (b *ballerinaParser) parseAnnotations() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOTATIONS)
	annotList := b.builder.Scratch()
	annotList = append(annotList, b.parseAnnotation())
	for b.peek().Kind() == cst.AT_TOKEN {
		annotList = append(annotList, b.parseAnnotation())
	}
	b.endContext()
	annotListList := b.builder.List(annotList)
	b.builder.Release(annotList)
	return annotListList
}

func (b *ballerinaParser) parseAnnotation() build.TransientNode {
	atToken := b.parseAtToken()
	var annotReference build.TransientNode
	if b.isPredeclaredIdentifier(b.peek().Kind()) {
		annotReference = b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_ANNOT_REFERENCE)
	} else {
		atToken = b.builder.AddDiagnostic(atToken, &common.ERROR_MISSING_ANNOTATION_NAME)
		annotReference = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		annotReference = b.builder.CreateSimpleNameReferenceNode(annotReference)
	}
	var annotValue build.TransientNode
	if b.peek().Kind() == cst.OPEN_BRACE_TOKEN {
		annotValue = b.parseMappingConstructorExpr()
	} else {
		annotValue = build.TransientNode{}
	}
	return b.builder.CreateAnnotationNode(atToken, annotReference, annotValue)
}

func (b *ballerinaParser) parseAtToken() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.AT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_AT)
		return b.parseAtToken()
	}
}

func (b *ballerinaParser) parseMetaData() build.TransientNode {
	var docString build.TransientNode
	var annotations build.TransientNode
	switch b.peek().Kind() {
	case cst.DOCUMENTATION_STRING:
		docString = b.parseMarkdownDocumentation()
		annotations = b.parseOptionalAnnotations()
	case cst.AT_TOKEN:
		docString = build.TransientNode{}
		annotations = b.parseOptionalAnnotations()
	default:
		return build.TransientNode{}
	}
	return b.createMetadata(docString, annotations)
}

func (b *ballerinaParser) createMetadata(docString build.TransientNode, annotations build.TransientNode) build.TransientNode {
	if (!annotations.IsPresent()) && (!docString.IsPresent()) {
		return build.TransientNode{}
	} else {
		return b.builder.CreateMetadataNode(docString, annotations)
	}
}

func (b *ballerinaParser) parseTypeTestExpression(lhsExpr build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	isOrNotIsKeyword := b.parseIsOrNotIsKeyword()
	typeDescriptor := b.parseTypeDescriptorInExpression(isInConditionalExpr)
	return b.builder.CreateTypeTestExpressionNode(lhsExpr, isOrNotIsKeyword, typeDescriptor)
}

func (b *ballerinaParser) parseIsOrNotIsKeyword() build.TransientNode {
	token := b.peek()
	if (token.Kind() == cst.IS_KEYWORD) || (token.Kind() == cst.NOT_IS_KEYWORD) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IS_KEYWORD)
		return b.parseIsOrNotIsKeyword()
	}
}

func (b *ballerinaParser) parseLocalTypeDefinitionStatement(annots build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LOCAL_TYPE_DEFINITION_STMT)
	typeKeyword := b.parseTypeKeyword()
	typeName := b.parseTypeName()
	typeDescriptor := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_DEF)
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateLocalTypeDefinitionStatementNode(annots, typeKeyword, typeName, typeDescriptor,
		semicolon)
}

func (b *ballerinaParser) parseExpressionStatement(annots build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
	expression := b.parseActionOrExpressionInLhs(annots)
	return b.getExpressionAsStatement(expression)
}

func (b *ballerinaParser) parseStatementStartWithExpr(annots build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	expr := b.parseActionOrExpressionInLhs(annots)
	return b.parseStatementStartWithExprRhs(expr)
}

func (b *ballerinaParser) parseStatementStartWithExprRhs(expression build.TransientNode) build.TransientNode {
	nextTokenKind := b.peek().Kind()
	if b.isAction(expression) || (nextTokenKind == cst.SEMICOLON_TOKEN) {
		return b.getExpressionAsStatement(expression)
	}
	switch nextTokenKind {
	case cst.EQUAL_TOKEN:
		b.switchContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
		return b.parseAssignmentStmtRhs(expression)
	case cst.IDENTIFIER_TOKEN:
		fallthrough
	default:
		if b.isCompoundAssignment(nextTokenKind) {
			return b.parseCompoundAssignmentStmtRhs(expression)
		}
		var context common.ParserRuleContext
		if b.isPossibleExpressionStatement(expression) {
			context = common.PARSER_RULE_CONTEXT_EXPR_STMT_RHS
		} else {
			context = common.PARSER_RULE_CONTEXT_STMT_START_WITH_EXPR_RHS
		}
		b.recoverWithBlockContext(b.peek(), context)
		return b.parseStatementStartWithExprRhs(expression)
	}
}

func (b *ballerinaParser) isPossibleExpressionStatement(expression build.TransientNode) bool {
	switch expression.Kind() {
	case cst.METHOD_CALL,
		cst.FUNCTION_CALL,
		cst.CHECK_EXPRESSION,
		cst.REMOTE_METHOD_CALL_ACTION,
		cst.CHECK_ACTION,
		cst.BRACED_ACTION,
		cst.START_ACTION,
		cst.TRAP_ACTION,
		cst.FLUSH_ACTION,
		cst.ASYNC_SEND_ACTION,
		cst.SYNC_SEND_ACTION,
		cst.RECEIVE_ACTION,
		cst.WAIT_ACTION,
		cst.QUERY_ACTION,
		cst.COMMIT_ACTION:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) getExpressionAsStatement(expression build.TransientNode) build.TransientNode {
	switch expression.Kind() {
	case cst.METHOD_CALL,
		cst.FUNCTION_CALL:
		return b.parseCallStatement(expression)
	case cst.CHECK_EXPRESSION:
		return b.parseCheckStatement(expression)
	case cst.REMOTE_METHOD_CALL_ACTION,
		cst.CHECK_ACTION,
		cst.BRACED_ACTION,
		cst.START_ACTION,
		cst.TRAP_ACTION,
		cst.FLUSH_ACTION,
		cst.ASYNC_SEND_ACTION,
		cst.SYNC_SEND_ACTION,
		cst.RECEIVE_ACTION,
		cst.WAIT_ACTION,
		cst.QUERY_ACTION,
		cst.COMMIT_ACTION,
		cst.CLIENT_RESOURCE_ACCESS_ACTION:
		return b.parseActionStatement(expression)
	default:
		semicolon := b.parseSemicolon()
		b.endContext()
		expression = b.getExpression(expression)
		exprStmt := b.builder.CreateExpressionStatementNode(cst.INVALID_EXPRESSION_STATEMENT,
			expression, semicolon)
		exprStmt = b.builder.AddDiagnostic(exprStmt, &common.ERROR_INVALID_EXPRESSION_STATEMENT)
		return exprStmt
	}
}

func (b *ballerinaParser) parseArrayTypeDescriptorNode(indexedExpr build.TransientNode) build.TransientNode {
	memberTypeDesc := b.getTypeDescFromExpr(b.builder.IndexedExpressionContainerExpression(indexedExpr))
	lengthExprs, ok := b.builder.IndexedExpressionKeyExpression(indexedExpr), b.builder.IndexedExpressionKeyExpression(indexedExpr).Kind() == cst.LIST
	if !ok {
		b.internalError("expected build.TransientNode")
		return build.TransientNode{}
	}
	if b.builder.ListLen(lengthExprs) == 0 {
		return b.createArrayTypeDesc(memberTypeDesc, b.builder.IndexedExpressionOpenBracket(indexedExpr), build.TransientNode{},
			b.builder.IndexedExpressionCloseBracket(indexedExpr))
	}
	lengthExpr := b.builder.ListAt(lengthExprs, 0)
	switch lengthExpr.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		nameRef := lengthExpr
		if b.builder.SimpleNameReferenceName(nameRef).IsMissing() {
			return b.createArrayTypeDesc(memberTypeDesc, b.builder.IndexedExpressionOpenBracket(indexedExpr), build.TransientNode{},
				b.builder.IndexedExpressionCloseBracket(indexedExpr))
		}
	case cst.ASTERISK_LITERAL,
		cst.QUALIFIED_NAME_REFERENCE:
		break
	case cst.NUMERIC_LITERAL:
		innerChildKind := b.builder.BasicLiteralLiteralToken(lengthExpr).Kind()
		if (innerChildKind == cst.DECIMAL_INTEGER_LITERAL_TOKEN) || (innerChildKind == cst.HEX_INTEGER_LITERAL_TOKEN) {
			break
		}
	default:
		newOpenBracketWithDiagnostics := b.builder.WithTrailingSkipped(
			b.builder.IndexedExpressionOpenBracket(indexedExpr), lengthExpr, &common.ERROR_INVALID_ARRAY_LENGTH)
		replacedNode := b.builder.Replace(indexedExpr, b.builder.IndexedExpressionOpenBracket(indexedExpr), newOpenBracketWithDiagnostics)
		newIndexedExpr, ok := replacedNode, cst.TypeOf(replacedNode.Kind()) == cst.TypeIndexedExpressionNode
		if !ok {
			b.internalError("expected STIndexedExpressionNode")
			return build.TransientNode{}
		}
		indexedExpr = newIndexedExpr
		lengthExpr = build.TransientNode{}
	}
	return b.createArrayTypeDesc(memberTypeDesc, b.builder.IndexedExpressionOpenBracket(indexedExpr), lengthExpr, b.builder.IndexedExpressionCloseBracket(indexedExpr))
}

func (b *ballerinaParser) parseCallStatement(expression build.TransientNode) build.TransientNode {
	return b.parseCallStatementOrCheckStatement(expression)
}

func (b *ballerinaParser) parseCheckStatement(expression build.TransientNode) build.TransientNode {
	return b.parseCallStatementOrCheckStatement(expression)
}

func (b *ballerinaParser) parseCallStatementOrCheckStatement(expression build.TransientNode) build.TransientNode {
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateExpressionStatementNode(cst.CALL_STATEMENT, expression, semicolon)
}

func (b *ballerinaParser) parseActionStatement(action build.TransientNode) build.TransientNode {
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateExpressionStatementNode(cst.ACTION_STATEMENT, action, semicolon)
}

func (b *ballerinaParser) parseClientResourceAccessAction(expression build.TransientNode, rightArrow build.TransientNode, slashToken build.TransientNode, isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CLIENT_RESOURCE_ACCESS_ACTION)
	resourceAccessPath := b.parseOptionalResourceAccessPath(isRhsExpr, isInMatchGuard)
	resourceAccessMethodDot := b.parseOptionalResourceAccessMethodDot(isRhsExpr, isInMatchGuard)
	resourceAccessMethodName := build.TransientNode{}
	if resourceAccessMethodDot.IsPresent() {
		resourceAccessMethodName = b.builder.CreateSimpleNameReferenceNode(b.parseFunctionName())
	}
	resourceMethodCallArgList := b.parseOptionalResourceAccessActionArgList(isRhsExpr, isInMatchGuard)
	b.endContext()
	return b.builder.CreateClientResourceAccessActionNode(expression, rightArrow, slashToken,
		resourceAccessPath, resourceAccessMethodDot, resourceAccessMethodName, resourceMethodCallArgList)
}

func (b *ballerinaParser) parseOptionalResourceAccessPath(isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	resourceAccessPath := b.builder.EmptyList()
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN,
		cst.OPEN_BRACKET_TOKEN:
		resourceAccessPath = b.parseResourceAccessPath(isRhsExpr, isInMatchGuard)
	case cst.DOT_TOKEN,
		cst.OPEN_PAREN_TOKEN:
		break
	default:
		if b.isEndOfActionOrExpression(nextToken, isRhsExpr, isInMatchGuard) {
			break
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_RESOURCE_ACCESS_PATH)
		return b.parseOptionalResourceAccessPath(isRhsExpr, isInMatchGuard)
	}
	return resourceAccessPath
}

func (b *ballerinaParser) parseOptionalResourceAccessMethodDot(isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	dotToken := build.TransientNode{}
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.DOT_TOKEN:
		dotToken = b.consume()
	case cst.OPEN_PAREN_TOKEN:
		break
	default:
		if b.isEndOfActionOrExpression(nextToken, isRhsExpr, isInMatchGuard) {
			break
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_RESOURCE_ACCESS_METHOD)
		return b.parseOptionalResourceAccessMethodDot(isRhsExpr, isInMatchGuard)
	}
	return dotToken
}

func (b *ballerinaParser) parseOptionalResourceAccessActionArgList(isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	argList := build.TransientNode{}
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		argList = b.parseParenthesizedArgList()
	default:
		if b.isEndOfActionOrExpression(nextToken, isRhsExpr, isInMatchGuard) {
			break
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_RESOURCE_ACCESS_ACTION_ARG_LIST)
		return b.parseOptionalResourceAccessActionArgList(isRhsExpr, isInMatchGuard)
	}
	return argList
}

func (b *ballerinaParser) parseResourceAccessPath(isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	var pathSegmentList []build.TransientNode
	pathSegment := b.parseResourceAccessSegment()
	pathSegmentList = append(pathSegmentList, pathSegment)
	var leadingSlash build.TransientNode
	previousPathSegmentNode := pathSegment
	for !b.isEndOfResourceAccessPathSegments(b.peek(), isRhsExpr, isInMatchGuard) {
		leadingSlash = b.parseResourceAccessSegmentRhs(isRhsExpr, isInMatchGuard)
		if !leadingSlash.IsPresent() {
			break
		}
		pathSegment = b.parseResourceAccessSegment()
		if previousPathSegmentNode.Kind() == cst.RESOURCE_ACCESS_REST_SEGMENT {
			b.updateLastNodeInListWithInvalidNode(pathSegmentList, leadingSlash, nil)
			b.updateLastNodeInListWithInvalidNode(pathSegmentList, pathSegment,
				&common.RESOURCE_ACCESS_SEGMENT_IS_NOT_ALLOWED_AFTER_REST_SEGMENT)
		} else {
			pathSegmentList = append(pathSegmentList, leadingSlash)
			pathSegmentList = append(pathSegmentList, pathSegment)
			previousPathSegmentNode = pathSegment
		}
	}
	return b.builder.List(pathSegmentList)
}

func (b *ballerinaParser) parseResourceAccessSegment() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return b.consume()
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseComputedOrResourceAccessRestSegment(b.consume())
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RESOURCE_ACCESS_PATH_SEGMENT)
		return b.parseResourceAccessSegment()
	}
}

func (b *ballerinaParser) parseComputedOrResourceAccessRestSegment(openBracket build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		ellipsisToken := b.consume()
		expression := b.parseExpression()
		closeBracketToken := b.parseCloseBracket()
		return b.builder.CreateResourceAccessRestSegmentNode(openBracket, ellipsisToken,
			expression, closeBracketToken)
	default:
		if b.isValidExprStart(nextToken.Kind()) {
			expression := b.parseExpression()
			closeBracketToken := b.parseCloseBracket()
			return b.builder.CreateComputedResourceAccessSegmentNode(openBracket, expression,
				closeBracketToken)
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_COMPUTED_SEGMENT_OR_REST_SEGMENT)
		return b.parseComputedOrResourceAccessRestSegment(openBracket)
	}
}

func (b *ballerinaParser) parseResourceAccessSegmentRhs(isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN:
		return b.consume()
	default:
		if b.isEndOfResourceAccessPathSegments(nextToken, isRhsExpr, isInMatchGuard) {
			return build.TransientNode{}
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RESOURCE_ACCESS_SEGMENT_RHS)
		return b.parseResourceAccessSegmentRhs(isRhsExpr, isInMatchGuard)
	}
}

func (b *ballerinaParser) isEndOfResourceAccessPathSegments(nextToken build.TransientNode, isRhsExpr bool, isInMatchGuard bool) bool {
	switch nextToken.Kind() {
	case cst.DOT_TOKEN, cst.OPEN_PAREN_TOKEN:
		return true
	default:
		return b.isEndOfActionOrExpression(nextToken, isRhsExpr, isInMatchGuard)
	}
}

func (b *ballerinaParser) parseRemoteMethodCallOrClientResourceAccessOrAsyncSendAction(expression build.TransientNode, isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	rightArrow := b.parseRightArrow()
	return b.parseClientResourceAccessOrAsyncSendActionRhs(expression, rightArrow, isRhsExpr, isInMatchGuard)
}

func (b *ballerinaParser) parseClientResourceAccessOrAsyncSendActionRhs(expression build.TransientNode, rightArrow build.TransientNode, isRhsExpr bool, isInMatchGuard bool) build.TransientNode {
	var name build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.FUNCTION_KEYWORD:
		functionKeyword := b.consume()
		name = b.builder.CreateSimpleNameReferenceNode(functionKeyword)
		return b.parseAsyncSendAction(expression, rightArrow, name)
	case cst.CONTINUE_KEYWORD,
		cst.COMMIT_KEYWORD:
		name = b.getKeywordAsSimpleNameRef()
	case cst.SLASH_TOKEN:
		slashToken := b.consume()
		return b.parseClientResourceAccessAction(expression, rightArrow, slashToken, isRhsExpr, isInMatchGuard)
	default:
		if nextToken.Kind() == cst.IDENTIFIER_TOKEN {
			nextNextToken := b.getNextNextToken()
			if ((nextNextToken.Kind() == cst.OPEN_PAREN_TOKEN) || b.isEndOfActionOrExpression(nextNextToken, isRhsExpr, isInMatchGuard)) || nextToken.IsMissing() {
				name = b.builder.CreateSimpleNameReferenceNode(b.parseFunctionName())
				break
			}
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_REMOTE_OR_RESOURCE_CALL_OR_ASYNC_SEND_RHS)
		if solution.Action == actionKeep {
			name = b.builder.CreateSimpleNameReferenceNode(b.parseFunctionName())
			break
		}
		return b.parseClientResourceAccessOrAsyncSendActionRhs(expression, rightArrow, isRhsExpr, isInMatchGuard)
	}
	return b.parseRemoteCallOrAsyncSendEnd(expression, rightArrow, name)
}

func (b *ballerinaParser) parseRemoteCallOrAsyncSendEnd(expression build.TransientNode, rightArrow build.TransientNode, name build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		return b.parseRemoteMethodCallAction(expression, rightArrow, name)
	case cst.SEMICOLON_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.COMMA_TOKEN,
		cst.FROM_KEYWORD,
		cst.JOIN_KEYWORD,
		cst.ON_KEYWORD,
		cst.LET_KEYWORD,
		cst.WHERE_KEYWORD,
		cst.ORDER_KEYWORD,
		cst.LIMIT_KEYWORD,
		cst.SELECT_KEYWORD:
		return b.parseAsyncSendAction(expression, rightArrow, name)
	default:
		if isGroupOrCollectKeyword(b.builder, nextToken) {
			return b.parseAsyncSendAction(expression, rightArrow, name)
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_REMOTE_CALL_OR_ASYNC_SEND_END)
		return b.parseRemoteCallOrAsyncSendEnd(expression, rightArrow, name)
	}
}

func (b *ballerinaParser) parseAsyncSendAction(expression build.TransientNode, rightArrow build.TransientNode, peerWorker build.TransientNode) build.TransientNode {
	return b.builder.CreateAsyncSendActionNode(expression, rightArrow, peerWorker)
}

func (b *ballerinaParser) parseRemoteMethodCallAction(expression build.TransientNode, rightArrow build.TransientNode, name build.TransientNode) build.TransientNode {
	openParenToken := b.parseArgListOpenParenthesis()
	arguments := b.parseArgsList()
	closeParenToken := b.parseArgListCloseParenthesis()
	return b.builder.CreateRemoteMethodCallActionNode(expression, rightArrow, name, openParenToken, arguments,
		closeParenToken)
}

func (b *ballerinaParser) parseRightArrow() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.RIGHT_ARROW_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RIGHT_ARROW)
		return b.parseRightArrow()
	}
}

func (b *ballerinaParser) parseMapTypeDescriptor(mapKeyword build.TransientNode) build.TransientNode {
	typeParameter := b.parseTypeParameter()
	return b.builder.CreateMapTypeDescriptorNode(mapKeyword, typeParameter)
}

func (b *ballerinaParser) parseParameterizedTypeDescriptor(keywordToken build.TransientNode) build.TransientNode {
	var typeParamNode build.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.LT_TOKEN {
		typeParamNode = b.parseTypeParameter()
	} else {
		typeParamNode = build.TransientNode{}
	}
	parameterizedTypeDescKind := b.getParameterizedTypeDescKind(keywordToken)
	return b.builder.CreateParameterizedTypeDescriptorNode(parameterizedTypeDescKind, keywordToken,
		typeParamNode)
}

func (b *ballerinaParser) getParameterizedTypeDescKind(keywordToken build.TransientNode) cst.SyntaxKind {
	switch keywordToken.Kind() {
	case cst.TYPEDESC_KEYWORD:
		return cst.TYPEDESC_TYPE_DESC
	case cst.FUTURE_KEYWORD:
		return cst.FUTURE_TYPE_DESC
	case cst.XML_KEYWORD:
		return cst.XML_TYPE_DESC
	default:
		return cst.ERROR_TYPE_DESC
	}
}

func (b *ballerinaParser) parseGTToken() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.GT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_GT)
		return b.parseGTToken()
	}
}

func (b *ballerinaParser) parseLTToken() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_LT)
		return b.parseLTToken()
	}
}

func (b *ballerinaParser) parseNilLiteral() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NIL_LITERAL)
	openParenthesisToken := b.parseOpenParenthesis()
	closeParenthesisToken := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateNilLiteralNode(openParenthesisToken, closeParenthesisToken)
}

func (b *ballerinaParser) parseAnnotationDeclaration(metadata build.TransientNode, qualifier build.TransientNode, constKeyword build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOTATION_DECL)
	annotationKeyword := b.parseAnnotationKeyword()
	annotDecl := b.parseAnnotationDeclFromType(metadata, qualifier, constKeyword, annotationKeyword)
	b.endContext()
	return annotDecl
}

func (b *ballerinaParser) parseAnnotationKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ANNOTATION_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ANNOTATION_KEYWORD)
		return b.parseAnnotationKeyword()
	}
}

func (b *ballerinaParser) parseAnnotationDeclFromType(metadata build.TransientNode, qualifier build.TransientNode, constKeyword build.TransientNode, annotationKeyword build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return b.parseAnnotationDeclWithOptionalType(metadata, qualifier, constKeyword, annotationKeyword)
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			break
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANNOT_DECL_OPTIONAL_TYPE)
		return b.parseAnnotationDeclFromType(metadata, qualifier, constKeyword, annotationKeyword)
	}
	typeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANNOTATION_DECL)
	annotTag := b.parseAnnotationTag()
	return b.parseAnnotationDeclAttachPoints(metadata, qualifier, constKeyword, annotationKeyword, typeDesc,
		annotTag)
}

func (b *ballerinaParser) parseAnnotationTag() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANNOTATION_TAG)
		return b.parseAnnotationTag()
	}
}

func (b *ballerinaParser) parseAnnotationDeclWithOptionalType(metadata build.TransientNode, qualifier build.TransientNode, constKeyword build.TransientNode, annotationKeyword build.TransientNode) build.TransientNode {
	typeDescOrAnnotTag := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_ANNOT_DECL_OPTIONAL_TYPE)
	if typeDescOrAnnotTag.Kind() == cst.QUALIFIED_NAME_REFERENCE {
		annotTag := b.parseAnnotationTag()
		return b.parseAnnotationDeclAttachPoints(metadata, qualifier, constKeyword, annotationKeyword,
			typeDescOrAnnotTag, annotTag)
	}
	nextToken := b.peek()
	if (nextToken.Kind() == cst.IDENTIFIER_TOKEN) || b.isValidTypeContinuationToken(nextToken) {
		typeDesc := b.parseComplexTypeDescriptor(typeDescOrAnnotTag,
			common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANNOTATION_DECL, false)
		annotTag := b.parseAnnotationTag()
		return b.parseAnnotationDeclAttachPoints(metadata, qualifier, constKeyword, annotationKeyword, typeDesc,
			annotTag)
	}
	simplenameNode, ok := typeDescOrAnnotTag, cst.TypeOf(typeDescOrAnnotTag.Kind()) == cst.TypeSimpleNameReferenceNode
	if !ok {
		b.internalError("parseAnnotationDeclWithOptionalType: expected STSimpleNameReferenceNode")
		return build.TransientNode{}
	}
	annotTag := b.builder.SimpleNameReferenceName(simplenameNode)
	return b.parseAnnotationDeclRhs(metadata, qualifier, constKeyword, annotationKeyword, annotTag)
}

func (b *ballerinaParser) parseAnnotationDeclRhs(metadata build.TransientNode, qualifier build.TransientNode, constKeyword build.TransientNode, annotationKeyword build.TransientNode, typeDescOrAnnotTag build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	var typeDesc build.TransientNode
	var annotTag build.TransientNode
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		typeDesc = typeDescOrAnnotTag
		annotTag = b.parseAnnotationTag()
	case cst.SEMICOLON_TOKEN,
		cst.ON_KEYWORD:
		typeDesc = build.TransientNode{}
		annotTag = typeDescOrAnnotTag
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANNOT_DECL_RHS)
		return b.parseAnnotationDeclRhs(metadata, qualifier, constKeyword, annotationKeyword, typeDescOrAnnotTag)
	}
	return b.parseAnnotationDeclAttachPoints(metadata, qualifier, constKeyword, annotationKeyword, typeDesc,
		annotTag)
}

func (b *ballerinaParser) parseAnnotationDeclAttachPoints(metadata build.TransientNode, qualifier build.TransientNode, constKeyword build.TransientNode, annotationKeyword build.TransientNode, typeDesc build.TransientNode, annotTag build.TransientNode) build.TransientNode {
	var onKeyword build.TransientNode
	var attachPoints build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SEMICOLON_TOKEN:
		onKeyword = build.TransientNode{}
		attachPoints = b.builder.EmptyList()
	case cst.ON_KEYWORD:
		onKeyword = b.parseOnKeyword()
		attachPoints = b.parseAnnotationAttachPoints()
		onKeyword = b.cloneWithDiagnosticIfListEmpty(attachPoints, onKeyword,
			&common.ERROR_MISSING_ANNOTATION_ATTACH_POINT)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANNOT_OPTIONAL_ATTACH_POINTS)
		return b.parseAnnotationDeclAttachPoints(metadata, qualifier, constKeyword, annotationKeyword, typeDesc,
			annotTag)
	}
	semicolonToken := b.parseSemicolon()
	return b.builder.CreateAnnotationDeclarationNode(metadata, qualifier, constKeyword, annotationKeyword,
		typeDesc, annotTag, onKeyword, attachPoints, semicolonToken)
}

func (b *ballerinaParser) parseAnnotationAttachPoints() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOT_ATTACH_POINTS_LIST)
	var attachPoints []build.TransientNode
	nextToken := b.peek()
	if b.isEndAnnotAttachPointList(nextToken.Kind()) {
		b.endContext()
		return b.builder.EmptyList()
	}
	attachPoint := b.parseAnnotationAttachPoint()
	attachPoints = append(attachPoints, attachPoint)
	nextToken = b.peek()
	var leadingComma build.TransientNode
	for !b.isEndAnnotAttachPointList(nextToken.Kind()) {
		leadingComma = b.parseAttachPointEnd()
		if !leadingComma.IsPresent() {
			break
		}
		attachPoints = append(attachPoints, leadingComma)
		attachPoint = b.parseAnnotationAttachPoint()
		if !attachPoint.IsPresent() {
			missingAttachPointIdent := b.builder.MissingToken(cst.TYPE_KEYWORD)
			identList := b.builder.List([]build.TransientNode{missingAttachPointIdent})
			attachPoint = b.builder.CreateAnnotationAttachPointNode(build.TransientNode{}, identList)
			attachPoint = b.builder.AddDiagnostic(attachPoint, &common.ERROR_MISSING_ANNOTATION_ATTACH_POINT)
			attachPoints = append(attachPoints, attachPoint)
			break
		}
		attachPoints = append(attachPoints, attachPoint)
		nextToken = b.peek()
	}
	if (b.builder.LastToken(attachPoint).IsMissing() && (b.tokenReader.Peek().Kind() == cst.IDENTIFIER_TOKEN)) && (!b.hasTrailingNewLine(b.tokenReader.Head())) {
		nextNonVirtualToken := b.tokenReader.Read()
		b.updateLastNodeInListWithInvalidNode(attachPoints, nextNonVirtualToken,
			&common.ERROR_INVALID_TOKEN)
	}
	b.endContext()
	return b.builder.List(attachPoints)
}

func (b *ballerinaParser) parseAttachPointEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.SEMICOLON_TOKEN:
		return build.TransientNode{}
	case cst.COMMA_TOKEN:
		return b.consume()
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ATTACH_POINT_END)
		return b.parseAttachPointEnd()
	}
}

func (b *ballerinaParser) isEndAnnotAttachPointList(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.EOF_TOKEN, cst.SEMICOLON_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseAnnotationAttachPoint() build.TransientNode {
	switch b.peek().Kind() {
	case cst.EOF_TOKEN:
		return build.TransientNode{}
	case cst.ANNOTATION_KEYWORD,
		cst.EXTERNAL_KEYWORD,
		cst.VAR_KEYWORD,
		cst.CONST_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.WORKER_KEYWORD,
		cst.SOURCE_KEYWORD:
		sourceKeyword := b.parseSourceKeyword()
		return b.parseAttachPointIdent(sourceKeyword)
	case cst.OBJECT_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.PARAMETER_KEYWORD,
		cst.RETURN_KEYWORD,
		cst.SERVICE_KEYWORD,
		cst.FIELD_KEYWORD,
		cst.RECORD_KEYWORD,
		cst.CLASS_KEYWORD:
		sourceKeyword := build.TransientNode{}
		firstIdent := b.consume()
		return b.parseDualAttachPointIdent(sourceKeyword, firstIdent)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ATTACH_POINT)
		return b.parseAnnotationAttachPoint()
	}
}

func (b *ballerinaParser) parseSourceKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SOURCE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SOURCE_KEYWORD)
		return b.parseSourceKeyword()
	}
}

func (b *ballerinaParser) parseAttachPointIdent(sourceKeyword build.TransientNode) build.TransientNode {
	switch b.peek().Kind() {
	case cst.ANNOTATION_KEYWORD,
		cst.EXTERNAL_KEYWORD,
		cst.VAR_KEYWORD,
		cst.CONST_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.WORKER_KEYWORD:
		firstIdent := b.consume()
		identList := b.builder.List([]build.TransientNode{firstIdent})
		return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
	case cst.OBJECT_KEYWORD,
		cst.RESOURCE_KEYWORD,
		cst.RECORD_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.PARAMETER_KEYWORD,
		cst.RETURN_KEYWORD,
		cst.SERVICE_KEYWORD,
		cst.FIELD_KEYWORD,
		cst.CLASS_KEYWORD:
		firstIdent := b.consume()
		return b.parseDualAttachPointIdent(sourceKeyword, firstIdent)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ATTACH_POINT_IDENT)
		return b.parseAttachPointIdent(sourceKeyword)
	}
}

func (b *ballerinaParser) parseDualAttachPointIdent(sourceKeyword build.TransientNode, firstIdent build.TransientNode) build.TransientNode {
	var secondIdent build.TransientNode
	switch firstIdent.Kind() {
	case cst.OBJECT_KEYWORD:
		secondIdent = b.parseIdentAfterObjectIdent()
	case cst.RESOURCE_KEYWORD:
		secondIdent = b.parseFunctionIdent()
	case cst.RECORD_KEYWORD:
		secondIdent = b.parseFieldIdent()
	case cst.SERVICE_KEYWORD:
		return b.parseServiceAttachPoint(sourceKeyword, firstIdent)
	case cst.TYPE_KEYWORD, cst.FUNCTION_KEYWORD, cst.PARAMETER_KEYWORD,
		cst.RETURN_KEYWORD, cst.FIELD_KEYWORD, cst.CLASS_KEYWORD:
		fallthrough
	default:
		identList := b.builder.List([]build.TransientNode{firstIdent})
		return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
	}
	identList := b.builder.List([]build.TransientNode{firstIdent, secondIdent})
	return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
}

func (b *ballerinaParser) parseRemoteIdent() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.REMOTE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_REMOTE_IDENT)
		return b.parseRemoteIdent()
	}
}

func (b *ballerinaParser) parseServiceAttachPoint(sourceKeyword build.TransientNode, firstIdent build.TransientNode) build.TransientNode {
	var identList build.TransientNode
	token := b.peek()
	switch token.Kind() {
	case cst.REMOTE_KEYWORD:
		secondIdent := b.parseRemoteIdent()
		thirdIdent := b.parseFunctionIdent()
		identList = b.builder.List([]build.TransientNode{firstIdent, secondIdent, thirdIdent})
		return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
	case cst.COMMA_TOKEN,
		cst.SEMICOLON_TOKEN:
		identList = b.builder.List([]build.TransientNode{firstIdent})
		return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SERVICE_IDENT_RHS)
		return b.parseServiceAttachPoint(sourceKeyword, firstIdent)
	}
}

func (b *ballerinaParser) parseIdentAfterObjectIdent() build.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.FUNCTION_KEYWORD, cst.FIELD_KEYWORD:
		return b.consume()
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IDENT_AFTER_OBJECT_IDENT)
		return b.parseIdentAfterObjectIdent()
	}
}

func (b *ballerinaParser) parseFunctionIdent() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FUNCTION_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNCTION_IDENT)
		return b.parseFunctionIdent()
	}
}

func (b *ballerinaParser) parseFieldIdent() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FIELD_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FIELD_IDENT)
		return b.parseFieldIdent()
	}
}

func (b *ballerinaParser) parseXMLNamespaceDeclaration(isModuleVar bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_XML_NAMESPACE_DECLARATION)
	xmlnsKeyword := b.parseXMLNSKeyword()
	namespaceUri := b.parseSimpleConstExpr()
	for !b.isValidXMLNameSpaceURI(namespaceUri) {
		xmlnsKeyword = b.builder.WithTrailingSkipped(xmlnsKeyword, namespaceUri,
			&common.ERROR_INVALID_XML_NAMESPACE_URI)
		namespaceUri = b.parseSimpleConstExpr()
	}
	xmlnsDecl := b.parseXMLDeclRhs(xmlnsKeyword, namespaceUri, isModuleVar)
	b.endContext()
	return xmlnsDecl
}

func (b *ballerinaParser) parseXMLNSKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.XMLNS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_XMLNS_KEYWORD)
		return b.parseXMLNSKeyword()
	}
}

func (b *ballerinaParser) isValidXMLNameSpaceURI(expr build.TransientNode) bool {
	switch expr.Kind() {
	case cst.STRING_LITERAL, cst.QUALIFIED_NAME_REFERENCE, cst.SIMPLE_NAME_REFERENCE:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseSimpleConstExpr() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CONSTANT_EXPRESSION)
	expr := b.parseSimpleConstExprInternal()
	b.endContext()
	return expr
}

func (b *ballerinaParser) parseSimpleConstExprInternal() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.STRING_LITERAL_TOKEN,
		cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.NULL_KEYWORD:
		return b.parseBasicLiteral()
	case cst.PLUS_TOKEN, cst.MINUS_TOKEN:
		return b.parseSignedIntOrFloat()
	case cst.OPEN_PAREN_TOKEN:
		return b.parseNilLiteral()
	default:
		if b.isPredeclaredIdentifier(nextToken.Kind()) {
			return b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_CONSTANT_EXPRESSION_START)
		return b.parseSimpleConstExprInternal()
	}
}

func (b *ballerinaParser) parseXMLDeclRhs(xmlnsKeyword build.TransientNode, namespaceUri build.TransientNode, isModuleVar bool) build.TransientNode {
	asKeyword := build.TransientNode{}
	namespacePrefix := build.TransientNode{}
	switch b.peek().Kind() {
	case cst.AS_KEYWORD:
		asKeyword = b.parseAsKeyword()
		namespacePrefix = b.parseNamespacePrefix()
	case cst.SEMICOLON_TOKEN:
		break
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_XML_NAMESPACE_PREFIX_DECL)
		return b.parseXMLDeclRhs(xmlnsKeyword, namespaceUri, isModuleVar)
	}
	semicolon := b.parseSemicolon()
	if isModuleVar {
		return b.builder.CreateModuleXMLNamespaceDeclarationNode(xmlnsKeyword, namespaceUri, asKeyword,
			namespacePrefix, semicolon)
	}
	return b.builder.CreateXMLNamespaceDeclarationNode(xmlnsKeyword, namespaceUri, asKeyword, namespacePrefix,
		semicolon)
}

func (b *ballerinaParser) parseNamespacePrefix() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_NAMESPACE_PREFIX)
		return b.parseNamespacePrefix()
	}
}

func (b *ballerinaParser) parseNamedWorkerDeclaration(annots build.TransientNode, qualifiers []build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NAMED_WORKER_DECL)
	transactionalKeyword := b.getTransactionalKeyword(qualifiers)
	workerKeyword := b.parseWorkerKeyword()
	workerName := b.parseWorkerName()
	returnTypeDesc := b.parseReturnTypeDescriptor()
	workerBody := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateNamedWorkerDeclarationNode(annots, transactionalKeyword, workerKeyword, workerName,
		returnTypeDesc, workerBody, onFailClause)
}

func (b *ballerinaParser) getTransactionalKeyword(qualifierList []build.TransientNode) build.TransientNode {
	var validatedList []build.TransientNode
	i := 0
	for ; i < len(qualifierList); i++ {
		qualifier := qualifierList[i]
		nextIndex := (i + 1)
		if b.isSyntaxKindInList(validatedList, qualifier.Kind()) {
			if !qualifier.IsToken() {
				b.internalError("expected STToken")
				return build.TransientNode{}
			}
			b.updateLastNodeInListWithInvalidNode(validatedList, qualifier,
				&common.ERROR_DUPLICATE_QUALIFIER)
		} else if qualifier.Kind() == cst.TRANSACTIONAL_KEYWORD {
			validatedList = append(validatedList, qualifier)
		} else if len(qualifierList) == nextIndex {
			b.addInvalidNodeToNextToken(qualifier, &common.ERROR_QUALIFIER_NOT_ALLOWED)
		} else {
			b.updateANodeInListWithLeadingInvalidNode(qualifierList, nextIndex, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		}
	}
	var transactionalKeyword build.TransientNode
	if len(validatedList) == 0 {
		transactionalKeyword = build.TransientNode{}
	} else {
		transactionalKeyword = validatedList[0]
	}
	return transactionalKeyword
}

func (b *ballerinaParser) parseReturnTypeDescriptor() build.TransientNode {
	token := b.peek()
	if token.Kind() != cst.RETURNS_KEYWORD {
		return build.TransientNode{}
	}
	returnsKeyword := b.consume()
	annot := b.parseOptionalAnnotations()
	ty := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RETURN_TYPE_DESC)
	return b.builder.CreateReturnTypeDescriptorNode(returnsKeyword, annot, ty)
}

func (b *ballerinaParser) parseWorkerKeyword() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.WORKER_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WORKER_KEYWORD)
		return b.parseWorkerKeyword()
	}
}

func (b *ballerinaParser) parseWorkerName() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WORKER_NAME)
		return b.parseWorkerName()
	}
}

func (b *ballerinaParser) parseLockStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LOCK_STMT)
	lockKeyword := b.parseLockKeyword()
	blockStatement := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateLockStatementNode(lockKeyword, blockStatement, onFailClause)
}

func (b *ballerinaParser) parseLockKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LOCK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LOCK_KEYWORD)
		return b.parseLockKeyword()
	}
}

func (b *ballerinaParser) parseUnionTypeDescriptor(leftTypeDesc build.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool) build.TransientNode {
	pipeToken := b.consume()
	rightTypeDesc := b.parseTypeDescriptorInner(nil, context, isTypedBindingPattern, false,
		typePrecedenceUnion)
	return b.mergeTypesWithUnion(leftTypeDesc, pipeToken, rightTypeDesc)
}

func (b *ballerinaParser) createUnionTypeDesc(leftTypeDesc build.TransientNode, pipeToken build.TransientNode, rightTypeDesc build.TransientNode) build.TransientNode {
	leftTypeDesc = b.validateForUsageOfVar(leftTypeDesc)
	rightTypeDesc = b.validateForUsageOfVar(rightTypeDesc)
	return b.builder.CreateUnionTypeDescriptorNode(leftTypeDesc, pipeToken, rightTypeDesc)
}

func (b *ballerinaParser) parsePipeToken() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.PIPE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_PIPE)
		return b.parsePipeToken()
	}
}

func (b *ballerinaParser) isTypeStartingToken(nodeKind cst.SyntaxKind) bool {
	return isTypeStartingToken(nodeKind, b.getNextNextToken())
}

func (b *ballerinaParser) isSimpleTypeInExpression(nodeKind cst.SyntaxKind) bool {
	switch nodeKind {
	case cst.VAR_KEYWORD, cst.READONLY_KEYWORD:
		return false
	default:
		return isSimpleType(nodeKind)
	}
}

func (b *ballerinaParser) isQualifiedIdentifierPredeclaredPrefix(nodeKind cst.SyntaxKind) bool {
	return (isPredeclaredPrefix(nodeKind) && (b.getNextNextToken().Kind() == cst.COLON_TOKEN))
}

func (b *ballerinaParser) parseForkKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FORK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FORK_KEYWORD)
		return b.parseForkKeyword()
	}
}

func (b *ballerinaParser) parseForkStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FORK_STMT)
	forkKeyword := b.parseForkKeyword()
	openBrace := b.parseOpenBrace()
	var workers []build.TransientNode
	for !b.isEndOfStatements() {
		stmt := b.parseStatement()
		if !stmt.IsPresent() {
			break
		}
		if b.validateStatement(stmt) {
			continue
		}
		switch stmt.Kind() {
		case cst.NAMED_WORKER_DECLARATION:
			workers = append(workers, stmt)
		default:
			if len(workers) == 0 {
				openBrace = b.builder.WithTrailingSkipped(openBrace, stmt,
					&common.ERROR_ONLY_NAMED_WORKERS_ALLOWED_HERE)
			} else {
				b.updateLastNodeInListWithInvalidNode(workers, stmt,
					&common.ERROR_ONLY_NAMED_WORKERS_ALLOWED_HERE)
			}
		}
	}
	namedWorkerDeclarations := b.builder.List(workers)
	closeBrace := b.parseCloseBrace()
	b.endContext()
	forkStmt := b.builder.CreateForkStatementNode(forkKeyword, openBrace, namedWorkerDeclarations, closeBrace)
	if b.isNodeListEmpty(namedWorkerDeclarations) {
		return b.builder.AddDiagnostic(forkStmt, &common.ERROR_MISSING_NAMED_WORKER_DECLARATION_IN_FORK_STMT)
	}
	return forkStmt
}

func (b *ballerinaParser) parseTrapExpression(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	trapKeyword := b.parseTrapKeyword()
	expr := b.parseExpressionWithConditional(operatorPrecedenceTrap, isRhsExpr, allowActions, isInConditionalExpr)
	if b.isAction(expr) {
		return b.builder.CreateTrapExpressionNode(cst.TRAP_ACTION, trapKeyword, expr)
	}
	return b.builder.CreateTrapExpressionNode(cst.TRAP_EXPRESSION, trapKeyword, expr)
}

func (b *ballerinaParser) parseTrapKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TRAP_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TRAP_KEYWORD)
		return b.parseTrapKeyword()
	}
}

func (b *ballerinaParser) parseListConstructorExpr() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LIST_CONSTRUCTOR)
	openBracket := b.parseOpenBracket()
	listMembers := b.parseListMembers()
	closeBracket := b.parseCloseBracket()
	b.endContext()
	return b.builder.CreateListConstructorExpressionNode(openBracket, listMembers, closeBracket)
}

func (b *ballerinaParser) parseListMembers() build.TransientNode {
	return b.parseSeparatedFieldList(b.isEndOfListConstructor, b.parseListMember, b.parseListConstructorMemberEnd)
}

func (b *ballerinaParser) parseListMembersInner(listMembers []build.TransientNode) build.TransientNode {
	var listConstructorMemberEnd build.TransientNode
	for !b.isEndOfListConstructor(b.peek().Kind()) {
		listConstructorMemberEnd = b.parseListConstructorMemberEnd()
		if !listConstructorMemberEnd.IsPresent() {
			break
		}
		listMembers = append(listMembers, listConstructorMemberEnd)
		listMember := b.parseListMember()
		listMembers = append(listMembers, listMember)
	}
	return b.builder.List(listMembers)
}

func (b *ballerinaParser) parseListMember() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.ELLIPSIS_TOKEN {
		return b.parseSpreadMember()
	} else {
		return b.parseExpression()
	}
}

func (b *ballerinaParser) parseSpreadMember() build.TransientNode {
	ellipsis := b.parseEllipsis()
	expr := b.parseExpression()
	return b.builder.CreateSpreadMemberNode(ellipsis, expr)
}

func (b *ballerinaParser) isEndOfListConstructor(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACKET_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseListConstructorMemberEnd() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_LIST_CONSTRUCTOR_MEMBER_END)
		return b.parseListConstructorMemberEnd()
	}
}

func (b *ballerinaParser) parseForEachStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FOREACH_STMT)
	forEachKeyword := b.parseForEachKeyword()
	typedBindingPattern := b.parseTypedBindingPatternWithContext(common.PARSER_RULE_CONTEXT_FOREACH_STMT)
	inKeyword := b.parseInKeyword()
	actionOrExpr := b.parseActionOrExpression()
	blockStatement := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateForEachStatementNode(forEachKeyword, typedBindingPattern, inKeyword, actionOrExpr,
		blockStatement, onFailClause)
}

func (b *ballerinaParser) parseForEachKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FOREACH_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FOREACH_KEYWORD)
		return b.parseForEachKeyword()
	}
}

func (b *ballerinaParser) parseInKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IN_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IN_KEYWORD)
		return b.parseInKeyword()
	}
}

func (b *ballerinaParser) parseTypeCastExpr(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TYPE_CAST)
	ltToken := b.parseLTToken()
	return b.parseTypeCastExprInner(ltToken, isRhsExpr, allowActions, isInConditionalExpr)
}

func (b *ballerinaParser) parseTypeCastExprInner(ltToken build.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) build.TransientNode {
	typeCastParam := b.parseTypeCastParam()
	gtToken := b.parseGTToken()
	b.endContext()
	expression := b.parseExpressionWithConditional(operatorPrecedenceExpressionAction, isRhsExpr, allowActions, isInConditionalExpr)
	return b.builder.CreateTypeCastExpressionNode(ltToken, typeCastParam, gtToken, expression)
}

func (b *ballerinaParser) parseTypeCastParam() build.TransientNode {
	var annot build.TransientNode
	var ty build.TransientNode
	token := b.peek()
	switch token.Kind() {
	case cst.AT_TOKEN:
		annot = b.parseOptionalAnnotations()
		token = b.peek()
		if b.isTypeStartingToken(token.Kind()) {
			ty = b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANGLE_BRACKETS)
		} else {
			ty = build.TransientNode{}
		}
	default:
		annot = build.TransientNode{}
		ty = b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANGLE_BRACKETS)
	}
	return b.builder.CreateTypeCastParamNode(b.getAnnotations(annot), ty)
}

func (b *ballerinaParser) parseTableConstructorExprRhs(tableKeyword build.TransientNode, keySpecifier build.TransientNode) build.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR)
	openBracket := b.parseOpenBracket()
	rowList := b.parseRowList()
	closeBracket := b.parseCloseBracket()
	return b.builder.CreateTableConstructorExpressionNode(tableKeyword, keySpecifier, openBracket, rowList,
		closeBracket)
}

func (b *ballerinaParser) parseTableKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TABLE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TABLE_KEYWORD)
		return b.parseTableKeyword()
	}
}

func (b *ballerinaParser) parseRowList() build.TransientNode {
	return b.parseSeparatedFieldList(b.isEndOfTableRowList, b.parseMappingConstructorExpr, b.parseTableRowEnd)
}

func (b *ballerinaParser) isEndOfTableRowList(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACKET_TOKEN:
		return true
	case cst.COMMA_TOKEN, cst.OPEN_BRACE_TOKEN:
		return false
	default:
		return b.isEndOfMappingConstructor(tokenKind)
	}
}

func (b *ballerinaParser) parseTableRowEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN, cst.EOF_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TABLE_ROW_END)
		return b.parseTableRowEnd()
	}
}

func (b *ballerinaParser) parseKeySpecifier() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_KEY_SPECIFIER)
	keyKeyword := b.parseKeyKeyword()
	openParen := b.parseOpenParenthesis()
	fieldNames := b.parseFieldNames()
	closeParen := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateKeySpecifierNode(keyKeyword, openParen, fieldNames, closeParen)
}

func (b *ballerinaParser) parseKeyKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.KEY_KEYWORD {
		return b.consume()
	}
	if isKeyKeyword(b.builder, token) {
		return b.getKeyKeyword(b.consume())
	}
	b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_KEY_KEYWORD)
	return b.parseKeyKeyword()
}

func (b *ballerinaParser) getKeyKeyword(token build.TransientNode) build.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.KEY_KEYWORD))
}

func (b *ballerinaParser) getUnderscoreKeyword(token build.TransientNode) build.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.UNDERSCORE_KEYWORD))
}

func (b *ballerinaParser) parseNaturalKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.NATURAL_KEYWORD {
		return b.consume()
	}
	if b.isNaturalKeyword(token) {
		return b.getNaturalKeyword(b.consume())
	}
	b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_NATURAL_KEYWORD)
	return b.parseNaturalKeyword()
}

func (b *ballerinaParser) isNaturalKeyword(node build.TransientNode) bool {
	token, isToken := node, node.IsToken()
	if isToken {
		return isNaturalKeyword(b.builder, token)
	}
	if node.Kind() != cst.SIMPLE_NAME_REFERENCE {
		return false
	}
	simpleNameNode, ok := node, cst.TypeOf(node.Kind()) == cst.TypeSimpleNameReferenceNode
	if !ok {
		b.internalError("isNaturalKeyword: expected STSimpleNameReferenceNode")
		return false
	}
	nameToken, ok := b.builder.SimpleNameReferenceName(simpleNameNode), b.builder.SimpleNameReferenceName(simpleNameNode).IsToken()
	if !ok {
		b.internalError("isNaturalKeyword: expected STToken")
		return false
	}
	return isNaturalKeyword(b.builder, nameToken)
}

func (b *ballerinaParser) getNaturalKeyword(token build.TransientNode) build.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.NATURAL_KEYWORD))
}

func (b *ballerinaParser) parseFieldNames() build.TransientNode {
	nextToken := b.peek()
	if b.isEndOfFieldNamesList(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	fieldNames := b.builder.Scratch()
	fieldName := b.parseVariableName()
	fieldNames = append(fieldNames, fieldName)
	nextToken = b.peek()
	var leadingComma build.TransientNode
	for !b.isEndOfFieldNamesList(nextToken.Kind()) {
		leadingComma = b.parseComma()
		fieldNames = append(fieldNames, leadingComma)
		fieldName = b.parseVariableName()
		fieldNames = append(fieldNames, fieldName)
		nextToken = b.peek()
	}
	fieldNamesList := b.builder.List(fieldNames)
	b.builder.Release(fieldNames)
	return fieldNamesList
}

func (b *ballerinaParser) isEndOfFieldNamesList(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.COMMA_TOKEN, cst.IDENTIFIER_TOKEN:
		return false
	default:
		return true
	}
}

func (b *ballerinaParser) parseErrorKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ERROR_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ERROR_KEYWORD)
		return b.parseErrorKeyword()
	}
}

func (b *ballerinaParser) parseStreamTypeDescriptor(streamKeywordToken build.TransientNode) build.TransientNode {
	var streamTypeParamsNode build.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.LT_TOKEN {
		streamTypeParamsNode = b.parseStreamTypeParamsNode()
	} else {
		streamTypeParamsNode = build.TransientNode{}
	}
	return b.builder.CreateStreamTypeDescriptorNode(streamKeywordToken, streamTypeParamsNode)
}

func (b *ballerinaParser) parseStreamTypeParamsNode() build.TransientNode {
	ltToken := b.parseLTToken()
	b.startContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_STREAM_TYPE_DESC)
	leftTypeDescNode := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_STREAM_TYPE_DESC)
	streamTypedesc := b.parseStreamTypeParamsNodeInner(ltToken, leftTypeDescNode)
	b.endContext()
	return streamTypedesc
}

func (b *ballerinaParser) parseStreamTypeParamsNodeInner(ltToken build.TransientNode, leftTypeDescNode build.TransientNode) build.TransientNode {
	var commaToken build.TransientNode
	var rightTypeDescNode build.TransientNode
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		commaToken = b.parseComma()
		rightTypeDescNode = b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_STREAM_TYPE_DESC)
	case cst.GT_TOKEN:
		commaToken = build.TransientNode{}
		rightTypeDescNode = build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_STREAM_TYPE_FIRST_PARAM_RHS)
		return b.parseStreamTypeParamsNodeInner(ltToken, leftTypeDescNode)
	}
	gtToken := b.parseGTToken()
	return b.builder.CreateStreamTypeParamsNode(ltToken, leftTypeDescNode, commaToken, rightTypeDescNode,
		gtToken)
}

func (b *ballerinaParser) parseLetExpression(isRhsExpr bool, isInConditionalExpr bool) build.TransientNode {
	letKeyword := b.parseLetKeyword()
	letVarDeclarations := b.parseLetVarDeclarations(common.PARSER_RULE_CONTEXT_LET_EXPR_LET_VAR_DECL, isRhsExpr, false)
	inKeyword := b.parseInKeyword()
	letKeyword = b.cloneWithDiagnosticIfListEmpty(letVarDeclarations, letKeyword,
		&common.ERROR_MISSING_LET_VARIABLE_DECLARATION)
	expression := b.parseExpressionWithConditional(operatorPrecedenceRemoteCallAction, isRhsExpr, false,
		isInConditionalExpr)
	return b.builder.CreateLetExpressionNode(letKeyword, letVarDeclarations, inKeyword, expression)
}

func (b *ballerinaParser) parseLetKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LET_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LET_KEYWORD)
		return b.parseLetKeyword()
	}
}

func (b *ballerinaParser) parseLetVarDeclarations(context common.ParserRuleContext, isRhsExpr bool, allowActions bool) build.TransientNode {
	b.startContext(context)
	varDecls := b.builder.Scratch()
	nextToken := b.peek()
	if isEndOfLetVarDeclarations(b.builder, nextToken, b.getNextNextToken()) {
		b.endContext()
		return b.builder.EmptyList()
	}
	varDec := b.parseLetVarDecl(context, isRhsExpr, allowActions)
	varDecls = append(varDecls, varDec)
	nextToken = b.peek()
	var leadingComma build.TransientNode
	for !isEndOfLetVarDeclarations(b.builder, nextToken, b.getNextNextToken()) {
		leadingComma = b.parseComma()
		varDecls = append(varDecls, leadingComma)
		varDec = b.parseLetVarDecl(context, isRhsExpr, allowActions)
		varDecls = append(varDecls, varDec)
		nextToken = b.peek()
	}
	b.endContext()
	varDeclsList := b.builder.List(varDecls)
	b.builder.Release(varDecls)
	return varDeclsList
}

func (b *ballerinaParser) parseLetVarDecl(context common.ParserRuleContext, isRhsExpr bool, allowActions bool) build.TransientNode {
	annot := b.parseOptionalAnnotations()
	typedBindingPattern := b.parseTypedBindingPatternWithContext(common.PARSER_RULE_CONTEXT_LET_EXPR_LET_VAR_DECL)
	assign := b.parseAssignOp()
	var expression build.TransientNode
	if context == common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL {
		expression = b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, allowActions)
	} else {
		expression = b.parseExpressionWithPrecedence(operatorPrecedenceAnonFuncOrLet, isRhsExpr, false)
	}
	return b.builder.CreateLetVariableDeclarationNode(annot, typedBindingPattern, assign, expression)
}

func (b *ballerinaParser) parseTemplateExpression() build.TransientNode {
	ty := build.TransientNode{}
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	content := b.parseTemplateContent()
	endingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	return b.builder.CreateTemplateExpressionNode(cst.RAW_TEMPLATE_EXPRESSION, ty, startingBackTick,
		content, endingBackTick)
}

func (b *ballerinaParser) parseTemplateContent() build.TransientNode {
	items := b.builder.Scratch()
	nextToken := b.peek()
	for !b.isEndOfBacktickContent(nextToken.Kind()) {
		contentItem := b.parseTemplateItem()
		items = append(items, contentItem)
		nextToken = b.peek()
	}
	itemsList := b.builder.List(items)
	b.builder.Release(items)
	return itemsList
}

func (b *ballerinaParser) isEndOfBacktickContent(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.EOF_TOKEN, cst.BACKTICK_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseTemplateItem() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.INTERPOLATION_START_TOKEN {
		return b.parseInterpolation()
	}
	if nextToken.Kind() != cst.TEMPLATE_STRING {
		nextToken = b.consume()
		return b.builder.WithoutDiagnostics(b.builder.Rekind(nextToken, cst.TEMPLATE_STRING))
	}
	return b.consume()
}

func (b *ballerinaParser) parseStringTemplateExpression() build.TransientNode {
	ty := b.parseStringKeyword()
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	content := b.parseTemplateContent()
	endingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_END)
	return b.builder.CreateTemplateExpressionNode(cst.STRING_TEMPLATE_EXPRESSION, ty, startingBackTick,
		content, endingBackTick)
}

func (b *ballerinaParser) parseStringKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.STRING_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_STRING_KEYWORD)
		return b.parseStringKeyword()
	}
}

func (b *ballerinaParser) parseXMLTemplateExpression() build.TransientNode {
	xmlKeyword := b.parseXMLKeyword()
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	if startingBackTick.IsMissing() {
		return b.createMissingTemplateExpressionNode(xmlKeyword, cst.XML_TEMPLATE_EXPRESSION)
	}
	content := b.parseTemplateContentAsXML()
	endingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_END)
	return b.builder.CreateTemplateExpressionNode(cst.XML_TEMPLATE_EXPRESSION, xmlKeyword,
		startingBackTick, content, endingBackTick)
}

func (b *ballerinaParser) parseXMLKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.XML_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_XML_KEYWORD)
		return b.parseXMLKeyword()
	}
}

func (b *ballerinaParser) parseTemplateContentAsXML() build.TransientNode {
	expressions := b.builder.Scratch()
	var xmlStringBuilder strings.Builder
	var segments []offsetSegment
	nextToken := b.peek()
	for !b.isEndOfBacktickContent(nextToken.Kind()) {
		contentItem := b.parseTemplateItem()
		segments = appendXMLSegment(segments, xmlStringBuilder.Len(), b.builder.TextRange(contentItem))
		if contentItem.Kind() == cst.TEMPLATE_STRING {
			contentToken, ok := contentItem, contentItem.IsToken()
			if !ok {
				b.internalError("parseTemplateContentAsXML: expected STToken")
				return build.TransientNode{}
			}
			xmlStringBuilder.WriteString(b.builder.Text(contentToken))
		} else {
			xmlStringBuilder.WriteString("${}")
			expressions = append(expressions, contentItem) //nolint:staticcheck // TODO
		}
		nextToken = b.peek()
	}
	if b.xmlParser == nil {
		xl := newXMLLexer(b.tokenReader.ctx, b.tokenReader.fileName, b.builder)
		b.xmlLexer = xl
		b.xmlParser = newXMLParser(createTokenReader(b.tokenReader.ctx, b.tokenReader.fileName, xl, b.builder))
	}
	b.xmlLexer.reset(text.CharReaderFromText(xmlStringBuilder.String()), offsetMap{segments: segments})
	b.xmlParser.reset(expressions)
	content := b.xmlParser.Parse()
	b.builder.Release(expressions)
	return content
}

// appendXMLSegment appends the segment of an XML template item that starts at offset reader of
// the XML string the template's content is read from and covers the source range r. An
// interpolation, read as a placeholder, may cover no source byte or fewer bytes than the
// placeholder; its segment starts no earlier than the previous one ends, so that offsets stay
// ordered, and its offsets stay within its range.
func appendXMLSegment(segments []offsetSegment, reader int, r cst.TextRange) []offsetSegment {
	source := r.StartOffset
	if n := len(segments); n > 0 {
		source = max(source, segments[n-1].end)
	}
	return append(segments, offsetSegment{reader: reader, source: source, end: max(source, r.EndOffset)})
}

func (b *ballerinaParser) parseRegExpTemplateExpression() build.TransientNode {
	reKeyword := b.consume()
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	if startingBackTick.IsMissing() {
		return b.createMissingTemplateExpressionNode(reKeyword, cst.REGEX_TEMPLATE_EXPRESSION)
	}
	content := b.parseTemplateContentAsRegExp()
	endingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_END)
	return b.builder.CreateTemplateExpressionNode(cst.REGEX_TEMPLATE_EXPRESSION, reKeyword,
		startingBackTick, content, endingBackTick)
}

func (b *ballerinaParser) createMissingTemplateExpressionNode(reKeyword build.TransientNode, kind cst.SyntaxKind) build.TransientNode {
	startingBackTick := b.builder.MissingToken(cst.BACKTICK_TOKEN)
	endingBackTick := b.builder.MissingToken(cst.BACKTICK_TOKEN)
	content := b.builder.EmptyList()
	templateExpr := b.builder.CreateTemplateExpressionNode(kind, reKeyword, startingBackTick, content, endingBackTick)
	templateExpr = b.builder.AddDiagnostic(templateExpr, &common.ERROR_MISSING_BACKTICK_STRING)
	return templateExpr
}

//nolint:unparam // regexp templates are unimplemented: the absent result stands for their content
func (b *ballerinaParser) parseTemplateContentAsRegExp() build.TransientNode {
	b.tokenReader.StartMode(parserModeRegexp)
	b.unimplemented("Regexp parser not implemented")
	return build.TransientNode{}
}

func (b *ballerinaParser) parseInterpolation() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_INTERPOLATION)
	interpolStart := b.parseInterpolationStart()
	expr := b.parseExpression()
	for !b.isEndOfInterpolation() {
		nextToken := b.consume()
		expr = b.builder.WithTrailingSkipped(expr, nextToken,
			&common.ERROR_INVALID_TOKEN)
	}
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateInterpolationNode(interpolStart, expr, closeBrace)
}

func (b *ballerinaParser) isEndOfInterpolation() bool {
	nextTokenKind := b.peek().Kind()
	switch nextTokenKind {
	case cst.EOF_TOKEN, cst.BACKTICK_TOKEN:
		return true
	default:
		currentLexerMode := b.tokenReader.GetCurrentMode()
		return (((nextTokenKind == cst.CLOSE_BRACE_TOKEN) && (currentLexerMode != parserModeInterpolation)) && (currentLexerMode != parserModeInterpolationBracedContent))
	}
}

func (b *ballerinaParser) parseInterpolationStart() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.INTERPOLATION_START_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_INTERPOLATION_START_TOKEN)
		return b.parseInterpolationStart()
	}
}

func (b *ballerinaParser) parseBacktickToken(ctx common.ParserRuleContext) build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BACKTICK_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, ctx)
		return b.parseBacktickToken(ctx)
	}
}

func (b *ballerinaParser) parseTableTypeDescriptor(tableKeywordToken build.TransientNode) build.TransientNode {
	rowTypeParameterNode := b.parseRowTypeParameter()
	var keyConstraintNode build.TransientNode
	nextToken := b.peek()
	if isKeyKeyword(b.builder, nextToken) {
		keyKeywordToken := b.getKeyKeyword(b.consume())
		keyConstraintNode = b.parseKeyConstraint(keyKeywordToken)
	} else {
		keyConstraintNode = build.TransientNode{}
	}
	return b.builder.CreateTableTypeDescriptorNode(tableKeywordToken, rowTypeParameterNode, keyConstraintNode)
}

func (b *ballerinaParser) parseRowTypeParameter() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ROW_TYPE_PARAM)
	rowTypeParameterNode := b.parseTypeParameter()
	b.endContext()
	return rowTypeParameterNode
}

func (b *ballerinaParser) parseTypeParameter() build.TransientNode {
	ltToken := b.parseLTToken()
	typeNode := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANGLE_BRACKETS)
	gtToken := b.parseGTToken()
	return b.builder.CreateTypeParameterNode(ltToken, typeNode, gtToken)
}

func (b *ballerinaParser) parseKeyConstraint(keyKeywordToken build.TransientNode) build.TransientNode {
	switch b.peek().Kind() {
	case cst.OPEN_PAREN_TOKEN:
		return b.parseKeySpecifierWithKeyKeywordToken(keyKeywordToken)
	case cst.LT_TOKEN:
		return b.parseKeyTypeConstraint(keyKeywordToken)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_KEY_CONSTRAINTS_RHS)
		return b.parseKeyConstraint(keyKeywordToken)
	}
}

func (b *ballerinaParser) parseKeySpecifierWithKeyKeywordToken(keyKeywordToken build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_KEY_SPECIFIER)
	openParenToken := b.parseOpenParenthesis()
	fieldNamesNode := b.parseFieldNames()
	closeParenToken := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateKeySpecifierNode(keyKeywordToken, openParenToken, fieldNamesNode, closeParenToken)
}

func (b *ballerinaParser) parseKeyTypeConstraint(keyKeywordToken build.TransientNode) build.TransientNode {
	typeParameterNode := b.parseTypeParameter()
	return b.builder.CreateKeyTypeConstraintNode(keyKeywordToken, typeParameterNode)
}

func (b *ballerinaParser) parseFunctionTypeDesc(qualifiers []build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_TYPE_DESC)
	functionKeyword := b.parseFunctionKeyword()
	hasFuncSignature := false
	signature := build.TransientNode{}
	if (b.peek().Kind() == cst.OPEN_PAREN_TOKEN) || b.isSyntaxKindInList(qualifiers, cst.TRANSACTIONAL_KEYWORD) {
		signature = b.parseFuncSignature(true)
		hasFuncSignature = true
	}
	nodes := b.createFuncTypeQualNodeList(qualifiers, functionKeyword, hasFuncSignature)
	qualifierList := nodes[0]
	functionKeyword = nodes[1]
	b.endContext()
	return b.builder.CreateFunctionTypeDescriptorNode(qualifierList, functionKeyword, signature)
}

func (b *ballerinaParser) getLastNodeInList(nodeList []build.TransientNode) build.TransientNode {
	return nodeList[len(nodeList)-1]
}

func (b *ballerinaParser) createFuncTypeQualNodeList(qualifierList []build.TransientNode, functionKeyword build.TransientNode, hasFuncSignature bool) []build.TransientNode {
	var validatedList []build.TransientNode
	i := 0
	for ; i < len(qualifierList); i++ {
		qualifier := qualifierList[i]
		nextIndex := (i + 1)
		if b.isSyntaxKindInList(validatedList, qualifier.Kind()) {
			if !qualifier.IsToken() {
				b.internalError("createFuncTypeQualNodeList: expected STToken")
				return nil
			}
			b.updateLastNodeInListWithInvalidNode(validatedList, qualifier,
				&common.ERROR_DUPLICATE_QUALIFIER)
		} else if hasFuncSignature && b.isRegularFuncQual(qualifier.Kind()) {
			validatedList = append(validatedList, qualifier)
		} else if qualifier.Kind() == cst.ISOLATED_KEYWORD {
			validatedList = append(validatedList, qualifier)
		} else if len(qualifierList) == nextIndex {
			functionKeyword = b.builder.WithLeadingSkipped(functionKeyword, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		} else {
			b.updateANodeInListWithLeadingInvalidNode(qualifierList, nextIndex, qualifier,
				&common.ERROR_QUALIFIER_NOT_ALLOWED)
		}
	}
	nodeList := b.builder.List(validatedList)
	return []build.TransientNode{nodeList, functionKeyword}
}

func (b *ballerinaParser) isRegularFuncQual(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.ISOLATED_KEYWORD, cst.TRANSACTIONAL_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseExplicitFunctionExpression(annots build.TransientNode, qualifiers []build.TransientNode, isRhsExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ANON_FUNC_EXPRESSION)
	funcKeyword := b.parseFunctionKeyword()
	nodes := b.createFuncTypeQualNodeList(qualifiers, funcKeyword, true)
	qualifierList := nodes[0]
	funcKeyword = nodes[1]
	funcSignature := b.parseFuncSignature(false)
	funcBody := b.parseAnonFuncBody(isRhsExpr)
	return b.builder.CreateExplicitAnonymousFunctionExpressionNode(annots, qualifierList, funcKeyword,
		funcSignature, funcBody)
}

func (b *ballerinaParser) parseAnonFuncBody(isRhsExpr bool) build.TransientNode {
	switch b.peek().Kind() {
	case cst.OPEN_BRACE_TOKEN,
		cst.EOF_TOKEN:
		body := b.parseFunctionBodyBlock(true)
		b.endContext()
		return body
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		b.endContext()
		return b.parseExpressionFuncBody(true, isRhsExpr)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANON_FUNC_BODY)
		return b.parseAnonFuncBody(isRhsExpr)
	}
}

func (b *ballerinaParser) parseExpressionFuncBody(isAnon bool, isRhsExpr bool) build.TransientNode {
	rightDoubleArrow := b.parseDoubleRightArrow()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceRemoteCallAction, isRhsExpr, false)
	var semiColon build.TransientNode
	if isAnon {
		semiColon = build.TransientNode{}
	} else {
		semiColon = b.parseSemicolon()
	}
	return b.builder.CreateExpressionFunctionBodyNode(rightDoubleArrow, expression, semiColon)
}

func (b *ballerinaParser) parseDoubleRightArrow() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RIGHT_DOUBLE_ARROW_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_EXPR_FUNC_BODY_START)
		return b.parseDoubleRightArrow()
	}
}

func (b *ballerinaParser) parseImplicitAnonFuncWithParams(params build.TransientNode, isRhsExpr bool) build.TransientNode {
	switch params.Kind() {
	case cst.SIMPLE_NAME_REFERENCE, cst.INFER_PARAM_LIST:
		break
	case cst.BRACED_EXPRESSION:
		bracedExpr := params
		params = b.getAnonFuncParam(bracedExpr)
	case cst.NIL_LITERAL:
		nilLiteralNode := params
		params = b.builder.CreateImplicitAnonymousFunctionParameters(b.builder.NilLiteralOpenParenToken(nilLiteralNode),
			b.builder.List([]build.TransientNode{}), b.builder.NilLiteralCloseParenToken(nilLiteralNode))
	default:
		var syntheticParam build.TransientNode
		syntheticParam = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		syntheticParam = b.builder.WithLeadingSkipped(syntheticParam, params,
			&common.ERROR_INVALID_PARAM_LIST_IN_INFER_ANONYMOUS_FUNCTION_EXPR)
		params = b.builder.CreateSimpleNameReferenceNode(syntheticParam)
	}
	rightDoubleArrow := b.parseDoubleRightArrow()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceRemoteCallAction, isRhsExpr, false)
	return b.builder.CreateImplicitAnonymousFunctionExpressionNode(params, rightDoubleArrow, expression)
}

func (b *ballerinaParser) getAnonFuncParam(bracedExpression build.TransientNode) build.TransientNode {
	paramList := b.builder.Scratch()
	innerExpression := b.builder.BracedExpressionExpression(bracedExpression)
	openParen := b.builder.BracedExpressionOpenParen(bracedExpression)
	if innerExpression.Kind() == cst.SIMPLE_NAME_REFERENCE {
		paramList = append(paramList, innerExpression)
	} else {
		openParen = b.builder.WithTrailingSkipped(openParen, innerExpression,
			&common.ERROR_INVALID_PARAM_LIST_IN_INFER_ANONYMOUS_FUNCTION_EXPR)
	}
	paramListList := b.builder.List(paramList)
	b.builder.Release(paramList)
	return b.builder.CreateImplicitAnonymousFunctionParameters(openParen,
		paramListList, b.builder.BracedExpressionCloseParen(bracedExpression))
}

func (b *ballerinaParser) parseImplicitAnonFuncWithOpenParenAndFirstParam(openParen build.TransientNode, firstParam build.TransientNode, isRhsExpr bool) build.TransientNode {
	paramList := b.builder.Scratch()
	paramList = append(paramList, firstParam)
	nextToken := b.peek()
	var paramEnd build.TransientNode
	var param build.TransientNode
	for !b.isEndOfAnonFuncParametersList(nextToken.Kind()) {
		paramEnd = b.parseImplicitAnonFuncParamEnd()
		if !paramEnd.IsPresent() {
			break
		}
		paramList = append(paramList, paramEnd)
		param = b.parseIdentifier(common.PARSER_RULE_CONTEXT_IMPLICIT_ANON_FUNC_PARAM)
		param = b.builder.CreateSimpleNameReferenceNode(param)
		paramList = append(paramList, param)
		nextToken = b.peek()
	}
	params := b.builder.List(paramList)
	b.builder.Release(paramList)
	closeParen := b.parseCloseParenthesis()
	b.endContext()
	inferedParams := b.builder.CreateImplicitAnonymousFunctionParameters(openParen, params, closeParen)
	return b.parseImplicitAnonFuncWithParams(inferedParams, isRhsExpr)
}

func (b *ballerinaParser) parseImplicitAnonFuncParamEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_PAREN_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANON_FUNC_PARAM_RHS)
		return b.parseImplicitAnonFuncParamEnd()
	}
}

func (b *ballerinaParser) isEndOfAnonFuncParametersList(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.EOF_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.CLOSE_BRACKET_TOKEN,
		cst.SEMICOLON_TOKEN,
		cst.RETURNS_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.IF_KEYWORD,
		cst.WHILE_KEYWORD,
		cst.DO_KEYWORD,
		cst.OPEN_BRACE_TOKEN,
		cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseTupleTypeDesc() build.TransientNode {
	openBracket := b.parseOpenBracket()
	b.startContext(common.PARSER_RULE_CONTEXT_TUPLE_MEMBERS)
	memberTypeDesc := b.parseTupleMemberTypeDescList()
	closeBracket := b.parseCloseBracket()
	b.endContext()
	return b.builder.CreateTupleTypeDescriptorNode(openBracket, memberTypeDesc, closeBracket)
}

func (b *ballerinaParser) parseTupleMemberTypeDescList() build.TransientNode {
	var typeDescList []build.TransientNode
	nextToken := b.peek()
	if b.isEndOfTypeList(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	typeDesc := b.parseTupleMember()
	return b.parseTupleTypeMembers(typeDesc, typeDescList)
}

func (b *ballerinaParser) parseTupleTypeMembers(firstMember build.TransientNode, memberList []build.TransientNode) build.TransientNode {
	var tupleMemberRhs build.TransientNode
	for !b.isEndOfTypeList(b.peek().Kind()) {
		if firstMember.Kind() == cst.REST_TYPE {
			firstMember = b.invalidateTypeDescAfterRestDesc(firstMember)
			break
		}
		tupleMemberRhs = b.parseTupleMemberRhs()
		if !tupleMemberRhs.IsPresent() {
			break
		}
		memberList = append(memberList, firstMember)
		memberList = append(memberList, tupleMemberRhs)
		firstMember = b.parseTupleMember()
	}
	memberList = append(memberList, firstMember)
	return b.builder.List(memberList)
}

func (b *ballerinaParser) parseTupleMember() build.TransientNode {
	annot := b.parseOptionalAnnotations()
	typeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
	return b.createMemberOrRestNode(annot, typeDesc)
}

func (b *ballerinaParser) createMemberOrRestNode(annot build.TransientNode, typeDesc build.TransientNode) build.TransientNode {
	tupleMemberRhs := b.parseTypeDescInTupleRhs()
	if tupleMemberRhs.IsPresent() {
		annotList, ok := annot, annot.Kind() == cst.LIST
		if !ok {
			b.internalError("createMemberOrRestNode: expected build.TransientNode")
			return build.TransientNode{}
		}
		if b.builder.ListLen(annotList) != 0 {
			typeDesc = b.builder.WithLeadingSkipped(typeDesc, annot,
				&common.ERROR_ANNOTATIONS_NOT_ALLOWED_FOR_TUPLE_REST_DESCRIPTOR)
		}
		return b.builder.CreateRestDescriptorNode(typeDesc, tupleMemberRhs)
	}
	return b.builder.CreateMemberTypeDescriptorNode(annot, typeDesc)
}

func (b *ballerinaParser) invalidateTypeDescAfterRestDesc(restDescriptor build.TransientNode) build.TransientNode {
	for !b.isEndOfTypeList(b.peek().Kind()) {
		tupleMemberRhs := b.parseTupleMemberRhs()
		if !tupleMemberRhs.IsPresent() {
			break
		}
		restDescriptor = b.builder.WithTrailingSkipped(restDescriptor, tupleMemberRhs, nil)
		restDescriptor = b.builder.WithTrailingSkipped(restDescriptor, b.parseTupleMember(),
			&common.ERROR_TYPE_DESC_AFTER_REST_DESCRIPTOR)
	}
	return restDescriptor
}

func (b *ballerinaParser) parseTupleMemberRhs() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_TUPLE_TYPE_MEMBER_RHS)
		return b.parseTupleMemberRhs()
	}
}

func (b *ballerinaParser) parseTypeDescInTupleRhs() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	case cst.ELLIPSIS_TOKEN:
		return b.parseEllipsis()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE_RHS)
		return b.parseTypeDescInTupleRhs()
	}
}

func (b *ballerinaParser) isEndOfTypeList(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.CLOSE_BRACKET_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.EOF_TOKEN,
		cst.EQUAL_TOKEN,
		cst.SEMICOLON_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseTableConstructorOrQuery(isRhsExpr bool, allowActions bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR_OR_QUERY_EXPRESSION)
	tableOrQueryExpr := b.parseTableConstructorOrQueryInner(isRhsExpr, allowActions)
	b.endContext()
	return tableOrQueryExpr
}

func (b *ballerinaParser) parseTableConstructorOrQueryInner(isRhsExpr bool, allowActions bool) build.TransientNode {
	var queryConstructType build.TransientNode
	switch b.peek().Kind() {
	case cst.FROM_KEYWORD:
		queryConstructType = build.TransientNode{}
		return b.parseQueryExprRhs(queryConstructType, isRhsExpr, allowActions)
	case cst.TABLE_KEYWORD:
		tableKeyword := b.parseTableKeyword()
		return b.parseTableConstructorOrQueryWithKeyword(tableKeyword, isRhsExpr, allowActions)
	case cst.STREAM_KEYWORD,
		cst.MAP_KEYWORD:
		streamOrMapKeyword := b.consume()
		keySpecifier := build.TransientNode{}
		queryConstructType = b.parseQueryConstructType(streamOrMapKeyword, keySpecifier)
		return b.parseQueryExprRhs(queryConstructType, isRhsExpr, allowActions)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR_OR_QUERY_START)
		return b.parseTableConstructorOrQueryInner(isRhsExpr, allowActions)
	}
}

func (b *ballerinaParser) parseTableConstructorOrQueryWithKeyword(tableKeyword build.TransientNode, isRhsExpr bool, allowActions bool) build.TransientNode {
	var keySpecifier build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACKET_TOKEN:
		keySpecifier = build.TransientNode{}
		return b.parseTableConstructorExprRhs(tableKeyword, keySpecifier)
	case cst.KEY_KEYWORD:
		keySpecifier = b.parseKeySpecifier()
		return b.parseTableConstructorOrQueryRhs(tableKeyword, keySpecifier, isRhsExpr, allowActions)
	case cst.IDENTIFIER_TOKEN:
		if isKeyKeyword(b.builder, nextToken) {
			keySpecifier = b.parseKeySpecifier()
			return b.parseTableConstructorOrQueryRhs(tableKeyword, keySpecifier, isRhsExpr, allowActions)
		}
	default:
		break
	}
	b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TABLE_KEYWORD_RHS)
	return b.parseTableConstructorOrQueryWithKeyword(tableKeyword, isRhsExpr, allowActions)
}

func (b *ballerinaParser) parseTableConstructorOrQueryRhs(tableKeyword build.TransientNode, keySpecifier build.TransientNode, isRhsExpr bool, allowActions bool) build.TransientNode {
	switch b.peek().Kind() {
	case cst.FROM_KEYWORD:
		return b.parseQueryExprRhs(b.parseQueryConstructType(tableKeyword, keySpecifier), isRhsExpr, allowActions)
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseTableConstructorExprRhs(tableKeyword, keySpecifier)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR_OR_QUERY_RHS)
		return b.parseTableConstructorOrQueryRhs(tableKeyword, keySpecifier, isRhsExpr, allowActions)
	}
}

func (b *ballerinaParser) parseQueryConstructType(keyword build.TransientNode, keySpecifier build.TransientNode) build.TransientNode {
	return b.builder.CreateQueryConstructTypeNode(keyword, keySpecifier)
}

func (b *ballerinaParser) parseQueryExprRhs(queryConstructType build.TransientNode, isRhsExpr bool, allowActions bool) build.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION)
	fromClause := b.parseFromClause(isRhsExpr, allowActions)
	var clauses []build.TransientNode
	var intermediateClause build.TransientNode
	var selectClause build.TransientNode
	var collectClause build.TransientNode
	for !b.isEndOfIntermediateClause(b.peek().Kind()) {
		intermediateClause = b.parseIntermediateClause(isRhsExpr, allowActions)
		if !intermediateClause.IsPresent() {
			break
		}

		// If there are more clauses after select clause they are add as invalid nodes to the select clause
		if selectClause.IsPresent() {
			selectClause = b.builder.WithTrailingSkipped(selectClause, intermediateClause,
				&common.ERROR_MORE_CLAUSES_AFTER_SELECT_CLAUSE)
			continue
		} else if collectClause.IsPresent() {
			collectClause = b.builder.WithTrailingSkipped(collectClause, intermediateClause,
				&common.ERROR_MORE_CLAUSES_AFTER_COLLECT_CLAUSE)
			continue
		}
		if intermediateClause.Kind() == cst.SELECT_CLAUSE {
			selectClause = intermediateClause
		} else if intermediateClause.Kind() == cst.COLLECT_CLAUSE {
			collectClause = intermediateClause
		} else {
			clauses = append(clauses, intermediateClause)
			continue
		}
		if b.isNestedQueryExpr() || (!b.isValidIntermediateQueryStart(b.peek())) {
			// Break the loop for,
			// 1. nested query expressions as remaining clauses belong to the parent.
			// 2. next token not being an intermediate-clause start as that token could belong to the parent node.
			break
		}
	}
	if (b.peek().Kind() == cst.DO_KEYWORD) && ((!b.isNestedQueryExpr()) || ((!selectClause.IsPresent()) && (!collectClause.IsPresent()))) {
		intermediateClauses := b.builder.List(clauses)
		queryPipeline := b.builder.CreateQueryPipelineNode(fromClause, intermediateClauses)
		return b.parseQueryAction(queryConstructType, queryPipeline, selectClause, collectClause)
	}
	if (!selectClause.IsPresent()) && (!collectClause.IsPresent()) {
		selectKeyword := b.builder.MissingToken(cst.SELECT_KEYWORD)
		expr := b.builder.CreateSimpleNameReferenceNode(b.builder.MissingToken(cst.IDENTIFIER_TOKEN))
		selectClause = b.builder.CreateSelectClauseNode(selectKeyword, expr)

		// Now we need to attach the diagnostic to the last intermediate clause.
		// If there are no intermediate clauses, then attach to the from clause.
		if len(clauses) == 0 {
			fromClause = b.builder.AddDiagnostic(fromClause, &common.ERROR_MISSING_SELECT_CLAUSE)
		} else {
			lastIndex := (len(clauses) - 1)
			intClauseWithDiagnostic := b.builder.AddDiagnostic(clauses[lastIndex], &common.ERROR_MISSING_SELECT_CLAUSE)
			clauses[lastIndex] = intClauseWithDiagnostic
		}
	}
	intermediateClauses := b.builder.List(clauses)
	queryPipeline := b.builder.CreateQueryPipelineNode(fromClause, intermediateClauses)
	onConflictClause := b.parseOnConflictClause(isRhsExpr)
	var clause build.TransientNode
	if !selectClause.IsPresent() {
		clause = collectClause
	} else {
		clause = selectClause
	}
	return b.builder.CreateQueryExpressionNode(queryConstructType, queryPipeline,
		clause, onConflictClause)
}

func (b *ballerinaParser) isNestedQueryExpr() bool {
	contextStack := b.errorHandler.GetContextStack()
	count := 0
	for _, ctx := range contextStack {
		if ctx == common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION {
			count++
		}
		if count > 1 {
			return true
		}
	}
	return false
}

func (b *ballerinaParser) isValidIntermediateQueryStart(token build.TransientNode) bool {
	switch token.Kind() {
	case cst.FROM_KEYWORD,
		cst.WHERE_KEYWORD,
		cst.LET_KEYWORD,
		cst.SELECT_KEYWORD,
		cst.JOIN_KEYWORD,
		cst.OUTER_KEYWORD,
		cst.ORDER_KEYWORD,
		cst.BY_KEYWORD,
		cst.ASCENDING_KEYWORD,
		cst.DESCENDING_KEYWORD,
		cst.LIMIT_KEYWORD:
		return true
	case cst.IDENTIFIER_TOKEN:
		return isGroupOrCollectKeyword(b.builder, token)
	default:
		return false
	}
}

func (b *ballerinaParser) parseIntermediateClause(isRhsExpr bool, allowActions bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.FROM_KEYWORD:
		return b.parseFromClause(isRhsExpr, allowActions)
	case cst.WHERE_KEYWORD:
		return b.parseWhereClause(isRhsExpr)
	case cst.LET_KEYWORD:
		return b.parseLetClause(isRhsExpr, allowActions)
	case cst.SELECT_KEYWORD:
		return b.parseSelectClause(isRhsExpr, allowActions)
	case cst.JOIN_KEYWORD, cst.OUTER_KEYWORD:
		return b.parseJoinClause(isRhsExpr)
	case cst.ORDER_KEYWORD,
		cst.ASCENDING_KEYWORD,
		cst.DESCENDING_KEYWORD:
		return b.parseOrderByClause(isRhsExpr)
	case cst.LIMIT_KEYWORD:
		return b.parseLimitClause(isRhsExpr)
	case cst.DO_KEYWORD,
		cst.SEMICOLON_TOKEN,
		cst.ON_KEYWORD,
		cst.CONFLICT_KEYWORD:
		return build.TransientNode{}
	default:
		if isKeywordMatch(b.builder, cst.COLLECT_KEYWORD, nextToken) {
			return b.parseCollectClause(isRhsExpr)
		}
		if isKeywordMatch(b.builder, cst.GROUP_KEYWORD, nextToken) {
			return b.parseGroupByClause(isRhsExpr)
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_QUERY_PIPELINE_RHS)
		return b.parseIntermediateClause(isRhsExpr, allowActions)
	}
}

func (b *ballerinaParser) parseCollectClause(isRhsExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COLLECT_CLAUSE)
	collectKeyword := b.parseCollectKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	b.endContext()
	return b.builder.CreateCollectClauseNode(collectKeyword, expression)
}

func (b *ballerinaParser) parseCollectKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COLLECT_KEYWORD {
		return b.consume()
	}
	if isKeywordMatch(b.builder, cst.COLLECT_KEYWORD, token) {
		return b.getCollectKeyword(b.consume())
	}
	b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COLLECT_KEYWORD)
	return b.parseCollectKeyword()
}

func (b *ballerinaParser) getCollectKeyword(token build.TransientNode) build.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.COLLECT_KEYWORD))
}

func (b *ballerinaParser) parseJoinKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.JOIN_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_JOIN_KEYWORD)
		return b.parseJoinKeyword()
	}
}

func (b *ballerinaParser) parseEqualsKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.EQUALS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_EQUALS_KEYWORD)
		return b.parseEqualsKeyword()
	}
}

func (b *ballerinaParser) isEndOfIntermediateClause(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.CLOSE_BRACKET_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.SEMICOLON_TOKEN,
		cst.PUBLIC_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.EOF_TOKEN,
		cst.RESOURCE_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.DOCUMENTATION_STRING,
		cst.PRIVATE_KEYWORD,
		cst.RETURNS_KEYWORD,
		cst.SERVICE_KEYWORD,
		cst.TYPE_KEYWORD,
		cst.CONST_KEYWORD,
		cst.FINAL_KEYWORD,
		cst.DO_KEYWORD,
		cst.ON_KEYWORD,
		cst.CONFLICT_KEYWORD:
		return true
	default:
		return b.isValidExprRhsStart(tokenKind, cst.NONE)
	}
}

func (b *ballerinaParser) parseFromClause(isRhsExpr bool, allowActions bool) build.TransientNode {
	fromKeyword := b.parseFromKeyword()
	typedBindingPattern := b.parseTypedBindingPatternWithContext(common.PARSER_RULE_CONTEXT_FROM_CLAUSE)
	inKeyword := b.parseInKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, allowActions)
	return b.builder.CreateFromClauseNode(fromKeyword, typedBindingPattern, inKeyword, expression)
}

func (b *ballerinaParser) parseFromKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FROM_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FROM_KEYWORD)
		return b.parseFromKeyword()
	}
}

func (b *ballerinaParser) parseWhereClause(isRhsExpr bool) build.TransientNode {
	whereKeyword := b.parseWhereKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateWhereClauseNode(whereKeyword, expression)
}

func (b *ballerinaParser) parseWhereKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.WHERE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_WHERE_KEYWORD)
		return b.parseWhereKeyword()
	}
}

func (b *ballerinaParser) parseLimitKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LIMIT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LIMIT_KEYWORD)
		return b.parseLimitKeyword()
	}
}

func (b *ballerinaParser) parseLetClause(isRhsExpr bool, allowActions bool) build.TransientNode {
	letKeyword := b.parseLetKeyword()
	letVarDeclarations := b.parseLetVarDeclarations(common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL, isRhsExpr,
		allowActions)
	letKeyword = b.cloneWithDiagnosticIfListEmpty(letVarDeclarations, letKeyword,
		&common.ERROR_MISSING_LET_VARIABLE_DECLARATION)
	return b.builder.CreateLetClauseNode(letKeyword, letVarDeclarations)
}

func (b *ballerinaParser) parseGroupByClause(isRhsExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_GROUP_BY_CLAUSE)
	groupKeyword := b.parseGroupKeyword()
	byKeyword := b.parseByKeyword()
	groupingKeys := b.parseGroupingKeyList(isRhsExpr)
	byKeyword = b.cloneWithDiagnosticIfListEmpty(groupingKeys, byKeyword,
		&common.ERROR_MISSING_GROUPING_KEY)
	b.endContext()
	return b.builder.CreateGroupByClauseNode(groupKeyword, byKeyword, groupingKeys)
}

func (b *ballerinaParser) parseGroupKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.GROUP_KEYWORD {
		return b.consume()
	}
	if isKeywordMatch(b.builder, cst.GROUP_KEYWORD, token) {
		return b.getGroupKeyword(b.consume())
	}
	b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_GROUP_KEYWORD)
	return b.parseGroupKeyword()
}

func (b *ballerinaParser) getGroupKeyword(token build.TransientNode) build.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.GROUP_KEYWORD))
}

func (b *ballerinaParser) parseOrderKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ORDER_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ORDER_KEYWORD)
		return b.parseOrderKeyword()
	}
}

func (b *ballerinaParser) parseByKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BY_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BY_KEYWORD)
		return b.parseByKeyword()
	}
}

func (b *ballerinaParser) parseOrderByClause(isRhsExpr bool) build.TransientNode {
	orderKeyword := b.parseOrderKeyword()
	byKeyword := b.parseByKeyword()
	orderKeys := b.parseOrderKeyList(isRhsExpr)
	byKeyword = b.cloneWithDiagnosticIfListEmpty(orderKeys, byKeyword, &common.ERROR_MISSING_ORDER_KEY)
	return b.builder.CreateOrderByClauseNode(orderKeyword, byKeyword, orderKeys)
}

func (b *ballerinaParser) parseGroupingKeyList(isRhsExpr bool) build.TransientNode {
	groupingKeys := b.builder.Scratch()
	nextToken := b.peek()
	if b.isEndOfGroupByKeyListElement(nextToken) {
		return b.builder.EmptyList()
	}
	groupingKey := b.parseGroupingKey(isRhsExpr)
	groupingKeys = append(groupingKeys, groupingKey)
	nextToken = b.peek()
	var groupingKeyListMemberEnd build.TransientNode
	for !b.isEndOfGroupByKeyListElement(nextToken) {
		groupingKeyListMemberEnd = b.parseGroupingKeyListMemberEnd()
		if !groupingKeyListMemberEnd.IsPresent() {
			break
		}
		groupingKeys = append(groupingKeys, groupingKeyListMemberEnd)
		groupingKey = b.parseGroupingKey(isRhsExpr)
		groupingKeys = append(groupingKeys, groupingKey)
		nextToken = b.peek()
	}
	groupingKeysList := b.builder.List(groupingKeys)
	b.builder.Release(groupingKeys)
	return groupingKeysList
}

func (b *ballerinaParser) parseOrderKeyList(isRhsExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ORDER_KEY_LIST)
	orderKeys := b.builder.Scratch()
	nextToken := b.peek()
	if b.isEndOfOrderKeys(nextToken) {
		b.endContext()
		return b.builder.EmptyList()
	}
	orderKey := b.parseOrderKey(isRhsExpr)
	orderKeys = append(orderKeys, orderKey)
	nextToken = b.peek()
	var orderKeyListMemberEnd build.TransientNode
	for !b.isEndOfOrderKeys(nextToken) {
		orderKeyListMemberEnd = b.parseOrderKeyListMemberEnd()
		if !orderKeyListMemberEnd.IsPresent() {
			break
		}
		orderKeys = append(orderKeys, orderKeyListMemberEnd)
		orderKey = b.parseOrderKey(isRhsExpr)
		orderKeys = append(orderKeys, orderKey)
		nextToken = b.peek()
	}
	b.endContext()
	orderKeysList := b.builder.List(orderKeys)
	b.builder.Release(orderKeys)
	return orderKeysList
}

func (b *ballerinaParser) isEndOfGroupByKeyListElement(nextToken build.TransientNode) bool {
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return false
	case cst.EOF_TOKEN:
		return true
	default:
		return b.isQueryClauseStartToken(nextToken)
	}
}

func (b *ballerinaParser) isEndOfOrderKeys(nextToken build.TransientNode) bool {
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN,
		cst.ASCENDING_KEYWORD,
		cst.DESCENDING_KEYWORD:
		return false
	case cst.SEMICOLON_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return b.isQueryClauseStartToken(nextToken)
	}
}

func (b *ballerinaParser) isQueryClauseStartToken(nextToken build.TransientNode) bool {
	switch nextToken.Kind() {
	case cst.SELECT_KEYWORD,
		cst.LET_KEYWORD,
		cst.WHERE_KEYWORD,
		cst.OUTER_KEYWORD,
		cst.JOIN_KEYWORD,
		cst.ORDER_KEYWORD,
		cst.DO_KEYWORD,
		cst.FROM_KEYWORD,
		cst.LIMIT_KEYWORD:
		return true
	case cst.IDENTIFIER_TOKEN:
		return isGroupOrCollectKeyword(b.builder, nextToken)
	default:
		return false
	}
}

func (b *ballerinaParser) parseGroupingKeyListMemberEnd() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.EOF_TOKEN:
		return build.TransientNode{}
	default:
		if b.isQueryClauseStartToken(nextToken) {
			return build.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_GROUPING_KEY_LIST_ELEMENT_END)
		return b.parseGroupingKeyListMemberEnd()
	}
}

func (b *ballerinaParser) parseOrderKeyListMemberEnd() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.EOF_TOKEN:
		return build.TransientNode{}
	default:
		if b.isQueryClauseStartToken(nextToken) {
			return build.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ORDER_KEY_LIST_END)
		return b.parseOrderKeyListMemberEnd()
	}
}

func (b *ballerinaParser) parseGroupingKeyVariableDeclaration(isRhsExpr bool) build.TransientNode {
	groupingKeyElementTypeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER_IN_GROUPING_KEY)
	b.startContext(common.PARSER_RULE_CONTEXT_BINDING_PATTERN_STARTING_IDENTIFIER)
	groupingKeySimpleBP := b.createCaptureOrWildcardBP(b.parseVariableName())
	b.endContext()
	equalsToken := b.parseAssignOp()
	groupingKeyExpression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateGroupingKeyVarDeclarationNode(groupingKeyElementTypeDesc, groupingKeySimpleBP,
		equalsToken, groupingKeyExpression)
}

func (b *ballerinaParser) parseGroupingKey(isRhsExpr bool) build.TransientNode {
	nextToken := b.peek()
	nextTokenKind := nextToken.Kind()
	if (nextTokenKind == cst.IDENTIFIER_TOKEN) && (!b.isPossibleGroupingKeyVarDeclaration()) {
		return b.builder.CreateSimpleNameReferenceNode(b.parseVariableName())
	} else if isTypeStartingToken(nextTokenKind, nextToken) {
		return b.parseGroupingKeyVariableDeclaration(isRhsExpr)
	}
	b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_GROUPING_KEY_LIST_ELEMENT)
	return b.parseGroupingKey(isRhsExpr)
}

func (b *ballerinaParser) isPossibleGroupingKeyVarDeclaration() bool {
	nextNextTokenKind := b.getNextNextToken().Kind()
	return ((nextNextTokenKind == cst.EQUAL_TOKEN) || ((nextNextTokenKind == cst.IDENTIFIER_TOKEN) && (b.peekN(3).Kind() == cst.EQUAL_TOKEN)))
}

func (b *ballerinaParser) parseOrderKey(isRhsExpr bool) build.TransientNode {
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	var orderDirection build.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ASCENDING_KEYWORD, cst.DESCENDING_KEYWORD:
		orderDirection = b.consume()
	default:
		orderDirection = build.TransientNode{}
	}
	return b.builder.CreateOrderKeyNode(expression, orderDirection)
}

func (b *ballerinaParser) parseSelectClause(isRhsExpr bool, allowActions bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_SELECT_CLAUSE)
	selectKeyword := b.parseSelectKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, allowActions)
	b.endContext()
	return b.builder.CreateSelectClauseNode(selectKeyword, expression)
}

func (b *ballerinaParser) parseSelectKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SELECT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SELECT_KEYWORD)
		return b.parseSelectKeyword()
	}
}

func (b *ballerinaParser) parseOnConflictClause(isRhsExpr bool) build.TransientNode {
	nextToken := b.peek()
	if (nextToken.Kind() != cst.ON_KEYWORD) && (nextToken.Kind() != cst.CONFLICT_KEYWORD) {
		return build.TransientNode{}
	}
	b.startContext(common.PARSER_RULE_CONTEXT_ON_CONFLICT_CLAUSE)
	onKeyword := b.parseOnKeyword()
	conflictKeyword := b.parseConflictKeyword()
	b.endContext()
	expr := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateOnConflictClauseNode(onKeyword, conflictKeyword, expr)
}

func (b *ballerinaParser) parseConflictKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CONFLICT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CONFLICT_KEYWORD)
		return b.parseConflictKeyword()
	}
}

func (b *ballerinaParser) parseLimitClause(isRhsExpr bool) build.TransientNode {
	limitKeyword := b.parseLimitKeyword()
	expr := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateLimitClauseNode(limitKeyword, expr)
}

func (b *ballerinaParser) parseJoinClause(isRhsExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_JOIN_CLAUSE)
	var outerKeyword build.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.OUTER_KEYWORD {
		outerKeyword = b.consume()
	} else {
		outerKeyword = build.TransientNode{}
	}
	joinKeyword := b.parseJoinKeyword()
	typedBindingPattern := b.parseTypedBindingPatternWithContext(common.PARSER_RULE_CONTEXT_JOIN_CLAUSE)
	inKeyword := b.parseInKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	b.endContext()
	onCondition := b.parseOnClause(isRhsExpr)
	return b.builder.CreateJoinClauseNode(outerKeyword, joinKeyword, typedBindingPattern, inKeyword, expression,
		onCondition)
}

func (b *ballerinaParser) parseOnClause(isRhsExpr bool) build.TransientNode {
	nextToken := b.peek()
	if b.isQueryClauseStartToken(nextToken) {
		return b.createMissingOnClauseNode()
	}
	b.startContext(common.PARSER_RULE_CONTEXT_ON_CLAUSE)
	onKeyword := b.parseOnKeyword()
	onExpression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	equalsKeyword := b.parseEqualsKeyword()
	b.endContext()
	equalsExpression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateOnClauseNode(onKeyword, onExpression, equalsKeyword, equalsExpression)
}

func (b *ballerinaParser) createMissingOnClauseNode() build.TransientNode {
	onKeyword := b.builder.AddDiagnostic(b.builder.MissingToken(cst.ON_KEYWORD),
		&common.ERROR_MISSING_ON_KEYWORD)
	identifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
		&common.ERROR_MISSING_IDENTIFIER)
	equalsKeyword := b.builder.AddDiagnostic(b.builder.MissingToken(cst.EQUALS_KEYWORD),
		&common.ERROR_MISSING_EQUALS_KEYWORD)
	onExpression := b.builder.CreateSimpleNameReferenceNode(identifier)
	equalsExpression := b.builder.CreateSimpleNameReferenceNode(identifier)
	return b.builder.CreateOnClauseNode(onKeyword, onExpression, equalsKeyword, equalsExpression)
}

func (b *ballerinaParser) parseStartAction(annots build.TransientNode) build.TransientNode {
	startKeyword := b.parseStartKeyword()
	expr := b.parseActionOrExpression()
	switch expr.Kind() {
	case cst.FUNCTION_CALL,
		cst.METHOD_CALL,
		cst.REMOTE_METHOD_CALL_ACTION,
		cst.CLIENT_RESOURCE_ACCESS_ACTION:
		break
	case cst.SIMPLE_NAME_REFERENCE,
		cst.QUALIFIED_NAME_REFERENCE,
		cst.FIELD_ACCESS,
		cst.ASYNC_SEND_ACTION:
		expr = b.generateValidExprForStartAction(expr)
	default:
		startKeyword = b.builder.WithTrailingSkipped(startKeyword, expr,
			&common.ERROR_INVALID_EXPRESSION_IN_START_ACTION)
		var funcName build.TransientNode
		funcName = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		funcName = b.builder.CreateSimpleNameReferenceNode(funcName)
		openParenToken := b.builder.MissingToken(cst.OPEN_PAREN_TOKEN)
		closeParenToken := b.builder.MissingToken(cst.CLOSE_PAREN_TOKEN)
		expr = b.builder.CreateFunctionCallExpressionNode(funcName, openParenToken,
			b.builder.EmptyList(), closeParenToken)
	}
	return b.builder.CreateStartActionNode(b.getAnnotations(annots), startKeyword, expr)
}

func (b *ballerinaParser) generateValidExprForStartAction(expr build.TransientNode) build.TransientNode {
	openParenToken := b.builder.AddDiagnostic(b.builder.MissingToken(cst.OPEN_PAREN_TOKEN),
		&common.ERROR_MISSING_OPEN_PAREN_TOKEN)
	arguments := b.builder.EmptyList()
	closeParenToken := b.builder.AddDiagnostic(b.builder.MissingToken(cst.CLOSE_PAREN_TOKEN),
		&common.ERROR_MISSING_CLOSE_PAREN_TOKEN)
	switch expr.Kind() {
	case cst.FIELD_ACCESS:
		return b.builder.CreateMethodCallExpressionNode(b.builder.FieldAccessExpressionExpression(expr),
			b.builder.FieldAccessExpressionDotToken(expr), b.builder.FieldAccessExpressionFieldName(expr), openParenToken, arguments,
			closeParenToken)
	case cst.ASYNC_SEND_ACTION:
		return b.builder.CreateRemoteMethodCallActionNode(b.builder.AsyncSendActionExpression(expr),
			b.builder.AsyncSendActionRightArrowToken(expr), b.builder.AsyncSendActionPeerWorker(expr), openParenToken, arguments,
			closeParenToken)
	default:
		return b.builder.CreateFunctionCallExpressionNode(expr, openParenToken, arguments, closeParenToken)
	}
}

func (b *ballerinaParser) parseStartKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.START_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_START_KEYWORD)
		return b.parseStartKeyword()
	}
}

func (b *ballerinaParser) parseFlushAction() build.TransientNode {
	flushKeyword := b.parseFlushKeyword()
	peerWorker := b.parseOptionalPeerWorkerName()
	return b.builder.CreateFlushActionNode(flushKeyword, peerWorker)
}

func (b *ballerinaParser) parseFlushKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FLUSH_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FLUSH_KEYWORD)
		return b.parseFlushKeyword()
	}
}

func (b *ballerinaParser) parseOptionalPeerWorkerName() build.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.IDENTIFIER_TOKEN, cst.FUNCTION_KEYWORD:
		return b.builder.CreateSimpleNameReferenceNode(b.consume())
	default:
		return build.TransientNode{}
	}
}

func (b *ballerinaParser) parseIntersectionTypeDescriptor(leftTypeDesc build.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool) build.TransientNode {
	bitwiseAndToken := b.consume()
	rightTypeDesc := b.parseTypeDescriptorInner(nil, context, isTypedBindingPattern, false,
		typePrecedenceIntersection)
	return b.mergeTypesWithIntersection(leftTypeDesc, bitwiseAndToken, rightTypeDesc)
}

func (b *ballerinaParser) createIntersectionTypeDesc(leftTypeDesc build.TransientNode, bitwiseAndToken build.TransientNode, rightTypeDesc build.TransientNode) build.TransientNode {
	leftTypeDesc = b.validateForUsageOfVar(leftTypeDesc)
	rightTypeDesc = b.validateForUsageOfVar(rightTypeDesc)
	return b.builder.CreateIntersectionTypeDescriptorNode(leftTypeDesc, bitwiseAndToken, rightTypeDesc)
}

func (b *ballerinaParser) parseSingletonTypeDesc() build.TransientNode {
	simpleContExpr := b.parseSimpleConstExpr()
	return b.builder.CreateSingletonTypeDescriptorNode(simpleContExpr)
}

func (b *ballerinaParser) parseSignedIntOrFloat() build.TransientNode {
	operator := b.parseUnaryOperator()
	var literal build.TransientNode
	nextToken := b.peek()

	switch nextToken.Kind() {
	case cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		literal = b.parseBasicLiteral()
	default:
		literal = b.builder.CreateBasicLiteralNode(cst.NUMERIC_LITERAL,
			b.parseDecimalIntLiteral(common.PARSER_RULE_CONTEXT_DECIMAL_INTEGER_LITERAL_TOKEN))
	}
	return b.builder.CreateUnaryExpressionNode(operator, literal)
}

func (b *ballerinaParser) isValidExpressionStart(nextTokenKind cst.SyntaxKind, nextTokenIndex int) bool {
	nextTokenIndex++
	switch nextTokenKind {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		nextNextTokenKind := b.peekN(nextTokenIndex).Kind()
		if (nextNextTokenKind == cst.PIPE_TOKEN) || (nextNextTokenKind == cst.BITWISE_AND_TOKEN) {
			nextTokenIndex++
			return b.isValidExpressionStart(b.peekN(nextTokenIndex).Kind(), nextTokenIndex)
		}
		return ((((nextNextTokenKind == cst.SEMICOLON_TOKEN) || (nextNextTokenKind == cst.COMMA_TOKEN)) || (nextNextTokenKind == cst.CLOSE_BRACKET_TOKEN)) || b.isValidExprRhsStart(nextNextTokenKind, cst.SIMPLE_NAME_REFERENCE))
	case cst.IDENTIFIER_TOKEN:
		return b.isValidExprRhsStart(b.peekN(nextTokenIndex).Kind(), cst.SIMPLE_NAME_REFERENCE)
	case cst.OPEN_PAREN_TOKEN, cst.CHECK_KEYWORD, cst.CHECKPANIC_KEYWORD, cst.OPEN_BRACE_TOKEN,
		cst.TYPEOF_KEYWORD, cst.NEGATION_TOKEN, cst.EXCLAMATION_MARK_TOKEN, cst.TRAP_KEYWORD,
		cst.OPEN_BRACKET_TOKEN, cst.LT_TOKEN, cst.FROM_KEYWORD, cst.LET_KEYWORD,
		cst.BACKTICK_TOKEN, cst.NEW_KEYWORD, cst.LEFT_ARROW_TOKEN, cst.FUNCTION_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD, cst.ISOLATED_KEYWORD, cst.BASE16_KEYWORD, cst.BASE64_KEYWORD,
		cst.NATURAL_KEYWORD:
		return true
	case cst.PLUS_TOKEN, cst.MINUS_TOKEN:
		return b.isValidExpressionStart(b.peekN(nextTokenIndex).Kind(), nextTokenIndex)
	case cst.TABLE_KEYWORD, cst.MAP_KEYWORD:
		return (b.peekN(nextTokenIndex).Kind() == cst.FROM_KEYWORD)
	case cst.STREAM_KEYWORD:
		nextNextToken := b.peekN(nextTokenIndex)
		return (((nextNextToken.Kind() == cst.KEY_KEYWORD) || (nextNextToken.Kind() == cst.OPEN_BRACKET_TOKEN)) || (nextNextToken.Kind() == cst.FROM_KEYWORD))
	case cst.ERROR_KEYWORD:
		return (b.peekN(nextTokenIndex).Kind() == cst.OPEN_PAREN_TOKEN)
	case cst.XML_KEYWORD, cst.STRING_KEYWORD, cst.RE_KEYWORD:
		return (b.peekN(nextTokenIndex).Kind() == cst.BACKTICK_TOKEN)
	case cst.START_KEYWORD,
		cst.FLUSH_KEYWORD,
		cst.WAIT_KEYWORD:
		fallthrough
	default:
		return false
	}
}

func (b *ballerinaParser) parseSyncSendAction(expression build.TransientNode) build.TransientNode {
	syncSendToken := b.parseSyncSendToken()
	peerWorker := b.parsePeerWorkerName()
	return b.builder.CreateSyncSendActionNode(expression, syncSendToken, peerWorker)
}

func (b *ballerinaParser) parsePeerWorkerName() build.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.IDENTIFIER_TOKEN, cst.FUNCTION_KEYWORD:
		return b.builder.CreateSimpleNameReferenceNode(b.consume())
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_PEER_WORKER_NAME)
		return b.parsePeerWorkerName()
	}
}

func (b *ballerinaParser) parseSyncSendToken() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SYNC_SEND_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SYNC_SEND_TOKEN)
		return b.parseSyncSendToken()
	}
}

func (b *ballerinaParser) parseReceiveAction() build.TransientNode {
	leftArrow := b.parseLeftArrowToken()
	receiveWorkers := b.parseReceiveWorkers()
	return b.builder.CreateReceiveActionNode(leftArrow, receiveWorkers)
}

func (b *ballerinaParser) parseReceiveWorkers() build.TransientNode {
	switch b.peek().Kind() {
	case cst.FUNCTION_KEYWORD, cst.IDENTIFIER_TOKEN:
		return b.parseSingleOrAlternateReceiveWorkers()
	case cst.OPEN_BRACE_TOKEN:
		return b.parseMultipleReceiveWorkers()
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RECEIVE_WORKERS)
		return b.parseReceiveWorkers()
	}
}

func (b *ballerinaParser) parseSingleOrAlternateReceiveWorkers() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_SINGLE_OR_ALTERNATE_WORKER)
	workers := b.builder.Scratch()
	peerWorker := b.parsePeerWorkerName()
	workers = append(workers, peerWorker)
	nextToken := b.peek()
	if nextToken.Kind() != cst.PIPE_TOKEN {
		b.endContext()
		return peerWorker
	}
	for nextToken.Kind() == cst.PIPE_TOKEN {
		pipeToken := b.consume()
		workers = append(workers, pipeToken)
		peerWorker = b.parsePeerWorkerName()
		workers = append(workers, peerWorker)
		nextToken = b.peek()
	}
	b.endContext()
	workersList := b.builder.List(workers)
	b.builder.Release(workers)
	return b.builder.CreateAlternateReceiveNode(workersList)
}

func (b *ballerinaParser) parseMultipleReceiveWorkers() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MULTI_RECEIVE_WORKERS)
	openBrace := b.parseOpenBrace()
	receiveFields := b.parseReceiveFields()
	closeBrace := b.parseCloseBrace()
	b.endContext()
	openBrace = b.cloneWithDiagnosticIfListEmpty(receiveFields, openBrace,
		&common.ERROR_MISSING_RECEIVE_FIELD_IN_RECEIVE_ACTION)
	return b.builder.CreateReceiveFieldsNode(openBrace, receiveFields, closeBrace)
}

func (b *ballerinaParser) parseSeparatedFieldList(isEndOfFields func(cst.SyntaxKind) bool, parseField func() build.TransientNode, parseFieldEnd func() build.TransientNode) build.TransientNode {
	if isEndOfFields(b.peek().Kind()) {
		return b.builder.EmptyList()
	}
	fields := []build.TransientNode{parseField()}
	for !isEndOfFields(b.peek().Kind()) {
		fieldEnd := parseFieldEnd()
		if !fieldEnd.IsPresent() {
			break
		}
		fields = append(fields, fieldEnd, parseField())
	}
	return b.builder.List(fields)
}

func (b *ballerinaParser) parseReceiveFields() build.TransientNode {
	return b.parseSeparatedFieldList(b.isEndOfReceiveFields, b.parseReceiveField, b.parseReceiveFieldEnd)
}

func (b *ballerinaParser) isEndOfReceiveFields(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACE_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseReceiveFieldEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RECEIVE_FIELD_END)
		return b.parseReceiveFieldEnd()
	}
}

func (b *ballerinaParser) parseReceiveField() build.TransientNode {
	switch b.peek().Kind() {
	case cst.FUNCTION_KEYWORD:
		functionKeyword := b.consume()
		return b.builder.CreateSimpleNameReferenceNode(functionKeyword)
	case cst.IDENTIFIER_TOKEN:
		identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_RECEIVE_FIELD_NAME)
		return b.createReceiveField(identifier)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RECEIVE_FIELD)
		return b.parseReceiveField()
	}
}

func (b *ballerinaParser) createReceiveField(identifier build.TransientNode) build.TransientNode {
	if b.peek().Kind() != cst.COLON_TOKEN {
		return b.builder.CreateSimpleNameReferenceNode(identifier)
	}
	identifier = b.builder.CreateSimpleNameReferenceNode(identifier)
	colon := b.parseColon()
	peerWorker := b.parsePeerWorkerName()
	return b.builder.CreateReceiveFieldNode(identifier, colon, peerWorker)
}

func (b *ballerinaParser) parseLeftArrowToken() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LEFT_ARROW_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LEFT_ARROW_TOKEN)
		return b.parseLeftArrowToken()
	}
}

func (b *ballerinaParser) parseSignedRightShiftToken() build.TransientNode {
	firstToken := b.consume()
	if firstToken.Kind() == cst.DOUBLE_GT_TOKEN {
		return firstToken
	}
	endLGToken := b.consume()
	var doubleGTToken build.TransientNode
	doubleGTToken = b.builder.Merge(cst.DOUBLE_GT_TOKEN, firstToken, endLGToken)
	if b.hasTrailingMinutiae(firstToken) {
		doubleGTToken = b.builder.AddDiagnostic(doubleGTToken, &common.ERROR_NO_WHITESPACES_ALLOWED_IN_RIGHT_SHIFT_OP)
	}
	return doubleGTToken
}

func (b *ballerinaParser) parseUnsignedRightShiftToken() build.TransientNode {
	firstToken := b.consume()
	if firstToken.Kind() == cst.TRIPPLE_GT_TOKEN {
		return firstToken
	}
	middleGTToken := b.consume()
	endLGToken := b.consume()
	var unsignedRightShiftToken build.TransientNode
	unsignedRightShiftToken = b.builder.Merge(cst.TRIPPLE_GT_TOKEN, firstToken, endLGToken)
	validOpenGTToken := (!b.hasTrailingMinutiae(firstToken))
	validMiddleGTToken := (!b.hasTrailingMinutiae(middleGTToken))
	if validOpenGTToken && validMiddleGTToken {
		return unsignedRightShiftToken
	}
	unsignedRightShiftToken = b.builder.AddDiagnostic(unsignedRightShiftToken, &common.ERROR_NO_WHITESPACES_ALLOWED_IN_UNSIGNED_RIGHT_SHIFT_OP)
	return unsignedRightShiftToken
}

func (b *ballerinaParser) parseWaitAction() build.TransientNode {
	waitKeyword := b.parseWaitKeyword()
	if b.peek().Kind() == cst.OPEN_BRACE_TOKEN {
		return b.parseMultiWaitAction(waitKeyword)
	}
	return b.parseSingleOrAlternateWaitAction(waitKeyword)
}

func (b *ballerinaParser) parseWaitKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.WAIT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_WAIT_KEYWORD)
		return b.parseWaitKeyword()
	}
}

func (b *ballerinaParser) parseSingleOrAlternateWaitAction(waitKeyword build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ALTERNATE_WAIT_EXPRS)
	nextToken := b.peek()
	if b.isEndOfWaitFutureExprList(nextToken.Kind()) {
		b.endContext()
		waitFutureExprs := b.builder.CreateSimpleNameReferenceNode(b.builder.MissingToken(cst.IDENTIFIER_TOKEN))
		waitFutureExprs = b.builder.AddDiagnostic(waitFutureExprs, &common.ERROR_MISSING_WAIT_FUTURE_EXPRESSION)
		return b.builder.CreateWaitActionNode(waitKeyword, waitFutureExprs)
	}
	waitFutureExprList := b.builder.Scratch()
	waitField := b.parseWaitFutureExpr()
	waitFutureExprList = append(waitFutureExprList, waitField)
	nextToken = b.peek()
	var waitFutureExprEnd build.TransientNode
	for !b.isEndOfWaitFutureExprList(nextToken.Kind()) {
		waitFutureExprEnd = b.parseWaitFutureExprEnd()
		if !waitFutureExprEnd.IsPresent() {
			break
		}
		waitFutureExprList = append(waitFutureExprList, waitFutureExprEnd)
		waitField = b.parseWaitFutureExpr()
		waitFutureExprList = append(waitFutureExprList, waitField)
		nextToken = b.peek()
	}
	b.endContext()
	if len(waitFutureExprList) == 1 {
		return b.builder.CreateWaitActionNode(waitKeyword, waitFutureExprList[0])
	}
	waitFutureExprListList := b.builder.List(waitFutureExprList)
	b.builder.Release(waitFutureExprList)
	return b.builder.CreateWaitActionNode(waitKeyword, waitFutureExprListList)
}

func (b *ballerinaParser) isEndOfWaitFutureExprList(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACE_TOKEN, cst.SEMICOLON_TOKEN, cst.OPEN_BRACE_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseWaitFutureExpr() build.TransientNode {
	waitFutureExpr := b.parseExpressionWithPrecedence(operatorPrecedenceBitwiseOr, true, true)
	if waitFutureExpr.Kind() == cst.MAPPING_CONSTRUCTOR {
		waitFutureExpr = b.builder.AddDiagnostic(waitFutureExpr, &common.ERROR_MAPPING_CONSTRUCTOR_EXPR_AS_A_WAIT_EXPR)
	} else if b.isAction(waitFutureExpr) {
		waitFutureExpr = b.builder.AddDiagnostic(waitFutureExpr, &common.ERROR_ACTION_AS_A_WAIT_EXPR)
	}
	return waitFutureExpr
}

func (b *ballerinaParser) parseWaitFutureExprEnd() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.PIPE_TOKEN:
		return b.parsePipeToken()
	default:
		if b.isEndOfWaitFutureExprList(nextToken.Kind()) || (!b.isValidExpressionStart(nextToken.Kind(), 1)) {
			return build.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WAIT_FUTURE_EXPR_END)
		return b.parseWaitFutureExprEnd()
	}
}

func (b *ballerinaParser) parseMultiWaitAction(waitKeyword build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MULTI_WAIT_FIELDS)
	openBrace := b.parseOpenBrace()
	waitFields := b.parseWaitFields()
	closeBrace := b.parseCloseBrace()
	b.endContext()
	openBrace = b.cloneWithDiagnosticIfListEmpty(waitFields, openBrace,
		&common.ERROR_MISSING_WAIT_FIELD_IN_WAIT_ACTION)
	waitFieldsNode := b.builder.CreateWaitFieldsListNode(openBrace, waitFields, closeBrace)
	return b.builder.CreateWaitActionNode(waitKeyword, waitFieldsNode)
}

func (b *ballerinaParser) parseWaitFields() build.TransientNode {
	return b.parseSeparatedFieldList(b.isEndOfWaitFields, b.parseWaitField, b.parseWaitFieldEnd)
}

func (b *ballerinaParser) isEndOfWaitFields(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACE_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseWaitFieldEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WAIT_FIELD_END)
		return b.parseWaitFieldEnd()
	}
}

func (b *ballerinaParser) parseWaitField() build.TransientNode {
	switch b.peek().Kind() {
	case cst.IDENTIFIER_TOKEN:
		identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_WAIT_FIELD_NAME)
		identifier = b.builder.CreateSimpleNameReferenceNode(identifier)
		return b.createQualifiedWaitField(identifier)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WAIT_FIELD_NAME)
		return b.parseWaitField()
	}
}

func (b *ballerinaParser) createQualifiedWaitField(identifier build.TransientNode) build.TransientNode {
	if b.peek().Kind() != cst.COLON_TOKEN {
		return identifier
	}
	colon := b.parseColon()
	waitFutureExpr := b.parseWaitFutureExpr()
	return b.builder.CreateWaitFieldNode(identifier, colon, waitFutureExpr)
}

func (b *ballerinaParser) parseAnnotAccessExpression(lhsExpr build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	annotAccessToken := b.parseAnnotChainingToken()
	annotTagReference := b.parseFieldAccessIdentifier(isInConditionalExpr)
	return b.builder.CreateAnnotAccessExpressionNode(lhsExpr, annotAccessToken, annotTagReference)
}

func (b *ballerinaParser) parseAnnotChainingToken() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ANNOT_CHAINING_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ANNOT_CHAINING_TOKEN)
		return b.parseAnnotChainingToken()
	}
}

func (b *ballerinaParser) parseFieldAccessIdentifier(isInConditionalExpr bool) build.TransientNode {
	nextToken := b.peek()
	if !b.isPredeclaredIdentifier(nextToken.Kind()) {
		identifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_IDENTIFIER)
		return b.parseQualifiedIdentifierNode(identifier, isInConditionalExpr)
	}
	return b.parseQualifiedIdentifierInner(common.PARSER_RULE_CONTEXT_FIELD_ACCESS_IDENTIFIER, isInConditionalExpr)
}

func (b *ballerinaParser) parseQueryAction(queryConstructType build.TransientNode, queryPipeline build.TransientNode, selectClause build.TransientNode, collectClause build.TransientNode) build.TransientNode {
	if queryConstructType.IsPresent() {
		queryPipeline = b.builder.WithLeadingSkipped(queryPipeline, queryConstructType,
			&common.ERROR_QUERY_CONSTRUCT_TYPE_IN_QUERY_ACTION)
	}
	if selectClause.IsPresent() {
		queryPipeline = b.builder.WithTrailingSkipped(queryPipeline, selectClause,
			&common.ERROR_SELECT_CLAUSE_IN_QUERY_ACTION)
	}
	if collectClause.IsPresent() {
		queryPipeline = b.builder.WithTrailingSkipped(queryPipeline, collectClause,
			&common.ERROR_COLLECT_CLAUSE_IN_QUERY_ACTION)
	}
	b.startContext(common.PARSER_RULE_CONTEXT_DO_CLAUSE)
	doKeyword := b.parseDoKeyword()
	blockStmt := b.parseBlockNode()
	b.endContext()
	return b.builder.CreateQueryActionNode(queryPipeline, doKeyword, blockStmt)
}

func (b *ballerinaParser) parseDoKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.DO_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_DO_KEYWORD)
		return b.parseDoKeyword()
	}
}

func (b *ballerinaParser) parseOptionalFieldAccessExpression(lhsExpr build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	optionalFieldAccessToken := b.parseOptionalChainingToken()
	fieldName := b.parseFieldAccessIdentifier(isInConditionalExpr)
	return b.builder.CreateOptionalFieldAccessExpressionNode(lhsExpr, optionalFieldAccessToken, fieldName)
}

func (b *ballerinaParser) parseOptionalChainingToken() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPTIONAL_CHAINING_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OPTIONAL_CHAINING_TOKEN)
		return b.parseOptionalChainingToken()
	}
}

func (b *ballerinaParser) parseConditionalExpression(lhsExpr build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CONDITIONAL_EXPRESSION)
	questionMark := b.parseQuestionMark()
	middleExpr := b.parseExpressionWithConditional(operatorPrecedenceAnonFuncOrLet, true, false, true)
	if b.peek().Kind() != cst.COLON_TOKEN {
		if middleExpr.Kind() == cst.CONDITIONAL_EXPRESSION {
			innerConditionalExpr := middleExpr
			innerMiddleExpr := b.builder.ConditionalExpressionMiddleExpression(innerConditionalExpr)
			rightMostQNameRef := b.getQualifiedNameRefNode(innerMiddleExpr, false)
			if rightMostQNameRef.IsPresent() {
				middleExpr = b.generateConditionalExprForRightMost(b.builder.ConditionalExpressionLhsExpression(innerConditionalExpr),
					b.builder.ConditionalExpressionQuestionMarkToken(innerConditionalExpr), innerMiddleExpr, rightMostQNameRef)
				b.endContext()
				return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr,
					b.builder.ConditionalExpressionColonToken(innerConditionalExpr), b.builder.ConditionalExpressionEndExpression(innerConditionalExpr))
			}
			leftMostQNameRef := b.getQualifiedNameRefNode(innerMiddleExpr, true)
			if leftMostQNameRef.IsPresent() {
				middleExpr = b.generateConditionalExprForLeftMost(b.builder.ConditionalExpressionLhsExpression(innerConditionalExpr),
					b.builder.ConditionalExpressionQuestionMarkToken(innerConditionalExpr), innerMiddleExpr, leftMostQNameRef)
				b.endContext()
				return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr,
					b.builder.ConditionalExpressionColonToken(innerConditionalExpr), b.builder.ConditionalExpressionEndExpression(innerConditionalExpr))
			}
		}
		rightMostQNameRef := b.getQualifiedNameRefNode(middleExpr, false)
		if rightMostQNameRef.IsPresent() {
			b.endContext()
			return b.generateConditionalExprForRightMost(lhsExpr, questionMark, middleExpr, rightMostQNameRef)
		}
		leftMostQNameRef := b.getQualifiedNameRefNode(middleExpr, true)
		if leftMostQNameRef.IsPresent() {
			b.endContext()
			return b.generateConditionalExprForLeftMost(lhsExpr, questionMark, middleExpr, leftMostQNameRef)
		}
	}
	return b.parseConditionalExprRhs(lhsExpr, questionMark, middleExpr, isInConditionalExpr)
}

func (b *ballerinaParser) generateConditionalExprForRightMost(lhsExpr build.TransientNode, questionMark build.TransientNode, middleExpr build.TransientNode, rightMostQualifiedNameRef build.TransientNode) build.TransientNode {
	qualifiedNameRef, ok := rightMostQualifiedNameRef, cst.TypeOf(rightMostQualifiedNameRef.Kind()) == cst.TypeQualifiedNameReferenceNode
	if !ok {
		b.internalError("expected STQualifiedNameReferenceNode")
		return build.TransientNode{}
	}
	endExpr := b.builder.CreateSimpleNameReferenceNode(b.builder.QualifiedNameReferenceIdentifier(qualifiedNameRef))
	simpleNameRef := b.getSimpleNameRefNode(b.builder.QualifiedNameReferenceModulePrefix(qualifiedNameRef))
	middleExpr = b.builder.Replace(middleExpr, rightMostQualifiedNameRef, simpleNameRef)
	return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr, b.builder.QualifiedNameReferenceColon(qualifiedNameRef),
		endExpr)
}

func (b *ballerinaParser) generateConditionalExprForLeftMost(lhsExpr build.TransientNode, questionMark build.TransientNode, middleExpr build.TransientNode, leftMostQualifiedNameRef build.TransientNode) build.TransientNode {
	qualifiedNameRef, ok := leftMostQualifiedNameRef, cst.TypeOf(leftMostQualifiedNameRef.Kind()) == cst.TypeQualifiedNameReferenceNode
	if !ok {
		b.internalError("expected STQualifiedNameReferenceNode")
		return build.TransientNode{}
	}
	simpleNameRef := b.builder.CreateSimpleNameReferenceNode(b.builder.QualifiedNameReferenceIdentifier(qualifiedNameRef))
	endExpr := b.builder.Replace(middleExpr, leftMostQualifiedNameRef, simpleNameRef)
	middleExpr = b.getSimpleNameRefNode(b.builder.QualifiedNameReferenceModulePrefix(qualifiedNameRef))
	return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr, b.builder.QualifiedNameReferenceColon(qualifiedNameRef),
		endExpr)
}

func (b *ballerinaParser) parseConditionalExprRhs(lhsExpr build.TransientNode, questionMark build.TransientNode, middleExpr build.TransientNode, isInConditionalExpr bool) build.TransientNode {
	colon := b.parseColon()
	b.endContext()
	endExpr := b.parseExpressionWithConditional(operatorPrecedenceAnonFuncOrLet, true, false,
		isInConditionalExpr || b.canStartConditionalExpr(middleExpr))
	return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr, colon, endExpr)
}

// isInConditionalMiddleExpr reports whether the expression being parsed can end the middle operand of
// an enclosing conditional expression, as `x is int?[]` does in `c ? x is int?[] : false`.
func (b *ballerinaParser) isInConditionalMiddleExpr() bool {
	for _, context := range slices.Backward(b.errorHandler.GetContextStack()) {
		switch context {
		case common.PARSER_RULE_CONTEXT_CONDITIONAL_EXPRESSION:
			return true
		case common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION,
			common.PARSER_RULE_CONTEXT_SELECT_CLAUSE,
			common.PARSER_RULE_CONTEXT_COLLECT_CLAUSE:
			// A query expression has no closing token, so its last clause can end the operand.
			continue
		default:
			return false
		}
	}
	return false
}

// canStartConditionalExpr reports whether an expression that was parsed with a type test against an
// array of an optional type can instead be the start of a conditional expression, up to its colon. For
// example, `x is int?[7].length()` can be `x is int ? [7].length()`.
func (b *ballerinaParser) canStartConditionalExpr(expr build.TransientNode) bool {
	if expr.Kind() == cst.CONDITIONAL_EXPRESSION &&
		b.canStartConditionalExpr(b.builder.ConditionalExpressionMiddleExpression(expr)) {
		return true
	}
	for expr.IsPresent() {
		if b.endsInConditionalExprStart(expr) {
			return true
		}
		expr, _ = b.getOuterOperands(expr)
	}
	return false
}

// endsInConditionalExprStart reports whether the type test or operand that ends an expression can start a
// conditional expression.
func (b *ballerinaParser) endsInConditionalExprStart(expr build.TransientNode) bool {
	if expr.Kind() == cst.TYPE_TEST_EXPRESSION {
		return b.endsInOptionalArrayTypeDesc(b.builder.TypeTestExpressionTypeDescriptor(expr))
	}
	_, rightOperand := b.getOuterOperands(expr)
	return rightOperand.IsPresent() && b.canStartConditionalExpr(rightOperand)
}

// getOuterOperands returns the expression that an expression starts with and the node that it ends with.
// The first is absent if the expression starts with a token or a clause, and the last if it ends with a
// token or a list.
func (b *ballerinaParser) getOuterOperands(expr build.TransientNode) (build.TransientNode, build.TransientNode) {
	var first, last build.TransientNode
	for slot := range b.builder.Slots(expr) {
		if !slot.IsPresent() {
			continue
		}
		if !first.IsPresent() {
			first = slot
		}
		last = slot
	}
	if !b.isExpression(first.Kind()) {
		first = build.TransientNode{}
	}
	if last.IsToken() || last.Kind() == cst.LIST {
		last = build.TransientNode{}
	}
	return first, last
}

// addConditionalExprEnd adds a colon and an end expression to an expression for which
// canStartConditionalExpr is true.
func (b *ballerinaParser) addConditionalExprEnd(expr build.TransientNode, colon build.TransientNode, endExpr build.TransientNode) build.TransientNode {
	if expr.Kind() == cst.CONDITIONAL_EXPRESSION {
		innerEndExpr := b.builder.ConditionalExpressionEndExpression(expr)
		if b.canStartConditionalExpr(innerEndExpr) {
			return b.builder.Replace(expr, innerEndExpr, b.addConditionalExprEnd(innerEndExpr, colon, endExpr))
		}
		middleExpr := b.builder.ConditionalExpressionMiddleExpression(expr)
		if b.canStartConditionalExpr(middleExpr) {
			// The existing colon and end expression belong to the middle expression:
			// `c ? x is int?[1] : [0]` becomes `c ? (x is int ? [1] : [0])` before the new ones are added.
			middleExpr = b.addConditionalExprEnd(middleExpr, b.builder.ConditionalExpressionColonToken(expr),
				innerEndExpr)
			return b.builder.CreateConditionalExpressionNode(b.builder.ConditionalExpressionLhsExpression(expr),
				b.builder.ConditionalExpressionQuestionMarkToken(expr), middleExpr, colon, endExpr)
		}
	}
	if !b.endsInConditionalExprStart(expr) {
		// What follows the type test belongs to the middle expression.
		leftOperand, _ := b.getOuterOperands(expr)
		for !b.endsInConditionalExprStart(leftOperand) {
			leftOperand, _ = b.getOuterOperands(leftOperand)
		}
		conditionalExpr := b.addConditionalExprEnd(leftOperand, colon, endExpr)
		middleExpr := b.builder.Replace(expr, leftOperand,
			b.builder.ConditionalExpressionMiddleExpression(conditionalExpr))
		return b.builder.CreateConditionalExpressionNode(b.builder.ConditionalExpressionLhsExpression(conditionalExpr),
			b.builder.ConditionalExpressionQuestionMarkToken(conditionalExpr), middleExpr, colon, endExpr)
	}
	if expr.Kind() == cst.TYPE_TEST_EXPRESSION {
		typeDesc, questionMark, middleExpr := b.splitOptionalArrayTypeDesc(b.builder.TypeTestExpressionTypeDescriptor(expr))
		lhsExpr := b.builder.CreateTypeTestExpressionNode(b.builder.TypeTestExpressionExpression(expr),
			b.builder.TypeTestExpressionIsKeyword(expr), typeDesc)
		return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr, colon, endExpr)
	}
	_, rightOperand := b.getOuterOperands(expr)
	conditionalExpr := b.addConditionalExprEnd(rightOperand, colon, endExpr)
	if expr.Kind() != cst.BINARY_EXPRESSION || conditionalExpr.Kind() != cst.CONDITIONAL_EXPRESSION {
		// Expressions such as queries and `trap` bind less tightly than a conditional expression, so it
		// stays inside them.
		return b.builder.Replace(expr, rightOperand, conditionalExpr)
	}
	lhsExpr := b.builder.CreateBinaryExpressionNode(cst.BINARY_EXPRESSION, b.builder.BinaryExpressionLhsExpr(expr),
		b.builder.BinaryExpressionOperator(expr), b.builder.ConditionalExpressionLhsExpression(conditionalExpr))
	return b.builder.CreateConditionalExpressionNode(lhsExpr,
		b.builder.ConditionalExpressionQuestionMarkToken(conditionalExpr),
		b.builder.ConditionalExpressionMiddleExpression(conditionalExpr), colon, endExpr)
}

// endsInOptionalArrayTypeDesc reports whether a type descriptor ends in an array of an optional type
// whose dimensions can also be a list constructor followed by member accesses, as in `int?[7]`.
func (b *ballerinaParser) endsInOptionalArrayTypeDesc(typeDesc build.TransientNode) bool {
	switch typeDesc.Kind() {
	case cst.UNION_TYPE_DESC:
		return b.endsInOptionalArrayTypeDesc(b.builder.UnionTypeDescriptorRightTypeDesc(typeDesc))
	case cst.INTERSECTION_TYPE_DESC:
		return b.endsInOptionalArrayTypeDesc(b.builder.IntersectionTypeDescriptorRightTypeDesc(typeDesc))
	case cst.ARRAY_TYPE_DESC:
		if b.builder.ArrayTypeDescriptorMemberTypeDesc(typeDesc).Kind() != cst.OPTIONAL_TYPE_DESC {
			return false
		}
		dimensions := b.builder.ArrayTypeDescriptorDimensions(typeDesc)
		for i := range b.builder.ListLen(dimensions) {
			length := b.builder.ArrayDimensionArrayLength(b.builder.ListAt(dimensions, i))
			isEmptyMemberAccess := i > 0 && !length.IsPresent()
			if isEmptyMemberAccess || length.Kind() == cst.ASTERISK_LITERAL {
				return false
			}
		}
		return true
	default:
		return false
	}
}

// splitOptionalArrayTypeDesc splits a type descriptor for which endsInOptionalArrayTypeDesc is true
// into the type descriptor before the question mark, the question mark, and the dimensions as an
// expression: `string|int?[7]` becomes `string|int`, `?` and `[7]`.
func (b *ballerinaParser) splitOptionalArrayTypeDesc(typeDesc build.TransientNode) (build.TransientNode, build.TransientNode, build.TransientNode) {
	switch typeDesc.Kind() {
	case cst.UNION_TYPE_DESC:
		rightTypeDesc, questionMark, expr := b.splitOptionalArrayTypeDesc(b.builder.UnionTypeDescriptorRightTypeDesc(typeDesc))
		return b.createUnionTypeDesc(b.builder.UnionTypeDescriptorLeftTypeDesc(typeDesc),
			b.builder.UnionTypeDescriptorPipeToken(typeDesc), rightTypeDesc), questionMark, expr
	case cst.INTERSECTION_TYPE_DESC:
		rightTypeDesc, questionMark, expr := b.splitOptionalArrayTypeDesc(b.builder.IntersectionTypeDescriptorRightTypeDesc(typeDesc))
		return b.createIntersectionTypeDesc(b.builder.IntersectionTypeDescriptorLeftTypeDesc(typeDesc),
			b.builder.IntersectionTypeDescriptorBitwiseAndToken(typeDesc), rightTypeDesc), questionMark, expr
	default:
		optionalTypeDesc := b.builder.ArrayTypeDescriptorMemberTypeDesc(typeDesc)
		return b.builder.OptionalTypeDescriptorTypeDescriptor(optionalTypeDesc),
			b.builder.OptionalTypeDescriptorQuestionMarkToken(optionalTypeDesc),
			b.getExprFromArrayDimensions(b.builder.ArrayTypeDescriptorDimensions(typeDesc))
	}
}

func (b *ballerinaParser) getExprFromArrayDimensions(dimensions build.TransientNode) build.TransientNode {
	var expr build.TransientNode
	for i := range b.builder.ListLen(dimensions) {
		dimension := b.builder.ListAt(dimensions, i)
		openBracket := b.builder.ArrayDimensionOpenBracket(dimension)
		closeBracket := b.builder.ArrayDimensionCloseBracket(dimension)
		members := b.builder.EmptyList()
		if length := b.builder.ArrayDimensionArrayLength(dimension); length.IsPresent() {
			members = b.builder.List([]build.TransientNode{length})
		}
		if i == 0 {
			expr = b.builder.CreateListConstructorExpressionNode(openBracket, members, closeBracket)
		} else {
			expr = b.builder.CreateIndexedExpressionNode(expr, openBracket, members, closeBracket)
		}
	}
	return expr
}

func (b *ballerinaParser) parseEnumDeclaration(metadata build.TransientNode, qualifier build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MODULE_ENUM_DECLARATION)
	enumKeywordToken := b.parseEnumKeyword()
	identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_MODULE_ENUM_NAME)
	openBraceToken := b.parseOpenBrace()
	enumMemberList := b.parseEnumMemberList()
	closeBraceToken := b.parseCloseBrace()
	semicolon := b.parseOptionalSemicolon()
	b.endContext()
	enumDecl := b.builder.CreateEnumDeclarationNode(metadata, qualifier, enumKeywordToken, identifier,
		openBraceToken, enumMemberList, closeBraceToken, semicolon)
	return b.cloneWithDiagnosticIfListEmpty(enumMemberList, enumDecl,
		&common.ERROR_MISSING_ENUM_MEMBER)
}

func (b *ballerinaParser) parseEnumKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ENUM_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ENUM_KEYWORD)
		return b.parseEnumKeyword()
	}
}

func (b *ballerinaParser) parseEnumMemberList() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ENUM_MEMBER_LIST)
	if b.peek().Kind() == cst.CLOSE_BRACE_TOKEN {
		return b.builder.EmptyList()
	}
	enumMemberList := b.builder.Scratch()
	enumMember := b.parseEnumMember()
	var enumMemberRhs build.TransientNode
	for b.peek().Kind() != cst.CLOSE_BRACE_TOKEN {
		enumMemberRhs = b.parseEnumMemberEnd()
		if !enumMemberRhs.IsPresent() {
			break
		}
		enumMemberList = append(enumMemberList, enumMember)
		enumMemberList = append(enumMemberList, enumMemberRhs)
		enumMember = b.parseEnumMember()
	}
	enumMemberList = append(enumMemberList, enumMember)
	b.endContext()
	enumMemberListList := b.builder.List(enumMemberList)
	b.builder.Release(enumMemberList)
	return enumMemberListList
}

func (b *ballerinaParser) parseEnumMember() build.TransientNode {
	var metadata build.TransientNode
	switch b.peek().Kind() {
	case cst.DOCUMENTATION_STRING, cst.AT_TOKEN:
		metadata = b.parseMetaData()
	default:
		metadata = build.TransientNode{}
	}
	identifierNode := b.parseIdentifier(common.PARSER_RULE_CONTEXT_ENUM_MEMBER_NAME)
	return b.parseEnumMemberRhs(metadata, identifierNode)
}

func (b *ballerinaParser) parseEnumMemberRhs(metadata build.TransientNode, identifierNode build.TransientNode) build.TransientNode {
	var equalToken build.TransientNode
	var constExprNode build.TransientNode
	switch b.peek().Kind() {
	case cst.EQUAL_TOKEN:
		equalToken = b.parseAssignOp()
		constExprNode = b.parseExpression()
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		equalToken = build.TransientNode{}
		constExprNode = build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ENUM_MEMBER_RHS)
		return b.parseEnumMemberRhs(metadata, identifierNode)
	}
	return b.builder.CreateEnumMemberNode(metadata, identifierNode, equalToken, constExprNode)
}

func (b *ballerinaParser) parseEnumMemberEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ENUM_MEMBER_END)
		return b.parseEnumMemberEnd()
	}
}

func (b *ballerinaParser) parseTransactionStmtOrVarDecl(annots build.TransientNode, qualifiers []build.TransientNode, transactionKeyword build.TransientNode) (build.TransientNode, []build.TransientNode) {
	switch b.peek().Kind() {
	case cst.OPEN_BRACE_TOKEN:
		b.reportInvalidStatementAnnots(annots, qualifiers)
		b.reportInvalidQualifierList(qualifiers)
		return b.parseTransactionStatement(transactionKeyword), qualifiers
	case cst.COLON_TOKEN:
		if b.getNextNextToken().Kind() == cst.IDENTIFIER_TOKEN {
			typeDesc := b.parseQualifiedIdentifierWithPredeclPrefix(transactionKeyword, false)
			return b.parseVarDeclTypeDescRhs(typeDesc, annots, qualifiers, true, false)
		}
		fallthrough
	default:
		solution := b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TRANSACTION_STMT_RHS_OR_TYPE_REF)
		if (solution.Action == actionKeep) || ((solution.Action == actionInsert) && (solution.TokenKind == cst.COLON_TOKEN)) {
			typeDesc := b.parseQualifiedIdentifierWithPredeclPrefix(transactionKeyword, false)
			return b.parseVarDeclTypeDescRhs(typeDesc, annots, qualifiers, true, false)
		}
		return b.parseTransactionStmtOrVarDecl(annots, qualifiers, transactionKeyword)
	}
}

func (b *ballerinaParser) parseTransactionStatement(transactionKeyword build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TRANSACTION_STMT)
	blockStmt := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateTransactionStatementNode(transactionKeyword, blockStmt, onFailClause)
}

func (b *ballerinaParser) parseCommitAction() build.TransientNode {
	commitKeyword := b.parseCommitKeyword()
	return b.builder.CreateCommitActionNode(commitKeyword)
}

func (b *ballerinaParser) parseCommitKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COMMIT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COMMIT_KEYWORD)
		return b.parseCommitKeyword()
	}
}

func (b *ballerinaParser) parseRetryStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RETRY_STMT)
	retryKeyword := b.parseRetryKeyword()
	retryStmt := b.parseRetryKeywordRhs(retryKeyword)
	return retryStmt
}

func (b *ballerinaParser) parseRetryKeywordRhs(retryKeyword build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.LT_TOKEN:
		return b.parseRetryTypeParamRhs(retryKeyword, b.parseTypeParameter())
	case cst.OPEN_PAREN_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.TRANSACTION_KEYWORD:
		return b.parseRetryTypeParamRhs(retryKeyword, build.TransientNode{})
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RETRY_KEYWORD_RHS)
		return b.parseRetryKeywordRhs(retryKeyword)
	}
}

func (b *ballerinaParser) parseRetryTypeParamRhs(retryKeyword build.TransientNode, typeParam build.TransientNode) build.TransientNode {
	var args build.TransientNode
	switch b.peek().Kind() {
	case cst.OPEN_PAREN_TOKEN:
		args = b.parseParenthesizedArgList()
	case cst.OPEN_BRACE_TOKEN,
		cst.TRANSACTION_KEYWORD:
		args = build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RETRY_TYPE_PARAM_RHS)
		return b.parseRetryTypeParamRhs(retryKeyword, typeParam)
	}
	blockStmt := b.parseRetryBody()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateRetryStatementNode(retryKeyword, typeParam, args, blockStmt, onFailClause)
}

func (b *ballerinaParser) parseRetryBody() build.TransientNode {
	switch b.peek().Kind() {
	case cst.OPEN_BRACE_TOKEN:
		return b.parseBlockNode()
	case cst.TRANSACTION_KEYWORD:
		return b.parseTransactionStatement(b.consume())
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RETRY_BODY)
		return b.parseRetryBody()
	}
}

func (b *ballerinaParser) parseOptionalOnFailClause() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.ON_KEYWORD {
		return b.parseOnFailClause()
	}
	if b.isEndOfRegularCompoundStmt(nextToken.Kind()) {
		return build.TransientNode{}
	}
	b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_REGULAR_COMPOUND_STMT_RHS)
	return b.parseOptionalOnFailClause()
}

func (b *ballerinaParser) isEndOfRegularCompoundStmt(nodeKind cst.SyntaxKind) bool {
	switch nodeKind {
	case cst.CLOSE_BRACE_TOKEN, cst.SEMICOLON_TOKEN, cst.AT_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return b.isStatementStartingToken(nodeKind)
	}
}

func (b *ballerinaParser) isStatementStartingToken(nodeKind cst.SyntaxKind) bool {
	switch nodeKind {
	case cst.FINAL_KEYWORD, cst.IF_KEYWORD, cst.WHILE_KEYWORD, cst.DO_KEYWORD,
		cst.PANIC_KEYWORD, cst.CONTINUE_KEYWORD, cst.BREAK_KEYWORD, cst.RETURN_KEYWORD,
		cst.LOCK_KEYWORD, cst.OPEN_BRACE_TOKEN, cst.FORK_KEYWORD, cst.FOREACH_KEYWORD,
		cst.XMLNS_KEYWORD, cst.TRANSACTION_KEYWORD, cst.RETRY_KEYWORD, cst.ROLLBACK_KEYWORD,
		cst.MATCH_KEYWORD, cst.FAIL_KEYWORD, cst.CHECK_KEYWORD, cst.CHECKPANIC_KEYWORD,
		cst.TRAP_KEYWORD, cst.START_KEYWORD, cst.FLUSH_KEYWORD, cst.LEFT_ARROW_TOKEN,
		cst.WAIT_KEYWORD, cst.COMMIT_KEYWORD, cst.WORKER_KEYWORD, cst.TYPE_KEYWORD,
		cst.CONST_KEYWORD:
		return true
	default:
		if b.isTypeStartingToken(nodeKind) {
			return true
		}
		if b.isValidExpressionStart(nodeKind, 1) {
			return true
		}
		return false
	}
}

func (b *ballerinaParser) parseOnFailClause() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ON_FAIL_CLAUSE)
	onKeyword := b.parseOnKeyword()
	failKeyword := b.parseFailKeyword()
	typedBindingPattern := b.parseOnfailOptionalBP()
	blockStatement := b.parseBlockNode()
	b.endContext()
	return b.builder.CreateOnFailClauseNode(onKeyword, failKeyword, typedBindingPattern,
		blockStatement)
}

func (b *ballerinaParser) parseOnfailOptionalBP() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.OPEN_BRACE_TOKEN {
		return build.TransientNode{}
	} else if b.isTypeStartingToken(nextToken.Kind()) {
		return b.parseTypedBindingPattern()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_ON_FAIL_OPTIONAL_BINDING_PATTERN)
		return b.parseOnfailOptionalBP()
	}
}

func (b *ballerinaParser) parseTypedBindingPattern() build.TransientNode {
	typeDescriptor := b.parseTypeDescriptorWithoutQualifiers(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true, false, typePrecedenceDefault)
	bindingPattern := b.parseBindingPattern()
	return b.builder.CreateTypedBindingPatternNode(typeDescriptor, bindingPattern)
}

func (b *ballerinaParser) parseRetryKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RETRY_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RETRY_KEYWORD)
		return b.parseRetryKeyword()
	}
}

func (b *ballerinaParser) parseRollbackStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ROLLBACK_STMT)
	rollbackKeyword := b.parseRollbackKeyword()
	var expression build.TransientNode
	if b.peek().Kind() == cst.SEMICOLON_TOKEN {
		expression = build.TransientNode{}
	} else {
		expression = b.parseExpression()
	}
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateRollbackStatementNode(rollbackKeyword, expression, semicolon)
}

func (b *ballerinaParser) parseRollbackKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ROLLBACK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ROLLBACK_KEYWORD)
		return b.parseRollbackKeyword()
	}
}

func (b *ballerinaParser) parseTransactionalExpression() build.TransientNode {
	transactionalKeyword := b.parseTransactionalKeyword()
	return b.builder.CreateTransactionalExpressionNode(transactionalKeyword)
}

func (b *ballerinaParser) parseTransactionalKeyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TRANSACTIONAL_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TRANSACTIONAL_KEYWORD)
		return b.parseTransactionalKeyword()
	}
}

func (b *ballerinaParser) parseByteArrayLiteral() build.TransientNode {
	var ty build.TransientNode
	if b.peek().Kind() == cst.BASE16_KEYWORD {
		ty = b.parseBase16Keyword()
	} else {
		ty = b.parseBase64Keyword()
	}
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	if startingBackTick.IsMissing() {
		startingBackTick = b.builder.MissingToken(cst.BACKTICK_TOKEN)
		endingBackTick := b.builder.MissingToken(cst.BACKTICK_TOKEN)
		content := build.TransientNode{}
		byteArrayLiteral := b.builder.CreateByteArrayLiteralNode(ty, startingBackTick, content, endingBackTick)
		byteArrayLiteral = b.builder.AddDiagnostic(byteArrayLiteral, &common.ERROR_MISSING_BYTE_ARRAY_CONTENT)
		return byteArrayLiteral
	}
	content := b.parseByteArrayContent()
	return b.parseByteArrayLiteralWithContent(ty, startingBackTick, content)
}

func (b *ballerinaParser) parseByteArrayLiteralWithContent(typeKeyword build.TransientNode, startingBackTick build.TransientNode, byteArrayContent build.TransientNode) build.TransientNode {
	content := build.TransientNode{}
	newStartingBackTick := startingBackTick
	items, ok := byteArrayContent, byteArrayContent.Kind() == cst.LIST
	if !ok {
		b.internalError("byteArrayContent is not a STNodeList")
		return build.TransientNode{}
	}
	if b.builder.ListLen(items) == 1 {
		item := b.builder.ListAt(items, 0)
		if (typeKeyword.Kind() == cst.BASE16_KEYWORD) && (!isValidBase16LiteralContent(b.builder.SourceText(item))) {
			newStartingBackTick = b.builder.WithTrailingSkipped(startingBackTick, item,
				&common.ERROR_INVALID_BASE16_CONTENT_IN_BYTE_ARRAY_LITERAL)
		} else if (typeKeyword.Kind() == cst.BASE64_KEYWORD) && (!isValidBase64LiteralContent(b.builder.SourceText(item))) {
			newStartingBackTick = b.builder.WithTrailingSkipped(startingBackTick, item,
				&common.ERROR_INVALID_BASE64_CONTENT_IN_BYTE_ARRAY_LITERAL)
		} else if item.Kind() != cst.TEMPLATE_STRING {
			newStartingBackTick = b.builder.WithTrailingSkipped(startingBackTick, item,
				&common.ERROR_INVALID_CONTENT_IN_BYTE_ARRAY_LITERAL)
		} else {
			content = item
		}
	} else if b.builder.ListLen(items) > 1 {
		clonedStartingBackTick := startingBackTick
		for index := 0; index < b.builder.ListLen(items); index++ {
			item := b.builder.ListAt(items, index)
			clonedStartingBackTick = b.builder.WithTrailingSkipped(clonedStartingBackTick, item, nil)
		}
		newStartingBackTick = b.builder.AddDiagnostic(clonedStartingBackTick, &common.ERROR_INVALID_CONTENT_IN_BYTE_ARRAY_LITERAL)
	}
	endingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_END)
	return b.builder.CreateByteArrayLiteralNode(typeKeyword, newStartingBackTick, content, endingBackTick)
}

func (b *ballerinaParser) parseBase16Keyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BASE16_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BASE16_KEYWORD)
		return b.parseBase16Keyword()
	}
}

func (b *ballerinaParser) parseBase64Keyword() build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BASE64_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BASE64_KEYWORD)
		return b.parseBase64Keyword()
	}
}

func (b *ballerinaParser) parseByteArrayContent() build.TransientNode {
	nextToken := b.peek()
	items := b.builder.Scratch()
	for !b.isEndOfBacktickContent(nextToken.Kind()) {
		content := b.parseTemplateItem()
		items = append(items, content)
		nextToken = b.peek()
	}
	itemsList := b.builder.List(items)
	b.builder.Release(items)
	return itemsList
}

func (b *ballerinaParser) parseXMLFilterExpression(lhsExpr build.TransientNode) build.TransientNode {
	xmlNamePatternChain := b.parseXMLFilterExpressionRhs()
	return b.builder.CreateXMLFilterExpressionNode(lhsExpr, xmlNamePatternChain)
}

func (b *ballerinaParser) parseXMLFilterExpressionRhs() build.TransientNode {
	dotLTToken := b.parseDotLTToken()
	return b.parseXMLNamePatternChain(dotLTToken)
}

func (b *ballerinaParser) parseXMLNamePatternChain(startToken build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_XML_NAME_PATTERN)
	xmlNamePattern := b.parseXMLNamePattern()
	gtToken := b.parseGTToken()
	b.endContext()
	startToken = b.cloneWithDiagnosticIfListEmpty(xmlNamePattern, startToken,
		&common.ERROR_MISSING_XML_ATOMIC_NAME_PATTERN)
	return b.builder.CreateXMLNamePatternChainingNode(startToken, xmlNamePattern, gtToken)
}

func (b *ballerinaParser) parseXMLStepExtends() build.TransientNode {
	nextToken := b.peek()
	if b.isEndOfXMLStepExtend(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	xmlStepExtendList := b.builder.Scratch()
	b.startContext(common.PARSER_RULE_CONTEXT_XML_STEP_EXTENDS)
	var stepExtension build.TransientNode
	for !b.isEndOfXMLStepExtend(nextToken.Kind()) {
		if nextToken.Kind() == cst.DOT_TOKEN {
			stepExtension = b.parseXMLStepMethodCallExtend()
		} else if nextToken.Kind() == cst.DOT_LT_TOKEN {
			stepExtension = b.parseXMLFilterExpressionRhs()
		} else {
			stepExtension = b.parseXMLIndexedStepExtend()
		}
		xmlStepExtendList = append(xmlStepExtendList, stepExtension)
		nextToken = b.peek()
	}
	b.endContext()
	xmlStepExtendListList := b.builder.List(xmlStepExtendList)
	b.builder.Release(xmlStepExtendList)
	return xmlStepExtendListList
}

func (b *ballerinaParser) parseXMLIndexedStepExtend() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MEMBER_ACCESS_KEY_EXPR)
	openBracket := b.parseOpenBracket()
	keyExpr := b.parseKeyExpr(true)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	return b.builder.CreateXMLStepIndexedExtendNode(openBracket, keyExpr, closeBracket)
}

func (b *ballerinaParser) parseXMLStepMethodCallExtend() build.TransientNode {
	dotToken := b.parseDotToken()
	methodName := b.parseMethodName()
	parenthesizedArgsList := b.parseParenthesizedArgList()
	return b.builder.CreateXMLStepMethodCallExtendNode(dotToken, methodName, parenthesizedArgsList)
}

func (b *ballerinaParser) parseMethodName() build.TransientNode {
	if b.isSpecialMethodName(b.peek()) {
		return b.getKeywordAsSimpleNameRef()
	}
	return b.builder.CreateSimpleNameReferenceNode(b.parseIdentifier(common.PARSER_RULE_CONTEXT_IDENTIFIER))
}

func (b *ballerinaParser) parseDotLTToken() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.DOT_LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_DOT_LT_TOKEN)
		return b.parseDotLTToken()
	}
}

func (b *ballerinaParser) parseXMLNamePattern() build.TransientNode {
	var xmlAtomicNamePatternList []build.TransientNode
	nextToken := b.peek()
	if b.isEndOfXMLNamePattern(nextToken.Kind()) {
		return b.builder.List(xmlAtomicNamePatternList)
	}
	xmlAtomicNamePattern := b.parseXMLAtomicNamePattern()
	xmlAtomicNamePatternList = append(xmlAtomicNamePatternList, xmlAtomicNamePattern)
	var separator build.TransientNode
	for !b.isEndOfXMLNamePattern(b.peek().Kind()) {
		separator = b.parseXMLNamePatternSeparator()
		if !separator.IsPresent() {
			break
		}
		xmlAtomicNamePatternList = append(xmlAtomicNamePatternList, separator)
		xmlAtomicNamePattern = b.parseXMLAtomicNamePattern()
		xmlAtomicNamePatternList = append(xmlAtomicNamePatternList, xmlAtomicNamePattern)
	}
	return b.builder.List(xmlAtomicNamePatternList)
}

func (b *ballerinaParser) isEndOfXMLNamePattern(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.GT_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) isEndOfXMLStepExtend(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.OPEN_BRACKET_TOKEN, cst.DOT_LT_TOKEN:
		return false
	case cst.DOT_TOKEN:
		return b.peekN(3).Kind() != cst.OPEN_PAREN_TOKEN
	default:
		return true
	}
}

func (b *ballerinaParser) parseXMLNamePatternSeparator() build.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.PIPE_TOKEN:
		return b.consume()
	case cst.GT_TOKEN, cst.EOF_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_XML_NAME_PATTERN_RHS)
		return b.parseXMLNamePatternSeparator()
	}
}

func (b *ballerinaParser) parseXMLAtomicNamePattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_XML_ATOMIC_NAME_PATTERN)
	atomicNamePattern := b.parseXMLAtomicNamePatternBody()
	b.endContext()
	return atomicNamePattern
}

func (b *ballerinaParser) parseXMLAtomicNamePatternBody() build.TransientNode {
	token := b.peek()
	var identifier build.TransientNode
	switch token.Kind() {
	case cst.ASTERISK_TOKEN:
		return b.consume()
	case cst.IDENTIFIER_TOKEN:
		identifier = b.consume()
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_XML_ATOMIC_NAME_PATTERN_START)
		return b.parseXMLAtomicNamePatternBody()
	}
	return b.parseXMLAtomicNameIdentifier(identifier)
}

func (b *ballerinaParser) parseXMLAtomicNameIdentifier(identifier build.TransientNode) build.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COLON_TOKEN {
		colon := b.consume()
		nextToken := b.peek()
		if (nextToken.Kind() == cst.IDENTIFIER_TOKEN) || (nextToken.Kind() == cst.ASTERISK_TOKEN) {
			endToken := b.consume()
			return b.builder.CreateXMLAtomicNamePatternNode(identifier, colon, endToken)
		}
	}
	return b.builder.CreateSimpleNameReferenceNode(identifier)
}

func (b *ballerinaParser) parseXMLStepExpression(lhsExpr build.TransientNode) build.TransientNode {
	xmlStepStart := b.parseXMLStepStart()
	xmlStepExtends := b.parseXMLStepExtends()
	return b.builder.CreateXMLStepExpressionNode(lhsExpr, xmlStepStart, xmlStepExtends)
}

func (b *ballerinaParser) parseXMLStepStart() build.TransientNode {
	token := b.peek()
	var startToken build.TransientNode
	switch token.Kind() {
	case cst.SLASH_ASTERISK_TOKEN:
		return b.consume()
	case cst.DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN:
		startToken = b.parseDoubleSlashDoubleAsteriskLTToken()
	case cst.SLASH_LT_TOKEN:
		startToken = b.consume()
	default:
		startToken = b.parseSlashLTToken()
	}
	return b.parseXMLNamePatternChain(startToken)
}

func (b *ballerinaParser) parseSlashLTToken() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.SLASH_LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_SLASH_LT_TOKEN)
		return b.parseSlashLTToken()
	}
}

func (b *ballerinaParser) parseDoubleSlashDoubleAsteriskLTToken() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN)
		return b.parseDoubleSlashDoubleAsteriskLTToken()
	}
}

func (b *ballerinaParser) parseMatchStatement() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MATCH_STMT)
	matchKeyword := b.parseMatchKeyword()
	actionOrExpr := b.parseActionOrExpression()
	b.startContext(common.PARSER_RULE_CONTEXT_MATCH_BODY)
	openBrace := b.parseOpenBrace()
	matchClausesList := b.builder.Scratch()
	for !b.isEndOfMatchClauses(b.peek().Kind()) {
		clause := b.parseMatchClause()
		matchClausesList = append(matchClausesList, clause)
	}
	matchClauses := b.builder.List(matchClausesList)
	b.builder.Release(matchClausesList)
	if b.isNodeListEmpty(matchClauses) {
		openBrace = b.builder.AddDiagnostic(openBrace, &common.ERROR_MATCH_STATEMENT_SHOULD_HAVE_ONE_OR_MORE_MATCH_CLAUSES)
	}
	closeBrace := b.parseCloseBrace()
	b.endContext()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateMatchStatementNode(matchKeyword, actionOrExpr, openBrace, matchClauses, closeBrace,
		onFailClause)
}

func (b *ballerinaParser) parseMatchKeyword() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.MATCH_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_MATCH_KEYWORD)
		return b.parseMatchKeyword()
	}
}

func (b *ballerinaParser) isEndOfMatchClauses(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACE_TOKEN, cst.TYPE_KEYWORD:
		return true
	default:
		return b.isEndOfStatements()
	}
}

func (b *ballerinaParser) parseMatchClause() build.TransientNode {
	matchPatterns := b.parseMatchPatternList()
	matchGuard := b.parseMatchGuard()
	rightDoubleArrow := b.parseDoubleRightArrow()
	blockStmt := b.parseBlockNode()
	if b.isNodeListEmpty(matchPatterns) {
		identifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		constantPattern := b.builder.CreateSimpleNameReferenceNode(identifier)
		matchPatterns = b.builder.List([]build.TransientNode{constantPattern})
		errorCode := &common.ERROR_MISSING_MATCH_PATTERN
		if matchGuard.IsPresent() {
			matchGuard = b.builder.AddDiagnostic(matchGuard, errorCode)
		} else {
			rightDoubleArrow = b.builder.AddDiagnostic(rightDoubleArrow, errorCode)
		}
	}
	return b.builder.CreateMatchClauseNode(matchPatterns, matchGuard, rightDoubleArrow, blockStmt)
}

func (b *ballerinaParser) parseMatchGuard() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IF_KEYWORD:
		ifKeyword := b.parseIfKeyword()
		expr := b.parseExpressionWithMatchGuard(defaultOpPrecedence, true, false, true, false)
		return b.builder.CreateMatchGuardNode(ifKeyword, expr)
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_MATCH_GUARD)
		return b.parseMatchGuard()
	}
}

func (b *ballerinaParser) parseMatchPatternList() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MATCH_PATTERN)
	matchClauses := b.builder.Scratch()
	for !b.isEndOfMatchPattern(b.peek().Kind()) {
		clause := b.parseMatchPattern()
		if !clause.IsPresent() {
			break
		}
		matchClauses = append(matchClauses, clause)
		seperator := b.parseMatchPatternListMemberRhs()
		if !seperator.IsPresent() {
			break
		}
		matchClauses = append(matchClauses, seperator)
	}
	b.endContext()
	matchClausesList := b.builder.List(matchClauses)
	b.builder.Release(matchClauses)
	return matchClausesList
}

func (b *ballerinaParser) isEndOfMatchPattern(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.PIPE_TOKEN, cst.IF_KEYWORD, cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseMatchPattern() build.TransientNode {
	nextToken := b.peek()
	if b.isPredeclaredIdentifier(nextToken.Kind()) {
		typeRefOrConstExpr := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_MATCH_PATTERN)
		return b.parseErrorMatchPatternOrConsPattern(typeRefOrConstExpr)
	}
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.PLUS_TOKEN,
		cst.MINUS_TOKEN,
		cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN:
		return b.parseSimpleConstExpr()
	case cst.VAR_KEYWORD:
		return b.parseVarTypedBindingPattern()
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseListMatchPattern()
	case cst.OPEN_BRACE_TOKEN:
		return b.parseMappingMatchPattern()
	case cst.ERROR_KEYWORD:
		return b.parseErrorMatchPattern()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_MATCH_PATTERN_START)
		return b.parseMatchPattern()
	}
}

func (b *ballerinaParser) parseMatchPatternListMemberRhs() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.PIPE_TOKEN:
		return b.parsePipeToken()
	case cst.IF_KEYWORD, cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_MATCH_PATTERN_LIST_MEMBER_RHS)
		return b.parseMatchPatternListMemberRhs()
	}
}

func (b *ballerinaParser) parseVarTypedBindingPattern() build.TransientNode {
	varKeyword := b.parseVarKeyword()
	varTypeDesc := b.createBuiltinSimpleNameReference(varKeyword)
	bindingPattern := b.parseBindingPattern()
	return b.builder.CreateTypedBindingPatternNode(varTypeDesc, bindingPattern)
}

func (b *ballerinaParser) parseVarKeyword() build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.VAR_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_VAR_KEYWORD)
		return b.parseVarKeyword()
	}
}

func (b *ballerinaParser) parseListMatchPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LIST_MATCH_PATTERN)
	openBracketToken := b.parseOpenBracket()
	var matchPatternList []build.TransientNode
	var listMatchPatternMemberRhs build.TransientNode
	isEndOfFields := false
	for !b.IsEndOfListMatchPattern() {
		listMatchPatternMember := b.parseListMatchPatternMember()
		matchPatternList = append(matchPatternList, listMatchPatternMember)
		listMatchPatternMemberRhs = b.parseListMatchPatternMemberRhs()
		if listMatchPatternMember.Kind() == cst.REST_MATCH_PATTERN {
			isEndOfFields = true
			break
		}
		if listMatchPatternMemberRhs.IsPresent() {
			matchPatternList = append(matchPatternList, listMatchPatternMemberRhs)
		} else {
			break
		}
	}
	for isEndOfFields && (listMatchPatternMemberRhs.IsPresent()) {
		b.updateLastNodeInListWithInvalidNode(matchPatternList, listMatchPatternMemberRhs, nil)
		if b.peek().Kind() == cst.CLOSE_BRACKET_TOKEN {
			break
		}
		invalidField := b.parseListMatchPatternMember()
		b.updateLastNodeInListWithInvalidNode(matchPatternList, invalidField,
			&common.ERROR_MATCH_PATTERN_AFTER_REST_MATCH_PATTERN)
		listMatchPatternMemberRhs = b.parseListMatchPatternMemberRhs()
	}
	matchPatternListNode := b.builder.List(matchPatternList)
	closeBracketToken := b.parseCloseBracket()
	b.endContext()
	return b.builder.CreateListMatchPatternNode(openBracketToken, matchPatternListNode, closeBracketToken)
}

func (b *ballerinaParser) IsEndOfListMatchPattern() bool {
	switch b.peek().Kind() {
	case cst.CLOSE_BRACKET_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseListMatchPatternMember() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestMatchPattern()
	default:
		return b.parseMatchPattern()
	}
}

func (b *ballerinaParser) parseRestMatchPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_REST_MATCH_PATTERN)
	ellipsisToken := b.parseEllipsis()
	varKeywordToken := b.parseVarKeyword()
	variableName := b.parseVariableName()
	b.endContext()
	simpleNameReferenceNode := b.builder.CreateSimpleNameReferenceNode(variableName)
	return b.builder.CreateRestMatchPatternNode(ellipsisToken, varKeywordToken, simpleNameReferenceNode)
}

func (b *ballerinaParser) parseListMatchPatternMemberRhs() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN, cst.EOF_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_LIST_MATCH_PATTERN_MEMBER_RHS)
		return b.parseListMatchPatternMemberRhs()
	}
}

func (b *ballerinaParser) parseMappingMatchPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_MATCH_PATTERN)
	openBraceToken := b.parseOpenBrace()
	fieldMatchPatterns := b.parseFieldMatchPatternList()
	closeBraceToken := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateMappingMatchPatternNode(openBraceToken, fieldMatchPatterns, closeBraceToken)
}

func (b *ballerinaParser) parseFieldMatchPatternList() build.TransientNode {
	var fieldMatchPatterns []build.TransientNode
	fieldMatchPatternMember := b.parseFieldMatchPatternMember()
	if !fieldMatchPatternMember.IsPresent() {
		return b.builder.EmptyList()
	}
	fieldMatchPatterns = append(fieldMatchPatterns, fieldMatchPatternMember)
	if fieldMatchPatternMember.Kind() == cst.REST_MATCH_PATTERN {
		b.invalidateExtraFieldMatchPatterns(fieldMatchPatterns)
		return b.builder.List(fieldMatchPatterns)
	}
	return b.parseFieldMatchPatternListWithPatterns(fieldMatchPatterns)
}

func (b *ballerinaParser) parseFieldMatchPatternListWithPatterns(fieldMatchPatterns []build.TransientNode) build.TransientNode {
	for !b.IsEndOfMappingMatchPattern() {
		fieldMatchPatternRhs := b.parseFieldMatchPatternRhs()
		if !fieldMatchPatternRhs.IsPresent() {
			break
		}
		fieldMatchPatterns = append(fieldMatchPatterns, fieldMatchPatternRhs)
		fieldMatchPatternMember := b.parseFieldMatchPatternMember()
		if !fieldMatchPatternMember.IsPresent() {
			fieldMatchPatternMember = b.createMissingFieldMatchPattern()
		}
		fieldMatchPatterns = append(fieldMatchPatterns, fieldMatchPatternMember)
		if fieldMatchPatternMember.Kind() == cst.REST_MATCH_PATTERN {
			b.invalidateExtraFieldMatchPatterns(fieldMatchPatterns)
			break
		}
	}
	return b.builder.List(fieldMatchPatterns)
}

func (b *ballerinaParser) createMissingFieldMatchPattern() build.TransientNode {
	fieldName := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	colon := b.builder.MissingToken(cst.COLON_TOKEN)
	identifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	matchPattern := b.builder.CreateSimpleNameReferenceNode(identifier)
	fieldMatchPatternMember := b.builder.CreateFieldMatchPatternNode(fieldName, colon, matchPattern)
	fieldMatchPatternMember = b.builder.AddDiagnostic(fieldMatchPatternMember, &common.ERROR_MISSING_FIELD_MATCH_PATTERN_MEMBER)
	return fieldMatchPatternMember
}

func (b *ballerinaParser) invalidateExtraFieldMatchPatterns(fieldMatchPatterns []build.TransientNode) {
	for !b.IsEndOfMappingMatchPattern() {
		fieldMatchPatternRhs := b.parseFieldMatchPatternRhs()
		if !fieldMatchPatternRhs.IsPresent() {
			break
		}
		fieldMatchPatternMember := b.parseFieldMatchPatternMember()
		if !fieldMatchPatternMember.IsPresent() {
			if !fieldMatchPatternRhs.IsToken() {
				b.internalError("invalidateExtraFieldMatchPatterns: expected STToken")
				return
			}
			b.updateLastNodeInListWithInvalidNode(fieldMatchPatterns, fieldMatchPatternRhs,
				&common.ERROR_INVALID_TOKEN)
		} else {
			b.updateLastNodeInListWithInvalidNode(fieldMatchPatterns, fieldMatchPatternRhs, nil)
			b.updateLastNodeInListWithInvalidNode(fieldMatchPatterns, fieldMatchPatternMember,
				&common.ERROR_MATCH_PATTERN_AFTER_REST_MATCH_PATTERN)
		}
	}
}

func (b *ballerinaParser) parseFieldMatchPatternMember() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return b.ParseFieldMatchPattern()
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestMatchPattern()
	case cst.CLOSE_BRACE_TOKEN, cst.EOF_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_FIELD_MATCH_PATTERNS_START)
		return b.parseFieldMatchPatternMember()
	}
}

func (b *ballerinaParser) ParseFieldMatchPattern() build.TransientNode {
	fieldNameNode := b.parseVariableName()
	colonToken := b.parseColon()
	matchPattern := b.parseMatchPattern()
	return b.builder.CreateFieldMatchPatternNode(fieldNameNode, colonToken, matchPattern)
}

func (b *ballerinaParser) IsEndOfMappingMatchPattern() bool {
	switch b.peek().Kind() {
	case cst.CLOSE_BRACE_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseFieldMatchPatternRhs() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN, cst.EOF_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_FIELD_MATCH_PATTERN_MEMBER_RHS)
		return b.parseFieldMatchPatternRhs()
	}
}

func (b *ballerinaParser) parseErrorMatchPatternOrConsPattern(typeRefOrConstExpr build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		error := b.builder.AddDiagnostic(b.builder.MissingToken(cst.ERROR_KEYWORD),
			common.PARSER_RULE_CONTEXT_ERROR_KEYWORD.GetErrorCode())
		b.startContext(common.PARSER_RULE_CONTEXT_ERROR_MATCH_PATTERN)
		return b.parseErrorMatchPatternWithErrorKeywordAndTypeRef(error, typeRefOrConstExpr)
	default:
		if b.isMatchPatternEnd(b.peek().Kind()) {
			return typeRefOrConstExpr
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ERROR_MATCH_PATTERN_OR_CONST_PATTERN)
		return b.parseErrorMatchPatternOrConsPattern(typeRefOrConstExpr)
	}
}

func (b *ballerinaParser) isMatchPatternEnd(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.RIGHT_DOUBLE_ARROW_TOKEN,
		cst.COMMA_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_BRACKET_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.PIPE_TOKEN,
		cst.IF_KEYWORD,
		cst.EOF_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseErrorMatchPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_MATCH_PATTERN)
	error := b.consume()
	return b.parseErrorMatchPatternWithErrorKeyword(error)
}

func (b *ballerinaParser) parseErrorMatchPatternWithErrorKeyword(error build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	var typeRef build.TransientNode
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		typeRef = build.TransientNode{}
	default:
		if b.isPredeclaredIdentifier(nextToken.Kind()) {
			typeRef = b.parseTypeReference()
			break
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ERROR_MATCH_PATTERN_ERROR_KEYWORD_RHS)
		return b.parseErrorMatchPatternWithErrorKeyword(error)
	}
	return b.parseErrorMatchPatternWithErrorKeywordAndTypeRef(error, typeRef)
}

func (b *ballerinaParser) parseErrorMatchPatternWithErrorKeywordAndTypeRef(error build.TransientNode, typeRef build.TransientNode) build.TransientNode {
	openParenthesisToken := b.parseOpenParenthesis()
	argListMatchPatternNode := b.parseErrorArgListMatchPatterns()
	closeParenthesisToken := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateErrorMatchPatternNode(error, typeRef, openParenthesisToken,
		argListMatchPatternNode, closeParenthesisToken)
}

func (b *ballerinaParser) parseErrorArgListMatchPatterns() build.TransientNode {
	var argListMatchPatterns []build.TransientNode
	if b.isEndOfErrorFieldMatchPatterns() {
		return b.builder.List(argListMatchPatterns)
	}
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_ARG_LIST_MATCH_PATTERN_FIRST_ARG)
	firstArg := b.parseErrorArgListMatchPattern(common.PARSER_RULE_CONTEXT_ERROR_ARG_LIST_MATCH_PATTERN_START)
	b.endContext()
	if b.isSimpleMatchPattern(firstArg.Kind()) {
		argListMatchPatterns = append(argListMatchPatterns, firstArg)
		argEnd := b.parseErrorArgListMatchPatternEnd(common.PARSER_RULE_CONTEXT_ERROR_MESSAGE_MATCH_PATTERN_END)
		if argEnd.IsPresent() {
			secondArg := b.parseErrorArgListMatchPattern(common.PARSER_RULE_CONTEXT_ERROR_MESSAGE_MATCH_PATTERN_RHS)
			if b.isValidSecondArgMatchPattern(secondArg.Kind()) {
				argListMatchPatterns = append(argListMatchPatterns, argEnd)
				argListMatchPatterns = append(argListMatchPatterns, secondArg)
			} else {
				b.updateLastNodeInListWithInvalidNode(argListMatchPatterns, argEnd, nil)
				b.updateLastNodeInListWithInvalidNode(argListMatchPatterns, secondArg,
					&common.ERROR_MATCH_PATTERN_NOT_ALLOWED)
			}
		}
	} else {
		if (firstArg.Kind() != cst.NAMED_ARG_MATCH_PATTERN) && (firstArg.Kind() != cst.REST_MATCH_PATTERN) {
			b.addInvalidNodeToNextToken(firstArg, &common.ERROR_MATCH_PATTERN_NOT_ALLOWED)
		} else {
			argListMatchPatterns = append(argListMatchPatterns, firstArg)
		}
	}
	argListMatchPatterns = b.parseErrorFieldMatchPatterns(argListMatchPatterns)
	return b.builder.List(argListMatchPatterns)
}

func (b *ballerinaParser) isSimpleMatchPattern(matchPatternKind cst.SyntaxKind) bool {
	switch matchPatternKind {
	case cst.IDENTIFIER_TOKEN,
		cst.SIMPLE_NAME_REFERENCE,
		cst.QUALIFIED_NAME_REFERENCE,
		cst.NUMERIC_LITERAL,
		cst.STRING_LITERAL,
		cst.NULL_LITERAL,
		cst.NIL_LITERAL,
		cst.BOOLEAN_LITERAL,
		cst.TYPED_BINDING_PATTERN,
		cst.UNARY_EXPRESSION:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) isValidSecondArgMatchPattern(syntaxKind cst.SyntaxKind) bool {
	switch syntaxKind {
	case cst.ERROR_MATCH_PATTERN,
		cst.NAMED_ARG_MATCH_PATTERN,
		cst.REST_MATCH_PATTERN:
		return true
	default:
		return b.isSimpleMatchPattern(syntaxKind)
	}
}

// Return modified argListMatchPatterns
func (b *ballerinaParser) parseErrorFieldMatchPatterns(argListMatchPatterns []build.TransientNode) []build.TransientNode {
	lastValidArgKind := cst.NAMED_ARG_MATCH_PATTERN
	for !b.isEndOfErrorFieldMatchPatterns() {
		argEnd := b.parseErrorArgListMatchPatternEnd(common.PARSER_RULE_CONTEXT_ERROR_FIELD_MATCH_PATTERN_RHS)
		if !argEnd.IsPresent() {
			break
		}
		currentArg := b.parseErrorArgListMatchPattern(common.PARSER_RULE_CONTEXT_ERROR_FIELD_MATCH_PATTERN)
		errorCode := b.validateErrorFieldMatchPatternOrder(lastValidArgKind, currentArg.Kind())
		if errorCode == nil {
			argListMatchPatterns = append(argListMatchPatterns, argEnd)
			argListMatchPatterns = append(argListMatchPatterns, currentArg)
			lastValidArgKind = currentArg.Kind()
		} else if len(argListMatchPatterns) == 0 {
			b.addInvalidNodeToNextToken(argEnd, nil)
			b.addInvalidNodeToNextToken(currentArg, errorCode)
		} else {
			argListMatchPatterns = b.updateLastNodeInListWithInvalidNode(argListMatchPatterns, argEnd, nil)
			argListMatchPatterns = b.updateLastNodeInListWithInvalidNode(argListMatchPatterns, currentArg, errorCode)
		}
	}
	return argListMatchPatterns
}

func (b *ballerinaParser) isEndOfErrorFieldMatchPatterns() bool {
	return b.isEndOfErrorFieldBindingPatterns()
}

func (b *ballerinaParser) parseErrorArgListMatchPatternEnd(currentCtx common.ParserRuleContext) build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.CLOSE_PAREN_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), currentCtx)
		return b.parseErrorArgListMatchPatternEnd(currentCtx)
	}
}

func (b *ballerinaParser) parseErrorArgListMatchPattern(context common.ParserRuleContext) build.TransientNode {
	nextToken := b.peek()
	if b.isPredeclaredIdentifier(nextToken.Kind()) {
		return b.parseNamedArgOrSimpleMatchPattern()
	}
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestMatchPattern()
	case cst.OPEN_PAREN_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.PLUS_TOKEN,
		cst.MINUS_TOKEN,
		cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN,
		cst.OPEN_BRACKET_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.ERROR_KEYWORD:
		return b.parseMatchPattern()
	case cst.VAR_KEYWORD:
		varType := b.createBuiltinSimpleNameReference(b.consume())
		variableName := b.createCaptureOrWildcardBP(b.parseVariableName())
		return b.builder.CreateTypedBindingPatternNode(varType, variableName)
	case cst.CLOSE_PAREN_TOKEN:
		return b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_MATCH_PATTERN)
	default:
		b.recoverWithBlockContext(nextToken, context)
		return b.parseErrorArgListMatchPattern(context)
	}
}

func (b *ballerinaParser) parseNamedArgOrSimpleMatchPattern() build.TransientNode {
	constRefExpr := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_MATCH_PATTERN)
	if (constRefExpr.Kind() == cst.QUALIFIED_NAME_REFERENCE) || (b.peek().Kind() != cst.EQUAL_TOKEN) {
		return constRefExpr
	}
	simpleNameNode, ok := constRefExpr, cst.TypeOf(constRefExpr.Kind()) == cst.TypeSimpleNameReferenceNode
	if !ok {
		b.internalError("parseNamedArgOrSimpleMatchPattern: expected STSimpleNameReferenceNode")
		return build.TransientNode{}
	}
	return b.parseNamedArgMatchPattern(b.builder.SimpleNameReferenceName(simpleNameNode))
}

func (b *ballerinaParser) parseNamedArgMatchPattern(identifier build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NAMED_ARG_MATCH_PATTERN)
	equalToken := b.parseAssignOp()
	matchPattern := b.parseMatchPattern()
	b.endContext()
	return b.builder.CreateNamedArgMatchPatternNode(identifier, equalToken, matchPattern)
}

func (b *ballerinaParser) validateErrorFieldMatchPatternOrder(prevArgKind cst.SyntaxKind, currentArgKind cst.SyntaxKind) *common.DiagnosticErrorCode {
	switch currentArgKind {
	case cst.NAMED_ARG_MATCH_PATTERN,
		cst.REST_MATCH_PATTERN:
		if prevArgKind == cst.REST_MATCH_PATTERN {
			return &common.ERROR_REST_ARG_FOLLOWED_BY_ANOTHER_ARG
		}
		return nil
	default:
		return &common.ERROR_MATCH_PATTERN_NOT_ALLOWED
	}
}

func (b *ballerinaParser) parseMarkdownDocumentation() build.TransientNode {
	markdownDocLineList := make([]build.TransientNode, 0)
	nextToken := b.peek()
	for nextToken.Kind() == cst.DOCUMENTATION_STRING {
		documentationString := b.consume()
		parsedDocLines := b.parseDocumentationString(documentationString)
		markdownDocLineList = b.appendParsedDocumentationLines(markdownDocLineList, parsedDocLines)
		nextToken = b.peek()
	}
	markdownDocLines := b.builder.List(markdownDocLineList)
	return b.builder.CreateMarkdownDocumentationNode(markdownDocLines)
}

func (b *ballerinaParser) parseDocumentationString(documentationStringToken build.TransientNode) build.TransientNode {
	if b.documentationParser == nil {
		dl := newDocumentationLexer(b.tokenReader.ctx, b.tokenReader.fileName, b.builder)
		b.documentationLexer = dl
		b.documentationParser = newDocumentationParser(createTokenReader(b.tokenReader.ctx, b.tokenReader.fileName, dl, b.builder))
	}
	charReader := text.CharReaderFromText(b.builder.Text(documentationStringToken))
	b.documentationLexer.reset(charReader, documentationStringToken, b.builder.TextRange(documentationStringToken))
	b.documentationParser.reset()
	return b.documentationParser.Parse()
}

func (b *ballerinaParser) appendParsedDocumentationLines(markdownDocLineList []build.TransientNode, parsedDocLines build.TransientNode) []build.TransientNode {
	bucketCount := b.builder.ListLen(parsedDocLines)
	for i := range bucketCount {
		markdownDocLine := b.builder.ListAt(parsedDocLines, i)
		markdownDocLineList = append(markdownDocLineList, markdownDocLine)
	}
	return markdownDocLineList
}

func (b *ballerinaParser) parseStmtStartsWithTypeOrExpr(annots build.TransientNode, qualifiers []build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	typeOrExpr := b.parseTypedBindingPatternOrExprWithQualifiers(qualifiers, true)
	return b.parseStmtStartsWithTypedBPOrExprRhs(annots, typeOrExpr)
}

func (b *ballerinaParser) parseStmtStartsWithTypedBPOrExprRhs(annots build.TransientNode, typedBindingPatternOrExpr build.TransientNode) build.TransientNode {
	if typedBindingPatternOrExpr.Kind() == cst.TYPED_BINDING_PATTERN {
		b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		res, _ := b.parseVarDeclRhs(annots, typedBindingPatternOrExpr)
		return res
	}
	expr := b.getExpression(typedBindingPatternOrExpr)
	expr = b.getExpression(b.parseExpressionRhs(expr, false, true))
	return b.parseStatementStartWithExprRhs(expr)
}

func (b *ballerinaParser) parseTypedBindingPatternOrExpr(allowAssignment bool) build.TransientNode {
	typeDescQualifiers := make([]build.TransientNode, 0)
	return b.parseTypedBindingPatternOrExprWithQualifiers(typeDescQualifiers, allowAssignment)
}

func (b *ballerinaParser) parseTypedBindingPatternOrExprWithQualifiers(qualifiers []build.TransientNode, allowAssignment bool) build.TransientNode {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	var typeOrExpr build.TransientNode
	if b.isPredeclaredIdentifier(nextToken.Kind()) {
		b.reportInvalidQualifierList(qualifiers)
		typeOrExpr = b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_TYPE_NAME_OR_VAR_NAME)
		return b.parseTypedBindingPatternOrExprRhs(typeOrExpr, allowAssignment)
	}
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseTypedBPOrExprStartsWithOpenParenthesis()
	case cst.FUNCTION_KEYWORD:
		return b.parseAnonFuncExprOrTypedBPWithFuncType(qualifiers)
	case cst.OPEN_BRACKET_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		typeOrExpr = b.parseTupleTypeDescOrListConstructor(b.builder.EmptyList())
		return b.parseTypedBindingPatternOrExprRhs(typeOrExpr, allowAssignment)
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		basicLiteral := b.parseBasicLiteral()
		return b.parseTypedBindingPatternOrExprRhs(basicLiteral, allowAssignment)
	default:
		if b.isValidExpressionStart(nextToken.Kind(), 1) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseActionOrExpressionInLhs(b.builder.EmptyList())
		}
		return b.parseTypedBindingPatternInner(qualifiers, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	}
}

func (b *ballerinaParser) parseTypedBindingPatternOrExprRhs(typeOrExpr build.TransientNode, allowAssignment bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.PIPE_TOKEN, cst.BITWISE_AND_TOKEN:
		nextNextToken := b.peekN(2)
		if nextNextToken.Kind() == cst.EQUAL_TOKEN {
			return typeOrExpr
		}
		pipeOrAndToken := b.parseBinaryOperator()
		rhsTypedBPOrExpr := b.parseTypedBindingPatternOrExpr(allowAssignment)
		if rhsTypedBPOrExpr.Kind() == cst.TYPED_BINDING_PATTERN {
			typeOrExpr = b.getTypeDescFromExpr(typeOrExpr)
			newTypeDesc := b.mergeTypes(typeOrExpr, pipeOrAndToken, b.builder.TypedBindingPatternTypeDescriptor(rhsTypedBPOrExpr))
			return b.builder.CreateTypedBindingPatternNode(newTypeDesc, b.builder.TypedBindingPatternBindingPattern(rhsTypedBPOrExpr))
		}
		if b.peek().Kind() == cst.EQUAL_TOKEN {
			return b.createCaptureBPWithMissingVarName(typeOrExpr, pipeOrAndToken, rhsTypedBPOrExpr)
		}
		return b.builder.CreateBinaryExpressionNode(cst.BINARY_EXPRESSION, typeOrExpr,
			pipeOrAndToken, rhsTypedBPOrExpr)
	case cst.SEMICOLON_TOKEN:
		if b.isExpression(typeOrExpr.Kind()) {
			return typeOrExpr
		}
		if b.isDefiniteTypeDesc(typeOrExpr.Kind()) || (!b.isAllBasicLiterals(typeOrExpr)) {
			typeDesc := b.getTypeDescFromExpr(typeOrExpr)
			return b.parseTypeBindingPatternStartsWithAmbiguousNode(typeDesc)
		}
		return typeOrExpr
	case cst.IDENTIFIER_TOKEN, cst.QUESTION_MARK_TOKEN:
		if b.isAmbiguous(typeOrExpr) || b.isDefiniteTypeDesc(typeOrExpr.Kind()) {
			typeDesc := b.getTypeDescFromExpr(typeOrExpr)
			return b.parseTypeBindingPatternStartsWithAmbiguousNode(typeDesc)
		}
		return typeOrExpr
	case cst.EQUAL_TOKEN:
		return typeOrExpr
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseTypedBindingPatternOrMemberAccess(typeOrExpr, false, allowAssignment,
			common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	case cst.OPEN_BRACE_TOKEN, cst.ERROR_KEYWORD:
		typeDesc := b.getTypeDescFromExpr(typeOrExpr)
		return b.parseTypeBindingPatternStartsWithAmbiguousNode(typeDesc)
	default:
		if b.isCompoundAssignment(nextToken.Kind()) {
			return typeOrExpr
		}
		if b.isValidExprRhsStart(nextToken.Kind(), typeOrExpr.Kind()) {
			return typeOrExpr
		}
		token := b.peek()
		typeOrExprKind := typeOrExpr.Kind()
		if (typeOrExprKind == cst.QUALIFIED_NAME_REFERENCE) || (typeOrExprKind == cst.SIMPLE_NAME_REFERENCE) {
			b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BINDING_PATTERN_OR_VAR_REF_RHS)
		} else {
			b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BINDING_PATTERN_OR_EXPR_RHS)
		}
		return b.parseTypedBindingPatternOrExprRhs(typeOrExpr, allowAssignment)
	}
}

func (b *ballerinaParser) createCaptureBPWithMissingVarName(lhsType build.TransientNode, separatorToken build.TransientNode, rhsType build.TransientNode) build.TransientNode {
	lhsType = b.getTypeDescFromExpr(lhsType)
	rhsType = b.getTypeDescFromExpr(rhsType)
	newTypeDesc := b.mergeTypes(lhsType, separatorToken, rhsType)
	identifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN), common.PARSER_RULE_CONTEXT_VARIABLE_NAME.GetErrorCode())
	captureBP := b.builder.CreateCaptureBindingPatternNode(identifier)
	return b.builder.CreateTypedBindingPatternNode(newTypeDesc, captureBP)
}

func (b *ballerinaParser) parseTypeBindingPatternStartsWithAmbiguousNode(typeDesc build.TransientNode) build.TransientNode {
	typeDesc = b.parseComplexTypeDescriptor(typeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
	return b.parseTypedBindingPatternTypeRhs(typeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
}

func (b *ballerinaParser) parseTypedBPOrExprStartsWithOpenParenthesis() build.TransientNode {
	exprOrTypeDesc := b.parseTypedDescOrExprStartsWithOpenParenthesis()
	if b.isDefiniteTypeDesc(exprOrTypeDesc.Kind()) {
		return b.parseTypeBindingPatternStartsWithAmbiguousNode(exprOrTypeDesc)
	}
	return b.parseTypedBindingPatternOrExprRhs(exprOrTypeDesc, false)
}

func (b *ballerinaParser) isDefiniteTypeDesc(kind cst.SyntaxKind) bool {
	return ((kind.CompareTo(cst.RECORD_TYPE_DESC) >= 0) && (kind.CompareTo(cst.FUTURE_TYPE_DESC) <= 0))
}

func (b *ballerinaParser) isDefiniteExpr(kind cst.SyntaxKind) bool {
	if (kind == cst.QUALIFIED_NAME_REFERENCE) || (kind == cst.SIMPLE_NAME_REFERENCE) {
		return false
	}
	return ((kind.CompareTo(cst.BINARY_EXPRESSION) >= 0) && (kind.CompareTo(cst.ERROR_CONSTRUCTOR) <= 0))
}

func (b *ballerinaParser) isDefiniteAction(kind cst.SyntaxKind) bool {
	return ((kind.CompareTo(cst.REMOTE_METHOD_CALL_ACTION) >= 0) && (kind.CompareTo(cst.CLIENT_RESOURCE_ACCESS_ACTION) <= 0))
}

func (b *ballerinaParser) parseTypedDescOrExprStartsWithOpenParenthesis() build.TransientNode {
	openParen := b.parseOpenParenthesis()
	nextToken := b.peek()
	if nextToken.Kind() == cst.CLOSE_PAREN_TOKEN {
		closeParen := b.parseCloseParenthesis()
		return b.parseTypeOrExprStartWithEmptyParenthesis(openParen, closeParen)
	}
	typeOrExpr := b.parseTypeDescOrExpr()
	if b.isAction(typeOrExpr) {
		closeParen := b.parseCloseParenthesis()
		return b.builder.CreateBracedExpressionNode(cst.BRACED_ACTION, openParen, typeOrExpr,
			closeParen)
	}
	if b.isExpression(typeOrExpr.Kind()) {
		b.startContext(common.PARSER_RULE_CONTEXT_BRACED_EXPR_OR_ANON_FUNC_PARAMS)
		return b.parseBracedExprOrAnonFuncParamRhs(openParen, typeOrExpr, false)
	}
	typeDescNode := b.getTypeDescFromExpr(typeOrExpr)
	typeDescNode = b.parseComplexTypeDescriptor(typeDescNode, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_PARENTHESIS, false)
	closeParen := b.parseCloseParenthesis()
	return b.builder.CreateParenthesisedTypeDescriptorNode(openParen, typeDescNode, closeParen)
}

func (b *ballerinaParser) parseTypeDescOrExpr() build.TransientNode {
	return b.parseTypeDescOrExprWithQualifiers(nil)
}

func (b *ballerinaParser) parseTypeDescOrExprWithQualifiers(qualifiers []build.TransientNode) build.TransientNode {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	var typeOrExpr build.TransientNode
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		typeOrExpr = b.parseTypedDescOrExprStartsWithOpenParenthesis()
	case cst.FUNCTION_KEYWORD:
		typeOrExpr = b.parseAnonFuncExprOrFuncTypeDesc(qualifiers)
	case cst.IDENTIFIER_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		typeOrExpr = b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_TYPE_NAME_OR_VAR_NAME)
		return b.parseTypeDescOrExprRhs(typeOrExpr)
	case cst.OPEN_BRACKET_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		typeOrExpr = b.parseTupleTypeDescOrListConstructor(b.builder.EmptyList())
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.STRING_LITERAL_TOKEN,
		cst.NULL_KEYWORD,
		cst.TRUE_KEYWORD,
		cst.FALSE_KEYWORD,
		cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN,
		cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		basicLiteral := b.parseBasicLiteral()
		return b.parseTypeDescOrExprRhs(basicLiteral)
	default:
		if b.isValidExpressionStart(nextToken.Kind(), 1) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseActionOrExpressionInLhs(b.builder.EmptyList())
		}
		return b.parseTypeDescriptorWithQualifier(qualifiers, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN)
	}
	if b.isDefiniteTypeDesc(typeOrExpr.Kind()) {
		return b.parseComplexTypeDescriptor(typeOrExpr, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
	}
	return b.parseTypeDescOrExprRhs(typeOrExpr)
}

func (b *ballerinaParser) isExpression(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.NUMERIC_LITERAL,
		cst.STRING_LITERAL_TOKEN,
		cst.NIL_LITERAL,
		cst.NULL_LITERAL,
		cst.BOOLEAN_LITERAL:
		return true
	default:
		return ((kind.CompareTo(cst.BINARY_EXPRESSION) >= 0) && (kind.CompareTo(cst.ERROR_CONSTRUCTOR) <= 0))
	}
}

func (b *ballerinaParser) parseTypeOrExprStartWithEmptyParenthesis(openParen build.TransientNode, closeParen build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		params := b.builder.EmptyList()
		anonFuncParam := b.builder.CreateImplicitAnonymousFunctionParameters(openParen, params, closeParen)
		return b.parseImplicitAnonFuncWithParams(anonFuncParam, false)
	default:
		return b.builder.CreateNilLiteralNode(openParen, closeParen)
	}
}

func (b *ballerinaParser) parseAnonFuncExprOrTypedBPWithFuncType(qualifiers []build.TransientNode) build.TransientNode {
	exprOrTypeDesc := b.parseAnonFuncExprOrFuncTypeDesc(qualifiers)
	if b.isAction(exprOrTypeDesc) || b.isExpression(exprOrTypeDesc.Kind()) {
		return exprOrTypeDesc
	}
	return b.parseTypedBindingPatternTypeRhs(exprOrTypeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
}

func (b *ballerinaParser) parseAnonFuncExprOrFuncTypeDesc(qualifiers []build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_TYPE_DESC_OR_ANON_FUNC)
	var qualifierList build.TransientNode
	functionKeyword := b.parseFunctionKeyword()
	var funcSignature build.TransientNode
	if b.peek().Kind() == cst.OPEN_PAREN_TOKEN {
		funcSignature = b.parseFuncSignature(true)
		nodes := b.createFuncTypeQualNodeList(qualifiers, functionKeyword, true)
		qualifierList = nodes[0]
		functionKeyword = nodes[1]
		b.endContext()
		return b.parseAnonFuncExprOrFuncTypeDescWithComponents(qualifierList, functionKeyword, funcSignature)
	}
	funcSignature = build.TransientNode{}
	nodes := b.createFuncTypeQualNodeList(qualifiers, functionKeyword, false)
	qualifierList = nodes[0]
	functionKeyword = nodes[1]
	funcTypeDesc := b.builder.CreateFunctionTypeDescriptorNode(qualifierList, functionKeyword,
		funcSignature)
	if b.getCurrentContext() != common.PARSER_RULE_CONTEXT_STMT_START_BRACKETED_LIST {
		b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		return b.parseComplexTypeDescriptor(funcTypeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
	}
	return b.parseComplexTypeDescriptor(funcTypeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE, false)
}

func (b *ballerinaParser) parseAnonFuncExprOrFuncTypeDescWithComponents(qualifierList build.TransientNode, functionKeyword build.TransientNode, funcSignature build.TransientNode) build.TransientNode {
	currentCtx := b.getCurrentContext()
	switch b.peek().Kind() {
	case cst.OPEN_BRACE_TOKEN, cst.RIGHT_DOUBLE_ARROW_TOKEN:
		if currentCtx != common.PARSER_RULE_CONTEXT_STMT_START_BRACKETED_LIST {
			b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
		}
		b.startContext(common.PARSER_RULE_CONTEXT_ANON_FUNC_EXPRESSION)
		funcSignatureNode, ok := funcSignature, cst.TypeOf(funcSignature.Kind()) == cst.TypeFunctionSignatureNode
		if !ok {
			b.internalError("parseAnonFuncExprOrFuncTypeDescWithComponents: expected STFunctionSignatureNode")
			return build.TransientNode{}
		}
		funcSignature = b.validateAndGetFuncParams(funcSignatureNode)
		funcBody := b.parseAnonFuncBody(false)
		annots := b.builder.EmptyList()
		anonFunc := b.builder.CreateExplicitAnonymousFunctionExpressionNode(annots, qualifierList,
			functionKeyword, funcSignature, funcBody)
		return b.parseExpressionRhs(anonFunc, false, true)
	case cst.IDENTIFIER_TOKEN:
		fallthrough
	default:
		funcTypeDesc := b.builder.CreateFunctionTypeDescriptorNode(qualifierList, functionKeyword,
			funcSignature)
		if currentCtx != common.PARSER_RULE_CONTEXT_STMT_START_BRACKETED_LIST {
			b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
			return b.parseComplexTypeDescriptor(funcTypeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN,
				true)
		}
		return b.parseComplexTypeDescriptor(funcTypeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE, false)
	}
}

func (b *ballerinaParser) parseTypeDescOrExprRhs(typeOrExpr build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	var typeDesc build.TransientNode
	switch nextToken.Kind() {
	case cst.PIPE_TOKEN,
		cst.BITWISE_AND_TOKEN:
		nextNextToken := b.peekN(2)
		if nextNextToken.Kind() == cst.EQUAL_TOKEN {
			return typeOrExpr
		}
		pipeOrAndToken := b.parseBinaryOperator()
		rhsTypeDescOrExpr := b.parseTypeDescOrExpr()
		if b.isExpression(rhsTypeDescOrExpr.Kind()) {
			return b.builder.CreateBinaryExpressionNode(cst.BINARY_EXPRESSION, typeOrExpr,
				pipeOrAndToken, rhsTypeDescOrExpr)
		}
		typeDesc = b.getTypeDescFromExpr(typeOrExpr)
		rhsTypeDescOrExpr = b.getTypeDescFromExpr(rhsTypeDescOrExpr)
		return b.mergeTypes(typeDesc, pipeOrAndToken, rhsTypeDescOrExpr)
	case cst.IDENTIFIER_TOKEN,
		cst.QUESTION_MARK_TOKEN:
		typeDesc = b.parseComplexTypeDescriptor(b.getTypeDescFromExpr(typeOrExpr),
			common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, false)
		return typeDesc
	case cst.SEMICOLON_TOKEN:
		return b.getTypeDescFromExpr(typeOrExpr)
	case cst.EQUAL_TOKEN, cst.CLOSE_PAREN_TOKEN, cst.CLOSE_BRACE_TOKEN, cst.CLOSE_BRACKET_TOKEN, cst.EOF_TOKEN, cst.COMMA_TOKEN:
		return typeOrExpr
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseTypedBindingPatternOrMemberAccess(typeOrExpr, false, true,
			common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	case cst.ELLIPSIS_TOKEN:
		ellipsis := b.parseEllipsis()
		typeOrExpr = b.getTypeDescFromExpr(typeOrExpr)
		return b.builder.CreateRestDescriptorNode(typeOrExpr, ellipsis)
	default:
		if b.isCompoundAssignment(nextToken.Kind()) {
			return typeOrExpr
		}
		if b.isValidExprRhsStart(nextToken.Kind(), typeOrExpr.Kind()) {
			return b.parseExpressionRhsInner(defaultOpPrecedence, typeOrExpr, false, false, false, false)
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TYPE_DESC_OR_EXPR_RHS)
		return b.parseTypeDescOrExprRhs(typeOrExpr)
	}
}

func (b *ballerinaParser) isAmbiguous(node build.TransientNode) bool {
	switch node.Kind() {
	case cst.SIMPLE_NAME_REFERENCE,
		cst.QUALIFIED_NAME_REFERENCE,
		cst.NIL_LITERAL,
		cst.NULL_LITERAL,
		cst.NUMERIC_LITERAL,
		cst.STRING_LITERAL,
		cst.BOOLEAN_LITERAL,
		cst.BRACKETED_LIST:
		return true
	case cst.BINARY_EXPRESSION:
		if b.builder.BinaryExpressionOperator(node).Kind() != cst.PIPE_TOKEN {
			return false
		}
		return (b.isAmbiguous(b.builder.BinaryExpressionLhsExpr(node)) && b.isAmbiguous(b.builder.BinaryExpressionRhsExpr(node)))
	case cst.BRACED_EXPRESSION:
		return b.isAmbiguous(b.builder.BracedExpressionExpression(node))
	case cst.INDEXED_EXPRESSION:
		if !b.isAmbiguous(b.builder.IndexedExpressionContainerExpression(node)) {
			return false
		}
		keys := b.builder.IndexedExpressionKeyExpression(node)
		i := 0
		for ; i < b.builder.ListLen(keys); i++ {
			item := b.builder.ListAt(keys, i)
			if item.Kind() == cst.COMMA_TOKEN {
				continue
			}
			if !b.isAmbiguous(item) {
				return false
			}
		}
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) isAllBasicLiterals(node build.TransientNode) bool {
	switch node.Kind() {
	case cst.NIL_LITERAL, cst.NULL_LITERAL, cst.NUMERIC_LITERAL, cst.STRING_LITERAL, cst.BOOLEAN_LITERAL:
		return true
	case cst.BINARY_EXPRESSION:
		if b.builder.BinaryExpressionOperator(node).Kind() != cst.PIPE_TOKEN {
			return false
		}
		return (b.isAmbiguous(b.builder.BinaryExpressionLhsExpr(node)) && b.isAmbiguous(b.builder.BinaryExpressionRhsExpr(node)))
	case cst.BRACED_EXPRESSION:
		return b.isAmbiguous(b.builder.BracedExpressionExpression(node))
	case cst.BRACKETED_LIST:
		members := b.builder.AmbiguousCollectionMembers(node)
		for i := range b.builder.ListLen(members) {
			member := b.builder.ListAt(members, i)
			if member.Kind() == cst.COMMA_TOKEN {
				continue
			}
			if !b.isAllBasicLiterals(member) {
				return false
			}
		}
		return true
	case cst.UNARY_EXPRESSION:
		if (b.builder.UnaryExpressionUnaryOperator(node).Kind() != cst.PLUS_TOKEN) && (b.builder.UnaryExpressionUnaryOperator(node).Kind() != cst.MINUS_TOKEN) {
			return false
		}
		return b.isNumericLiteral(b.builder.UnaryExpressionExpression(node))
	default:
		return false
	}
}

func (b *ballerinaParser) isNumericLiteral(node build.TransientNode) bool {
	switch node.Kind() {
	case cst.NUMERIC_LITERAL:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseBindingPattern() build.TransientNode {
	switch b.peek().Kind() {
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseListBindingPattern()
	case cst.IDENTIFIER_TOKEN:
		return b.parseBindingPatternStartsWithIdentifier()
	case cst.OPEN_BRACE_TOKEN:
		return b.parseMappingBindingPattern()
	case cst.ERROR_KEYWORD:
		return b.parseErrorBindingPattern()
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_BINDING_PATTERN)
		return b.parseBindingPattern()
	}
}

func (b *ballerinaParser) parseBindingPatternStartsWithIdentifier() build.TransientNode {
	argNameOrBindingPattern := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_BINDING_PATTERN_STARTING_IDENTIFIER)
	secondToken := b.peek()
	if secondToken.Kind() == cst.OPEN_PAREN_TOKEN {
		b.startContext(common.PARSER_RULE_CONTEXT_ERROR_BINDING_PATTERN)
		error := b.builder.AddDiagnostic(b.builder.MissingToken(cst.ERROR_KEYWORD),
			common.PARSER_RULE_CONTEXT_ERROR_KEYWORD.GetErrorCode())
		return b.parseErrorBindingPatternWithTypeRef(error, argNameOrBindingPattern)
	}
	if argNameOrBindingPattern.Kind() != cst.SIMPLE_NAME_REFERENCE {
		var identifier build.TransientNode
		identifier = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		identifier = b.builder.WithLeadingSkipped(identifier, argNameOrBindingPattern,
			&common.ERROR_FIELD_BP_INSIDE_LIST_BP)
		return b.builder.CreateCaptureBindingPatternNode(identifier)
	}
	simpleNameNode, ok := argNameOrBindingPattern, cst.TypeOf(argNameOrBindingPattern.Kind()) == cst.TypeSimpleNameReferenceNode
	if !ok {
		b.internalError("parseBindingPatternStartsWithIdentifier: expected STSimpleNameReferenceNode")
		return build.TransientNode{}
	}
	return b.createCaptureOrWildcardBP(b.builder.SimpleNameReferenceName(simpleNameNode))
}

func (b *ballerinaParser) createCaptureOrWildcardBP(varName build.TransientNode) build.TransientNode {
	var bindingPattern build.TransientNode
	if b.isWildcardBP(varName) {
		bindingPattern = b.getWildcardBindingPattern(varName)
	} else {
		bindingPattern = b.builder.CreateCaptureBindingPatternNode(varName)
	}
	return bindingPattern
}

func (b *ballerinaParser) parseListBindingPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LIST_BINDING_PATTERN)
	openBracket := b.parseOpenBracket()
	listBindingPattern, _ := b.parseListBindingPatternWithOpenBracket(openBracket, nil)
	b.endContext()
	return listBindingPattern
}

func (b *ballerinaParser) parseListBindingPatternWithOpenBracket(openBracket build.TransientNode, bindingPatternsList []build.TransientNode) (build.TransientNode, []build.TransientNode) {
	if b.isEndOfListBindingPattern(b.peek().Kind()) && len(bindingPatternsList) == 0 {
		closeBracket := b.parseCloseBracket()
		bindingPatternsNode := b.builder.List(bindingPatternsList)
		return b.builder.CreateListBindingPatternNode(openBracket, bindingPatternsNode, closeBracket), bindingPatternsList
	}
	listBindingPatternMember := b.parseListBindingPatternMember()
	bindingPatternsList = append(bindingPatternsList, listBindingPatternMember)
	listBindingPattern, bindingPatternsList := b.parseListBindingPatternWithFirstMember(openBracket, listBindingPatternMember, bindingPatternsList)
	return listBindingPattern, bindingPatternsList
}

func (b *ballerinaParser) parseListBindingPatternWithFirstMember(openBracket build.TransientNode, firstMember build.TransientNode, bindingPatterns []build.TransientNode) (build.TransientNode, []build.TransientNode) {
	member := firstMember
	token := b.peek()
	var listBindingPatternRhs build.TransientNode
	for (!b.isEndOfListBindingPattern(token.Kind())) && (member.Kind() != cst.REST_BINDING_PATTERN) {
		listBindingPatternRhs = b.parseListBindingPatternMemberRhs()
		if !listBindingPatternRhs.IsPresent() {
			break
		}
		bindingPatterns = append(bindingPatterns, listBindingPatternRhs)
		member = b.parseListBindingPatternMember()
		bindingPatterns = append(bindingPatterns, member)
		token = b.peek()
	}
	closeBracket := b.parseCloseBracket()
	bindingPatternsNode := b.builder.List(bindingPatterns)
	return b.builder.CreateListBindingPatternNode(openBracket, bindingPatternsNode, closeBracket), bindingPatterns
}

func (b *ballerinaParser) parseListBindingPatternMemberRhs() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_LIST_BINDING_PATTERN_MEMBER_END)
		return b.parseListBindingPatternMemberRhs()
	}
}

func (b *ballerinaParser) isEndOfListBindingPattern(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.CLOSE_BRACKET_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseListBindingPatternMember() build.TransientNode {
	switch b.peek().Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestBindingPattern()
	case cst.OPEN_BRACKET_TOKEN,
		cst.IDENTIFIER_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.ERROR_KEYWORD:
		return b.parseBindingPattern()
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_LIST_BINDING_PATTERN_MEMBER)
		return b.parseListBindingPatternMember()
	}
}

func (b *ballerinaParser) parseRestBindingPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_REST_BINDING_PATTERN)
	ellipsis := b.parseEllipsis()
	varName := b.parseVariableName()
	b.endContext()
	simpleNameReferenceNode := b.builder.CreateSimpleNameReferenceNode(varName)
	return b.builder.CreateRestBindingPatternNode(ellipsis, simpleNameReferenceNode)
}

func (b *ballerinaParser) parseTypedBindingPatternWithContext(context common.ParserRuleContext) build.TransientNode {
	return b.parseTypedBindingPatternInner(nil, context)
}

func (b *ballerinaParser) parseTypedBindingPatternInner(qualifiers []build.TransientNode, context common.ParserRuleContext) build.TransientNode {
	typeDesc := b.parseTypeDescriptorWithinContext(qualifiers,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true, false, typePrecedenceDefault)
	typeBindingPattern := b.parseTypedBindingPatternTypeRhs(typeDesc, context)
	return typeBindingPattern
}

func (b *ballerinaParser) parseMappingBindingPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN)
	openBrace := b.parseOpenBrace()
	token := b.peek()
	if b.isEndOfMappingBindingPattern(token.Kind()) {
		closeBrace := b.parseCloseBrace()
		bindingPatternsNode := b.builder.EmptyList()
		b.endContext()
		return b.builder.CreateMappingBindingPatternNode(openBrace, bindingPatternsNode, closeBrace)
	}
	var bindingPatterns []build.TransientNode
	prevMember := b.parseMappingBindingPatternMember()
	if prevMember.Kind() != cst.REST_BINDING_PATTERN {
		bindingPatterns = append(bindingPatterns, prevMember)
	}
	res, _ := b.parseMappingBindingPatternInner(openBrace, bindingPatterns, prevMember)
	return res
}

func (b *ballerinaParser) parseMappingBindingPatternInner(openBrace build.TransientNode, bindingPatterns []build.TransientNode, prevMember build.TransientNode) (build.TransientNode, []build.TransientNode) {
	token := b.peek()
	var mappingBindingPatternRhs build.TransientNode
	for (!b.isEndOfMappingBindingPattern(token.Kind())) && (prevMember.Kind() != cst.REST_BINDING_PATTERN) {
		mappingBindingPatternRhs = b.parseMappingBindingPatternEnd()
		if !mappingBindingPatternRhs.IsPresent() {
			break
		}
		bindingPatterns = append(bindingPatterns, mappingBindingPatternRhs)
		prevMember = b.parseMappingBindingPatternMember()
		if prevMember.Kind() == cst.REST_BINDING_PATTERN {
			break
		}
		bindingPatterns = append(bindingPatterns, prevMember)
		token = b.peek()
	}
	if prevMember.Kind() == cst.REST_BINDING_PATTERN {
		bindingPatterns = append(bindingPatterns, prevMember)
	}
	closeBrace := b.parseCloseBrace()
	bindingPatternsNode := b.builder.List(bindingPatterns)
	b.endContext()
	return b.builder.CreateMappingBindingPatternNode(openBrace, bindingPatternsNode, closeBrace), bindingPatterns
}

func (b *ballerinaParser) parseMappingBindingPatternMember() build.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestBindingPattern()
	default:
		return b.parseFieldBindingPattern()
	}
}

func (b *ballerinaParser) parseMappingBindingPatternEnd() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN_END)
		return b.parseMappingBindingPatternEnd()
	}
}

func (b *ballerinaParser) parseFieldBindingPattern() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_FIELD_BINDING_PATTERN_NAME)
		simpleNameReference := b.builder.CreateSimpleNameReferenceNode(identifier)
		return b.parseFieldBindingPatternWithName(simpleNameReference)
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_FIELD_BINDING_PATTERN_NAME)
		return b.parseFieldBindingPattern()
	}
}

func (b *ballerinaParser) parseFieldBindingPatternWithName(simpleNameReference build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		return b.builder.CreateFieldBindingPatternVarnameNode(simpleNameReference)
	case cst.COLON_TOKEN:
		colon := b.parseColon()
		bindingPattern := b.parseBindingPattern()
		return b.builder.CreateFieldBindingPatternFullNode(simpleNameReference, colon, bindingPattern)
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_FIELD_BINDING_PATTERN_END)
		return b.parseFieldBindingPatternWithName(simpleNameReference)
	}
}

func (b *ballerinaParser) isEndOfMappingBindingPattern(nextTokenKind cst.SyntaxKind) bool {
	return ((nextTokenKind == cst.CLOSE_BRACE_TOKEN) || b.isEndOfModuleLevelNode())
}

func (b *ballerinaParser) parseErrorTypeDescOrErrorBP(annots build.TransientNode) build.TransientNode {
	nextNextToken := b.peekN(2)
	switch nextNextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		return b.parseAsErrorBindingPattern()
	case cst.LT_TOKEN:
		return b.parseAsErrorTypeDesc(annots)
	case cst.IDENTIFIER_TOKEN:
		nextNextNextTokenKind := b.peekN(3).Kind()
		if (nextNextNextTokenKind == cst.COLON_TOKEN) || (nextNextNextTokenKind == cst.OPEN_PAREN_TOKEN) {
			return b.parseAsErrorBindingPattern()
		}
		fallthrough
	default:
		return b.parseAsErrorTypeDesc(annots)
	}
}

func (b *ballerinaParser) parseAsErrorBindingPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
	return b.parseAssignmentStmtRhs(b.parseErrorBindingPattern())
}

func (b *ballerinaParser) parseAsErrorTypeDesc(annots build.TransientNode) build.TransientNode {
	finalKeyword := build.TransientNode{}
	return b.parseVariableDecl(b.getAnnotations(annots), finalKeyword)
}

func (b *ballerinaParser) parseErrorBindingPattern() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_BINDING_PATTERN)
	error := b.parseErrorKeyword()
	return b.parseErrorBindingPatternWithKeyword(error)
}

func (b *ballerinaParser) parseErrorBindingPatternWithKeyword(error build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	var typeRef build.TransientNode
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		typeRef = build.TransientNode{}
	default:
		if b.isPredeclaredIdentifier(nextToken.Kind()) {
			typeRef = b.parseTypeReference()
			break
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ERROR_BINDING_PATTERN_ERROR_KEYWORD_RHS)
		return b.parseErrorBindingPatternWithKeyword(error)
	}
	return b.parseErrorBindingPatternWithTypeRef(error, typeRef)
}

func (b *ballerinaParser) parseErrorBindingPatternWithTypeRef(error build.TransientNode, typeRef build.TransientNode) build.TransientNode {
	openParenthesis := b.parseOpenParenthesis()
	argListBindingPatterns := b.parseErrorArgListBindingPatterns()
	closeParenthesis := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateErrorBindingPatternNode(error, typeRef, openParenthesis,
		argListBindingPatterns, closeParenthesis)
}

func (b *ballerinaParser) parseErrorArgListBindingPatterns() build.TransientNode {
	var argListBindingPatterns []build.TransientNode
	if b.isEndOfErrorFieldBindingPatterns() {
		return b.builder.List(argListBindingPatterns)
	}
	return b.parseErrorArgListBindingPatternsWithList(argListBindingPatterns)
}

func (b *ballerinaParser) parseErrorArgListBindingPatternsWithList(argListBindingPatterns []build.TransientNode) build.TransientNode {
	firstArg := b.parseErrorArgListBindingPattern(common.PARSER_RULE_CONTEXT_ERROR_ARG_LIST_BINDING_PATTERN_START, true)
	if !firstArg.IsPresent() {
		return b.builder.List(argListBindingPatterns)
	}
	switch firstArg.Kind() {
	case cst.CAPTURE_BINDING_PATTERN, cst.WILDCARD_BINDING_PATTERN:
		argListBindingPatterns = append(argListBindingPatterns, firstArg)
		return b.parseErrorArgListBPWithoutErrorMsg(argListBindingPatterns)
	case cst.ERROR_BINDING_PATTERN:
		missingIdentifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		missingErrorMsgBP := b.builder.CreateCaptureBindingPatternNode(missingIdentifier)
		missingErrorMsgBP = b.builder.AddDiagnostic(missingErrorMsgBP, &common.ERROR_MISSING_ERROR_MESSAGE_BINDING_PATTERN)
		missingComma := b.builder.AddDiagnostic(b.builder.MissingToken(cst.COMMA_TOKEN),
			&common.ERROR_MISSING_COMMA_TOKEN)
		argListBindingPatterns = append(argListBindingPatterns, missingErrorMsgBP)
		argListBindingPatterns = append(argListBindingPatterns, missingComma)
		argListBindingPatterns = append(argListBindingPatterns, firstArg)
		return b.parseErrorArgListBPWithoutErrorMsgAndCause(argListBindingPatterns, firstArg.Kind())
	case cst.NAMED_ARG_BINDING_PATTERN, cst.REST_BINDING_PATTERN:
		argListBindingPatterns = append(argListBindingPatterns, firstArg)
		return b.parseErrorArgListBPWithoutErrorMsgAndCause(argListBindingPatterns, firstArg.Kind())
	default:
		b.addInvalidNodeToNextToken(firstArg, &common.ERROR_BINDING_PATTERN_NOT_ALLOWED)
		return b.parseErrorArgListBindingPatternsWithList(argListBindingPatterns)
	}
}

func (b *ballerinaParser) parseErrorArgListBPWithoutErrorMsg(argListBindingPatterns []build.TransientNode) build.TransientNode {
	argEnd := b.parseErrorArgsBindingPatternEnd(common.PARSER_RULE_CONTEXT_ERROR_MESSAGE_BINDING_PATTERN_END)
	if !argEnd.IsPresent() {
		// null marks the end of args
		return b.builder.List(argListBindingPatterns)
	}
	secondArg := b.parseErrorArgListBindingPattern(common.PARSER_RULE_CONTEXT_ERROR_MESSAGE_BINDING_PATTERN_RHS, false)
	if !secondArg.IsPresent() { // depending on the recovery context we will not get null here
		b.internalError("assertion failed")
		return build.TransientNode{}
	}
	switch secondArg.Kind() {
	case cst.CAPTURE_BINDING_PATTERN, cst.WILDCARD_BINDING_PATTERN, cst.ERROR_BINDING_PATTERN, cst.REST_BINDING_PATTERN, cst.NAMED_ARG_BINDING_PATTERN:
		argListBindingPatterns = append(argListBindingPatterns, argEnd)
		argListBindingPatterns = append(argListBindingPatterns, secondArg)
		return b.parseErrorArgListBPWithoutErrorMsgAndCause(argListBindingPatterns, secondArg.Kind())
	default:
		// we reach here for list and mapping binding patterns
		// mark them as invalid and re-parse the second arg.
		b.updateLastNodeInListWithInvalidNode(argListBindingPatterns, argEnd, nil)
		b.updateLastNodeInListWithInvalidNode(argListBindingPatterns, secondArg,
			&common.ERROR_BINDING_PATTERN_NOT_ALLOWED)
		return b.parseErrorArgListBPWithoutErrorMsg(argListBindingPatterns)
	}
}

func (b *ballerinaParser) parseErrorArgListBPWithoutErrorMsgAndCause(argListBindingPatterns []build.TransientNode, lastValidArgKind cst.SyntaxKind) build.TransientNode {
	for !b.isEndOfErrorFieldBindingPatterns() {
		argEnd := b.parseErrorArgsBindingPatternEnd(common.PARSER_RULE_CONTEXT_ERROR_FIELD_BINDING_PATTERN_END)
		if !argEnd.IsPresent() {
			// null marks the end of args
			break
		}
		currentArg := b.parseErrorArgListBindingPattern(common.PARSER_RULE_CONTEXT_ERROR_FIELD_BINDING_PATTERN, false)
		if !currentArg.IsPresent() { // depending on the recovery context we will not get null here
			b.internalError("assertion failed")
			return build.TransientNode{}
		}
		errorCode := b.validateErrorFieldBindingPatternOrder(lastValidArgKind, currentArg.Kind())
		if errorCode == nil {
			argListBindingPatterns = append(argListBindingPatterns, argEnd)
			argListBindingPatterns = append(argListBindingPatterns, currentArg)
			lastValidArgKind = currentArg.Kind()
		} else if len(argListBindingPatterns) == 0 {
			b.addInvalidNodeToNextToken(argEnd, nil)
			b.addInvalidNodeToNextToken(currentArg, errorCode)
		} else {
			b.updateLastNodeInListWithInvalidNode(argListBindingPatterns, argEnd, nil)
			b.updateLastNodeInListWithInvalidNode(argListBindingPatterns, currentArg, errorCode)
		}
	}
	return b.builder.List(argListBindingPatterns)
}

func (b *ballerinaParser) isEndOfErrorFieldBindingPatterns() bool {
	nextTokenKind := b.peek().Kind()
	switch nextTokenKind {
	case cst.CLOSE_PAREN_TOKEN, cst.EOF_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseErrorArgsBindingPatternEnd(currentCtx common.ParserRuleContext) build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_PAREN_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), currentCtx)
		return b.parseErrorArgsBindingPatternEnd(currentCtx)
	}
}

func (b *ballerinaParser) parseErrorArgListBindingPattern(context common.ParserRuleContext, isFirstArg bool) build.TransientNode {
	switch b.peek().Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestBindingPattern()
	case cst.IDENTIFIER_TOKEN:
		argNameOrSimpleBindingPattern := b.consume()
		return b.parseNamedOrSimpleArgBindingPattern(argNameOrSimpleBindingPattern)
	case cst.OPEN_BRACKET_TOKEN, cst.OPEN_BRACE_TOKEN, cst.ERROR_KEYWORD:
		return b.parseBindingPattern()
	case cst.CLOSE_PAREN_TOKEN:
		if isFirstArg {
			return build.TransientNode{}
		}
		fallthrough
	default:
		b.recoverWithBlockContext(b.peek(), context)
		return b.parseErrorArgListBindingPattern(context, isFirstArg)
	}
}

func (b *ballerinaParser) parseNamedOrSimpleArgBindingPattern(argNameOrSimpleBindingPattern build.TransientNode) build.TransientNode {
	secondToken := b.peek()
	switch secondToken.Kind() {
	case cst.EQUAL_TOKEN:
		equal := b.consume()
		bindingPattern := b.parseBindingPattern()
		return b.builder.CreateNamedArgBindingPatternNode(argNameOrSimpleBindingPattern,
			equal, bindingPattern)
	case cst.COMMA_TOKEN, cst.CLOSE_PAREN_TOKEN:
		fallthrough
	default:
		return b.createCaptureOrWildcardBP(argNameOrSimpleBindingPattern)
	}
}

func (b *ballerinaParser) validateErrorFieldBindingPatternOrder(prevArgKind cst.SyntaxKind, currentArgKind cst.SyntaxKind) *common.DiagnosticErrorCode {
	switch currentArgKind {
	case cst.NAMED_ARG_BINDING_PATTERN,
		cst.REST_BINDING_PATTERN:
		if prevArgKind == cst.REST_BINDING_PATTERN {
			return &common.ERROR_REST_ARG_FOLLOWED_BY_ANOTHER_ARG
		}
		return nil
	default:
		return &common.ERROR_BINDING_PATTERN_NOT_ALLOWED
	}
}

func (b *ballerinaParser) parseTypedBindingPatternTypeRhs(typeDesc build.TransientNode, context common.ParserRuleContext) build.TransientNode {
	return b.parseTypedBindingPatternTypeRhsWithRoot(typeDesc, context, true)
}

func (b *ballerinaParser) parseTypedBindingPatternTypeRhsWithRoot(typeDesc build.TransientNode, context common.ParserRuleContext, isRoot bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN, cst.OPEN_BRACE_TOKEN, cst.ERROR_KEYWORD:
		bindingPattern := b.parseBindingPattern()
		return b.builder.CreateTypedBindingPatternNode(typeDesc, bindingPattern)
	case cst.OPEN_BRACKET_TOKEN:
		typedBindingPattern := b.parseTypedBindingPatternOrMemberAccess(typeDesc, true, true, context)
		if typedBindingPattern.Kind() != cst.TYPED_BINDING_PATTERN {
			b.internalError("assertion failed")
			return build.TransientNode{}
		}
		return typedBindingPattern
	case cst.CLOSE_PAREN_TOKEN, cst.COMMA_TOKEN, cst.CLOSE_BRACKET_TOKEN, cst.CLOSE_BRACE_TOKEN:
		if !isRoot {
			return typeDesc
		}
		fallthrough
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_TYPED_BINDING_PATTERN_TYPE_RHS)
		return b.parseTypedBindingPatternTypeRhsWithRoot(typeDesc, context, isRoot)
	}
}

func (b *ballerinaParser) parseTypedBindingPatternOrMemberAccess(typeDescOrExpr build.TransientNode, isTypedBindingPattern bool, allowAssignment bool, context common.ParserRuleContext) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	if b.isBracketedListEnd(b.peek().Kind()) {
		return b.parseAsArrayTypeDesc(typeDescOrExpr, openBracket, build.TransientNode{}, context)
	}
	member := b.parseBracketedListMember(isTypedBindingPattern)
	currentNodeType := b.getBracketedListNodeType(member, isTypedBindingPattern)
	switch currentNodeType {
	case cst.ARRAY_TYPE_DESC:
		typedBindingPattern := b.parseAsArrayTypeDesc(typeDescOrExpr, openBracket, member, context)
		return typedBindingPattern
	case cst.LIST_BINDING_PATTERN:
		bindingPattern, _ := b.parseAsListBindingPatternWithMemberAndRoot(openBracket, nil, member, false)
		typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
		return b.builder.CreateTypedBindingPatternNode(typeDesc, bindingPattern)
	case cst.INDEXED_EXPRESSION:
		return b.parseAsMemberAccessExpr(typeDescOrExpr, openBracket, member)
	case cst.ARRAY_TYPE_DESC_OR_MEMBER_ACCESS:
		break
	case cst.NONE:
		fallthrough
	default:
		memberEnd := b.parseBracketedListMemberEnd()
		if memberEnd.IsPresent() {
			var memberList []build.TransientNode
			memberList = append(memberList, b.getBindingPattern(member, true))
			memberList = append(memberList, memberEnd)
			bindingPattern, _ := b.parseAsListBindingPattern(openBracket, memberList)
			typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
			return b.builder.CreateTypedBindingPatternNode(typeDesc, bindingPattern)
		}
	}
	closeBracket := b.parseCloseBracket()
	b.endContext()
	return b.parseTypedBindingPatternOrMemberAccessRhs(typeDescOrExpr, openBracket, member, closeBracket,
		isTypedBindingPattern, allowAssignment, context)
}

func (b *ballerinaParser) parseAsMemberAccessExpr(typeNameOrExpr build.TransientNode, openBracket build.TransientNode, member build.TransientNode) build.TransientNode {
	member = b.parseExpressionRhs(member, false, true)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	keyExpr := b.builder.List([]build.TransientNode{member})
	memberAccessExpr := b.builder.CreateIndexedExpressionNode(typeNameOrExpr, openBracket, keyExpr, closeBracket)
	return b.parseExpressionRhs(memberAccessExpr, false, false)
}

func (b *ballerinaParser) isBracketedListEnd(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACKET_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseBracketedListMember(isTypedBindingPattern bool) build.TransientNode {
	nextToken := b.peek()

	switch nextToken.Kind() {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN, cst.HEX_INTEGER_LITERAL_TOKEN, cst.ASTERISK_TOKEN, cst.STRING_LITERAL_TOKEN:
		return b.parseBasicLiteral()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	case cst.OPEN_BRACE_TOKEN, cst.ERROR_KEYWORD, cst.ELLIPSIS_TOKEN, cst.OPEN_BRACKET_TOKEN:
		return b.parseStatementStartBracketedListMember()
	case cst.IDENTIFIER_TOKEN:
		if isTypedBindingPattern {
			return b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
		}
	default:
		if ((!isTypedBindingPattern) && b.isValidExpressionStart(nextToken.Kind(), 1)) || b.isQualifiedIdentifierPredeclaredPrefix(nextToken.Kind()) {
			break
		}
		var recoverContext common.ParserRuleContext
		if isTypedBindingPattern {
			recoverContext = common.PARSER_RULE_CONTEXT_LIST_BINDING_MEMBER_OR_ARRAY_LENGTH
		} else {
			recoverContext = common.PARSER_RULE_CONTEXT_BRACKETED_LIST_MEMBER
		}
		b.recoverWithBlockContext(b.peek(), recoverContext)
		return b.parseBracketedListMember(isTypedBindingPattern)
	}
	expr := b.parseExpression()
	if b.isWildcardBP(expr) {
		return b.getWildcardBindingPattern(expr)
	}

	// we don't know which one
	return expr
}

func (b *ballerinaParser) parseAsArrayTypeDesc(typeDesc build.TransientNode, openBracket build.TransientNode, member build.TransientNode, context common.ParserRuleContext) build.TransientNode {
	typeDesc = b.getTypeDescFromExpr(typeDesc)
	b.switchContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN)
	b.startContext(common.PARSER_RULE_CONTEXT_ARRAY_TYPE_DESCRIPTOR)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	b.endContext()
	return b.parseTypedBindingPatternOrMemberAccessRhs(typeDesc, openBracket, member, closeBracket, true, true,
		context)
}

func (b *ballerinaParser) parseBracketedListMemberEnd() build.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return build.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_BRACKETED_LIST_MEMBER_END)
		return b.parseBracketedListMemberEnd()
	}
}

func (b *ballerinaParser) parseTypedBindingPatternOrMemberAccessRhs(typeDescOrExpr build.TransientNode, openBracket build.TransientNode, member build.TransientNode, closeBracket build.TransientNode, isTypedBindingPattern bool, allowAssignment bool, context common.ParserRuleContext) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN, cst.OPEN_BRACE_TOKEN, cst.ERROR_KEYWORD:
		typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
		arrayTypeDesc := b.getArrayTypeDesc(openBracket, member, closeBracket, typeDesc)
		return b.parseTypedBindingPatternTypeRhs(arrayTypeDesc, context)
	case cst.OPEN_BRACKET_TOKEN:
		if isTypedBindingPattern {
			typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
			arrayTypeDesc := b.getArrayTypeDesc(openBracket, member, closeBracket, typeDesc)
			return b.parseTypedBindingPatternTypeRhs(arrayTypeDesc, context)
		}
		keyExpr := b.getKeyExpr(member)
		expr := b.builder.CreateIndexedExpressionNode(typeDescOrExpr, openBracket, keyExpr, closeBracket)
		return b.parseTypedBindingPatternOrMemberAccess(expr, false, allowAssignment, context)
	case cst.QUESTION_MARK_TOKEN:
		typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
		arrayTypeDesc := b.getArrayTypeDesc(openBracket, member, closeBracket, typeDesc)
		typeDesc = b.parseComplexTypeDescriptor(arrayTypeDesc,
			common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
		return b.parseTypedBindingPatternTypeRhs(typeDesc, context)
	case cst.PIPE_TOKEN, cst.BITWISE_AND_TOKEN:
		if (!isTypedBindingPattern) && allowAssignment && (b.peekN(2).Kind() == cst.EQUAL_TOKEN) && b.isValidLVExpr(typeDescOrExpr) {
			keyExpr := b.getKeyExpr(member)
			typeDescOrExpr = b.getExpression(typeDescOrExpr)
			return b.builder.CreateIndexedExpressionNode(typeDescOrExpr, openBracket, keyExpr, closeBracket)
		}
		return b.parseComplexTypeDescInTypedBPOrExprRhs(typeDescOrExpr, openBracket, member, closeBracket,
			isTypedBindingPattern)
	case cst.IN_KEYWORD:
		if ((context != common.PARSER_RULE_CONTEXT_FOREACH_STMT) && (context != common.PARSER_RULE_CONTEXT_FROM_CLAUSE)) && (context != common.PARSER_RULE_CONTEXT_JOIN_CLAUSE) {
			break
		}
		return b.createTypedBindingPattern(typeDescOrExpr, openBracket, member, closeBracket)
	case cst.EQUAL_TOKEN:
		if (context == common.PARSER_RULE_CONTEXT_FOREACH_STMT) || (context == common.PARSER_RULE_CONTEXT_FROM_CLAUSE) {
			break
		}
		if (isTypedBindingPattern || (!allowAssignment)) || (!b.isValidLVExpr(typeDescOrExpr)) {
			return b.createTypedBindingPattern(typeDescOrExpr, openBracket, member, closeBracket)
		}
		keyExpr := b.getKeyExpr(member)
		typeDescOrExpr = b.getExpression(typeDescOrExpr)
		return b.builder.CreateIndexedExpressionNode(typeDescOrExpr, openBracket, keyExpr, closeBracket)
	case cst.SEMICOLON_TOKEN:
		if (context == common.PARSER_RULE_CONTEXT_FOREACH_STMT) || (context == common.PARSER_RULE_CONTEXT_FROM_CLAUSE) {
			break
		}
		return b.createTypedBindingPattern(typeDescOrExpr, openBracket, member, closeBracket)
	case cst.CLOSE_BRACE_TOKEN, cst.COMMA_TOKEN:
		if context == common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT {
			keyExpr := b.getKeyExpr(member)
			return b.builder.CreateIndexedExpressionNode(typeDescOrExpr, openBracket, keyExpr,
				closeBracket)
		}
		return build.TransientNode{}
	default:
		if (!isTypedBindingPattern) && b.isValidExprRhsStart(nextToken.Kind(), closeBracket.Kind()) {
			keyExpr := b.getKeyExpr(member)
			typeDescOrExpr = b.getExpression(typeDescOrExpr)
			return b.builder.CreateIndexedExpressionNode(typeDescOrExpr, openBracket, keyExpr,
				closeBracket)
		}
	}
	recoveryCtx := common.PARSER_RULE_CONTEXT_BRACKETED_LIST_RHS
	if isTypedBindingPattern {
		recoveryCtx = common.PARSER_RULE_CONTEXT_TYPE_DESC_RHS_OR_BP_RHS
	}
	b.recoverWithBlockContext(b.peek(), recoveryCtx)
	return b.parseTypedBindingPatternOrMemberAccessRhs(typeDescOrExpr, openBracket, member, closeBracket,
		isTypedBindingPattern, allowAssignment, context)
}

func (b *ballerinaParser) getKeyExpr(member build.TransientNode) build.TransientNode {
	if !member.IsPresent() {
		keyIdentifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_KEY_EXPR_IN_MEMBER_ACCESS_EXPR)
		missingVarRef := b.builder.CreateSimpleNameReferenceNode(keyIdentifier)
		return b.builder.List([]build.TransientNode{missingVarRef})
	}
	return b.builder.List([]build.TransientNode{member})
}

func (b *ballerinaParser) createTypedBindingPattern(typeDescOrExpr build.TransientNode, openBracket build.TransientNode, member build.TransientNode, closeBracket build.TransientNode) build.TransientNode {
	bindingPatterns := b.builder.EmptyList()
	if !b.isEmpty(member) {
		memberKind := member.Kind()
		if (memberKind == cst.NUMERIC_LITERAL) || (memberKind == cst.ASTERISK_LITERAL) {
			typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
			arrayTypeDesc := b.getArrayTypeDesc(openBracket, member, closeBracket, typeDesc)
			identifierToken := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
				&common.ERROR_MISSING_VARIABLE_NAME)
			variableName := b.builder.CreateCaptureBindingPatternNode(identifierToken)
			return b.builder.CreateTypedBindingPatternNode(arrayTypeDesc, variableName)
		}
		bindingPattern := b.getBindingPattern(member, true)
		bindingPatterns = b.builder.List([]build.TransientNode{bindingPattern})
	}
	bindingPattern := b.builder.CreateListBindingPatternNode(openBracket, bindingPatterns, closeBracket)
	typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
	return b.builder.CreateTypedBindingPatternNode(typeDesc, bindingPattern)
}

func (b *ballerinaParser) parseComplexTypeDescInTypedBPOrExprRhs(typeDescOrExpr build.TransientNode, openBracket build.TransientNode, member build.TransientNode, closeBracket build.TransientNode, isTypedBindingPattern bool) build.TransientNode {
	pipeOrAndToken := b.parseUnionOrIntersectionToken()
	typedBindingPatternOrExpr := b.parseTypedBindingPatternOrExpr(false)
	if typedBindingPatternOrExpr.Kind() == cst.TYPED_BINDING_PATTERN {
		lhsTypeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
		lhsTypeDesc = b.getArrayTypeDesc(openBracket, member, closeBracket, lhsTypeDesc)
		rhsTypeDesc := b.builder.TypedBindingPatternTypeDescriptor(typedBindingPatternOrExpr)
		newTypeDesc := b.mergeTypes(lhsTypeDesc, pipeOrAndToken, rhsTypeDesc)
		return b.builder.CreateTypedBindingPatternNode(newTypeDesc, b.builder.TypedBindingPatternBindingPattern(typedBindingPatternOrExpr))
	}
	if isTypedBindingPattern {
		lhsTypeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
		lhsTypeDesc = b.getArrayTypeDesc(openBracket, member, closeBracket, lhsTypeDesc)
		return b.createCaptureBPWithMissingVarName(lhsTypeDesc, pipeOrAndToken, typedBindingPatternOrExpr)
	}
	keyExpr := b.getExpression(member)
	containerExpr := b.getExpression(typeDescOrExpr)
	lhsExpr := b.builder.CreateIndexedExpressionNode(containerExpr, openBracket, keyExpr, closeBracket)
	return b.builder.CreateBinaryExpressionNode(cst.BINARY_EXPRESSION, lhsExpr, pipeOrAndToken,
		typedBindingPatternOrExpr)
}

func (b *ballerinaParser) mergeTypes(lhsTypeDesc build.TransientNode, pipeOrAndToken build.TransientNode, rhsTypeDesc build.TransientNode) build.TransientNode {
	if pipeOrAndToken.Kind() == cst.PIPE_TOKEN {
		return b.mergeTypesWithUnion(lhsTypeDesc, pipeOrAndToken, rhsTypeDesc)
	} else {
		return b.mergeTypesWithIntersection(lhsTypeDesc, pipeOrAndToken, rhsTypeDesc)
	}
}

func (b *ballerinaParser) mergeTypesWithUnion(lhsTypeDesc build.TransientNode, pipeToken build.TransientNode, rhsTypeDesc build.TransientNode) build.TransientNode {
	if rhsTypeDesc.Kind() == cst.UNION_TYPE_DESC {
		return b.replaceLeftMostUnionWithAUnion(lhsTypeDesc, pipeToken, rhsTypeDesc)
	} else {
		return b.createUnionTypeDesc(lhsTypeDesc, pipeToken, rhsTypeDesc)
	}
}

func (b *ballerinaParser) mergeTypesWithIntersection(lhsTypeDesc build.TransientNode, bitwiseAndToken build.TransientNode, rhsTypeDesc build.TransientNode) build.TransientNode {
	if lhsTypeDesc.Kind() == cst.UNION_TYPE_DESC {
		if rhsTypeDesc.Kind() == cst.INTERSECTION_TYPE_DESC {
			rhsIntSecTypeDesc := rhsTypeDesc
			rhsTypeDesc = b.replaceLeftMostIntersectionWithAIntersection(b.builder.UnionTypeDescriptorRightTypeDesc(lhsTypeDesc),
				bitwiseAndToken, rhsIntSecTypeDesc)
			return b.createUnionTypeDesc(b.builder.UnionTypeDescriptorLeftTypeDesc(lhsTypeDesc), b.builder.UnionTypeDescriptorPipeToken(lhsTypeDesc), rhsTypeDesc)
		} else if rhsTypeDesc.Kind() == cst.UNION_TYPE_DESC {
			rhsUnionTypeDesc := rhsTypeDesc
			rhsTypeDesc = b.replaceLeftMostUnionWithAIntersection(b.builder.UnionTypeDescriptorRightTypeDesc(lhsTypeDesc),
				bitwiseAndToken, rhsUnionTypeDesc)
			return b.createUnionTypeDesc(b.builder.UnionTypeDescriptorLeftTypeDesc(lhsTypeDesc),
				b.builder.UnionTypeDescriptorPipeToken(lhsTypeDesc), rhsTypeDesc)
		}
	}
	if rhsTypeDesc.Kind() == cst.UNION_TYPE_DESC {
		return b.replaceLeftMostUnionWithAIntersection(lhsTypeDesc, bitwiseAndToken, rhsTypeDesc)
	} else if rhsTypeDesc.Kind() == cst.INTERSECTION_TYPE_DESC {
		return b.replaceLeftMostIntersectionWithAIntersection(lhsTypeDesc, bitwiseAndToken, rhsTypeDesc)
	}
	return b.createIntersectionTypeDesc(lhsTypeDesc, bitwiseAndToken, rhsTypeDesc)
}

// replaceLeftMostOperand descends the left operands of binaryTypeDesc while they have the same kind and
// replaces the left-most operand with createBinary(typeDesc, operator, operand).
func (b *ballerinaParser) replaceLeftMostOperand(typeDesc build.TransientNode, operator build.TransientNode, binaryTypeDesc build.TransientNode, createBinary func(build.TransientNode, build.TransientNode, build.TransientNode) build.TransientNode) build.TransientNode {
	var leftTypeDesc build.TransientNode
	switch cst.TypeOf(binaryTypeDesc.Kind()) {
	case cst.TypeUnionTypeDescriptorNode:
		leftTypeDesc = b.builder.UnionTypeDescriptorLeftTypeDesc(binaryTypeDesc)
	case cst.TypeIntersectionTypeDescriptorNode:
		leftTypeDesc = b.builder.IntersectionTypeDescriptorLeftTypeDesc(binaryTypeDesc)
	default:
		b.internalError("expected a union or intersection type descriptor")
		return build.TransientNode{}
	}
	var newLeftTypeDesc build.TransientNode
	if leftTypeDesc.Kind() == binaryTypeDesc.Kind() {
		newLeftTypeDesc = b.replaceLeftMostOperand(typeDesc, operator, leftTypeDesc, createBinary)
	} else {
		newLeftTypeDesc = createBinary(typeDesc, operator, leftTypeDesc)
	}
	return b.builder.Replace(binaryTypeDesc, leftTypeDesc, newLeftTypeDesc)
}

func (b *ballerinaParser) replaceLeftMostUnionWithAUnion(typeDesc build.TransientNode, pipeToken build.TransientNode, unionTypeDesc build.TransientNode) build.TransientNode {
	return b.replaceLeftMostOperand(typeDesc, pipeToken, unionTypeDesc, b.createUnionTypeDesc)
}

func (b *ballerinaParser) replaceLeftMostUnionWithAIntersection(typeDesc build.TransientNode, bitwiseAndToken build.TransientNode, unionTypeDesc build.TransientNode) build.TransientNode {
	leftTypeDesc := b.builder.UnionTypeDescriptorLeftTypeDesc(unionTypeDesc)
	if leftTypeDesc.Kind() == cst.UNION_TYPE_DESC {
		leftUnionTypeDesc := leftTypeDesc
		newLeftTypeDesc := b.replaceLeftMostUnionWithAIntersection(typeDesc, bitwiseAndToken, leftUnionTypeDesc)
		return b.builder.Replace(unionTypeDesc, b.builder.UnionTypeDescriptorLeftTypeDesc(unionTypeDesc), newLeftTypeDesc)
	}
	if leftTypeDesc.Kind() == cst.INTERSECTION_TYPE_DESC {
		leftIntersectionTypeDesc := leftTypeDesc
		newLeftTypeDesc := b.replaceLeftMostIntersectionWithAIntersection(typeDesc, bitwiseAndToken, leftIntersectionTypeDesc)
		return b.builder.Replace(unionTypeDesc, b.builder.UnionTypeDescriptorLeftTypeDesc(unionTypeDesc), newLeftTypeDesc)
	}
	leftTypeDesc = b.createIntersectionTypeDesc(typeDesc, bitwiseAndToken, leftTypeDesc)
	return b.builder.Replace(unionTypeDesc, b.builder.UnionTypeDescriptorLeftTypeDesc(unionTypeDesc), leftTypeDesc)
}

func (b *ballerinaParser) replaceLeftMostIntersectionWithAIntersection(typeDesc build.TransientNode, bitwiseAndToken build.TransientNode, intersectionTypeDesc build.TransientNode) build.TransientNode {
	return b.replaceLeftMostOperand(typeDesc, bitwiseAndToken, intersectionTypeDesc, b.createIntersectionTypeDesc)
}

func (b *ballerinaParser) getArrayTypeDesc(openBracket build.TransientNode, member build.TransientNode, closeBracket build.TransientNode, lhsTypeDesc build.TransientNode) build.TransientNode {
	if lhsTypeDesc.Kind() == cst.UNION_TYPE_DESC {
		unionTypeDesc := lhsTypeDesc
		middleTypeDesc := b.getArrayTypeDesc(openBracket, member, closeBracket, b.builder.UnionTypeDescriptorRightTypeDesc(unionTypeDesc))
		lhsTypeDesc = b.mergeTypesWithUnion(b.builder.UnionTypeDescriptorLeftTypeDesc(unionTypeDesc), b.builder.UnionTypeDescriptorPipeToken(unionTypeDesc), middleTypeDesc)
	} else if lhsTypeDesc.Kind() == cst.INTERSECTION_TYPE_DESC {
		intersectionTypeDesc := lhsTypeDesc
		middleTypeDesc := b.getArrayTypeDesc(openBracket, member, closeBracket, b.builder.IntersectionTypeDescriptorRightTypeDesc(intersectionTypeDesc))
		lhsTypeDesc = b.mergeTypesWithIntersection(b.builder.IntersectionTypeDescriptorLeftTypeDesc(intersectionTypeDesc),
			b.builder.IntersectionTypeDescriptorBitwiseAndToken(intersectionTypeDesc), middleTypeDesc)
	} else {
		lhsTypeDesc = b.createArrayTypeDesc(lhsTypeDesc, openBracket, member, closeBracket)
	}
	return lhsTypeDesc
}

func (b *ballerinaParser) parseUnionOrIntersectionToken() build.TransientNode {
	token := b.peek()
	if (token.Kind() == cst.PIPE_TOKEN) || (token.Kind() == cst.BITWISE_AND_TOKEN) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_UNION_OR_INTERSECTION_TOKEN)
		return b.parseUnionOrIntersectionToken()
	}
}

func (b *ballerinaParser) getBracketedListNodeType(memberNode build.TransientNode, isTypedBindingPattern bool) cst.SyntaxKind {
	if b.isEmpty(memberNode) {
		return cst.NONE
	}
	if b.isDefiniteTypeDesc(memberNode.Kind()) {
		return cst.TUPLE_TYPE_DESC
	}
	switch memberNode.Kind() {
	case cst.ASTERISK_LITERAL:
		return cst.ARRAY_TYPE_DESC
	case cst.CAPTURE_BINDING_PATTERN,
		cst.LIST_BINDING_PATTERN,
		cst.REST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.WILDCARD_BINDING_PATTERN:
		return cst.LIST_BINDING_PATTERN
	case cst.QUALIFIED_NAME_REFERENCE,
		cst.REST_TYPE:
		return cst.TUPLE_TYPE_DESC
	case cst.NUMERIC_LITERAL:
		if isTypedBindingPattern {
			return cst.ARRAY_TYPE_DESC
		}
		return cst.ARRAY_TYPE_DESC_OR_MEMBER_ACCESS
	case cst.SIMPLE_NAME_REFERENCE,
		cst.BRACKETED_LIST,
		cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR:
		return cst.NONE
	case cst.ERROR_CONSTRUCTOR:
		if isTypedBindingPattern {
			return cst.LIST_BINDING_PATTERN
		}
		if b.isPossibleErrorBindingPattern(memberNode) {
			return cst.NONE
		}
		return cst.INDEXED_EXPRESSION
	default:
		if isTypedBindingPattern {
			return cst.NONE
		}
		return cst.INDEXED_EXPRESSION
	}
}

func (b *ballerinaParser) parseStatementStartsWithOpenBracket(annots build.TransientNode, possibleMappingField bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_OR_VAR_DECL_STMT)
	return b.parseStatementStartsWithOpenBracketWithRoot(annots, true, possibleMappingField)
}

func (b *ballerinaParser) parseMemberBracketedList() build.TransientNode {
	annots := b.builder.EmptyList()
	return b.parseStatementStartsWithOpenBracketWithRoot(annots, false, false)
}

func (b *ballerinaParser) parseStatementStartsWithOpenBracketWithRoot(annots build.TransientNode, isRoot bool, possibleMappingField bool) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_STMT_START_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	var memberList []build.TransientNode
	for !b.isBracketedListEnd(b.peek().Kind()) {
		member := b.parseStatementStartBracketedListMember()
		currentNodeType := b.getStmtStartBracketedListType(member)
		switch currentNodeType {
		case cst.TUPLE_TYPE_DESC:
			member = b.parseComplexTypeDescriptor(member, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE, false)
			member = b.createMemberOrRestNode(b.builder.EmptyList(), member)
			return b.parseAsTupleTypeDesc(annots, openBracket, memberList, member, isRoot)
		case cst.MEMBER_TYPE_DESC, cst.REST_TYPE:
			return b.parseAsTupleTypeDesc(annots, openBracket, memberList, member, isRoot)
		case cst.LIST_BINDING_PATTERN:
			res, _ := b.parseAsListBindingPatternWithMemberAndRoot(openBracket, memberList, member, isRoot)
			return res
		case cst.LIST_CONSTRUCTOR:
			res, _ := b.parseAsListConstructor(openBracket, memberList, member, isRoot)
			return res
		case cst.LIST_BP_OR_LIST_CONSTRUCTOR:
			res, _ := b.parseAsListBindingPatternOrListConstructor(openBracket, memberList, member, isRoot)
			return res
		case cst.TUPLE_TYPE_DESC_OR_LIST_CONST:
			res, _ := b.parseAsTupleTypeDescOrListConstructor(annots, openBracket, memberList, member, isRoot)
			return res
		case cst.NONE:
			fallthrough
		default:
			memberList = append(memberList, member)
		}
		memberEnd := b.parseBracketedListMemberEnd()
		if !memberEnd.IsPresent() {
			break
		}
		memberList = append(memberList, memberEnd)
	}
	closeBracket := b.parseCloseBracket()
	bracketedList := b.parseStatementStartBracketedListRhs(annots, openBracket, memberList, closeBracket,
		isRoot, possibleMappingField)
	return bracketedList
}

func (b *ballerinaParser) parseStatementStartBracketedListMember() build.TransientNode {
	return b.parseStatementStartBracketedListMemberWithQualifiers(nil)
}

func (b *ballerinaParser) parseStatementStartBracketedListMemberWithQualifiers(qualifiers []build.TransientNode) build.TransientNode {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACKET_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseMemberBracketedList()
	case cst.IDENTIFIER_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		identifier := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
		if b.isWildcardBP(identifier) {
			simpleNameNode, ok := identifier, cst.TypeOf(identifier.Kind()) == cst.TypeSimpleNameReferenceNode
			if !ok {
				b.internalError("parseStatementStartBracketedListMember: expected STSimpleNameReferenceNode")
				return build.TransientNode{}
			}
			varName := b.builder.SimpleNameReferenceName(simpleNameNode)
			return b.getWildcardBindingPattern(varName)
		}
		nextToken = b.peek()
		if nextToken.Kind() == cst.ELLIPSIS_TOKEN {
			ellipsis := b.parseEllipsis()
			return b.builder.CreateRestDescriptorNode(identifier, ellipsis)
		}
		if (nextToken.Kind() != cst.OPEN_BRACKET_TOKEN) && b.isValidTypeContinuationToken(nextToken) {
			return b.parseComplexTypeDescriptor(identifier, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE, false)
		}
		return b.parseExpressionRhs(identifier, false, true)
	case cst.OPEN_BRACE_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseMappingBindingPatterOrMappingConstructor()
	case cst.ERROR_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		nextNextToken := b.getNextNextToken()
		if (nextNextToken.Kind() == cst.OPEN_PAREN_TOKEN) || (nextNextToken.Kind() == cst.IDENTIFIER_TOKEN) {
			return b.parseErrorBindingPatternOrErrorConstructor()
		}
		return b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
	case cst.ELLIPSIS_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return b.parseRestBindingOrSpreadMember()
	case cst.XML_KEYWORD, cst.STRING_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		if b.getNextNextToken().Kind() == cst.BACKTICK_TOKEN {
			return b.parseExpressionPossibleRhsExpr()
		}
		return b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
	case cst.TABLE_KEYWORD, cst.STREAM_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		if b.getNextNextToken().Kind() == cst.LT_TOKEN {
			return b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
		}
		return b.parseExpressionPossibleRhsExpr()
	case cst.OPEN_PAREN_TOKEN:
		return b.parseTypeDescOrExprWithQualifiers(qualifiers)
	case cst.FUNCTION_KEYWORD:
		return b.parseAnonFuncExprOrFuncTypeDesc(qualifiers)
	case cst.AT_TOKEN:
		return b.parseTupleMember()
	default:
		if b.isValidExpressionStart(nextToken.Kind(), 1) {
			b.reportInvalidQualifierList(qualifiers)
			return b.parseExpressionPossibleRhsExpr()
		}
		if b.isTypeStartingToken(nextToken.Kind()) {
			return b.parseTypeDescriptorWithQualifier(qualifiers, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_STMT_START_BRACKETED_LIST_MEMBER)
		return b.parseStatementStartBracketedListMemberWithQualifiers(qualifiers)
	}
}

func (b *ballerinaParser) parseRestBindingOrSpreadMember() build.TransientNode {
	ellipsis := b.parseEllipsis()
	expr := b.parseExpression()
	if expr.Kind() == cst.SIMPLE_NAME_REFERENCE {
		return b.builder.CreateRestBindingPatternNode(ellipsis, expr)
	} else {
		return b.builder.CreateSpreadMemberNode(ellipsis, expr)
	}
}

// return result and modified memberList
func (b *ballerinaParser) parseAsTupleTypeDescOrListConstructor(annots build.TransientNode, openBracket build.TransientNode, memberList []build.TransientNode, member build.TransientNode, isRoot bool) (build.TransientNode, []build.TransientNode) {
	memberList = append(memberList, member)
	memberEnd := b.parseBracketedListMemberEnd()
	var tupleTypeDescOrListCons build.TransientNode
	if !memberEnd.IsPresent() {
		closeBracket := b.parseCloseBracket()
		tupleTypeDescOrListCons = b.parseTupleTypeDescOrListConstructorRhs(openBracket, memberList, closeBracket, isRoot)
	} else {
		memberList = append(memberList, memberEnd)
		tupleTypeDescOrListCons, memberList = b.parseTupleTypeDescOrListConstructorWithBracketAndMembers(annots, openBracket, memberList, isRoot)
	}
	return tupleTypeDescOrListCons, memberList
}

func (b *ballerinaParser) parseTupleTypeDescOrListConstructor(annots build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	var memberList []build.TransientNode
	result, _ := b.parseTupleTypeDescOrListConstructorWithBracketAndMembers(annots, openBracket, memberList, false)
	return result
}

func (b *ballerinaParser) parseTupleTypeDescOrListConstructorWithBracketAndMembers(annots build.TransientNode, openBracket build.TransientNode, memberList []build.TransientNode, isRoot bool) (build.TransientNode, []build.TransientNode) {
	nextToken := b.peek()
	for !b.isBracketedListEnd(nextToken.Kind()) {
		member := b.parseTupleTypeDescOrListConstructorMember(annots)
		currentNodeType := b.getParsingNodeTypeOfTupleTypeOrListCons(member)
		switch currentNodeType {
		case cst.LIST_CONSTRUCTOR:
			return b.parseAsListConstructor(openBracket, memberList, member, isRoot)
		case cst.REST_TYPE, cst.MEMBER_TYPE_DESC:
			return b.parseAsTupleTypeDesc(annots, openBracket, memberList, member, isRoot), memberList
		case cst.TUPLE_TYPE_DESC:
			member = b.parseComplexTypeDescriptor(member, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE, false)
			member = b.createMemberOrRestNode(b.builder.EmptyList(), member)
			return b.parseAsTupleTypeDesc(annots, openBracket, memberList, member, isRoot), memberList
		case cst.TUPLE_TYPE_DESC_OR_LIST_CONST:
			fallthrough
		default:
			memberList = append(memberList, member)
		}
		memberEnd := b.parseBracketedListMemberEnd()
		if !memberEnd.IsPresent() {
			break
		}
		memberList = append(memberList, memberEnd)
		nextToken = b.peek()
	}
	closeBracket := b.parseCloseBracket()
	return b.parseTupleTypeDescOrListConstructorRhs(openBracket, memberList, closeBracket, isRoot), memberList
}

func (b *ballerinaParser) parseTupleTypeDescOrListConstructorMember(annots build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseTupleTypeDescOrListConstructor(annots)
	case cst.IDENTIFIER_TOKEN:
		identifier := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
		if b.peek().Kind() == cst.ELLIPSIS_TOKEN {
			ellipsis := b.parseEllipsis()
			return b.builder.CreateRestDescriptorNode(identifier, ellipsis)
		}
		return b.parseExpressionRhs(identifier, false, false)
	case cst.OPEN_BRACE_TOKEN:
		return b.parseMappingConstructorExpr()
	case cst.ERROR_KEYWORD:
		nextNextToken := b.getNextNextToken()
		if (nextNextToken.Kind() == cst.OPEN_PAREN_TOKEN) || (nextNextToken.Kind() == cst.IDENTIFIER_TOKEN) {
			return b.parseErrorConstructorExprAmbiguous(false)
		}
		return b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
	case cst.XML_KEYWORD, cst.STRING_KEYWORD:
		if b.getNextNextToken().Kind() == cst.BACKTICK_TOKEN {
			return b.parseExpressionPossibleRhsExpr()
		}
		return b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
	case cst.TABLE_KEYWORD, cst.STREAM_KEYWORD:
		if b.getNextNextToken().Kind() == cst.LT_TOKEN {
			return b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
		}
		return b.parseExpressionPossibleRhsExpr()
	case cst.OPEN_PAREN_TOKEN:
		return b.parseTypeDescOrExpr()
	case cst.AT_TOKEN:
		return b.parseTupleMember()
	default:
		if b.isValidExpressionStart(nextToken.Kind(), 1) {
			return b.parseExpressionPossibleRhsExpr()
		}
		if b.isTypeStartingToken(nextToken.Kind()) {
			return b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TUPLE_TYPE_DESC_OR_LIST_CONST_MEMBER)
		return b.parseTupleTypeDescOrListConstructorMember(annots)
	}
}

func (b *ballerinaParser) getParsingNodeTypeOfTupleTypeOrListCons(memberNode build.TransientNode) cst.SyntaxKind {
	return b.getStmtStartBracketedListType(memberNode)
}

func (b *ballerinaParser) parseTupleTypeDescOrListConstructorRhs(openBracket build.TransientNode, members []build.TransientNode, closeBracket build.TransientNode, isRoot bool) build.TransientNode {
	var tupleTypeOrListConst build.TransientNode
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN, cst.CLOSE_BRACKET_TOKEN, cst.PIPE_TOKEN, cst.BITWISE_AND_TOKEN:
		if !isRoot {
			b.endContext()
			return b.builder.CreateAmbiguousCollectionNode(cst.TUPLE_TYPE_DESC_OR_LIST_CONST, openBracket, b.builder.List(members), closeBracket)
		}
	default:
		if b.isValidExprRhsStart(b.peek().Kind(), closeBracket.Kind()) || (isRoot && (b.peek().Kind() == cst.EQUAL_TOKEN)) {
			members = b.getExpressionList(members, false)
			memberExpressions := b.builder.List(members)
			tupleTypeOrListConst = b.builder.CreateListConstructorExpressionNode(openBracket,
				memberExpressions, closeBracket)
			break
		}
		memberTypeDescs := b.builder.List(b.getTupleMemberList(members))
		tupleTypeDesc := b.builder.CreateTupleTypeDescriptorNode(openBracket, memberTypeDescs, closeBracket)
		tupleTypeOrListConst = b.parseComplexTypeDescriptor(tupleTypeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE, false)
	}
	b.endContext()
	if !isRoot {
		return tupleTypeOrListConst
	}
	annots := b.builder.EmptyList()
	return b.parseStmtStartsWithTupleTypeOrExprRhs(annots, tupleTypeOrListConst, true)
}

func (b *ballerinaParser) parseStmtStartsWithTupleTypeOrExprRhs(annots build.TransientNode, tupleTypeOrListConst build.TransientNode, isRoot bool) build.TransientNode {
	if (tupleTypeOrListConst.Kind().CompareTo(cst.RECORD_TYPE_DESC) >= 0) && (tupleTypeOrListConst.Kind().CompareTo(cst.TYPEDESC_TYPE_DESC) <= 0) {
		typedBindingPattern := b.parseTypedBindingPatternTypeRhsWithRoot(tupleTypeOrListConst, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT, isRoot)
		if !isRoot {
			return typedBindingPattern
		}
		b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		res, _ := b.parseVarDeclRhs(annots, typedBindingPattern)
		return res
	}
	expr := b.getExpression(tupleTypeOrListConst)
	expr = b.parseExpressionRhs(expr, false, true)
	return b.parseStatementStartWithExprRhs(expr)
}

func (b *ballerinaParser) parseAsTupleTypeDesc(annots build.TransientNode, openBracket build.TransientNode, memberList []build.TransientNode, member build.TransientNode, isRoot bool) build.TransientNode {
	memberList = b.getTupleMemberList(memberList)
	b.startContext(common.PARSER_RULE_CONTEXT_TUPLE_MEMBERS)
	tupleTypeMembers := b.parseTupleTypeMembers(member, memberList)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	tupleType := b.builder.CreateTupleTypeDescriptorNode(openBracket, tupleTypeMembers, closeBracket)
	typeDesc := b.parseComplexTypeDescriptor(tupleType, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
	b.endContext()
	if !isRoot {
		return typeDesc
	}
	typedBindingPattern := b.parseTypedBindingPatternTypeRhsWithRoot(typeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT, true)
	b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	res, _ := b.parseVarDeclRhs(annots, typedBindingPattern)
	return res
}

func (b *ballerinaParser) parseAsListBindingPatternWithMemberAndRoot(openBracket build.TransientNode, memberList []build.TransientNode, member build.TransientNode, isRoot bool) (build.TransientNode, []build.TransientNode) {
	memberList = b.getBindingPatternsList(memberList, true)
	memberList = append(memberList, b.getBindingPattern(member, true))
	b.switchContext(common.PARSER_RULE_CONTEXT_LIST_BINDING_PATTERN)
	listBindingPattern, memberList := b.parseListBindingPatternWithFirstMember(openBracket, member, memberList)
	b.endContext()
	if !isRoot {
		return listBindingPattern, memberList
	}
	return b.parseAssignmentStmtRhs(listBindingPattern), memberList
}

func (b *ballerinaParser) parseAsListBindingPattern(openBracket build.TransientNode, memberList []build.TransientNode) (build.TransientNode, []build.TransientNode) {
	memberList = b.getBindingPatternsList(memberList, true)
	b.switchContext(common.PARSER_RULE_CONTEXT_LIST_BINDING_PATTERN)
	listBindingPattern, memberList := b.parseListBindingPatternWithOpenBracket(openBracket, memberList)
	b.endContext()
	return listBindingPattern, memberList
}

func (b *ballerinaParser) parseAsListBindingPatternOrListConstructor(openBracket build.TransientNode, memberList []build.TransientNode, member build.TransientNode, isRoot bool) (build.TransientNode, []build.TransientNode) {
	memberList = append(memberList, member)
	memberEnd := b.parseBracketedListMemberEnd()
	var listBindingPatternOrListCons build.TransientNode
	if !memberEnd.IsPresent() {
		closeBracket := b.parseCloseBracket()
		listBindingPatternOrListCons = b.parseListBindingPatternOrListConstructorWithCloseBracket(openBracket, memberList, closeBracket, isRoot)
	} else {
		memberList = append(memberList, memberEnd)
		listBindingPatternOrListCons, memberList = b.parseListBindingPatternOrListConstructorInner(openBracket, memberList, isRoot)
	}
	return listBindingPatternOrListCons, memberList
}

func (b *ballerinaParser) getStmtStartBracketedListType(memberNode build.TransientNode) cst.SyntaxKind {
	if (memberNode.Kind().CompareTo(cst.RECORD_TYPE_DESC) >= 0) && (memberNode.Kind().CompareTo(cst.FUTURE_TYPE_DESC) <= 0) {
		return cst.TUPLE_TYPE_DESC
	}
	switch memberNode.Kind() {
	case cst.WILDCARD_BINDING_PATTERN,
		cst.CAPTURE_BINDING_PATTERN,
		cst.LIST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.ERROR_BINDING_PATTERN:
		return cst.LIST_BINDING_PATTERN
	case cst.QUALIFIED_NAME_REFERENCE:
		return cst.TUPLE_TYPE_DESC
	case cst.LIST_CONSTRUCTOR,
		cst.MAPPING_CONSTRUCTOR,
		cst.SPREAD_MEMBER:
		return cst.LIST_CONSTRUCTOR
	case cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR,
		cst.REST_BINDING_PATTERN:
		return cst.LIST_BP_OR_LIST_CONSTRUCTOR
	case cst.SIMPLE_NAME_REFERENCE, // member is a simple type-ref/var-ref
		cst.BRACKETED_LIST:
		return cst.NONE
	case cst.ERROR_CONSTRUCTOR:
		if b.isPossibleErrorBindingPattern(memberNode) {
			return cst.NONE
		}
		return cst.LIST_CONSTRUCTOR
	case cst.INDEXED_EXPRESSION:
		return cst.TUPLE_TYPE_DESC_OR_LIST_CONST
	case cst.MEMBER_TYPE_DESC:
		return cst.MEMBER_TYPE_DESC
	case cst.REST_TYPE:
		return cst.REST_TYPE
	default:
		if (b.isExpression(memberNode.Kind()) && (!b.isAllBasicLiterals(memberNode))) && (!b.isAmbiguous(memberNode)) {
			return cst.LIST_CONSTRUCTOR
		}
		return cst.NONE
	}
}

func (b *ballerinaParser) isPossibleErrorBindingPattern(errorConstructor build.TransientNode) bool {
	args := b.builder.ErrorConstructorExpressionArguments(errorConstructor)
	size := b.builder.ListLen(args)
	i := 0
	for ; i < size; i++ {
		arg := b.builder.ListAt(args, i)
		if ((arg.Kind() != cst.NAMED_ARG) && (arg.Kind() != cst.POSITIONAL_ARG)) && (arg.Kind() != cst.REST_ARG) {
			continue
		}
		functionArg := arg
		if !b.isPosibleArgBindingPattern(functionArg) {
			return false
		}
	}
	return true
}

func (b *ballerinaParser) isPosibleArgBindingPattern(arg build.TransientNode) bool {
	switch arg.Kind() {
	case cst.POSITIONAL_ARG:
		return b.isPosibleBindingPattern(b.builder.PositionalArgumentExpression(arg))
	case cst.NAMED_ARG:
		return b.isPosibleBindingPattern(b.builder.NamedArgumentExpression(arg))
	case cst.REST_ARG:
		return (b.builder.RestArgumentExpression(arg).Kind() == cst.SIMPLE_NAME_REFERENCE)
	default:
		return false
	}
}

func (b *ballerinaParser) isPosibleBindingPattern(node build.TransientNode) bool {
	switch node.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		return true
	case cst.LIST_CONSTRUCTOR:
		for expr := range b.builder.Slots(node) {
			if !b.isPosibleBindingPattern(expr) {
				return false
			}
		}
		return true
	case cst.MAPPING_CONSTRUCTOR:
		for expr := range b.builder.Slots(node) {
			if !b.isPosibleBindingPattern(expr) {
				return false
			}
		}
		return true
	case cst.SPECIFIC_FIELD:
		if b.builder.SpecificFieldReadonlyKeyword(node).IsPresent() {
			return false
		}
		if !b.builder.SpecificFieldValueExpr(node).IsPresent() {
			return true
		}
		return b.isPosibleBindingPattern(b.builder.SpecificFieldValueExpr(node))
	case cst.ERROR_CONSTRUCTOR:
		return b.isPossibleErrorBindingPattern(node)
	default:
		return false
	}
}

// return result, and modified memberList
func (b *ballerinaParser) parseStatementStartBracketedListRhs(annots build.TransientNode, openBracket build.TransientNode, members []build.TransientNode, closeBracket build.TransientNode, isRoot bool, possibleMappingField bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.EQUAL_TOKEN:
		if !isRoot {
			b.endContext()
			return b.builder.CreateAmbiguousCollectionNode(cst.BRACKETED_LIST, openBracket, b.builder.List(members), closeBracket)
		}
		memberBindingPatterns := b.builder.List(b.getBindingPatternsList(members, true))
		listBindingPattern := b.builder.CreateListBindingPatternNode(openBracket,
			memberBindingPatterns, closeBracket)
		b.endContext() // end tuple typ-desc
		b.switchContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
		return b.parseAssignmentStmtRhs(listBindingPattern)
	case cst.IDENTIFIER_TOKEN, cst.OPEN_BRACE_TOKEN:
		if !isRoot {
			b.endContext()
			return b.builder.CreateAmbiguousCollectionNode(cst.BRACKETED_LIST, openBracket, b.builder.List(members), closeBracket)
		}
		if len(members) == 0 {
			openBracket = b.builder.AddDiagnostic(openBracket, &common.ERROR_MISSING_TUPLE_MEMBER)
		}
		b.switchContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN)
		b.startContext(common.PARSER_RULE_CONTEXT_TUPLE_MEMBERS)
		memberTypeDescs := b.builder.List(b.getTupleMemberList(members))
		tupleTypeDesc := b.builder.CreateTupleTypeDescriptorNode(openBracket, memberTypeDescs, closeBracket)
		b.endContext() // end tuple typ-desc
		typeDesc := b.parseComplexTypeDescriptor(tupleTypeDesc,
			common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
		b.endContext() // end binding pattern
		typedBindingPattern := b.parseTypedBindingPatternTypeRhs(typeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		return b.parseStmtStartsWithTypedBPOrExprRhs(annots, typedBindingPattern)
	case cst.OPEN_BRACKET_TOKEN:
		// [a, ..][..
		// definitely not binding pattern. Can be type-desc or list-constructor
		if !isRoot {
			// if this is a member, treat as type-desc.
			// TODO: handle expression case.
			memberTypeDescs := b.builder.List(b.getTupleMemberList(members))
			tupleTypeDesc := b.builder.CreateTupleTypeDescriptorNode(openBracket, memberTypeDescs, closeBracket)
			b.endContext()
			typeDesc := b.parseComplexTypeDescriptor(tupleTypeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE, false)
			return typeDesc
		}
		list := b.builder.CreateAmbiguousCollectionNode(cst.BRACKETED_LIST, openBracket, b.builder.List(members), closeBracket)
		b.endContext()
		tpbOrExpr := b.parseTypedBindingPatternOrExprRhs(list, true)
		return b.parseStmtStartsWithTypedBPOrExprRhs(annots, tpbOrExpr)
	case cst.COLON_TOKEN: // "{[a]:" could be a computed-name-field in mapping-constructor
		if possibleMappingField && (len(members) == 1) {
			b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR)
			colon := b.parseColon()
			fieldNameExpr := b.getExpression(members[0])
			valueExpr := b.parseExpression()
			return b.builder.CreateComputedNameFieldNode(openBracket, fieldNameExpr, closeBracket, colon,
				valueExpr)
		}
		// fall through
		fallthrough
	default:
		b.endContext()
		if !isRoot {
			return b.builder.CreateAmbiguousCollectionNode(cst.BRACKETED_LIST, openBracket, b.builder.List(members), closeBracket)
		}
		list := b.builder.CreateAmbiguousCollectionNode(cst.BRACKETED_LIST, openBracket, b.builder.List(members), closeBracket)
		exprOrTPB := b.parseTypedBindingPatternOrExprRhs(list, false)
		return b.parseStmtStartsWithTypedBPOrExprRhs(annots, exprOrTPB)
	}
}

func (b *ballerinaParser) isWildcardBP(node build.TransientNode) bool {
	switch node.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		simpleNameNode, ok := node, cst.TypeOf(node.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("isWildcardBP: expected STSimpleNameReferenceNode")
			return false
		}
		nameToken, ok := b.builder.SimpleNameReferenceName(simpleNameNode), b.builder.SimpleNameReferenceName(simpleNameNode).IsToken()
		if !ok {
			b.internalError("isWildcardBP: expected STToken")
			return false
		}
		return b.isUnderscoreToken(nameToken)
	case cst.IDENTIFIER_TOKEN:
		identifierToken, ok := node, node.IsToken()
		if !ok {
			b.internalError("isWildcardBP: expected STToken")
			return false
		}
		return b.isUnderscoreToken(identifierToken)
	default:
		return false
	}
}

func (b *ballerinaParser) isUnderscoreToken(token build.TransientNode) bool {
	return b.builder.Text(token) == "_"
}

func (b *ballerinaParser) getWildcardBindingPattern(identifier build.TransientNode) build.TransientNode {
	var underscore build.TransientNode
	switch identifier.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		simpleNameNode, ok := identifier, cst.TypeOf(identifier.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("getWildcardBindingPattern: expected STSimpleNameReferenceNode")
			return build.TransientNode{}
		}
		varName := b.builder.SimpleNameReferenceName(simpleNameNode)
		nameToken, ok := varName, varName.IsToken()
		if !ok {
			b.internalError("getWildcardBindingPattern: expected STToken")
			return build.TransientNode{}
		}
		underscore = b.getUnderscoreKeyword(nameToken)
		return b.builder.CreateWildcardBindingPatternNode(underscore)
	case cst.IDENTIFIER_TOKEN:
		identifierToken, ok := identifier, identifier.IsToken()
		if !ok {
			b.internalError("getWildcardBindingPattern: expected STToken")
			return build.TransientNode{}
		}
		underscore = b.getUnderscoreKeyword(identifierToken)
		return b.builder.CreateWildcardBindingPatternNode(underscore)
	default:
		b.internalError("getWildcardBindingPattern: expected SIMPLE_NAME_REFERENCE or IDENTIFIER_TOKEN")
		return build.TransientNode{}
	}
}

func (b *ballerinaParser) parseStatementStartsWithOpenBrace() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	openBrace := b.parseOpenBrace()
	if b.peek().Kind() == cst.CLOSE_BRACE_TOKEN {
		closeBrace := b.parseCloseBrace()
		switch b.peek().Kind() {
		case cst.EQUAL_TOKEN:
			b.switchContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
			fields := b.builder.EmptyList()
			bindingPattern := b.builder.CreateMappingBindingPatternNode(openBrace, fields,
				closeBrace)
			return b.parseAssignmentStmtRhs(bindingPattern)
		case cst.RIGHT_ARROW_TOKEN, cst.SYNC_SEND_TOKEN:
			b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
			fields := b.builder.EmptyList()
			expr := b.builder.CreateMappingConstructorExpressionNode(openBrace, fields, closeBrace)
			expr = b.parseExpressionRhs(expr, false, true)
			return b.parseStatementStartWithExprRhs(expr)
		default:
			statements := b.builder.EmptyList()
			b.endContext()
			return b.builder.CreateBlockStatementNode(openBrace, statements, closeBrace)
		}
	}
	member := b.parseStatementStartingBracedListFirstMember(openBrace.IsMissing())
	nodeType := b.getBracedListType(member)
	var stmt build.TransientNode
	switch nodeType {
	case cst.MAPPING_BINDING_PATTERN:
		return b.parseStmtAsMappingBindingPatternStart(openBrace, member)
	case cst.MAPPING_CONSTRUCTOR:
		return b.parseStmtAsMappingConstructorStart(openBrace, member)
	case cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR:
		return b.parseStmtAsMappingBPOrMappingConsStart(openBrace, member)
	case cst.BLOCK_STATEMENT:
		closeBrace := b.parseCloseBrace()
		stmt = b.builder.CreateBlockStatementNode(openBrace, member, closeBrace)
		b.endContext()
		return stmt
	default:
		var stmts []build.TransientNode
		stmts = append(stmts, member)
		statements := b.parseStatementsInner(stmts)
		closeBrace := b.parseCloseBrace()
		b.endContext()
		return b.builder.CreateBlockStatementNode(openBrace, statements, closeBrace)
	}
}

func (b *ballerinaParser) parseStmtAsMappingBindingPatternStart(openBrace build.TransientNode, firstMappingField build.TransientNode) build.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN)
	var bindingPatterns []build.TransientNode
	if firstMappingField.Kind() != cst.REST_BINDING_PATTERN {
		bindingPatterns = append(bindingPatterns, b.getBindingPattern(firstMappingField, false))
	}
	mappingBP, _ := b.parseMappingBindingPatternInner(openBrace, bindingPatterns, firstMappingField)
	return b.parseAssignmentStmtRhs(mappingBP)
}

func (b *ballerinaParser) parseStmtAsMappingConstructorStart(openBrace build.TransientNode, firstMember build.TransientNode) build.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR)
	mappingCons := b.parseAsMappingConstructor(openBrace, nil, firstMember)
	expr := b.parseExpressionRhs(mappingCons, false, true)
	return b.parseStatementStartWithExprRhs(expr)
}

func (b *ballerinaParser) parseAsMappingConstructor(openBrace build.TransientNode, members []build.TransientNode, member build.TransientNode) build.TransientNode {
	members = append(members, member)
	members = b.getExpressionList(members, true)
	b.switchContext(common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR)
	fields := b.finishParseMappingConstructorFields(members)
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateMappingConstructorExpressionNode(openBrace, fields, closeBrace)
}

func (b *ballerinaParser) parseStmtAsMappingBPOrMappingConsStart(openBrace build.TransientNode, member build.TransientNode) build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_BP_OR_MAPPING_CONSTRUCTOR)
	var members []build.TransientNode
	members = append(members, member)
	var bpOrConstructor build.TransientNode
	memberEnd := b.parseMappingFieldEnd()
	if !memberEnd.IsPresent() {
		closeBrace := b.parseCloseBrace()
		bpOrConstructor = b.parseMappingBindingPatternOrMappingConstructorWithCloseBrace(openBrace, members, closeBrace)
	} else {
		members = append(members, memberEnd)
		bpOrConstructor = b.parseMappingBindingPatternOrMappingConstructor(openBrace, members)
	}
	switch bpOrConstructor.Kind() {
	case cst.MAPPING_CONSTRUCTOR:
		b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
		expr := b.parseExpressionRhs(bpOrConstructor, false, true)
		return b.parseStatementStartWithExprRhs(expr)
	case cst.MAPPING_BINDING_PATTERN:
		b.switchContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
		bindingPattern := b.getBindingPattern(bpOrConstructor, false)
		return b.parseAssignmentStmtRhs(bindingPattern)
	case cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR:
		fallthrough
	default:
		if b.peek().Kind() == cst.EQUAL_TOKEN {
			b.switchContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
			bindingPattern := b.getBindingPattern(bpOrConstructor, false)
			return b.parseAssignmentStmtRhs(bindingPattern)
		}
		b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
		expr := b.getExpression(bpOrConstructor)
		expr = b.parseExpressionRhs(expr, false, true)
		return b.parseStatementStartWithExprRhs(expr)
	}
}

func (b *ballerinaParser) parseStatementStartingBracedListFirstMember(isOpenBraceMissing bool) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.READONLY_KEYWORD:
		readonlyKeyword := b.parseReadonlyKeyword()
		return b.bracedListMemberStartsWithReadonly(readonlyKeyword)
	case cst.IDENTIFIER_TOKEN:
		readonlyKeyword := build.TransientNode{}
		return b.parseIdentifierRhsInStmtStartingBrace(readonlyKeyword)
	case cst.STRING_LITERAL_TOKEN:
		key := b.parseStringLiteral()
		if b.peek().Kind() == cst.COLON_TOKEN {
			readonlyKeyword := build.TransientNode{}
			colon := b.parseColon()
			valueExpr := b.parseExpression()
			return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
		}
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		b.startContext(common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
		expr := b.parseExpressionRhs(key, false, true)
		return b.parseStatementStartWithExprRhs(expr)
	case cst.OPEN_BRACKET_TOKEN:
		annots := b.builder.EmptyList()
		return b.parseStatementStartsWithOpenBracket(annots, true)
	case cst.OPEN_BRACE_TOKEN:
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		return b.parseStatementStartsWithOpenBrace()
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestBindingPattern()
	default:
		if isOpenBraceMissing {
			readonlyKeyword := build.TransientNode{}
			return b.parseIdentifierRhsInStmtStartingBrace(readonlyKeyword)
		}
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		return b.parseStatements()
	}
}

func (b *ballerinaParser) bracedListMemberStartsWithReadonly(readonlyKeyword build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return b.parseIdentifierRhsInStmtStartingBrace(readonlyKeyword)
	case cst.STRING_LITERAL_TOKEN:
		if b.peekN(2).Kind() == cst.COLON_TOKEN {
			key := b.parseStringLiteral()
			colon := b.parseColon()
			valueExpr := b.parseExpression()
			return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
		}
		fallthrough
	default:
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		typeDesc := b.createBuiltinSimpleNameReference(readonlyKeyword)
		res, _ := b.parseVarDeclTypeDescRhs(typeDesc, b.builder.EmptyList(), nil,
			true, false)
		return res
	}
}

func (b *ballerinaParser) parseIdentifierRhsInStmtStartingBrace(readonlyKeyword build.TransientNode) build.TransientNode {
	identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		colon := build.TransientNode{}
		value := build.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, identifier, colon, value)
	case cst.COLON_TOKEN:
		colon := b.parseColon()
		if !b.isEmpty(readonlyKeyword) {
			value := b.parseExpression()
			return b.builder.CreateSpecificFieldNode(readonlyKeyword, identifier, colon, value)
		}
		switch b.peek().Kind() {
		case cst.OPEN_BRACKET_TOKEN:
			bindingPatternOrExpr := b.parseListBindingPatternOrListConstructor()
			return b.getMappingField(identifier, colon, bindingPatternOrExpr)
		case cst.OPEN_BRACE_TOKEN:
			bindingPatternOrExpr := b.parseMappingBindingPatterOrMappingConstructor()
			return b.getMappingField(identifier, colon, bindingPatternOrExpr)
		case cst.ERROR_KEYWORD:
			bindingPatternOrExpr := b.parseErrorBindingPatternOrErrorConstructor()
			return b.getMappingField(identifier, colon, bindingPatternOrExpr)
		case cst.IDENTIFIER_TOKEN:
			return b.parseQualifiedIdentifierRhsInStmtStartBrace(identifier, colon)
		default:
			expr := b.parseExpression()
			return b.getMappingField(identifier, colon, expr)
		}
	default:
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		if !b.isEmpty(readonlyKeyword) {
			b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
			bindingPattern := b.builder.CreateCaptureBindingPatternNode(identifier)
			typedBindingPattern := b.builder.CreateTypedBindingPatternNode(readonlyKeyword, bindingPattern)
			annots := b.builder.EmptyList()
			res, _ := b.parseVarDeclRhs(annots, typedBindingPattern)
			return res
		}
		b.startContext(common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
		qualifiedIdentifier := b.parseQualifiedIdentifierNode(identifier, false)
		expr := b.parseTypedBindingPatternOrExprRhs(qualifiedIdentifier, true)
		annots := b.builder.EmptyList()
		return b.parseStmtStartsWithTypedBPOrExprRhs(annots, expr)
	}
}

func (b *ballerinaParser) parseQualifiedIdentifierRhsInStmtStartBrace(identifier build.TransientNode, colon build.TransientNode) build.TransientNode {
	secondIdentifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
	secondNameRef := b.builder.CreateSimpleNameReferenceNode(secondIdentifier)
	if b.isWildcardBP(secondIdentifier) {
		wildcardBP := b.getWildcardBindingPattern(secondIdentifier)
		nameRef := b.builder.CreateSimpleNameReferenceNode(identifier)
		return b.builder.CreateFieldBindingPatternFullNode(nameRef, colon, wildcardBP)
	}
	qualifiedNameRef := b.createQualifiedNameReferenceNode(identifier, colon, secondIdentifier)
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.builder.CreateSpecificFieldNode(build.TransientNode{}, identifier, colon,
			secondNameRef)
	case cst.OPEN_BRACE_TOKEN, cst.IDENTIFIER_TOKEN:
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		typeBindingPattern := b.parseTypedBindingPatternTypeRhs(qualifiedNameRef, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		annots := b.builder.EmptyList()
		res, _ := b.parseVarDeclRhs(annots, typeBindingPattern)
		return res
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseMemberRhsInStmtStartWithBrace(identifier, colon, secondIdentifier, secondNameRef)
	case cst.QUESTION_MARK_TOKEN:
		typeDesc := b.parseComplexTypeDescriptor(qualifiedNameRef,
			common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
		typeBindingPattern := b.parseTypedBindingPatternTypeRhs(typeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		annots := b.builder.EmptyList()
		res, _ := b.parseVarDeclRhs(annots, typeBindingPattern)
		return res
	case cst.EQUAL_TOKEN, cst.SEMICOLON_TOKEN:
		return b.parseStatementStartWithExprRhs(qualifiedNameRef)
	case cst.PIPE_TOKEN, cst.BITWISE_AND_TOKEN:
		fallthrough
	default:
		return b.parseMemberWithExprInRhs(identifier, colon, secondIdentifier, secondNameRef)
	}
}

func (b *ballerinaParser) getBracedListType(member build.TransientNode) cst.SyntaxKind {
	switch member.Kind() {
	case cst.FIELD_BINDING_PATTERN,
		cst.CAPTURE_BINDING_PATTERN,
		cst.LIST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.WILDCARD_BINDING_PATTERN:
		return cst.MAPPING_BINDING_PATTERN
	case cst.SPECIFIC_FIELD:
		expr := b.builder.SpecificFieldValueExpr(member)
		if !expr.IsPresent() {
			return cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR
		}
		switch expr.Kind() {
		case cst.SIMPLE_NAME_REFERENCE,
			cst.LIST_BP_OR_LIST_CONSTRUCTOR,
			cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR:
			return cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR
		case cst.ERROR_BINDING_PATTERN:
			return cst.MAPPING_BINDING_PATTERN
		case cst.ERROR_CONSTRUCTOR:
			if b.isPossibleErrorBindingPattern(expr) {
				return cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR
			}
			return cst.MAPPING_CONSTRUCTOR
		default:
			return cst.MAPPING_CONSTRUCTOR
		}
	case cst.SPREAD_FIELD,
		cst.COMPUTED_NAME_FIELD:
		return cst.MAPPING_CONSTRUCTOR
	case cst.SIMPLE_NAME_REFERENCE,
		cst.QUALIFIED_NAME_REFERENCE,
		cst.LIST_BP_OR_LIST_CONSTRUCTOR,
		cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR,
		cst.REST_BINDING_PATTERN:
		return cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR
	case cst.LIST:
		return cst.BLOCK_STATEMENT
	default:
		return cst.NONE
	}
}

func (b *ballerinaParser) parseMappingBindingPatterOrMappingConstructor() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_BP_OR_MAPPING_CONSTRUCTOR)
	openBrace := b.parseOpenBrace()
	return b.parseMappingBindingPatternOrMappingConstructor(openBrace, nil)
}

func (b *ballerinaParser) isBracedListEnd(nextTokenKind cst.SyntaxKind) bool {
	switch nextTokenKind {
	case cst.EOF_TOKEN, cst.CLOSE_BRACE_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseMappingBindingPatternOrMappingConstructor(openBrace build.TransientNode, memberList []build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	for !b.isBracedListEnd(nextToken.Kind()) {
		member := b.parseMappingBindingPatterOrMappingConstructorMember()
		currentNodeType := b.getTypeOfMappingBPOrMappingCons(member)
		switch currentNodeType {
		case cst.MAPPING_CONSTRUCTOR:
			return b.parseAsMappingConstructor(openBrace, memberList, member)
		case cst.MAPPING_BINDING_PATTERN:
			node, _ := b.parseAsMappingBindingPattern(openBrace, memberList, member)
			return node
		case cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR:
			fallthrough
		default:
			memberList = append(memberList, member)
		}
		memberEnd := b.parseMappingFieldEnd()
		if !memberEnd.IsPresent() {
			break
		}
		memberList = append(memberList, memberEnd)
		nextToken = b.peek()
	}
	closeBrace := b.parseCloseBrace()
	return b.parseMappingBindingPatternOrMappingConstructorWithCloseBrace(openBrace, memberList, closeBrace)
}

func (b *ballerinaParser) parseMappingBindingPatterOrMappingConstructorMember() build.TransientNode {
	switch b.peek().Kind() {
	case cst.IDENTIFIER_TOKEN:
		key := b.parseIdentifier(common.PARSER_RULE_CONTEXT_MAPPING_FIELD_NAME)
		return b.parseMappingFieldRhs(key)
	case cst.STRING_LITERAL_TOKEN:
		readonlyKeyword := build.TransientNode{}
		key := b.parseStringLiteral()
		colon := b.parseColon()
		valueExpr := b.parseExpression()
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseComputedField()
	case cst.ELLIPSIS_TOKEN:
		ellipsis := b.parseEllipsis()
		expr := b.parseExpression()
		if expr.Kind() == cst.SIMPLE_NAME_REFERENCE {
			return b.builder.CreateRestBindingPatternNode(ellipsis, expr)
		}
		return b.builder.CreateSpreadFieldNode(ellipsis, expr)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_MAPPING_BP_OR_MAPPING_CONSTRUCTOR_MEMBER)
		return b.parseMappingBindingPatterOrMappingConstructorMember()
	}
}

func (b *ballerinaParser) parseMappingFieldRhs(key build.TransientNode) build.TransientNode {
	var colon build.TransientNode
	var valueExpr build.TransientNode
	switch b.peek().Kind() {
	case cst.COLON_TOKEN:
		colon = b.parseColon()
		return b.parseMappingFieldValue(key, colon)
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		readonlyKeyword := build.TransientNode{}
		colon = build.TransientNode{}
		valueExpr = build.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
	default:
		token := b.peek()
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FIELD_BINDING_PATTERN_END)
		readonlyKeyword := build.TransientNode{}
		return b.parseSpecificFieldRhs(readonlyKeyword, key)
	}
}

func (b *ballerinaParser) parseMappingFieldValue(key build.TransientNode, colon build.TransientNode) build.TransientNode {
	var expr build.TransientNode
	switch b.peek().Kind() {
	case cst.IDENTIFIER_TOKEN:
		expr = b.parseExpression()
	case cst.OPEN_BRACKET_TOKEN:
		expr = b.parseListBindingPatternOrListConstructor()
	case cst.OPEN_BRACE_TOKEN:
		expr = b.parseMappingBindingPatterOrMappingConstructor()
	default:
		expr = b.parseExpression()
	}
	if b.isBindingPattern(expr.Kind()) {
		key = b.builder.CreateSimpleNameReferenceNode(key)
		return b.builder.CreateFieldBindingPatternFullNode(key, colon, expr)
	}
	readonlyKeyword := build.TransientNode{}
	return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, expr)
}

func (b *ballerinaParser) isBindingPattern(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.FIELD_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.CAPTURE_BINDING_PATTERN,
		cst.LIST_BINDING_PATTERN,
		cst.WILDCARD_BINDING_PATTERN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) getTypeOfMappingBPOrMappingCons(memberNode build.TransientNode) cst.SyntaxKind {
	switch memberNode.Kind() {
	case cst.FIELD_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.CAPTURE_BINDING_PATTERN,
		cst.LIST_BINDING_PATTERN,
		cst.WILDCARD_BINDING_PATTERN:
		return cst.MAPPING_BINDING_PATTERN
	case cst.SPECIFIC_FIELD:
		expr := b.builder.SpecificFieldValueExpr(memberNode)
		if (((!expr.IsPresent()) || (expr.Kind() == cst.SIMPLE_NAME_REFERENCE)) || (expr.Kind() == cst.LIST_BP_OR_LIST_CONSTRUCTOR)) || (expr.Kind() == cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR) {
			return cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR
		}
		return cst.MAPPING_CONSTRUCTOR
	case cst.SPREAD_FIELD,
		cst.COMPUTED_NAME_FIELD:
		return cst.MAPPING_CONSTRUCTOR
	case cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR, cst.SIMPLE_NAME_REFERENCE, cst.QUALIFIED_NAME_REFERENCE, cst.LIST_BP_OR_LIST_CONSTRUCTOR, cst.REST_BINDING_PATTERN:
		fallthrough
	default:
		return cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR
	}
}

func (b *ballerinaParser) parseMappingBindingPatternOrMappingConstructorWithCloseBrace(openBrace build.TransientNode, members []build.TransientNode, closeBrace build.TransientNode) build.TransientNode {
	b.endContext()
	return b.builder.CreateAmbiguousCollectionNode(cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR, openBrace, b.builder.List(members), closeBrace)
}

func (b *ballerinaParser) parseAsMappingBindingPattern(openBrace build.TransientNode, members []build.TransientNode, member build.TransientNode) (build.TransientNode, []build.TransientNode) {
	members = append(members, member)
	members = b.getBindingPatternsList(members, false)
	b.switchContext(common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN)
	return b.parseMappingBindingPatternInner(openBrace, members, member)
}

func (b *ballerinaParser) parseListBindingPatternOrListConstructor() build.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	res, _ := b.parseListBindingPatternOrListConstructorInner(openBracket, nil, false)
	return res
}

// return result, and modified memberList
func (b *ballerinaParser) parseListBindingPatternOrListConstructorInner(openBracket build.TransientNode, memberList []build.TransientNode, isRoot bool) (build.TransientNode, []build.TransientNode) {
	nextToken := b.peek()
	for !b.isBracketedListEnd(nextToken.Kind()) {
		member := b.parseListBindingPatternOrListConstructorMember()
		currentNodeType := b.getParsingNodeTypeOfListBPOrListCons(member)
		switch currentNodeType {
		case cst.LIST_CONSTRUCTOR:
			return b.parseAsListConstructor(openBracket, memberList, member, isRoot)
		case cst.LIST_BINDING_PATTERN:
			return b.parseAsListBindingPatternWithMemberAndRoot(openBracket, memberList, member, isRoot)
		case cst.LIST_BP_OR_LIST_CONSTRUCTOR:
			fallthrough
		default:
			memberList = append(memberList, member)
		}
		memberEnd := b.parseBracketedListMemberEnd()
		if !memberEnd.IsPresent() {
			break
		}
		memberList = append(memberList, memberEnd)
		nextToken = b.peek()
	}
	closeBracket := b.parseCloseBracket()
	return b.parseListBindingPatternOrListConstructorWithCloseBracket(openBracket, memberList, closeBracket, isRoot), memberList
}

func (b *ballerinaParser) parseListBindingPatternOrListConstructorMember() build.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACKET_TOKEN:
		return b.parseListBindingPatternOrListConstructor()
	case cst.IDENTIFIER_TOKEN:
		identifier := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
		if b.isWildcardBP(identifier) {
			return b.getWildcardBindingPattern(identifier)
		}
		return b.parseExpressionRhs(identifier, false, false)
	case cst.OPEN_BRACE_TOKEN:
		return b.parseMappingBindingPatterOrMappingConstructor()
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestBindingOrSpreadMember()
	default:
		if b.isValidExpressionStart(nextToken.Kind(), 1) {
			return b.parseExpression()
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_LIST_BP_OR_LIST_CONSTRUCTOR_MEMBER)
		return b.parseListBindingPatternOrListConstructorMember()
	}
}

func (b *ballerinaParser) getParsingNodeTypeOfListBPOrListCons(memberNode build.TransientNode) cst.SyntaxKind {
	switch memberNode.Kind() {
	case cst.CAPTURE_BINDING_PATTERN,
		cst.LIST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.WILDCARD_BINDING_PATTERN:
		return cst.LIST_BINDING_PATTERN
	case cst.SIMPLE_NAME_REFERENCE, // member is a simple type-ref/var-ref
		cst.LIST_BP_OR_LIST_CONSTRUCTOR, // member is again ambiguous
		cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR,
		cst.REST_BINDING_PATTERN:
		return cst.LIST_BP_OR_LIST_CONSTRUCTOR
	default:
		return cst.LIST_CONSTRUCTOR
	}
}

// Return res and modified memberList
func (b *ballerinaParser) parseAsListConstructor(openBracket build.TransientNode, memberList []build.TransientNode, member build.TransientNode, isRoot bool) (build.TransientNode, []build.TransientNode) {
	memberList = append(memberList, member)
	memberList = b.getExpressionList(memberList, false)
	b.switchContext(common.PARSER_RULE_CONTEXT_LIST_CONSTRUCTOR)
	listMembers := b.parseListMembersInner(memberList)
	closeBracket := b.parseCloseBracket()
	listConstructor := b.builder.CreateListConstructorExpressionNode(openBracket, listMembers, closeBracket)
	b.endContext()
	expr := b.parseExpressionRhs(listConstructor, false, true)
	if !isRoot {
		return expr, memberList
	}
	return b.parseStatementStartWithExprRhs(expr), memberList
}

func (b *ballerinaParser) parseListBindingPatternOrListConstructorWithCloseBracket(openBracket build.TransientNode, members []build.TransientNode, closeBracket build.TransientNode, isRoot bool) build.TransientNode {
	var lbpOrListCons build.TransientNode
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_BRACKET_TOKEN:
		if !isRoot {
			b.endContext()
			return b.builder.CreateAmbiguousCollectionNode(cst.LIST_BP_OR_LIST_CONSTRUCTOR, openBracket, b.builder.List(members), closeBracket)
		}
		fallthrough
	default:
		nextTokenKind := b.peek().Kind()
		if b.isValidExprRhsStart(nextTokenKind, closeBracket.Kind()) || ((nextTokenKind == cst.SEMICOLON_TOKEN) && isRoot) {
			members = b.getExpressionList(members, false)
			memberExpressions := b.builder.List(members)
			lbpOrListCons = b.builder.CreateListConstructorExpressionNode(openBracket, memberExpressions,
				closeBracket)
			lbpOrListCons = b.parseExpressionRhs(lbpOrListCons, false, true)
			break
		}
		members = b.getBindingPatternsList(members, true)
		bindingPatternsNode := b.builder.List(members)
		lbpOrListCons = b.builder.CreateListBindingPatternNode(openBracket, bindingPatternsNode,
			closeBracket)
	}
	b.endContext()
	if !isRoot {
		return lbpOrListCons
	}
	if lbpOrListCons.Kind() == cst.LIST_BINDING_PATTERN {
		return b.parseAssignmentStmtRhs(lbpOrListCons)
	} else {
		return b.parseStatementStartWithExprRhs(lbpOrListCons)
	}
}

func (b *ballerinaParser) parseMemberRhsInStmtStartWithBrace(identifier build.TransientNode, colon build.TransientNode, secondIdentifier build.TransientNode, secondNameRef build.TransientNode) build.TransientNode {
	typedBPOrExpr := b.parseTypedBindingPatternOrMemberAccess(secondNameRef, false, true, common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	if b.isExpression(typedBPOrExpr.Kind()) {
		return b.parseMemberWithExprInRhs(identifier, colon, secondIdentifier, typedBPOrExpr)
	}
	b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	varDeclQualifiers := []build.TransientNode{}
	annots := b.builder.EmptyList()
	typedBP, ok := typedBPOrExpr, cst.TypeOf(typedBPOrExpr.Kind()) == cst.TypeTypedBindingPatternNode
	if !ok {
		b.internalError("expected STTypedBindingPatternNode")
		return build.TransientNode{}
	}
	qualifiedNameRef := b.createQualifiedNameReferenceNode(identifier, colon, secondIdentifier)
	newTypeDesc := b.mergeQualifiedNameWithTypeDesc(qualifiedNameRef, b.builder.TypedBindingPatternTypeDescriptor(typedBP))
	newTypeBP := b.builder.CreateTypedBindingPatternNode(newTypeDesc, b.builder.TypedBindingPatternBindingPattern(typedBP))
	publicQualifier := build.TransientNode{}
	res, _ := b.parseVarDeclRhsInner(annots, publicQualifier, varDeclQualifiers, newTypeBP, false)
	return res
}

func (b *ballerinaParser) parseMemberWithExprInRhs(identifier build.TransientNode, colon build.TransientNode, secondIdentifier build.TransientNode, memberAccessExpr build.TransientNode) build.TransientNode {
	expr := b.parseExpressionRhs(memberAccessExpr, false, true)
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
		readonlyKeyword := build.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, identifier, colon, expr)
	case cst.EQUAL_TOKEN, cst.SEMICOLON_TOKEN:
		fallthrough
	default:
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		b.startContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
		qualifiedName := b.createQualifiedNameReferenceNode(identifier, colon, secondIdentifier)
		updatedExpr := b.mergeQualifiedNameWithExpr(qualifiedName, expr)
		return b.parseStatementStartWithExprRhs(updatedExpr)
	}
}

func (b *ballerinaParser) parseInferredTypeDescDefaultOrExpression() build.TransientNode {
	nextToken := b.peek()
	nextTokenKind := nextToken.Kind()
	if nextTokenKind == cst.LT_TOKEN {
		return b.parseInferredTypeDescDefaultOrExpressionInner(b.consume())
	}
	if b.isValidExprStart(nextTokenKind) {
		return b.parseExpression()
	}
	b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_EXPR_START_OR_INFERRED_TYPEDESC_DEFAULT_START)
	return b.parseInferredTypeDescDefaultOrExpression()
}

func (b *ballerinaParser) parseInferredTypeDescDefaultOrExpressionInner(ltToken build.TransientNode) build.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.GT_TOKEN {
		return b.builder.CreateInferredTypedescDefaultNode(ltToken, b.consume())
	}
	if b.isTypeStartingToken(nextToken.Kind()) || (nextToken.Kind() == cst.AT_TOKEN) {
		b.startContext(common.PARSER_RULE_CONTEXT_TYPE_CAST)
		expr := b.parseTypeCastExprInner(ltToken, true, false, false)
		return b.parseExpressionRhs(expr, true, false)
	}
	b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_TYPE_CAST_PARAM_START_OR_INFERRED_TYPEDESC_DEFAULT_END)
	return b.parseInferredTypeDescDefaultOrExpressionInner(ltToken)
}

func (b *ballerinaParser) mergeQualifiedNameWithExpr(qualifiedName build.TransientNode, exprOrAction build.TransientNode) build.TransientNode {
	switch exprOrAction.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		return qualifiedName
	case cst.BINARY_EXPRESSION:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.BinaryExpressionLhsExpr(exprOrAction))
		return b.builder.CreateBinaryExpressionNode(exprOrAction.Kind(), newLhsExpr, b.builder.BinaryExpressionOperator(exprOrAction),
			b.builder.BinaryExpressionRhsExpr(exprOrAction))
	case cst.FIELD_ACCESS:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.FieldAccessExpressionExpression(exprOrAction))
		return b.builder.CreateFieldAccessExpressionNode(newLhsExpr, b.builder.FieldAccessExpressionDotToken(exprOrAction),
			b.builder.FieldAccessExpressionFieldName(exprOrAction))
	case cst.INDEXED_EXPRESSION:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.IndexedExpressionContainerExpression(exprOrAction))
		return b.builder.CreateIndexedExpressionNode(newLhsExpr, b.builder.IndexedExpressionOpenBracket(exprOrAction),
			b.builder.IndexedExpressionKeyExpression(exprOrAction), b.builder.IndexedExpressionCloseBracket(exprOrAction))
	case cst.TYPE_TEST_EXPRESSION:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.TypeTestExpressionExpression(exprOrAction))
		return b.builder.CreateTypeTestExpressionNode(newLhsExpr, b.builder.TypeTestExpressionIsKeyword(exprOrAction),
			b.builder.TypeTestExpressionTypeDescriptor(exprOrAction))
	case cst.ANNOT_ACCESS:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.AnnotAccessExpressionExpression(exprOrAction))
		return b.builder.CreateFieldAccessExpressionNode(newLhsExpr, b.builder.AnnotAccessExpressionAnnotChainingToken(exprOrAction),
			b.builder.AnnotAccessExpressionAnnotTagReference(exprOrAction))
	case cst.OPTIONAL_FIELD_ACCESS:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.OptionalFieldAccessExpressionExpression(exprOrAction))
		return b.builder.CreateFieldAccessExpressionNode(newLhsExpr,
			b.builder.OptionalFieldAccessExpressionOptionalChainingToken(exprOrAction), b.builder.OptionalFieldAccessExpressionFieldName(exprOrAction))
	case cst.CONDITIONAL_EXPRESSION:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.ConditionalExpressionLhsExpression(exprOrAction))
		return b.builder.CreateConditionalExpressionNode(newLhsExpr, b.builder.ConditionalExpressionQuestionMarkToken(exprOrAction),
			b.builder.ConditionalExpressionMiddleExpression(exprOrAction), b.builder.ConditionalExpressionColonToken(exprOrAction), b.builder.ConditionalExpressionEndExpression(exprOrAction))
	case cst.REMOTE_METHOD_CALL_ACTION:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.RemoteMethodCallActionExpression(exprOrAction))
		return b.builder.CreateRemoteMethodCallActionNode(newLhsExpr, b.builder.RemoteMethodCallActionRightArrowToken(exprOrAction),
			b.builder.RemoteMethodCallActionMethodName(exprOrAction), b.builder.RemoteMethodCallActionOpenParenToken(exprOrAction), b.builder.RemoteMethodCallActionArguments(exprOrAction),
			b.builder.RemoteMethodCallActionCloseParenToken(exprOrAction))
	case cst.ASYNC_SEND_ACTION:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.AsyncSendActionExpression(exprOrAction))
		return b.builder.CreateAsyncSendActionNode(newLhsExpr, b.builder.AsyncSendActionRightArrowToken(exprOrAction),
			b.builder.AsyncSendActionPeerWorker(exprOrAction))
	case cst.SYNC_SEND_ACTION:
		newLhsExpr := b.mergeQualifiedNameWithExpr(qualifiedName, b.builder.SyncSendActionExpression(exprOrAction))
		return b.builder.CreateAsyncSendActionNode(newLhsExpr, b.builder.SyncSendActionSyncSendToken(exprOrAction), b.builder.SyncSendActionPeerWorker(exprOrAction))
	case cst.FUNCTION_CALL:
		return b.builder.CreateFunctionCallExpressionNode(qualifiedName, b.builder.FunctionCallExpressionOpenParenToken(exprOrAction),
			b.builder.FunctionCallExpressionArguments(exprOrAction), b.builder.FunctionCallExpressionCloseParenToken(exprOrAction))
	default:
		return exprOrAction
	}
}

func (b *ballerinaParser) mergeQualifiedNameWithTypeDesc(qualifiedName build.TransientNode, typeDesc build.TransientNode) build.TransientNode {
	switch typeDesc.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		return qualifiedName
	case cst.ARRAY_TYPE_DESC:
		newMemberType := b.mergeQualifiedNameWithTypeDesc(qualifiedName, b.builder.ArrayTypeDescriptorMemberTypeDesc(typeDesc))
		return b.builder.CreateArrayTypeDescriptorNode(newMemberType, b.builder.ArrayTypeDescriptorDimensions(typeDesc))
	case cst.UNION_TYPE_DESC:
		newlhsType := b.mergeQualifiedNameWithTypeDesc(qualifiedName, b.builder.UnionTypeDescriptorLeftTypeDesc(typeDesc))
		return b.mergeTypesWithUnion(newlhsType, b.builder.UnionTypeDescriptorPipeToken(typeDesc), b.builder.UnionTypeDescriptorRightTypeDesc(typeDesc))
	case cst.INTERSECTION_TYPE_DESC:
		newlhsType := b.mergeQualifiedNameWithTypeDesc(qualifiedName, b.builder.IntersectionTypeDescriptorLeftTypeDesc(typeDesc))
		return b.mergeTypesWithIntersection(newlhsType, b.builder.IntersectionTypeDescriptorBitwiseAndToken(typeDesc),
			b.builder.IntersectionTypeDescriptorRightTypeDesc(typeDesc))
	case cst.OPTIONAL_TYPE_DESC:
		newMemberType := b.mergeQualifiedNameWithTypeDesc(qualifiedName, b.builder.OptionalTypeDescriptorTypeDescriptor(typeDesc))
		return b.builder.CreateOptionalTypeDescriptorNode(newMemberType, b.builder.OptionalTypeDescriptorQuestionMarkToken(typeDesc))
	default:
		return typeDesc
	}
}

// listElements returns the elements of a transient list as a slice.
func (b *ballerinaParser) listElements(list build.TransientNode) []build.TransientNode {
	elements := make([]build.TransientNode, b.builder.ListLen(list))
	for i := range elements {
		elements[i] = b.builder.ListAt(list, i)
	}
	return elements
}

func (b *ballerinaParser) getTupleMemberList(ambiguousList []build.TransientNode) []build.TransientNode {
	var tupleMemberList []build.TransientNode
	for _, item := range ambiguousList {
		if item.Kind() == cst.COMMA_TOKEN {
			tupleMemberList = append(tupleMemberList, item)
		} else {
			tupleMemberList = append(tupleMemberList,
				b.builder.CreateMemberTypeDescriptorNode(b.builder.EmptyList(),
					b.getTypeDescFromExpr(item)))
		}
	}
	return tupleMemberList
}

func (b *ballerinaParser) getTypeDescFromExpr(expression build.TransientNode) build.TransientNode {
	if b.isDefiniteTypeDesc(expression.Kind()) || (expression.Kind() == cst.COMMA_TOKEN) {
		return expression
	}
	switch expression.Kind() {
	case cst.INDEXED_EXPRESSION:
		return b.parseArrayTypeDescriptorNode(expression)
	case cst.NUMERIC_LITERAL,
		cst.BOOLEAN_LITERAL,
		cst.STRING_LITERAL,
		cst.NULL_LITERAL,
		cst.UNARY_EXPRESSION:
		return b.builder.CreateSingletonTypeDescriptorNode(expression)
	case cst.TYPE_REFERENCE_TYPE_DESC:
		return b.builder.TypeReferenceTypeDescTypeRef(expression)
	case cst.BRACED_EXPRESSION:
		typeDesc := b.getTypeDescFromExpr(b.builder.BracedExpressionExpression(expression))
		return b.builder.CreateParenthesisedTypeDescriptorNode(b.builder.BracedExpressionOpenParen(expression), typeDesc,
			b.builder.BracedExpressionCloseParen(expression))
	case cst.NIL_LITERAL:
		return b.builder.CreateNilTypeDescriptorNode(b.builder.NilLiteralOpenParenToken(expression), b.builder.NilLiteralCloseParenToken(expression))
	case cst.BRACKETED_LIST,
		cst.LIST_BP_OR_LIST_CONSTRUCTOR,
		cst.TUPLE_TYPE_DESC_OR_LIST_CONST:
		memberTypeDescs := b.builder.List(b.getTupleMemberList(b.listElements(b.builder.AmbiguousCollectionMembers(expression))))
		return b.builder.CreateTupleTypeDescriptorNode(b.builder.AmbiguousCollectionCollectionStartToken(expression), memberTypeDescs,
			b.builder.AmbiguousCollectionCollectionEndToken(expression))
	case cst.BINARY_EXPRESSION:
		switch b.builder.BinaryExpressionOperator(expression).Kind() {
		case cst.PIPE_TOKEN,
			cst.BITWISE_AND_TOKEN:
			lhsTypeDesc := b.getTypeDescFromExpr(b.builder.BinaryExpressionLhsExpr(expression))
			rhsTypeDesc := b.getTypeDescFromExpr(b.builder.BinaryExpressionRhsExpr(expression))
			return b.mergeTypes(lhsTypeDesc, b.builder.BinaryExpressionOperator(expression), rhsTypeDesc)
		default:
			break
		}
		return expression
	case cst.SIMPLE_NAME_REFERENCE,
		cst.QUALIFIED_NAME_REFERENCE:
		return expression
	default:
		var simpleTypeDescIdentifier build.TransientNode
		simpleTypeDescIdentifier = b.builder.AddDiagnostic(b.builder.MissingToken(
			cst.IDENTIFIER_TOKEN), &common.ERROR_MISSING_TYPE_DESC)
		simpleTypeDescIdentifier = b.builder.WithTrailingSkipped(simpleTypeDescIdentifier, expression, nil)
		return b.builder.CreateSimpleNameReferenceNode(simpleTypeDescIdentifier)
	}
}

func (b *ballerinaParser) getBindingPatternsList(ambibuousList []build.TransientNode, isListBP bool) []build.TransientNode {
	var bindingPatterns []build.TransientNode
	for _, item := range ambibuousList {
		bindingPatterns = append(bindingPatterns, b.getBindingPattern(item, isListBP))
	}
	return bindingPatterns
}

func (b *ballerinaParser) getBindingPattern(ambiguousNode build.TransientNode, isListBP bool) build.TransientNode {
	errorCode := common.ERROR_INVALID_BINDING_PATTERN
	if b.isEmpty(ambiguousNode) {
		return build.TransientNode{}
	}
	switch ambiguousNode.Kind() {
	case cst.WILDCARD_BINDING_PATTERN,
		cst.CAPTURE_BINDING_PATTERN,
		cst.LIST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN,
		cst.ERROR_BINDING_PATTERN,
		cst.REST_BINDING_PATTERN,
		cst.FIELD_BINDING_PATTERN,
		cst.NAMED_ARG_BINDING_PATTERN,
		cst.COMMA_TOKEN:
		return ambiguousNode
	case cst.SIMPLE_NAME_REFERENCE:
		varName := b.builder.SimpleNameReferenceName(ambiguousNode)
		return b.createCaptureOrWildcardBP(varName)
	case cst.QUALIFIED_NAME_REFERENCE:
		if isListBP {
			errorCode = common.ERROR_FIELD_BP_INSIDE_LIST_BP
			break
		}
		fieldName := b.builder.CreateSimpleNameReferenceNode(b.builder.QualifiedNameReferenceModulePrefix(ambiguousNode))
		return b.builder.CreateFieldBindingPatternFullNode(fieldName, b.builder.QualifiedNameReferenceColon(ambiguousNode),
			b.createCaptureOrWildcardBP(b.builder.QualifiedNameReferenceIdentifier(ambiguousNode)))
	case cst.BRACKETED_LIST,
		cst.LIST_BP_OR_LIST_CONSTRUCTOR:
		memberBindingPatterns := b.builder.List(b.getBindingPatternsList(b.listElements(b.builder.AmbiguousCollectionMembers(ambiguousNode)), true))
		return b.builder.CreateListBindingPatternNode(b.builder.AmbiguousCollectionCollectionStartToken(ambiguousNode), memberBindingPatterns,
			b.builder.AmbiguousCollectionCollectionEndToken(ambiguousNode))
	case cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR:
		bindingPatterns := b.builder.Scratch()
		i := 0
		for ; i < b.builder.ListLen(b.builder.AmbiguousCollectionMembers(ambiguousNode)); i++ {
			bp := b.getBindingPattern(b.builder.ListAt(b.builder.AmbiguousCollectionMembers(ambiguousNode), i), false)
			bindingPatterns = append(bindingPatterns, bp)
			if bp.Kind() == cst.REST_BINDING_PATTERN {
				break
			}
		}
		memberBindingPatterns := b.builder.List(bindingPatterns)
		b.builder.Release(bindingPatterns)
		return b.builder.CreateMappingBindingPatternNode(b.builder.AmbiguousCollectionCollectionStartToken(ambiguousNode),
			memberBindingPatterns, b.builder.AmbiguousCollectionCollectionEndToken(ambiguousNode))
	case cst.SPECIFIC_FIELD:
		fieldName := b.builder.CreateSimpleNameReferenceNode(b.builder.SpecificFieldFieldName(ambiguousNode))
		if !b.builder.SpecificFieldValueExpr(ambiguousNode).IsPresent() {
			return b.builder.CreateFieldBindingPatternVarnameNode(fieldName)
		}
		return b.builder.CreateFieldBindingPatternFullNode(fieldName, b.builder.SpecificFieldColon(ambiguousNode),
			b.getBindingPattern(b.builder.SpecificFieldValueExpr(ambiguousNode), false))
	case cst.ERROR_CONSTRUCTOR:
		args := b.builder.ErrorConstructorExpressionArguments(ambiguousNode)
		size := b.builder.ListLen(args)
		bindingPatterns := b.builder.Scratch()
		i := 0
		for ; i < size; i++ {
			arg := b.builder.ListAt(args, i)
			bindingPatterns = append(bindingPatterns, b.getBindingPattern(arg, false))
		}
		argListBindingPatterns := b.builder.List(bindingPatterns)
		b.builder.Release(bindingPatterns)
		return b.builder.CreateErrorBindingPatternNode(b.builder.ErrorConstructorExpressionErrorKeyword(ambiguousNode), b.builder.ErrorConstructorExpressionTypeReference(ambiguousNode),
			b.builder.ErrorConstructorExpressionOpenParenToken(ambiguousNode), argListBindingPatterns, b.builder.ErrorConstructorExpressionCloseParenToken(ambiguousNode))
	case cst.POSITIONAL_ARG:
		return b.getBindingPattern(b.builder.PositionalArgumentExpression(ambiguousNode), false)
	case cst.NAMED_ARG:
		argNameNode := b.builder.NamedArgumentArgumentName(ambiguousNode)
		ok := cst.TypeOf(argNameNode.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("getBindingPattern: expected STSimpleNameReferenceNode for named argument")
			return build.TransientNode{}
		}
		bindingPatternArgName := b.builder.SimpleNameReferenceName(argNameNode)
		return b.builder.CreateNamedArgBindingPatternNode(bindingPatternArgName, b.builder.NamedArgumentEqualsToken(ambiguousNode),
			b.getBindingPattern(b.builder.NamedArgumentExpression(ambiguousNode), false))
	case cst.REST_ARG:
		return b.builder.CreateRestBindingPatternNode(b.builder.RestArgumentEllipsis(ambiguousNode), b.builder.RestArgumentExpression(ambiguousNode))
	default:
		// Convert invalid forms to a binding pattern below.
	}
	var identifier build.TransientNode
	identifier = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	identifier = b.builder.WithLeadingSkipped(identifier, ambiguousNode, &errorCode)
	return b.builder.CreateCaptureBindingPatternNode(identifier)
}

func (b *ballerinaParser) getExpressionList(ambibuousList []build.TransientNode, isMappingConstructor bool) []build.TransientNode {
	var exprList []build.TransientNode
	for _, item := range ambibuousList {
		exprList = append(exprList, b.getExpressionInner(item, isMappingConstructor))
	}
	return exprList
}

func (b *ballerinaParser) getExpression(ambiguousNode build.TransientNode) build.TransientNode {
	return b.getExpressionInner(ambiguousNode, false)
}

func (b *ballerinaParser) getExpressionInner(ambiguousNode build.TransientNode, isInMappingConstructor bool) build.TransientNode {
	if ((b.isEmpty(ambiguousNode) || (b.isDefiniteExpr(ambiguousNode.Kind()) && (ambiguousNode.Kind() != cst.INDEXED_EXPRESSION))) || b.isDefiniteAction(ambiguousNode.Kind())) || (ambiguousNode.Kind() == cst.COMMA_TOKEN) {
		return ambiguousNode
	}
	switch ambiguousNode.Kind() {
	case cst.BRACKETED_LIST, cst.LIST_BP_OR_LIST_CONSTRUCTOR, cst.TUPLE_TYPE_DESC_OR_LIST_CONST:
		memberExprs := b.builder.List(b.getExpressionList(b.listElements(b.builder.AmbiguousCollectionMembers(ambiguousNode)), false))
		return b.builder.CreateListConstructorExpressionNode(b.builder.AmbiguousCollectionCollectionStartToken(ambiguousNode), memberExprs,
			b.builder.AmbiguousCollectionCollectionEndToken(ambiguousNode))

	case cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR:
		fieldList := b.builder.Scratch()
		i := 0
		for ; i < b.builder.ListLen(b.builder.AmbiguousCollectionMembers(ambiguousNode)); i++ {
			field := b.builder.ListAt(b.builder.AmbiguousCollectionMembers(ambiguousNode), i)
			var fieldNode build.TransientNode
			if field.Kind() == cst.QUALIFIED_NAME_REFERENCE {
				readOnlyKeyword := build.TransientNode{}
				fieldName := b.builder.QualifiedNameReferenceModulePrefix(field)
				colon := b.builder.QualifiedNameReferenceColon(field)
				valueExpr := b.getExpression(b.builder.QualifiedNameReferenceIdentifier(field))
				fieldNode = b.builder.CreateSpecificFieldNode(readOnlyKeyword, fieldName, colon, valueExpr)
			} else {
				fieldNode = b.getExpressionInner(field, true)
			}
			fieldList = append(fieldList, fieldNode)
		}
		fields := b.builder.List(fieldList)
		b.builder.Release(fieldList)
		return b.builder.CreateMappingConstructorExpressionNode(b.builder.AmbiguousCollectionCollectionStartToken(ambiguousNode), fields,
			b.builder.AmbiguousCollectionCollectionEndToken(ambiguousNode))

	case cst.REST_BINDING_PATTERN:
		if isInMappingConstructor {
			return b.builder.CreateSpreadFieldNode(b.builder.RestBindingPatternEllipsisToken(ambiguousNode),
				b.builder.RestBindingPatternVariableName(ambiguousNode))
		}

		return b.builder.CreateSpreadMemberNode(b.builder.RestBindingPatternEllipsisToken(ambiguousNode),
			b.builder.RestBindingPatternVariableName(ambiguousNode))

	case cst.SPECIFIC_FIELD:
		return b.builder.CreateSpecificFieldNode(b.builder.SpecificFieldReadonlyKeyword(ambiguousNode), b.builder.SpecificFieldFieldName(ambiguousNode), b.builder.SpecificFieldColon(ambiguousNode),
			b.getExpression(b.builder.SpecificFieldValueExpr(ambiguousNode)))

	case cst.ERROR_CONSTRUCTOR:
		errorArgs := b.getErrorArgList(b.builder.ErrorConstructorExpressionArguments(ambiguousNode))
		return b.builder.CreateErrorConstructorExpressionNode(b.builder.ErrorConstructorExpressionErrorKeyword(ambiguousNode),
			b.builder.ErrorConstructorExpressionTypeReference(ambiguousNode), b.builder.ErrorConstructorExpressionOpenParenToken(ambiguousNode), errorArgs, b.builder.ErrorConstructorExpressionCloseParenToken(ambiguousNode))

	case cst.IDENTIFIER_TOKEN:
		return b.builder.CreateSimpleNameReferenceNode(ambiguousNode)
	case cst.INDEXED_EXPRESSION:
		indexedExpressionNode, ok := ambiguousNode, cst.TypeOf(ambiguousNode.Kind()) == cst.TypeIndexedExpressionNode
		if !ok {
			b.internalError("getExpressionInner: expected STIndexedExpressionNode")
			return build.TransientNode{}
		}
		keys, ok := b.builder.IndexedExpressionKeyExpression(indexedExpressionNode), b.builder.IndexedExpressionKeyExpression(indexedExpressionNode).Kind() == cst.LIST
		if !ok {
			b.internalError("getExpressionInner: expected STNodeList")
			return build.TransientNode{}
		}
		if b.builder.ListLen(keys) != 0 {
			return ambiguousNode
		}
		lhsExpr := b.builder.IndexedExpressionContainerExpression(indexedExpressionNode)
		openBracket := b.builder.IndexedExpressionOpenBracket(indexedExpressionNode)
		closeBracket := b.builder.IndexedExpressionCloseBracket(indexedExpressionNode)
		missingVarRef := b.builder.CreateSimpleNameReferenceNode(b.builder.MissingToken(cst.IDENTIFIER_TOKEN))
		keyExpr := b.builder.List([]build.TransientNode{missingVarRef})
		closeBracket = b.builder.AddDiagnostic(closeBracket, &common.ERROR_MISSING_KEY_EXPR_IN_MEMBER_ACCESS_EXPR)
		return b.builder.CreateIndexedExpressionNode(lhsExpr, openBracket, keyExpr, closeBracket)
	case cst.SIMPLE_NAME_REFERENCE, cst.QUALIFIED_NAME_REFERENCE, cst.COMPUTED_NAME_FIELD, cst.SPREAD_FIELD, cst.SPREAD_MEMBER:
		return ambiguousNode
	default:
		var simpleVarRef build.TransientNode
		simpleVarRef = b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_EXPRESSION)
		simpleVarRef = b.builder.WithTrailingSkipped(simpleVarRef, ambiguousNode, nil)
		return b.builder.CreateSimpleNameReferenceNode(simpleVarRef)
	}
}

func (b *ballerinaParser) getMappingField(identifier build.TransientNode, colon build.TransientNode, bindingPatternOrExpr build.TransientNode) build.TransientNode {
	simpleNameRef := b.builder.CreateSimpleNameReferenceNode(identifier)
	switch bindingPatternOrExpr.Kind() {
	case cst.LIST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN:
		return b.builder.CreateFieldBindingPatternFullNode(simpleNameRef, colon, bindingPatternOrExpr)
	case cst.LIST_CONSTRUCTOR, cst.MAPPING_CONSTRUCTOR:
		readonlyKeyword := build.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, identifier, colon, bindingPatternOrExpr)
	default:
		readonlyKeyword := build.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, identifier, colon, bindingPatternOrExpr)
	}
}

func (b *ballerinaParser) recoverWithBlockContext(nextToken build.TransientNode, currentCtx common.ParserRuleContext) *solution {
	if b.isInsideABlock(nextToken) {
		return b.recover(nextToken, currentCtx, true)
	} else {
		return b.recover(nextToken, currentCtx, false)
	}
}

func (b *ballerinaParser) isInsideABlock(nextToken build.TransientNode) bool {
	if nextToken.Kind() != cst.CLOSE_BRACE_TOKEN {
		return false
	}
	return slices.ContainsFunc(b.errorHandler.GetContextStack(), b.isBlockContext)
}

func (b *ballerinaParser) isBlockContext(ctx common.ParserRuleContext) bool {
	switch ctx {
	case common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK,
		common.PARSER_RULE_CONTEXT_CLASS_MEMBER,
		common.PARSER_RULE_CONTEXT_OBJECT_CONSTRUCTOR_MEMBER,
		common.PARSER_RULE_CONTEXT_OBJECT_TYPE_MEMBER,
		common.PARSER_RULE_CONTEXT_BLOCK_STMT,
		common.PARSER_RULE_CONTEXT_MATCH_BODY,
		common.PARSER_RULE_CONTEXT_MAPPING_MATCH_PATTERN,
		common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN,
		common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR,
		common.PARSER_RULE_CONTEXT_FORK_STMT,
		common.PARSER_RULE_CONTEXT_MULTI_RECEIVE_WORKERS,
		common.PARSER_RULE_CONTEXT_MULTI_WAIT_FIELDS,
		common.PARSER_RULE_CONTEXT_MODULE_ENUM_DECLARATION:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) isSpecialMethodName(token build.TransientNode) bool {
	return (((token.Kind() == cst.MAP_KEYWORD) || (token.Kind() == cst.START_KEYWORD)) || (token.Kind() == cst.JOIN_KEYWORD))
}

// GetSyntaxTree parses content into a syntax tree, attributing it to fileName
// (used for diagnostics and the syntax tree's source).
func GetSyntaxTree(ctx *context.CompilerContext, fileName string, content string) (*cst.Unit, error) {
	span := ctx.StartNamedSpan("Parse", fileName)
	defer span.End()
	textDocument := text.TextDocumentFromText(content)
	ctx.DiagnosticEnv().RegisterFile(fileName, textDocument)
	if uint64(len(content)) > math.MaxUint32 {
		const message = "source is 4 GiB or larger; syntax tree offsets are 32-bit"
		ctx.InternalError(message, diagnostics.NewLocation(ctx.DiagnosticEnv(), fileName, 0, 0))
		return nil, errors.New(message)
	}
	builder := build.NewBuilder(fileName, content)
	lexer := newLexer(ctx, fileName, text.CharReaderFromText(content), builder)
	tokenReader := createTokenReader(ctx, fileName, lexer, builder)
	ballerinaParser := newBallerinaParserFromTokenReader(tokenReader)
	root := ballerinaParser.Parse()
	if root.Kind() != cst.MODULE_PART {
		const message = "parser root is not a MODULE_PART"
		ctx.InternalError(message, diagnostics.NewLocation(ctx.DiagnosticEnv(), fileName, 0, 0))
		return nil, errors.New(message)
	}
	unit := builder.Finish(root)
	debugcommon.DebugWriteLazy(debugcommon.DUMP_ST, func() string {
		out, err := cst.GenerateJSON(unit, kindName)
		if err != nil {
			return err.Error()
		}
		return out
	})
	return unit, nil
}

// getSimpleNameRefNode returns a name reference to identifier: for a builtin type name, a builtin
// simple name reference of that type's type descriptor kind holding the keyword of that name;
// otherwise a simple name reference.
func (b *ballerinaParser) getSimpleNameRefNode(identifier build.TransientNode) build.TransientNode {
	var kind cst.SyntaxKind
	switch b.builder.Text(identifier) {
	case "boolean":
		kind = cst.BOOLEAN_KEYWORD
	case "decimal":
		kind = cst.DECIMAL_KEYWORD
	case "float":
		kind = cst.FLOAT_KEYWORD
	case "int":
		kind = cst.INT_KEYWORD
	case "string":
		kind = cst.STRING_KEYWORD
	default:
		return b.builder.CreateSimpleNameReferenceNode(identifier)
	}
	keyword := b.builder.WithoutDiagnostics(b.builder.Rekind(identifier, kind))
	return b.createBuiltinSimpleNameReference(keyword)
}

// getQualifiedNameRefNode returns the qualified name reference at the leftmost or rightmost end
// of parentNode, following its first or last slot, or the zero TransientNode when there is none or its
// module prefix is a reserved type name.
func (b *ballerinaParser) getQualifiedNameRefNode(parentNode build.TransientNode, leftMost bool) build.TransientNode {
	if !parentNode.IsPresent() {
		return build.TransientNode{}
	}
	if parentNode.Kind() == cst.LIST && b.builder.ListLen(parentNode) == 0 {
		return build.TransientNode{}
	}
	if parentNode.Kind() == cst.QUALIFIED_NAME_REFERENCE {
		switch b.builder.Text(b.builder.QualifiedNameReferenceModulePrefix(parentNode)) {
		case "error", "future", "map", "object", "stream", "table", "transaction", "typedesc", "xml":
			return build.TransientNode{}
		default:
			return parentNode
		}
	}
	var firstOrLastChild build.TransientNode
	if parentNode.Kind() == cst.LIST {
		index := 0
		if !leftMost {
			index = b.builder.ListLen(parentNode) - 1
		}
		firstOrLastChild = b.builder.ListAt(parentNode, index)
	} else {
		for slot := range b.builder.Slots(parentNode) {
			firstOrLastChild = slot
			if leftMost {
				break
			}
		}
	}
	if !firstOrLastChild.IsToken() {
		return b.getQualifiedNameRefNode(firstOrLastChild, leftMost)
	}
	return build.TransientNode{}
}
