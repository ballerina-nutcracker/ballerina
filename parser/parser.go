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
	"github.com/ballerina-nutcracker/ballerina/parser/common"
	"github.com/ballerina-nutcracker/ballerina/parser/legacy"
	"github.com/ballerina-nutcracker/ballerina/st"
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
	Recover(currentCtx common.ParserRuleContext, token cst.TransientNode, isCompletion bool) *solution
	GetContextStack() []common.ParserRuleContext
	GetGrandParentContext() common.ParserRuleContext
	ConsumeInvalidToken() cst.TransientNode
}

type invalidNodeInfo struct {
	node           cst.TransientNode
	diagnosticCode diagnostics.DiagnosticCode
}

type abstractParser struct {
	errorHandler         parserErrorHandler
	tokenReader          *tokenReader
	invalidNodeInfoStack []invalidNodeInfo
	insertedToken        cst.TransientNode
	builder              *cst.Builder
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
	this.insertedToken = cst.TransientNode{}
	// Default field initializations

	this.tokenReader = tokenReader
	this.builder = tokenReader.builder
	this.errorHandler = nil
	this.ctx = tokenReader.ctx
	this.location = tokenReader.location
	return this
}

func (a *abstractParser) peek() cst.TransientNode {
	if a.insertedToken.IsPresent() {
		return a.insertedToken
	}
	return a.tokenReader.Peek()
}

func (a *abstractParser) peekN(n int) cst.TransientNode {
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

func (a *abstractParser) consume() cst.TransientNode {
	if a.insertedToken.IsPresent() {
		nextToken := a.insertedToken
		a.insertedToken = cst.TransientNode{}
		return a.consumeWithInvalidNodesWithToken(nextToken)
	}
	if len(a.invalidNodeInfoStack) == 0 {
		return a.tokenReader.Read()
	}
	return a.consumeWithInvalidNodes()
}

func (a *abstractParser) consumeWithInvalidNodes() cst.TransientNode {
	token := a.tokenReader.Read()
	return a.consumeWithInvalidNodesWithToken(token)
}

func (a *abstractParser) consumeWithInvalidNodesWithToken(token cst.TransientNode) cst.TransientNode {
	newToken := token
	for len(a.invalidNodeInfoStack) > 0 {
		invalidNodeInfo := a.invalidNodeInfoStack[len(a.invalidNodeInfoStack)-1]
		a.invalidNodeInfoStack = a.invalidNodeInfoStack[:len(a.invalidNodeInfoStack)-1]
		newToken = (a.builder.WithLeadingSkipped(newToken, invalidNodeInfo.node,
			invalidNodeInfo.diagnosticCode))
	}
	return newToken
}

func (a *abstractParser) recover(token cst.TransientNode, currentCtx common.ParserRuleContext, isCompletion bool) *solution {
	isCompletion = isCompletion || token.Kind() == cst.EOF_TOKEN
	sol := a.errorHandler.Recover(currentCtx, token, isCompletion)
	if sol == nil {
		return &solution{Action: actionKeep, Ctx: currentCtx, TokenKind: cst.EOF_TOKEN, nodes: &solutionNodes{recoveredNode: failedToken(a.builder)}}
	}
	switch sol.Action {
	case actionRemove:
		a.insertedToken = cst.TransientNode{}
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
	a.insertedToken = cst.TransientNode{}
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

func (a *abstractParser) getNextNextToken() cst.TransientNode {
	return a.peekN(2)
}

func (a *abstractParser) isNodeListEmpty(node cst.TransientNode) bool {
	nodeList, ok := node, node.Kind() == cst.LIST
	if !ok {
		a.internalError("node is not a STNodeList")
		return false
	}
	return (a.builder.ListLen(nodeList) == 0)
}

func (a *abstractParser) cloneWithDiagnosticIfListEmpty(nodeList cst.TransientNode, target cst.TransientNode, diagnosticCode diagnostics.DiagnosticCode) cst.TransientNode {
	if a.isNodeListEmpty(nodeList) {
		return a.builder.AddDiagnostic(target, diagnosticCode)
	}
	return target
}

func (a *abstractParser) updateLastNodeInListWithInvalidNode(nodeList []cst.TransientNode, invalidParam cst.TransientNode, diagnosticCode diagnostics.DiagnosticCode) []cst.TransientNode {
	prevNode := nodeList[len(nodeList)-1]
	nodeList = nodeList[:len(nodeList)-1]
	newNode := a.builder.WithTrailingSkipped(prevNode, invalidParam, diagnosticCode)
	nodeList = append(nodeList, newNode)
	return nodeList
}

func (a *abstractParser) updateFirstNodeInListWithLeadingInvalidNode(nodeList []cst.TransientNode, invalidParam cst.TransientNode, diagnosticCode diagnostics.DiagnosticCode) {
	a.updateANodeInListWithLeadingInvalidNode(nodeList, 0, invalidParam, diagnosticCode)
}

func (a *abstractParser) updateANodeInListWithLeadingInvalidNode(nodeList []cst.TransientNode, indexOfTheNode int, invalidParam cst.TransientNode, diagnosticCode diagnostics.DiagnosticCode) {
	node := nodeList[indexOfTheNode]
	newNode := a.builder.WithLeadingSkipped(node, invalidParam, diagnosticCode)
	nodeList[indexOfTheNode] = newNode
}

func (a *abstractParser) invalidateRestAndAddToTrailingMinutiae(node cst.TransientNode) cst.TransientNode {
	node = a.addInvalidNodeStackToTrailingMinutiae(node)
	for a.peek().Kind() != cst.EOF_TOKEN {
		invalidToken := a.consume()
		node = a.builder.WithTrailingSkipped(node, invalidToken, &common.ERROR_INVALID_TOKEN)
	}
	return node
}

func (a *abstractParser) addInvalidNodeStackToTrailingMinutiae(node cst.TransientNode) cst.TransientNode {
	for len(a.invalidNodeInfoStack) != 0 {
		invalidNodeInfo := a.invalidNodeInfoStack[len(a.invalidNodeInfoStack)-1]
		a.invalidNodeInfoStack = a.invalidNodeInfoStack[:len(a.invalidNodeInfoStack)-1]
		node = a.builder.WithTrailingSkipped(node, invalidNodeInfo.node, invalidNodeInfo.diagnosticCode)
	}
	return node
}

func (a *abstractParser) addInvalidNodeToNextToken(invalidNode cst.TransientNode, diagnosticCode diagnostics.DiagnosticCode) {
	a.invalidNodeInfoStack = append(a.invalidNodeInfoStack, invalidNodeInfo{node: invalidNode, diagnosticCode: diagnosticCode})
}

func (a *abstractParser) addInvalidTokenToNextToken(invalidNode cst.TransientNode) {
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
		insertedToken:        cst.TransientNode{},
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

func (b *ballerinaParser) createBuiltinSimpleNameReference(token cst.TransientNode) cst.TransientNode {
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

func isTypeStartingToken(nextTokenKind cst.SyntaxKind, nextNextToken cst.TransientNode) bool {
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

func isKeyKeyword(builder *cst.Builder, token cst.TransientNode) bool {
	return ((token.Kind() == cst.IDENTIFIER_TOKEN) && key == builder.Text(token))
}

func isNaturalKeyword(builder *cst.Builder, token cst.TransientNode) bool {
	return ((token.Kind() == cst.IDENTIFIER_TOKEN) && natural == (builder.Text(token)))
}

func isEndOfLetVarDeclarations(builder *cst.Builder, nextToken cst.TransientNode, nextNextToken cst.TransientNode) bool {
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

func isGroupOrCollectKeyword(builder *cst.Builder, nextToken cst.TransientNode) bool {
	return (isKeywordMatch(builder, cst.COLLECT_KEYWORD, nextToken) || isKeywordMatch(builder, cst.GROUP_KEYWORD, nextToken))
}

func isKeywordMatch(builder *cst.Builder, syntaxKind cst.SyntaxKind, token cst.TransientNode) bool {
	return ((token.Kind() == cst.IDENTIFIER_TOKEN) && syntaxKind.StrValue() == (builder.Text(token)))
}

func isSingletonTypeDescStart(tokenKind cst.SyntaxKind, nextNextToken cst.TransientNode) bool {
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

func isIntOrFloat(token cst.TransientNode) bool {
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

func (b *ballerinaParser) Parse() cst.TransientNode {
	return b.parseCompUnit()
}

func (b *ballerinaParser) ParseImports() cst.TransientNode {
	return b.parseCompUnitImports()
}

func (b *ballerinaParser) ParseAsStatement() cst.TransientNode {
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

func (b *ballerinaParser) ParseAsBlockStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	b.startContext(common.PARSER_RULE_CONTEXT_WHILE_BLOCK)
	blockStmtNode := b.parseBlockNode()
	blockStmtNode = b.invalidateRestAndAddToTrailingMinutiae(blockStmtNode)
	return blockStmtNode
}

func (b *ballerinaParser) ParseAsStatements() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	stmtsNode := b.parseStatements()
	stmtNodeList, ok := stmtsNode, stmtsNode.Kind() == cst.LIST
	if !ok {
		b.internalError("stmtsNode is not a STNodeList")
		return cst.TransientNode{}
	}
	stmts := b.builder.Scratch()
	for i := 0; i < (b.builder.ListLen(stmtNodeList) - 1); i++ {
		stmts = append(stmts, b.builder.ListAt(stmtNodeList, i))
	}
	var lastStmt cst.TransientNode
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

func (b *ballerinaParser) ParseAsExpression() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	expr := b.parseExpression()
	expr = b.invalidateRestAndAddToTrailingMinutiae(expr)
	return expr
}

func (b *ballerinaParser) ParseAsActionOrExpression() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	actionOrExpr := b.parseActionOrExpression()
	actionOrExpr = b.invalidateRestAndAddToTrailingMinutiae(actionOrExpr)
	return actionOrExpr
}

func (b *ballerinaParser) ParseAsModuleMemberDeclaration() cst.TransientNode {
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

func (b *ballerinaParser) ParseAsImportDeclaration() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	importDecl := b.parseImportDecl()
	importDecl = b.invalidateRestAndAddToTrailingMinutiae(importDecl)
	return importDecl
}

func (b *ballerinaParser) ParseAsTypeDescriptor() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_MODULE_TYPE_DEFINITION)
	typeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_DEF)
	typeDesc = b.invalidateRestAndAddToTrailingMinutiae(typeDesc)
	return typeDesc
}

func (b *ballerinaParser) ParseAsBindingPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	bindingPattern := b.parseBindingPattern()
	bindingPattern = b.invalidateRestAndAddToTrailingMinutiae(bindingPattern)
	return bindingPattern
}

func (b *ballerinaParser) ParseAsFunctionBodyBlock() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	funcBodyBlock := b.parseFunctionBodyBlock(false)
	funcBodyBlock = b.invalidateRestAndAddToTrailingMinutiae(funcBodyBlock)
	return funcBodyBlock
}

func (b *ballerinaParser) ParseAsObjectMember() cst.TransientNode {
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

func (b *ballerinaParser) ParseAsIntermediateClause(allowActions bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	b.startContext(common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION)
	var intermediateClause cst.TransientNode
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

func (b *ballerinaParser) ParseAsLetVarDeclaration(allowActions bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	b.switchContext(common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION)
	b.switchContext(common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL)
	letVarDeclaration := b.parseLetVarDecl(common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL, true, allowActions)
	letVarDeclaration = b.invalidateRestAndAddToTrailingMinutiae(letVarDeclaration)
	return letVarDeclaration
}

func (b *ballerinaParser) ParseAsAnnotation() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOTATIONS)
	annotation := b.parseAnnotation()
	annotation = b.invalidateRestAndAddToTrailingMinutiae(annotation)
	return annotation
}

func (b *ballerinaParser) ParseAsMarkdownDocumentation() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	markdownDoc := b.parseMarkdownDocumentation()
	if b.builder.SourceText(markdownDoc) == "" {
		missingHash := b.builder.AddDiagnostic(b.builder.MissingToken(cst.HASH_TOKEN),
			&common.WARNING_MISSING_HASH_TOKEN)
		docLine := b.builder.CreateMarkdownDocumentationLineNode(cst.MARKDOWN_DOCUMENTATION_LINE,
			missingHash, b.builder.EmptyList())
		markdownDoc = b.builder.CreateMarkdownDocumentationNode(b.builder.List([]cst.TransientNode{docLine}))
	}
	markdownDoc = b.invalidateRestAndAddToTrailingMinutiae(markdownDoc)
	return markdownDoc
}

func (b *ballerinaParser) ParseWithContext(context common.ParserRuleContext) cst.TransientNode {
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
		return cst.TransientNode{}
	}
}

func (b *ballerinaParser) parseCompUnit() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMP_UNIT)
	var otherDecls []cst.TransientNode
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

func (b *ballerinaParser) parseCompUnitImports() cst.TransientNode {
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

func (b *ballerinaParser) parseTopLevelNode() cst.TransientNode {
	nextToken := b.peek()
	var metadata cst.TransientNode
	switch nextToken.Kind() {
	case cst.EOF_TOKEN:
		return cst.TransientNode{}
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
		metadata = cst.TransientNode{}
	case cst.RESOURCE_KEYWORD, cst.REMOTE_KEYWORD:
		b.reportInvalidQualifier(b.consume())
		return b.parseTopLevelNode()
	case cst.IDENTIFIER_TOKEN:
		if b.isModuleVarDeclStart(1) || nextToken.IsMissing() {
			return b.parseModuleVarDecl(cst.TransientNode{})
		}
		fallthrough
	default:
		if isTypeStartingToken(nextToken.Kind(), b.getNextNextToken()) && (nextToken.Kind() != cst.IDENTIFIER_TOKEN) {
			metadata = cst.TransientNode{}
			break
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TOP_LEVEL_NODE)
		if solution.Action == actionKeep {
			metadata = cst.TransientNode{}
			break
		}
		return b.parseTopLevelNode()
	}
	return b.parseTopLevelNodeWithMetadata(metadata)
}

func (b *ballerinaParser) parseTopLevelNodeWithMetadata(metadata cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	var publicQualifier cst.TransientNode
	switch nextToken.Kind() {
	case cst.EOF_TOKEN:
		if metadata.IsPresent() {
			metadaNode, ok := metadata, cst.TypeOf(metadata.Kind()) == cst.TypeMetadataNode
			if !ok {
				b.internalError("metadata is not a STMetadataNode")
				return cst.TransientNode{}
			}
			metadata = b.addMetadataNotAttachedDiagnostic(metadaNode)
			return b.createMissingSimpleVarDeclInner(metadata, true)
		}
		return cst.TransientNode{}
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
			publicQualifier = cst.TransientNode{}
			break
		}
		return b.parseTopLevelNodeWithMetadata(metadata)
	}
	return b.parseTopLevelNodeWithQualifiers(metadata, publicQualifier)
}

func (b *ballerinaParser) addMetadataNotAttachedDiagnostic(metadata cst.TransientNode) cst.TransientNode {
	docString := b.builder.MetadataDocumentationString(metadata)
	if docString.IsPresent() {
		docString = b.builder.AddDiagnostic(docString, &common.ERROR_DOCUMENTATION_NOT_ATTACHED_TO_A_CONSTRUCT)
	}
	annotList, ok := b.builder.MetadataAnnotations(metadata), b.builder.MetadataAnnotations(metadata).Kind() == cst.LIST
	if !ok {
		b.internalError("annotations is not a STNodeList")
		return cst.TransientNode{}
	}
	annotations := b.addAnnotNotAttachedDiagnostic(annotList)
	return b.builder.CreateMetadataNode(docString, annotations)
}

func (b *ballerinaParser) addAnnotNotAttachedDiagnostic(annotList cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseImportDecl() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_IMPORT_DECL)
	b.tokenReader.StartMode(parserModeImportMode)
	importKeyword := b.parseImportKeyword()
	identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_IMPORT_ORG_OR_MODULE_NAME)
	importDecl := b.parseImportDeclWithIdentifier(importKeyword, identifier)
	b.tokenReader.EndMode()
	b.endContext()
	return importDecl
}

func (b *ballerinaParser) parseImportKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IMPORT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IMPORT_KEYWORD)
		return b.parseImportKeyword()
	}
}

func (b *ballerinaParser) parseIdentifier(currentCtx common.ParserRuleContext) cst.TransientNode {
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

func (b *ballerinaParser) parseImportDeclWithIdentifier(importKeyword cst.TransientNode, identifier cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	var orgName cst.TransientNode
	var moduleName cst.TransientNode
	var alias cst.TransientNode
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN:
		slash := b.parseSlashToken()
		orgName = b.builder.CreateImportOrgNameNode(identifier, slash)
		moduleName = b.parseModuleName()
		alias = b.parseImportPrefixDecl()
	case cst.DOT_TOKEN, cst.AS_KEYWORD:
		orgName = cst.TransientNode{}
		moduleName = b.parseModuleNameInner(identifier)
		alias = b.parseImportPrefixDecl()
	case cst.SEMICOLON_TOKEN:
		orgName = cst.TransientNode{}
		moduleName = b.parseModuleNameInner(identifier)
		alias = cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_IMPORT_DECL_ORG_OR_MODULE_NAME_RHS)
		return b.parseImportDeclWithIdentifier(importKeyword, identifier)
	}
	semicolon := b.parseSemicolon()
	return b.builder.CreateImportDeclarationNode(importKeyword, orgName, moduleName, alias, semicolon)
}

func (b *ballerinaParser) parseSlashToken() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SLASH_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SLASH)
		return b.parseSlashToken()
	}
}

func (b *ballerinaParser) parseDotToken() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.DOT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_DOT)
		return b.parseDotToken()
	}
}

func (b *ballerinaParser) parseModuleName() cst.TransientNode {
	moduleNameStart := b.parseIdentifier(common.PARSER_RULE_CONTEXT_IMPORT_MODULE_NAME)
	return b.parseModuleNameInner(moduleNameStart)
}

func (b *ballerinaParser) parseModuleNameInner(moduleNameStart cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseModuleNameRhs() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.DOT_TOKEN:
		return b.consume()
	case cst.AS_KEYWORD, cst.SEMICOLON_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_AFTER_IMPORT_MODULE_NAME)
		return b.parseModuleNameRhs()
	}
}

func (b *ballerinaParser) isEndOfImportDecl(nextToken cst.TransientNode) bool {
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

func (b *ballerinaParser) parseDecimalIntLiteral(context common.ParserRuleContext) cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.DECIMAL_INTEGER_LITERAL_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), context)
		return b.parseDecimalIntLiteral(context)
	}
}

func (b *ballerinaParser) parseImportPrefixDecl() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.AS_KEYWORD:
		asKeyword := b.parseAsKeyword()
		prefix := b.parseImportPrefix()
		return b.builder.CreateImportPrefixNode(asKeyword, prefix)
	case cst.SEMICOLON_TOKEN:
		return cst.TransientNode{}
	default:
		if b.isEndOfImportDecl(nextToken) {
			return cst.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_IMPORT_PREFIX_DECL)
		return b.parseImportPrefixDecl()
	}
}

func (b *ballerinaParser) parseAsKeyword() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.AS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_AS_KEYWORD)
		return b.parseAsKeyword()
	}
}

func (b *ballerinaParser) parseImportPrefix() cst.TransientNode {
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

func (b *ballerinaParser) parseTopLevelNodeWithQualifiers(metadata, publicQualifier cst.TransientNode) cst.TransientNode {
	res, _ := b.parseTopLevelNodeInner(metadata, publicQualifier, nil)
	return res
}

func (b *ballerinaParser) parseTopLevelNodeInner(metadata, publicQualifier cst.TransientNode, qualifiers []cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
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
		constKeyword := cst.TransientNode{}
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

func (b *ballerinaParser) parseModuleVarDecl(metadata cst.TransientNode) cst.TransientNode {
	var emptyList []cst.TransientNode
	publicQualifier := cst.TransientNode{}
	res, _ := b.parseVariableDeclInner(metadata, publicQualifier, emptyList, emptyList, true)
	return res
}

func (b *ballerinaParser) parseModuleVarDeclInner(metadata cst.TransientNode, publicQualifier cst.TransientNode, topLevelQualifiers []cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	varDeclQuals, topLevelQualifiers := b.extractVarDeclQualifiers(topLevelQualifiers, true)
	res, _ := b.parseVariableDeclInner(metadata, publicQualifier, varDeclQuals, topLevelQualifiers, true)
	return res, topLevelQualifiers
}

func (b *ballerinaParser) extractVarDeclQualifiers(qualifiers []cst.TransientNode, isModuleVar bool) ([]cst.TransientNode, []cst.TransientNode) {
	var varDeclQualList []cst.TransientNode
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
		varDeclQualList = []cst.TransientNode{configurableQual}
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

func (b *ballerinaParser) reportInvalidQualifier(qualifier cst.TransientNode) {
	if (qualifier.IsPresent()) && (qualifier.Kind() != cst.NONE) {
		b.addInvalidNodeToNextToken(qualifier, &common.ERROR_INVALID_QUALIFIER)
	}
}

func (b *ballerinaParser) reportInvalidMetaData(metadata cst.TransientNode) {
	if (metadata.IsPresent()) && (metadata.Kind() != cst.NONE) {
		b.addInvalidNodeToNextToken(metadata, &common.ERROR_INVALID_METADATA)
	}
}

func (b *ballerinaParser) reportInvalidQualifierList(qualifiers []cst.TransientNode) {
	for _, qual := range qualifiers {
		b.addInvalidNodeToNextToken(qual, &common.ERROR_QUALIFIER_NOT_ALLOWED)
	}
}

func (b *ballerinaParser) reportInvalidStatementAnnots(annots cst.TransientNode, qualifiers []cst.TransientNode) {
	diagnosticErrorCode := common.ERROR_ANNOTATIONS_ATTACHED_TO_STATEMENT
	b.reportInvalidAnnotations(annots, qualifiers, diagnosticErrorCode)
}

func (b *ballerinaParser) reportInvalidExpressionAnnots(annots cst.TransientNode, qualifiers []cst.TransientNode) {
	diagnosticErrorCode := common.ERROR_ANNOTATIONS_ATTACHED_TO_EXPRESSION
	b.reportInvalidAnnotations(annots, qualifiers, diagnosticErrorCode)
}

func (b *ballerinaParser) reportInvalidAnnotations(annots cst.TransientNode, qualifiers []cst.TransientNode, errorCode common.DiagnosticErrorCode) {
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
	var nextNextToken cst.TransientNode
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

func (b *ballerinaParser) parseTopLevelQualifiers(qualifiers []cst.TransientNode) []cst.TransientNode {
	for b.isTopLevelQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseTypeDescQualifiers(qualifiers []cst.TransientNode) []cst.TransientNode {
	for b.isTypeDescQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseObjectMemberQualifiers(qualifiers []cst.TransientNode) []cst.TransientNode {
	for b.isObjectMemberQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseExprQualifiers(qualifiers []cst.TransientNode) []cst.TransientNode {
	for b.isExprQualifier(b.peek().Kind()) {
		qualifier := b.consume()
		qualifiers = append(qualifiers, qualifier)
	}
	return qualifiers
}

func (b *ballerinaParser) parseOptionalRelativePath(isObjectMember bool) cst.TransientNode {
	var resourcePath cst.TransientNode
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

func (b *ballerinaParser) parseFuncDefOrFuncTypeDesc(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers []cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_DEF_OR_FUNC_TYPE)
	functionKeyword := b.parseFunctionKeyword()
	funcDefOrType := b.parseFunctionKeywordRhs(metadata, visibilityQualifier, qualifiers, functionKeyword,
		isObjectMember, isObjectTypeDesc)
	return funcDefOrType
}

func (b *ballerinaParser) parseFunctionDefinition(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, resourcePath cst.TransientNode, qualifiers []cst.TransientNode, functionKeyword cst.TransientNode, name cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool) cst.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_FUNC_DEF)
	funcSignature := b.parseFuncSignature(false)
	funcDef := b.parseFuncDefOrMethodDeclEnd(metadata, visibilityQualifier, qualifiers, functionKeyword, name,
		resourcePath, funcSignature, isObjectMember, isObjectTypeDesc)
	b.endContext()
	return funcDef
}

func (b *ballerinaParser) parseFuncDefOrFuncTypeDescRhs(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers []cst.TransientNode, functionKeyword cst.TransientNode, name cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool) cst.TransientNode {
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
			cst.TransientNode{}, false)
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
			return cst.TransientNode{}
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

func (b *ballerinaParser) parseFunctionKeywordRhs(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers []cst.TransientNode, functionKeyword cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool) cst.TransientNode {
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
				cst.TransientNode{}, isObjectMember,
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

func (b *ballerinaParser) parseFuncDefOrMethodDeclEnd(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, name cst.TransientNode, resourcePath cst.TransientNode, funcSignature cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool) cst.TransientNode {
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

func (b *ballerinaParser) createFunctionDefinition(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, name cst.TransientNode, funcSignature cst.TransientNode) cst.TransientNode {
	var validatedList []cst.TransientNode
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
		validatedList = append([]cst.TransientNode{visibilityQualifier}, validatedList...)
	}
	qualifiers := b.builder.List(validatedList)
	resourcePath := b.builder.EmptyList()
	body := b.parseFunctionBody()
	return b.builder.CreateFunctionDefinitionNode(cst.FUNCTION_DEFINITION, metadata, qualifiers,
		functionKeyword, name, resourcePath, funcSignature, body)
}

// validateMemberFuncQualifiers keeps the regular function qualifiers and the given member qualifier,
// attaching the rest as invalid nodes. It reports whether the member qualifier was present.
func (b *ballerinaParser) validateMemberFuncQualifiers(qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, memberQualifierKind cst.SyntaxKind) ([]cst.TransientNode, bool, cst.TransientNode) {
	var validatedList []cst.TransientNode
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

func (b *ballerinaParser) validateMethodQualifiers(visibilityQualifier cst.TransientNode, qualifierList []cst.TransientNode, functionKeyword cst.TransientNode) (cst.TransientNode, cst.TransientNode) {
	validatedList, hasRemoteQual, functionKeyword := b.validateMemberFuncQualifiers(qualifierList, functionKeyword, cst.REMOTE_KEYWORD)
	if visibilityQualifier.IsPresent() {
		if hasRemoteQual {
			b.updateFirstNodeInListWithLeadingInvalidNode(validatedList, visibilityQualifier,
				&common.ERROR_REMOTE_METHOD_HAS_A_VISIBILITY_QUALIFIER)
		} else {
			validatedList = append([]cst.TransientNode{visibilityQualifier}, validatedList...)
		}
	}
	return b.builder.List(validatedList), functionKeyword
}

func (b *ballerinaParser) createMethodDefinition(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, name cst.TransientNode, funcSignature cst.TransientNode) cst.TransientNode {
	qualifiers, functionKeyword := b.validateMethodQualifiers(visibilityQualifier, qualifierList, functionKeyword)
	resourcePath := b.builder.EmptyList()
	body := b.parseFunctionBody()
	return b.builder.CreateFunctionDefinitionNode(cst.OBJECT_METHOD_DEFINITION, metadata, qualifiers,
		functionKeyword, name, resourcePath, funcSignature, body)
}

func (b *ballerinaParser) createMethodDeclaration(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, name cst.TransientNode, funcSignature cst.TransientNode) cst.TransientNode {
	qualifiers, functionKeyword := b.validateMethodQualifiers(visibilityQualifier, qualifierList, functionKeyword)
	resourcePath := b.builder.EmptyList()
	semicolon := b.parseSemicolon()
	return b.builder.CreateMethodDeclarationNode(cst.METHOD_DECLARATION, metadata, qualifiers,
		functionKeyword, name, resourcePath, funcSignature, semicolon)
}

func (b *ballerinaParser) createResourceAccessorDefnOrDecl(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, name cst.TransientNode, resourcePath cst.TransientNode, funcSignature cst.TransientNode, isObjectTypeDesc bool) cst.TransientNode {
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

func (b *ballerinaParser) parseFuncSignature(isParamNameOptional bool) cst.TransientNode {
	openParenthesis := b.parseOpenParenthesis()
	parameters := b.parseParamList(isParamNameOptional)
	closeParenthesis := b.parseCloseParenthesis()
	b.endContext()
	returnTypeDesc := b.parseFuncReturnTypeDescriptor(isParamNameOptional)
	return b.builder.CreateFunctionSignatureNode(openParenthesis, parameters, closeParenthesis, returnTypeDesc)
}

func (b *ballerinaParser) parseFunctionTypeDescRhs(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers []cst.TransientNode, functionKeyword cst.TransientNode, funcSignature cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool) cst.TransientNode {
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
		return cst.TransientNode{}
	}
	funcSignature = b.validateAndGetFuncParams(fnSig)
	resourcePath := b.builder.EmptyList()
	funcDef := b.parseFuncDefOrMethodDeclEnd(metadata, visibilityQualifier, qualifiers, functionKeyword,
		name, resourcePath, funcSignature, isObjectMember, isObjectTypeDesc)
	b.endContext()
	return funcDef
}

func (b *ballerinaParser) extractVarDeclOrObjectFieldQualifiers(qualifierList []cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool) ([]cst.TransientNode, []cst.TransientNode) {
	if isObjectMember {
		return b.extractObjectFieldQualifiers(qualifierList, isObjectTypeDesc)
	}
	return b.extractVarDeclQualifiers(qualifierList, false)
}

func (b *ballerinaParser) createFunctionTypeDescriptor(qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, funcSignature cst.TransientNode, hasFuncSignature bool) cst.TransientNode {
	nodes := b.createFuncTypeQualNodeList(qualifierList, functionKeyword, hasFuncSignature)
	qualifierNodeList := nodes[0]
	functionKeyword = nodes[1]
	return b.builder.CreateFunctionTypeDescriptorNode(qualifierNodeList, functionKeyword, funcSignature)
}

func (b *ballerinaParser) parseVarDeclWithFunctionType(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, funcSignature cst.TransientNode, isObjectMember bool, isObjectTypeDesc bool, hasFuncSignature bool) cst.TransientNode {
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

func (b *ballerinaParser) validateAndGetFuncParams(signature cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) getUpdatedParamList(parameters cst.TransientNode, index int) cst.TransientNode {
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

func (b *ballerinaParser) isEmpty(node cst.TransientNode) bool {
	return !node.IsPresent()
}

func (b *ballerinaParser) parseFunctionKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FUNCTION_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNCTION_KEYWORD)
		return b.parseFunctionKeyword()
	}
}

func (b *ballerinaParser) parseFunctionName() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNC_NAME)
		return b.parseFunctionName()
	}
}

func (b *ballerinaParser) parseArgListOpenParenthesis() cst.TransientNode {
	return b.parseOpenParenthesisInner(common.PARSER_RULE_CONTEXT_ARG_LIST_OPEN_PAREN)
}

func (b *ballerinaParser) parseOpenParenthesis() cst.TransientNode {
	return b.parseOpenParenthesisInner(common.PARSER_RULE_CONTEXT_OPEN_PARENTHESIS)
}

func (b *ballerinaParser) parseOpenParenthesisInner(ctx common.ParserRuleContext) cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_PAREN_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, ctx)
		return b.parseOpenParenthesisInner(ctx)
	}
}

func (b *ballerinaParser) parseArgListCloseParenthesis() cst.TransientNode {
	return b.parseCloseParenthesisInner(common.PARSER_RULE_CONTEXT_ARG_LIST_CLOSE_PAREN)
}

func (b *ballerinaParser) parseCloseParenthesis() cst.TransientNode {
	return b.parseCloseParenthesisInner(common.PARSER_RULE_CONTEXT_CLOSE_PARENTHESIS)
}

func (b *ballerinaParser) parseCloseParenthesisInner(ctx common.ParserRuleContext) cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_PAREN_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, ctx)
		return b.parseCloseParenthesisInner(ctx)
	}
}

func (b *ballerinaParser) parseParamList(isParamNameOptional bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_PARAM_LIST)
	token := b.peek()
	if b.isEndOfParametersList(token.Kind()) {
		return b.builder.EmptyList()
	}
	var paramsList []cst.TransientNode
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

func (b *ballerinaParser) validateParamOrder(param cst.TransientNode, prevParamKind cst.SyntaxKind) diagnostics.DiagnosticCode {
	if prevParamKind == cst.REST_PARAM {
		return &common.ERROR_PARAMETER_AFTER_THE_REST_PARAMETER
	} else if (prevParamKind == cst.DEFAULTABLE_PARAM) && (param.Kind() == cst.REQUIRED_PARAM) {
		return &common.ERROR_REQUIRED_PARAMETER_AFTER_THE_DEFAULTABLE_PARAMETER
	}
	return nil
}

func (b *ballerinaParser) isSyntaxKindInList(nodeList []cst.TransientNode, kind cst.SyntaxKind) bool {
	for _, node := range nodeList {
		if node.Kind() == kind {
			return true
		}
	}
	return false
}

func (b *ballerinaParser) isPossibleServiceDecl(nodeList []cst.TransientNode) bool {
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

func (b *ballerinaParser) parseParameterRhs() cst.TransientNode {
	return b.parseParameterRhsInner(b.peek().Kind())
}

func (b *ballerinaParser) parseParameterRhsInner(tokenKind cst.SyntaxKind) cst.TransientNode {
	switch tokenKind {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.CLOSE_PAREN_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_PARAM_END)
		return b.parseParameterRhs()
	}
}

func (b *ballerinaParser) parseParameter(annots cst.TransientNode, prevParamKind cst.SyntaxKind, isParamNameOptional bool) cst.TransientNode {
	var inclusionSymbol cst.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ASTERISK_TOKEN:
		inclusionSymbol = b.consume()
	case cst.IDENTIFIER_TOKEN:
		inclusionSymbol = cst.TransientNode{}
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			inclusionSymbol = cst.TransientNode{}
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

func (b *ballerinaParser) parseParameterInner(prevParamKind cst.SyntaxKind, isParamNameOptional bool) cst.TransientNode {
	var annots cst.TransientNode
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

func (b *ballerinaParser) parseAfterParamType(prevParamKind cst.SyntaxKind, annots cst.TransientNode, inclusionSymbol cst.TransientNode, ty cst.TransientNode, isParamNameOptional bool) cst.TransientNode {
	var paramName cst.TransientNode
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
			paramName = cst.TransientNode{}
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
		paramName = cst.TransientNode{}
		return b.parseParameterRhsWithAnnots(prevParamKind, annots, inclusionSymbol, ty, paramName)
	default:
		if !isParamNameOptional {
			break
		}
		paramName = cst.TransientNode{}
		return b.parseParameterRhsWithAnnots(prevParamKind, annots, inclusionSymbol, ty, paramName)
	}
	b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_AFTER_PARAMETER_TYPE)
	return b.parseAfterParamType(prevParamKind, annots, inclusionSymbol, ty, false)
}

func (b *ballerinaParser) parseEllipsis() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ELLIPSIS_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ELLIPSIS)
		return b.parseEllipsis()
	}
}

func (b *ballerinaParser) parseParameterRhsWithAnnots(prevParamKind cst.SyntaxKind, annots cst.TransientNode, inclusionSymbol cst.TransientNode, ty cst.TransientNode, paramName cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseComma() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COMMA_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COMMA)
		return b.parseComma()
	}
}

func (b *ballerinaParser) parseFuncReturnTypeDescriptor(isFuncTypeDesc bool) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACE_TOKEN,
		cst.EQUAL_TOKEN:
		return cst.TransientNode{}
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
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseReturnsKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RETURNS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RETURNS_KEYWORD)
		return b.parseReturnsKeyword()
	}
}

func (b *ballerinaParser) parseTypeDescriptor(context common.ParserRuleContext) cst.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, context, false, false, typePrecedenceDefault)
}

func (b *ballerinaParser) parseTypeDescriptorWithPrecedence(context common.ParserRuleContext, precedence typePrecedence) cst.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, context, false, false, precedence)
}

func (b *ballerinaParser) parseTypeDescriptorWithQualifier(qualifiers []cst.TransientNode, context common.ParserRuleContext) cst.TransientNode {
	return b.parseTypeDescriptorWithinContext(qualifiers, context, false, false, typePrecedenceDefault)
}

func (b *ballerinaParser) parseTypeDescriptorInExpression(isInConditionalExpr bool) cst.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_EXPRESSION, false, isInConditionalExpr,
		typePrecedenceDefault)
}

func (b *ballerinaParser) parseTypeDescriptorWithoutQualifiers(context common.ParserRuleContext, isTypedBindingPattern bool, isInConditionalExpr bool, precedence typePrecedence) cst.TransientNode {
	return b.parseTypeDescriptorWithinContext(nil, context, isTypedBindingPattern, isInConditionalExpr, precedence)
}

func (b *ballerinaParser) parseTypeDescriptorWithinContext(qualifiers []cst.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool, isInConditionalExpr bool, precedence typePrecedence) cst.TransientNode {
	b.startContext(context)
	typeDesc := b.parseTypeDescriptorInner(qualifiers, context, isTypedBindingPattern, isInConditionalExpr,
		precedence)
	b.endContext()
	return typeDesc
}

func (b *ballerinaParser) parseTypeDescriptorInner(qualifiers []cst.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool, isInConditionalExpr bool, precedence typePrecedence) cst.TransientNode {
	typeDesc := b.parseTypeDescriptorInternal(qualifiers, context, isInConditionalExpr)
	// var is parsed as a built-in simple type. However, since var is not allowed everywhere,
	// validate it here. This is done to give better error messages.
	if ((typeDesc.Kind() == cst.VAR_TYPE_DESC) && (context != common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN)) && (context != common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER_IN_GROUPING_KEY) {
		var missingToken cst.TransientNode
		missingToken = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		missingToken = b.builder.WithLeadingSkipped(missingToken, typeDesc,
			&common.ERROR_INVALID_USAGE_OF_VAR)
		typeDesc = b.builder.CreateSimpleNameReferenceNode(missingToken)
	}
	return b.parseComplexTypeDescriptorInternal(typeDesc, context, isTypedBindingPattern, precedence)
}

func (b *ballerinaParser) parseComplexTypeDescriptor(typeDesc cst.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool) cst.TransientNode {
	b.startContext(context)
	complexTypeDesc := b.parseComplexTypeDescriptorInternal(typeDesc, context, isTypedBindingPattern,
		typePrecedenceDefault)
	b.endContext()
	return complexTypeDesc
}

func (b *ballerinaParser) parseComplexTypeDescriptorInternal(typeDesc cst.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool, precedence typePrecedence) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.QUESTION_MARK_TOKEN:
		if precedence.isHigherThanOrEqual(typePrecedenceArrayOrOptional) {
			return typeDesc
		}
		isPossibleOptionalType := true
		nextNextToken := b.getNextNextToken()
		if ((context == common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_EXPRESSION) && (!b.isValidTypeContinuationToken(nextNextToken))) && b.isValidExprStart(nextNextToken.Kind()) {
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

func (b *ballerinaParser) isValidTypeContinuationToken(token cst.TransientNode) bool {
	switch token.Kind() {
	case cst.QUESTION_MARK_TOKEN, cst.OPEN_BRACKET_TOKEN, cst.PIPE_TOKEN, cst.BITWISE_AND_TOKEN:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) validateForUsageOfVar(typeDesc cst.TransientNode) cst.TransientNode {
	if typeDesc.Kind() != cst.VAR_TYPE_DESC {
		return typeDesc
	}
	var missingToken cst.TransientNode
	missingToken = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	missingToken = b.builder.WithLeadingSkipped(missingToken, typeDesc,
		&common.ERROR_INVALID_USAGE_OF_VAR)
	return b.builder.CreateSimpleNameReferenceNode(missingToken)
}

func (b *ballerinaParser) parseTypeDescriptorInternal(qualifiers []cst.TransientNode, context common.ParserRuleContext, isInConditionalExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) getTypeDescRecoveryCtx(qualifiers []cst.TransientNode) common.ParserRuleContext {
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

func (b *ballerinaParser) parseQualifiedIdentWithTransactionPrefix(context common.ParserRuleContext) cst.TransientNode {
	transactionKeyword := b.consume()
	identifier := b.builder.WithoutDiagnostics(b.builder.Rekind(transactionKeyword, cst.IDENTIFIER_TOKEN))
	colon := b.builder.AddDiagnostic(b.builder.MissingToken(cst.COLON_TOKEN),
		&common.ERROR_MISSING_COLON_TOKEN)
	varOrFuncName := b.parseIdentifier(context)
	return b.createQualifiedNameReferenceNode(identifier, colon, varOrFuncName)
}

func (b *ballerinaParser) parseQualifiedTypeRefOrTypeDesc(qualifiers []cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) parseTypeDescStartWithPredeclPrefix(preDeclaredPrefix cst.TransientNode, qualifiers []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseQualifiedIdentifierWithPredeclPrefix(preDeclaredPrefix cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
	identifier := b.builder.WithoutDiagnostics(b.builder.Rekind(preDeclaredPrefix, cst.IDENTIFIER_TOKEN))
	return b.parseQualifiedIdentifierNode(identifier, isInConditionalExpr)
}

func (b *ballerinaParser) parseDistinctTypeDesc(distinctKeyword cst.TransientNode, context common.ParserRuleContext) cst.TransientNode {
	typeDesc := b.parseTypeDescriptorWithPrecedence(context, typePrecedenceDistinct)
	return b.builder.CreateDistinctTypeDescriptorNode(distinctKeyword, typeDesc)
}

func (b *ballerinaParser) parseNilOrParenthesisedTypeDesc() cst.TransientNode {
	openParen := b.parseOpenParenthesis()
	return b.parseNilOrParenthesisedTypeDescRhs(openParen)
}

func (b *ballerinaParser) parseNilOrParenthesisedTypeDescRhs(openParen cst.TransientNode) cst.TransientNode {
	var closeParen cst.TransientNode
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

func (b *ballerinaParser) parseSimpleTypeInTerminalExpr() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_EXPRESSION)
	simpleTypeDescriptor := b.parseSimpleTypeDescriptor()
	b.endContext()
	return simpleTypeDescriptor
}

func (b *ballerinaParser) parseSimpleTypeDescriptor() cst.TransientNode {
	nextToken := b.peek()
	if isSimpleType(nextToken.Kind()) {
		token := b.consume()
		return b.createBuiltinSimpleNameReference(token)
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_SIMPLE_TYPE_DESCRIPTOR)
		return b.parseSimpleTypeDescriptor()
	}
}

func (b *ballerinaParser) parseFunctionBody() cst.TransientNode {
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

func (b *ballerinaParser) parseFunctionBodyBlock(isAnonFunc bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_BODY_BLOCK)
	openBrace := b.parseOpenBrace()
	token := b.peek()
	firstStmtList := make([]cst.TransientNode, 0)
	workers := b.builder.Scratch()
	secondStmtList := make([]cst.TransientNode, 0)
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
	var namedWorkersList cst.TransientNode
	var statements cst.TransientNode
	if hasNamedWorkers {
		workerInitStatements := b.builder.List(firstStmtList)
		namedWorkers := b.builder.List(workers)
		b.builder.Release(workers)
		namedWorkersList = b.builder.CreateNamedWorkerDeclarator(workerInitStatements, namedWorkers)
		statements = b.builder.List(secondStmtList)
	} else {
		namedWorkersList = cst.TransientNode{}
		statements = b.builder.List(firstStmtList)
	}
	closeBrace := b.parseCloseBrace()
	var semicolon cst.TransientNode
	if isAnonFunc {
		semicolon = cst.TransientNode{}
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

func (b *ballerinaParser) parseStatementStartIdentifier() cst.TransientNode {
	return b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_TYPE_NAME_OR_VAR_NAME)
}

func (b *ballerinaParser) parseVariableName() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_VARIABLE_NAME)
		return b.parseVariableName()
	}
}

func (b *ballerinaParser) parseOpenBrace() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_BRACE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OPEN_BRACE)
		return b.parseOpenBrace()
	}
}

func (b *ballerinaParser) parseCloseBrace() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_BRACE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSE_BRACE)
		return b.parseCloseBrace()
	}
}

func (b *ballerinaParser) parseExternalFunctionBody() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_EXTERNAL_FUNC_BODY)
	assign := b.parseAssignOp()
	return b.parseExternalFuncBodyRhs(assign)
}

func (b *ballerinaParser) parseExternalFuncBodyRhs(assign cst.TransientNode) cst.TransientNode {
	var annotation cst.TransientNode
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

func (b *ballerinaParser) parseSemicolon() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SEMICOLON_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SEMICOLON)
		return b.parseSemicolon()
	}
}

func (b *ballerinaParser) parseOptionalSemicolon() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SEMICOLON_TOKEN {
		return b.consume()
	}
	return cst.TransientNode{}
}

func (b *ballerinaParser) parseExternalKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.EXTERNAL_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_EXTERNAL_KEYWORD)
		return b.parseExternalKeyword()
	}
}

func (b *ballerinaParser) parseAssignOp() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.EQUAL_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ASSIGN_OP)
		return b.parseAssignOp()
	}
}

func (b *ballerinaParser) parseBinaryOperator() cst.TransientNode {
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

func (b *ballerinaParser) parseModuleTypeDefinition(metadata cst.TransientNode, qualifier cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MODULE_TYPE_DEFINITION)
	typeKeyword := b.parseTypeKeyword()
	typeName := b.parseTypeName()
	typeDescriptor := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_DEF)
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateTypeDefinitionNode(metadata, qualifier, typeKeyword, typeName, typeDescriptor,
		semicolon)
}

func (b *ballerinaParser) parseClassDefinition(metadata cst.TransientNode, qualifier cst.TransientNode, qualifiers []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) createClassTypeQualNodeList(qualifierList []cst.TransientNode) cst.TransientNode {
	return b.createTypeQualNodeList(qualifierList, b.isClassTypeQual)
}

func (b *ballerinaParser) createObjectTypeQualNodeList(qualifierList []cst.TransientNode) cst.TransientNode {
	return b.createTypeQualNodeList(qualifierList, b.isObjectTypeQual)
}

func (b *ballerinaParser) createTypeQualNodeList(qualifierList []cst.TransientNode, isTypeQual func(cst.SyntaxKind) bool) cst.TransientNode {
	var validatedList []cst.TransientNode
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

func (b *ballerinaParser) parseClassKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLASS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLASS_KEYWORD)
		return b.parseClassKeyword()
	}
}

func (b *ballerinaParser) parseTypeKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TYPE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TYPE_KEYWORD)
		return b.parseTypeKeyword()
	}
}

func (b *ballerinaParser) parseTypeName() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TYPE_NAME)
		return b.parseTypeName()
	}
}

func (b *ballerinaParser) parseClassName() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLASS_NAME)
		return b.parseClassName()
	}
}

func (b *ballerinaParser) parseRecordTypeDescriptor() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RECORD_TYPE_DESCRIPTOR)
	recordKeyword := b.parseRecordKeyword()
	bodyStartDelimiter := b.parseRecordBodyStartDelimiter()
	var recordFields []cst.TransientNode
	recordRestDescriptor := cst.TransientNode{}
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

func (b *ballerinaParser) parseRecordBodyStartDelimiter() cst.TransientNode {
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

func (b *ballerinaParser) parseClosedRecordBodyStart() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_BRACE_PIPE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSED_RECORD_BODY_START)
		return b.parseClosedRecordBodyStart()
	}
}

func (b *ballerinaParser) parseRecordBodyCloseDelimiter(startingDelimeter cst.SyntaxKind) cst.TransientNode {
	if startingDelimeter == cst.OPEN_BRACE_PIPE_TOKEN {
		return b.parseClosedRecordBodyEnd()
	}
	return b.parseCloseBrace()
}

func (b *ballerinaParser) parseClosedRecordBodyEnd() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_BRACE_PIPE_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSED_RECORD_BODY_END)
		return b.parseClosedRecordBodyEnd()
	}
}

func (b *ballerinaParser) parseRecordKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RECORD_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RECORD_KEYWORD)
		return b.parseRecordKeyword()
	}
}

func (b *ballerinaParser) parseFieldOrRestDescriptor() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.CLOSE_BRACE_TOKEN,
		cst.CLOSE_BRACE_PIPE_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseRecordField() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RECORD_FIELD)
	metadata := b.parseMetaData()
	fieldOrRestDesc := b.parseRecordFieldInner(b.peek(), metadata)
	b.endContext()
	return fieldOrRestDesc
}

func (b *ballerinaParser) parseRecordFieldInner(nextToken cst.TransientNode, metadata cst.TransientNode) cst.TransientNode {
	if nextToken.Kind() != cst.READONLY_KEYWORD {
		ty := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RECORD_FIELD)
		return b.parseFieldOrRestDescriptorRhs(metadata, ty)
	}
	var ty cst.TransientNode
	var readOnlyQualifier cst.TransientNode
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
				readOnlyQualifier = cst.TransientNode{}
				nameNode, ok := fieldNameOrTypeDesc, cst.TypeOf(fieldNameOrTypeDesc.Kind()) == cst.TypeSimpleNameReferenceNode
				if !ok {
					b.internalError("expected STSimpleNameReferenceNode")
					return cst.TransientNode{}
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
		readOnlyQualifier = cst.TransientNode{}
	}
	return b.parseIndividualRecordField(metadata, readOnlyQualifier, ty)
}

func (b *ballerinaParser) parseIndividualRecordField(metadata cst.TransientNode, readOnlyQualifier cst.TransientNode, ty cst.TransientNode) cst.TransientNode {
	fieldName := b.parseVariableName()
	return b.parseFieldDescriptorRhs(metadata, readOnlyQualifier, ty, fieldName)
}

func (b *ballerinaParser) parseTypeReferenceInTypeInclusion() cst.TransientNode {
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

func (b *ballerinaParser) parseTypeReference() cst.TransientNode {
	return b.parseTypeReferenceInner(false)
}

func (b *ballerinaParser) parseTypeReferenceInner(isInConditionalExpr bool) cst.TransientNode {
	return b.parseQualifiedIdentifierInner(common.PARSER_RULE_CONTEXT_TYPE_REFERENCE, isInConditionalExpr)
}

func (b *ballerinaParser) parseQualifiedIdentifier(currentCtx common.ParserRuleContext) cst.TransientNode {
	return b.parseQualifiedIdentifierInner(currentCtx, false)
}

func (b *ballerinaParser) parseQualifiedIdentifierInner(currentCtx common.ParserRuleContext, isInConditionalExpr bool) cst.TransientNode {
	token := b.peek()
	var typeRefOrPkgRef cst.TransientNode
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

func (b *ballerinaParser) parseQualifiedIdentifierNode(identifier cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) createQualifiedNameReferenceNode(identifier cst.TransientNode, colon cst.TransientNode, varOrFuncName cst.TransientNode) cst.TransientNode {
	if b.hasTrailingMinutiae(identifier) || b.hasTrailingMinutiae(colon) {
		colon = b.builder.AddDiagnostic(colon, &common.ERROR_INTERVENING_WHITESPACES_ARE_NOT_ALLOWED)
	}
	return b.builder.CreateQualifiedNameReferenceNode(identifier, colon, varOrFuncName)
}

func (b *ballerinaParser) parseFieldOrRestDescriptorRhs(metadata cst.TransientNode, ty cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		b.reportInvalidMetaData(metadata)
		ellipsis := b.parseEllipsis()
		semicolonToken := b.parseSemicolon()
		return b.builder.CreateRecordRestDescriptorNode(ty, ellipsis, semicolonToken)
	case cst.IDENTIFIER_TOKEN:
		readonlyQualifier := cst.TransientNode{}
		return b.parseIndividualRecordField(metadata, readonlyQualifier, ty)
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_FIELD_OR_REST_DESCIPTOR_RHS)
		return b.parseFieldOrRestDescriptorRhs(metadata, ty)
	}
}

func (b *ballerinaParser) parseFieldDescriptorRhs(metadata cst.TransientNode, readonlyQualifier cst.TransientNode, ty cst.TransientNode, fieldName cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SEMICOLON_TOKEN:
		questionMarkToken := cst.TransientNode{}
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

func (b *ballerinaParser) parseQuestionMark() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.QUESTION_MARK_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_QUESTION_MARK)
		return b.parseQuestionMark()
	}
}

func (b *ballerinaParser) parseStatements() cst.TransientNode {
	return b.parseStatementsInner(nil)
}

func (b *ballerinaParser) parseStatementsInner(stmts []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseStatement() cst.TransientNode {
	nextToken := b.peek()
	annots := b.builder.EmptyList()
	switch nextToken.Kind() {
	case cst.CLOSE_BRACE_TOKEN, cst.EOF_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) validateStatement(statement cst.TransientNode) bool {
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

func (b *ballerinaParser) getAnnotations(nullbaleAnnot cst.TransientNode) cst.TransientNode {
	if nullbaleAnnot.IsPresent() {
		return nullbaleAnnot
	}
	return b.builder.EmptyList()
}

func (b *ballerinaParser) parseStatementWithAnnotataions(annots cst.TransientNode) cst.TransientNode {
	result, _ := b.parseStatementInner(annots, nil)
	return result
}

func (b *ballerinaParser) parseStatementInner(annots cst.TransientNode, qualifiers []cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	if b.isPredeclaredIdentifier(nextToken.Kind()) {
		return b.parseStmtStartsWithTypeOrExpr(b.getAnnotations(annots), qualifiers), qualifiers
	}
	switch nextToken.Kind() {
	case cst.CLOSE_BRACE_TOKEN,
		cst.EOF_TOKEN:
		publicQualifier := cst.TransientNode{}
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
		return b.parseConstantDeclaration(annots, cst.TransientNode{}), qualifiers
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
			publicQualifier := cst.TransientNode{}
			res, _ := b.parseVariableDeclInner(b.getAnnotations(annots), publicQualifier, nil, qualifiers,
				false)
			return res, qualifiers
		}
		token := b.peek()
		solution := b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_STATEMENT_WITHOUT_ANNOTS)
		if solution.Action == actionKeep {
			b.reportInvalidQualifierList(qualifiers)
			finalKeyword := cst.TransientNode{}
			return b.parseVariableDecl(b.getAnnotations(annots), finalKeyword), qualifiers
		}
		return b.parseStatementInner(annots, qualifiers)
	}
}

func (b *ballerinaParser) parseVariableDecl(annots cst.TransientNode, finalKeyword cst.TransientNode) cst.TransientNode {
	var typeDescQualifiers []cst.TransientNode
	var varDecQualifiers []cst.TransientNode
	if finalKeyword.IsPresent() {
		varDecQualifiers = append(varDecQualifiers, finalKeyword)
	}
	publicQualifier := cst.TransientNode{}
	res, _ := b.parseVariableDeclInner(annots, publicQualifier, varDecQualifiers, typeDescQualifiers, false)
	return res
}

// Return result, and modified varDeclQuals
func (b *ballerinaParser) parseVariableDeclInner(annots cst.TransientNode, publicQualifier cst.TransientNode, varDeclQuals []cst.TransientNode, typeDescQualifiers []cst.TransientNode, isModuleVar bool) (cst.TransientNode, []cst.TransientNode) {
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	typeBindingPattern := b.parseTypedBindingPatternInner(typeDescQualifiers,
		common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	return b.parseVarDeclRhsInner(annots, publicQualifier, varDeclQuals, typeBindingPattern, isModuleVar)
}

// Return result, and modified qualifiers
func (b *ballerinaParser) parseVarDeclTypeDescRhs(typeDesc cst.TransientNode, metadata cst.TransientNode, qualifiers []cst.TransientNode, isTypedBindingPattern bool, isModuleVar bool) (cst.TransientNode, []cst.TransientNode) {
	publicQualifier := cst.TransientNode{}
	return b.parseVarDeclTypeDescRhsInner(typeDesc, metadata, publicQualifier, qualifiers, isTypedBindingPattern,
		isModuleVar)
}

// Return result, and modified qualifiers
func (b *ballerinaParser) parseVarDeclTypeDescRhsInner(typeDesc cst.TransientNode, metadata cst.TransientNode, publicQual cst.TransientNode, qualifiers []cst.TransientNode, isTypedBindingPattern bool, isModuleVar bool) (cst.TransientNode, []cst.TransientNode) {
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	typeDesc = b.parseComplexTypeDescriptor(typeDesc,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, isTypedBindingPattern)
	typedBindingPattern := b.parseTypedBindingPatternTypeRhs(typeDesc,
		common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	return b.parseVarDeclRhsInner(metadata, publicQual, qualifiers, typedBindingPattern, isModuleVar)
}

// Return result, and modified varDeclQuals
func (b *ballerinaParser) parseVarDeclRhs(metadata cst.TransientNode, typedBindingPattern cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	publicQualifier := cst.TransientNode{}
	return b.parseVarDeclRhsInner(metadata, publicQualifier, nil, typedBindingPattern, false)
}

// Return result, and modified varDeclQuals
func (b *ballerinaParser) parseVarDeclRhsInner(metadata cst.TransientNode, publicQualifier cst.TransientNode, varDeclQuals []cst.TransientNode, typedBindingPattern cst.TransientNode, isModuleVar bool) (cst.TransientNode, []cst.TransientNode) {
	var assign cst.TransientNode
	var expr cst.TransientNode
	var semicolon cst.TransientNode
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
		assign = cst.TransientNode{}
		expr = cst.TransientNode{}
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
			return cst.TransientNode{}, nil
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
	var finalKeyword cst.TransientNode
	if len(varDeclQuals) == 0 {
		finalKeyword = cst.TransientNode{}
	} else {
		finalKeyword = varDeclQuals[0]
	}
	if metadata.Kind() != cst.LIST {
		b.internalError("assertion failed")
		return cst.TransientNode{}, nil
	}
	return b.builder.CreateVariableDeclarationNode(metadata, finalKeyword, typedBindingPattern, assign,
		expr, semicolon), varDeclQuals
}

func (b *ballerinaParser) parseConfigurableVarDeclRhs() cst.TransientNode {
	var expr cst.TransientNode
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

func (b *ballerinaParser) createModuleVarDeclaration(metadata cst.TransientNode, publicQualifier cst.TransientNode, varDeclQuals []cst.TransientNode, typedBindingPattern cst.TransientNode, assign cst.TransientNode, expr cst.TransientNode, semicolon cst.TransientNode, isConfigurable bool, hasVarInit bool) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) createConfigurableModuleVarDeclWithMissingInitializer(metadata cst.TransientNode, publicQualifier cst.TransientNode, varDeclQuals []cst.TransientNode, typedBindingPattern cst.TransientNode, semicolon cst.TransientNode) cst.TransientNode {
	var assign cst.TransientNode
	assign = b.builder.MissingToken(cst.EQUAL_TOKEN)
	assign = b.builder.AddDiagnostic(assign, &common.ERROR_CONFIGURABLE_VARIABLE_MUST_BE_INITIALIZED_OR_REQUIRED)
	questionMarkToken := b.builder.MissingToken(cst.QUESTION_MARK_TOKEN)
	expr := b.builder.CreateRequiredExpressionNode(questionMarkToken)
	return b.createModuleVarDeclarationInner(metadata, publicQualifier, varDeclQuals, typedBindingPattern, assign, expr,
		semicolon)
}

func (b *ballerinaParser) createModuleVarDeclarationInner(metadata cst.TransientNode, publicQualifier cst.TransientNode, varDeclQuals []cst.TransientNode, typedBindingPattern cst.TransientNode, assign cst.TransientNode, expr cst.TransientNode, semicolon cst.TransientNode) cst.TransientNode {
	if publicQualifier.IsPresent() {
		typedBindingPatternNode, ok := typedBindingPattern, cst.TypeOf(typedBindingPattern.Kind()) == cst.TypeTypedBindingPatternNode
		if !ok {
			b.internalError("expected STTypedBindingPatternNode")
			return cst.TransientNode{}
		}
		if b.builder.TypedBindingPatternTypeDescriptor(typedBindingPatternNode).Kind() == cst.VAR_TYPE_DESC {
			if len(varDeclQuals) != 0 {
				b.updateFirstNodeInListWithLeadingInvalidNode(varDeclQuals, publicQualifier,
					&common.ERROR_VARIABLE_DECLARED_WITH_VAR_CANNOT_BE_PUBLIC)
			} else {
				typedBindingPattern = b.builder.WithLeadingSkipped(typedBindingPattern,
					publicQualifier, &common.ERROR_VARIABLE_DECLARED_WITH_VAR_CANNOT_BE_PUBLIC)
			}
			publicQualifier = cst.TransientNode{}
		} else if b.isSyntaxKindInList(varDeclQuals, cst.ISOLATED_KEYWORD) {
			b.updateFirstNodeInListWithLeadingInvalidNode(varDeclQuals, publicQualifier,
				&common.ERROR_ISOLATED_VAR_CANNOT_BE_DECLARED_AS_PUBLIC)
			publicQualifier = cst.TransientNode{}
		}
	}
	varDeclQualifiersNode := b.builder.List(varDeclQuals)
	return b.builder.CreateModuleVariableDeclarationNode(metadata, publicQualifier, varDeclQualifiersNode,
		typedBindingPattern, assign, expr, semicolon)
}

func (b *ballerinaParser) createMissingSimpleVarDecl(isModuleVar bool) cst.TransientNode {
	var metadata cst.TransientNode
	if isModuleVar {
		metadata = cst.TransientNode{}
	} else {
		metadata = b.builder.EmptyList()
	}
	return b.createMissingSimpleVarDeclInner(metadata, isModuleVar)
}

func (b *ballerinaParser) createMissingSimpleVarDeclInner(metadata cst.TransientNode, isModuleVar bool) cst.TransientNode {
	publicQualifier := cst.TransientNode{}
	return b.createMissingSimpleVarDeclInnerWithQualifiers(metadata, publicQualifier, nil, isModuleVar)
}

func (b *ballerinaParser) createMissingSimpleVarDeclInnerWithQualifiers(metadata cst.TransientNode, publicQualifier cst.TransientNode, qualifiers []cst.TransientNode, isModuleVar bool) cst.TransientNode {
	emptyNode := cst.TransientNode{}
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

func (b *ballerinaParser) createMissingWhereClause() cst.TransientNode {
	whereKeyword := b.builder.AddDiagnostic(b.builder.MissingToken(cst.WHERE_KEYWORD),
		&common.ERROR_MISSING_WHERE_KEYWORD)
	missingIdentifier := b.builder.AddDiagnostic(b.builder.MissingToken(
		cst.IDENTIFIER_TOKEN), &common.ERROR_MISSING_EXPRESSION)
	missingExpr := b.builder.CreateSimpleNameReferenceNode(missingIdentifier)
	return b.builder.CreateWhereClauseNode(whereKeyword, missingExpr)
}

func (b *ballerinaParser) createMissingSimpleObjectFieldInner(metadata cst.TransientNode, qualifiers []cst.TransientNode, isObjectTypeDesc bool) (cst.TransientNode, []cst.TransientNode) {
	emptyNode := cst.TransientNode{}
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
		return cst.TransientNode{}, nil
	}
	if metadata.IsPresent() {
		metadata = b.addMetadataNotAttachedDiagnostic(metadataNode)
	}
	return b.builder.CreateObjectFieldNode(metadata, emptyNode, objectFieldQualNodeList,
		simpleNameRef, identifier, emptyNode, emptyNode, semicolon), qualifiers
}

func (b *ballerinaParser) createMissingSimpleObjectField() cst.TransientNode {
	metadata := cst.TransientNode{}
	res, _ := b.createMissingSimpleObjectFieldInner(metadata, nil, false)
	return res
}

func (b *ballerinaParser) modifyNodeWithInvalidTokenList(qualifiers []cst.TransientNode, node cst.TransientNode) cst.TransientNode {
	i := (len(qualifiers) - 1)
	for ; i >= 0; i-- {
		qualifier := qualifiers[i]
		node = b.builder.WithLeadingSkipped(node, qualifier, nil)
	}
	return node
}

func (b *ballerinaParser) modifyTypedBindingPatternWithIsolatedQualifier(typedBindingPattern cst.TransientNode, isolatedQualifier cst.TransientNode) cst.TransientNode {
	typedBindingPatternNode, ok := typedBindingPattern, cst.TypeOf(typedBindingPattern.Kind()) == cst.TypeTypedBindingPatternNode
	if !ok {
		b.internalError("expected STTypedBindingPatternNode")
		return cst.TransientNode{}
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

func (b *ballerinaParser) modifyObjectTypeDescWithALeadingQualifier(objectTypeDesc cst.TransientNode, newQualifier cst.TransientNode) cst.TransientNode {
	objectTypeDescriptorNode, ok := objectTypeDesc, cst.TypeOf(objectTypeDesc.Kind()) == cst.TypeObjectTypeDescriptorNode
	if !ok {
		b.internalError("expected STObjectTypeDescriptorNode")
		return cst.TransientNode{}
	}

	qualifierList, ok := b.builder.ObjectTypeDescriptorObjectTypeQualifiers(objectTypeDescriptorNode), b.builder.ObjectTypeDescriptorObjectTypeQualifiers(objectTypeDescriptorNode).Kind() == cst.LIST
	if !ok {
		b.internalError("expected STNodeList")
		return cst.TransientNode{}
	}
	newObjectTypeQualifiers := b.modifyNodeListWithALeadingQualifier(qualifierList, newQualifier)
	return b.builder.CreateObjectTypeDescriptorNode(newObjectTypeQualifiers, b.builder.ObjectTypeDescriptorObjectKeyword(objectTypeDescriptorNode),
		b.builder.ObjectTypeDescriptorOpenBrace(objectTypeDescriptorNode), b.builder.ObjectTypeDescriptorMembers(objectTypeDescriptorNode),
		b.builder.ObjectTypeDescriptorCloseBrace(objectTypeDescriptorNode))
}

func (b *ballerinaParser) modifyFuncTypeDescWithALeadingQualifier(funcTypeDesc cst.TransientNode, newQualifier cst.TransientNode) cst.TransientNode {
	funcTypeDescriptorNode, ok := funcTypeDesc, cst.TypeOf(funcTypeDesc.Kind()) == cst.TypeFunctionTypeDescriptorNode
	if !ok {
		b.internalError("expected STFunctionTypeDescriptorNode")
		return cst.TransientNode{}
	}
	qualifierList := b.builder.FunctionTypeDescriptorQualifierList(funcTypeDescriptorNode)
	newfuncTypeQualifiers := b.modifyNodeListWithALeadingQualifier(qualifierList, newQualifier)
	return b.builder.CreateFunctionTypeDescriptorNode(newfuncTypeQualifiers, b.builder.FunctionTypeDescriptorFunctionKeyword(funcTypeDescriptorNode),
		b.builder.FunctionTypeDescriptorFunctionSignature(funcTypeDescriptorNode))
}

func (b *ballerinaParser) modifyNodeListWithALeadingQualifier(qualifiers cst.TransientNode, newQualifier cst.TransientNode) cst.TransientNode {
	var newQualifierList []cst.TransientNode
	newQualifierList = append(newQualifierList, newQualifier)
	qualifierNodeList, ok := qualifiers, qualifiers.Kind() == cst.LIST
	if !ok {
		b.internalError("expected STNodeList")
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseAssignmentStmtRhs(lvExpr cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseExpression() cst.TransientNode {
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, true, false)
}

func (b *ballerinaParser) parseActionOrExpression() cst.TransientNode {
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, true, true)
}

func (b *ballerinaParser) parseActionOrExpressionInLhs(annots cst.TransientNode) cst.TransientNode {
	return b.parseExpressionInner(operatorPrecedenceDefault, annots, false, true, false)
}

func (b *ballerinaParser) parseExpressionPossibleRhsExpr() cst.TransientNode {
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, false, false)
}

func (b *ballerinaParser) isValidLVExpr(expression cst.TransientNode) bool {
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

func (b *ballerinaParser) isValidLVMemberExpr(expression cst.TransientNode) bool {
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

func (b *ballerinaParser) parseExpressionWithPrecedence(precedenceLevel operatorPrecedence, isRhsExpr bool, allowActions bool) cst.TransientNode {
	return b.parseExpressionWithConditional(precedenceLevel, isRhsExpr, allowActions, false)
}

func (b *ballerinaParser) parseExpressionWithConditional(precedenceLevel operatorPrecedence, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	return b.parseExpressionWithMatchGuard(precedenceLevel, isRhsExpr, allowActions, false, isInConditionalExpr)
}

func (b *ballerinaParser) parseExpressionWithMatchGuard(precedenceLevel operatorPrecedence, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) cst.TransientNode {
	expr := b.parseTerminalExpression(isRhsExpr, allowActions, isInConditionalExpr)
	return b.parseExpressionRhsInner(precedenceLevel, expr, isRhsExpr, allowActions, isInMatchGuard, isInConditionalExpr)
}

func (b *ballerinaParser) invalidateActionAndGetMissingExpr(node cst.TransientNode) cst.TransientNode {
	var identifier cst.TransientNode
	identifier = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	identifier = b.builder.WithTrailingSkipped(identifier, node, &common.ERROR_EXPRESSION_EXPECTED_ACTION_FOUND)
	return b.builder.CreateSimpleNameReferenceNode(identifier)
}

func (b *ballerinaParser) parseExpressionInner(precedenceLevel operatorPrecedence, annots cst.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	expr := b.parseTerminalExpressionWithAnnotations(annots, isRhsExpr, allowActions, isInConditionalExpr)
	return b.parseExpressionRhsInner(precedenceLevel, expr, isRhsExpr, allowActions, false, isInConditionalExpr)
}

func (b *ballerinaParser) parseTerminalExpression(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	annots := b.builder.EmptyList()
	if b.peek().Kind() == cst.AT_TOKEN {
		annots = b.parseOptionalAnnotations()
	}
	return b.parseTerminalExpressionWithAnnotations(annots, isRhsExpr, allowActions, isInConditionalExpr)
}

func (b *ballerinaParser) parseTerminalExpressionWithAnnotations(annots cst.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	return b.parseTerminalExpressionInner(annots, nil, isRhsExpr, allowActions, isInConditionalExpr)
}

func (b *ballerinaParser) parseTerminalExpressionInner(annots cst.TransientNode, qualifiers []cst.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) parseNaturalExpression() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NATURAL_EXPRESSION)
	var optionalConstKeyword cst.TransientNode
	if b.peek().Kind() == cst.CONST_KEYWORD {
		optionalConstKeyword = b.consume()
	} else {
		optionalConstKeyword = cst.TransientNode{}
	}
	naturalKeyword := b.parseNaturalKeyword()
	optionalParenthesizedArgList := b.parseOptionalParenthesizedArgList()
	return b.parseNaturalExprBody(optionalConstKeyword, naturalKeyword, optionalParenthesizedArgList)
}

func (b *ballerinaParser) parseNaturalExprBody(optionalConstKeyword cst.TransientNode, naturalKeyword cst.TransientNode, optionalParenthesizedArgList cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) createMissingNaturalExpressionNode(optionalConstKeyword cst.TransientNode, naturalKeyword cst.TransientNode, optionalParenthesizedArgList cst.TransientNode) cst.TransientNode {
	openBrace := b.builder.MissingToken(cst.OPEN_BRACE_TOKEN)
	closeBrace := b.builder.MissingToken(cst.CLOSE_BRACE_TOKEN)
	prompt := b.builder.EmptyList()
	naturalExpr := b.builder.CreateNaturalExpressionNode(optionalConstKeyword, naturalKeyword,
		optionalParenthesizedArgList, openBrace, prompt, closeBrace)
	naturalExpr = b.builder.AddDiagnostic(naturalExpr, &common.ERROR_MISSING_NATURAL_PROMPT_BLOCK)
	return naturalExpr
}

func (b *ballerinaParser) parseOptionalParenthesizedArgList() cst.TransientNode {
	if b.peek().Kind() == cst.OPEN_PAREN_TOKEN {
		return b.parseParenthesizedArgList()
	}
	return cst.TransientNode{}
}

func (b *ballerinaParser) parsePromptContent() cst.TransientNode {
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

func (b *ballerinaParser) parsePromptItem() cst.TransientNode {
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

func (b *ballerinaParser) createMissingObjectConstructor(annots cst.TransientNode, qualifierNodeList cst.TransientNode) cst.TransientNode {
	objectKeyword := b.builder.MissingToken(cst.OBJECT_KEYWORD)
	openBrace := b.builder.MissingToken(cst.OPEN_BRACE_TOKEN)
	closeBrace := b.builder.MissingToken(cst.CLOSE_BRACE_TOKEN)
	objConstructor := b.builder.CreateObjectConstructorExpressionNode(annots, qualifierNodeList,
		objectKeyword, cst.TransientNode{}, openBrace, b.builder.EmptyList(),
		closeBrace)
	objConstructor = b.builder.AddDiagnostic(objConstructor, &common.ERROR_MISSING_OBJECT_CONSTRUCTOR_EXPRESSION)
	return objConstructor
}

func (b *ballerinaParser) parseQualifiedIdentifierOrExpression(isInConditionalExpr bool, isRhsExpr bool, allowActions bool) cst.TransientNode {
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
	var tableOrQuery cst.TransientNode
	if preDeclaredPrefix.Kind() == cst.STREAM_KEYWORD {
		queryConstructType := b.parseQueryConstructType(preDeclaredPrefix, cst.TransientNode{})
		tableOrQuery = b.parseQueryExprRhs(queryConstructType, isRhsExpr, allowActions)
	} else {
		tableOrQuery = b.parseTableConstructorOrQueryWithKeyword(preDeclaredPrefix, isRhsExpr, allowActions)
	}
	b.endContext()
	return tableOrQuery
}

func (b *ballerinaParser) validateExprAnnotsAndQualifiers(nextToken cst.TransientNode, annots cst.TransientNode, qualifiers []cst.TransientNode) {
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

func (b *ballerinaParser) isAnnotAllowedExprStart(nextToken cst.TransientNode) bool {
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

func (b *ballerinaParser) parseNewExpression() cst.TransientNode {
	new := b.parseNewKeyword()
	return b.parseNewKeywordRhs(new)
}

func (b *ballerinaParser) parseNewKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.NEW_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_NEW_KEYWORD)
		return b.parseNewKeyword()
	}
}

func (b *ballerinaParser) parseNewKeywordRhs(new cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.OPEN_PAREN_TOKEN {
		return b.parseImplicitNewExpr(new)
	}
	if b.isClassDescriptorStartToken(nextToken.Kind()) {
		return b.parseExplicitNewExpr(new)
	}
	return b.createImplicitNewExpr(new, cst.TransientNode{})
}

func (b *ballerinaParser) isClassDescriptorStartToken(tokenKind cst.SyntaxKind) bool {
	return ((tokenKind == cst.STREAM_KEYWORD) || b.isPredeclaredIdentifier(tokenKind))
}

func (b *ballerinaParser) parseExplicitNewExpr(new cst.TransientNode) cst.TransientNode {
	typeDescriptor := b.parseClassDescriptor()
	parenthesizedArgsList := b.parseParenthesizedArgList()
	return b.builder.CreateExplicitNewExpressionNode(new, typeDescriptor, parenthesizedArgsList)
}

func (b *ballerinaParser) parseClassDescriptor() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CLASS_DESCRIPTOR_IN_NEW_EXPR)
	var classDescriptor cst.TransientNode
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

func (b *ballerinaParser) parseImplicitNewExpr(new cst.TransientNode) cst.TransientNode {
	parenthesizedArgList := b.parseParenthesizedArgList()
	return b.createImplicitNewExpr(new, parenthesizedArgList)
}

func (b *ballerinaParser) createImplicitNewExpr(new cst.TransientNode, parenthesizedArgList cst.TransientNode) cst.TransientNode {
	return b.builder.CreateImplicitNewExpressionNode(new, parenthesizedArgList)
}

func (b *ballerinaParser) parseParenthesizedArgList() cst.TransientNode {
	openParan := b.parseArgListOpenParenthesis()
	arguments := b.parseArgsList()
	closeParan := b.parseArgListCloseParenthesis()
	return b.builder.CreateParenthesizedArgList(openParan, arguments, closeParan)
}

func (b *ballerinaParser) parseExpressionRhs(lhsExpr cst.TransientNode, isRhsExpr bool, allowActions bool) cst.TransientNode {
	return b.parseExpressionRhsInner(defaultOpPrecedence, lhsExpr, isRhsExpr, allowActions, false, false)
}

func (b *ballerinaParser) parseExpressionRhsInner(currentPrecedenceLevel operatorPrecedence, lhsExpr cst.TransientNode, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) cst.TransientNode {
	actionOrExpression := b.parseExpressionRhsInternal(currentPrecedenceLevel, lhsExpr, isRhsExpr, allowActions,
		isInMatchGuard, isInConditionalExpr)
	if ((!allowActions) && b.isAction(actionOrExpression)) && (actionOrExpression.Kind() != cst.BRACED_ACTION) {
		actionOrExpression = b.invalidateActionAndGetMissingExpr(actionOrExpression)
	}
	return actionOrExpression
}

func (b *ballerinaParser) parseExpressionRhsInternal(currentPrecedenceLevel operatorPrecedence, lhsExpr cst.TransientNode, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) cst.TransientNode {
	nextToken := b.peek()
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
	var newLhsExpr cst.TransientNode
	var operator cst.TransientNode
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
	}
	return b.parseExpressionRhsInternal(currentPrecedenceLevel, newLhsExpr, isRhsExpr, allowActions, isInMatchGuard,
		isInConditionalExpr)
}

func (b *ballerinaParser) recoverExpressionRhs(currentPrecedenceLevel operatorPrecedence, lhsExpr cst.TransientNode, isRhsExpr bool, allowActions bool, isInMatchGuard bool, isInConditionalExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) createXMLStepExpression(lhsExpr cst.TransientNode) cst.TransientNode {
	var newLhsExpr cst.TransientNode
	slashToken := b.parseSlashToken()
	ltToken := b.parseLTToken()
	var slashLT cst.TransientNode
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
func (b *ballerinaParser) hasTrailingNewLine(token cst.TransientNode) bool {
	source := b.builder.SourceText(token)
	return strings.ContainsAny(source[len(source)-token.TrailingWidth():], "\r\n")
}

func (b *ballerinaParser) hasTrailingMinutiae(node cst.TransientNode) bool {
	return node.TrailingWidth() > 0
}

func (b *ballerinaParser) hasLeadingMinutiae(node cst.TransientNode) bool {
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

func (b *ballerinaParser) parseMemberAccessExpr(lhsExpr cst.TransientNode, isRhsExpr bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MEMBER_ACCESS_KEY_EXPR)
	openBracket := b.parseOpenBracket()
	keyExpr := b.parseMemberAccessKeyExprs(isRhsExpr)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	if isRhsExpr {
		listKeyExprNode, ok := keyExpr, keyExpr.Kind() == cst.LIST
		if !ok {
			b.internalError("expected STNodeList")
			return cst.TransientNode{}
		}
		if b.builder.ListLen(listKeyExprNode) == 0 {
			missingVarRef := b.builder.CreateSimpleNameReferenceNode(b.builder.MissingToken(cst.IDENTIFIER_TOKEN))
			keyExpr = b.builder.List([]cst.TransientNode{missingVarRef})
			closeBracket = b.builder.AddDiagnostic(closeBracket, &common.ERROR_MISSING_KEY_EXPR_IN_MEMBER_ACCESS_EXPR)
		}
	}
	return b.builder.CreateIndexedExpressionNode(lhsExpr, openBracket, keyExpr, closeBracket)
}

func (b *ballerinaParser) parseMemberAccessKeyExprs(isRhsExpr bool) cst.TransientNode {
	exprList := b.builder.Scratch()
	var keyExpr cst.TransientNode
	var keyExprEnd cst.TransientNode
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

func (b *ballerinaParser) parseKeyExpr(isRhsExpr bool) cst.TransientNode {
	if (!isRhsExpr) && (b.peek().Kind() == cst.ASTERISK_TOKEN) {
		return b.builder.CreateBasicLiteralNode(cst.ASTERISK_LITERAL, b.consume())
	}
	return b.parseExpressionWithPrecedence(operatorPrecedenceDefault, isRhsExpr, false)
}

func (b *ballerinaParser) parseMemberAccessKeyExprEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_MEMBER_ACCESS_KEY_EXPR_END)
		return b.parseMemberAccessKeyExprEnd()
	}
}

func (b *ballerinaParser) parseCloseBracket() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CLOSE_BRACKET_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CLOSE_BRACKET)
		return b.parseCloseBracket()
	}
}

func (b *ballerinaParser) parseFieldAccessOrMethodCall(lhsExpr cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) getKeywordAsSimpleNameRef() cst.TransientNode {
	mapKeyword := b.consume()
	var methodName cst.TransientNode
	methodName = b.builder.WithoutDiagnostics(b.builder.Rekind(mapKeyword, cst.IDENTIFIER_TOKEN))
	methodName = b.builder.CreateSimpleNameReferenceNode(methodName)
	return methodName
}

func (b *ballerinaParser) parseBracedExpression(isRhsExpr bool, allowActions bool) cst.TransientNode {
	openParen := b.parseOpenParenthesis()
	if b.peek().Kind() == cst.CLOSE_PAREN_TOKEN {
		return b.builder.CreateNilLiteralNode(openParen, b.consume())
	}
	b.startContext(common.PARSER_RULE_CONTEXT_BRACED_EXPR_OR_ANON_FUNC_PARAMS)
	var expr cst.TransientNode
	if allowActions {
		expr = b.parseExpressionWithPrecedence(defaultOpPrecedence, isRhsExpr, true)
	} else {
		expr = b.parseExpressionWithPrecedence(defaultOpPrecedence, isRhsExpr, false)
	}
	return b.parseBracedExprOrAnonFuncParamRhs(openParen, expr, isRhsExpr)
}

func (b *ballerinaParser) parseBracedExprOrAnonFuncParamRhs(openParen cst.TransientNode, expr cst.TransientNode, isRhsExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) isAction(node cst.TransientNode) bool {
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

func (b *ballerinaParser) isEndOfActionOrExpression(nextToken cst.TransientNode, isRhsExpr bool, isInMatchGuard bool) bool {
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

func (b *ballerinaParser) parseBasicLiteral() cst.TransientNode {
	literalToken := b.consume()
	return b.parseBasicLiteralInner(literalToken)
}

func (b *ballerinaParser) parseBasicLiteralInner(literalToken cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseFuncCallOrNaturalExpr(identifier cst.TransientNode) cst.TransientNode {
	openParen := b.parseArgListOpenParenthesis()
	args := b.parseArgsList()
	closeParen := b.parseArgListCloseParenthesis()
	if (b.peek().Kind() == cst.OPEN_BRACE_TOKEN) && b.isNaturalKeyword(identifier) {
		nameRef, ok := identifier, cst.TypeOf(identifier.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("expected STSimpleNameReferenceNode")
			return cst.TransientNode{}
		}
		return b.parseNaturalExpressionInner(nameRef, openParen, args, closeParen)
	}
	return b.builder.CreateFunctionCallExpressionNode(identifier, openParen, args, closeParen)
}

func (b *ballerinaParser) parseNaturalExpressionInner(nameRef cst.TransientNode, openParen cst.TransientNode, args cst.TransientNode, closeParen cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NATURAL_EXPRESSION)
	optionalConstKeyword := cst.TransientNode{}
	naturalKeyword := b.getNaturalKeyword((b.builder.SimpleNameReferenceName(nameRef)))
	parenthesizedArgList := b.builder.CreateParenthesizedArgList(openParen, args, closeParen)
	return b.parseNaturalExprBody(optionalConstKeyword, naturalKeyword, parenthesizedArgList)
}

func (b *ballerinaParser) parseErrorBindingPatternOrErrorConstructor() cst.TransientNode {
	return b.parseErrorConstructorExprAmbiguous(true)
}

func (b *ballerinaParser) parseErrorConstructorExpr(error cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_CONSTRUCTOR)
	return b.parseErrorConstructorExprInner(error, false)
}

func (b *ballerinaParser) parseErrorConstructorExprAmbiguous(isAmbiguous bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_CONSTRUCTOR)
	error := b.parseErrorKeyword()
	return b.parseErrorConstructorExprInner(error, isAmbiguous)
}

func (b *ballerinaParser) parseErrorConstructorExprInner(error cst.TransientNode, isAmbiguous bool) cst.TransientNode {
	typeReference := b.parseErrorTypeReference()
	openParen := b.parseArgListOpenParenthesis()
	functionArgs := b.parseArgsList()
	var errorArgs cst.TransientNode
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

func (b *ballerinaParser) parseErrorTypeReference() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		return cst.TransientNode{}
	default:
		if b.isPredeclaredIdentifier(nextToken.Kind()) {
			return b.parseTypeReference()
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_ERROR_CONSTRUCTOR_RHS)
		return b.parseErrorTypeReference()
	}
}

func (b *ballerinaParser) getErrorArgList(functionArgs cst.TransientNode) cst.TransientNode {
	argList, ok := functionArgs, functionArgs.Kind() == cst.LIST
	if !ok {
		b.internalError("expected *cst.TransientNode")
		return cst.TransientNode{}
	}
	if b.builder.ListLen(argList) == 0 {
		return argList
	}
	var errorArgList []cst.TransientNode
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
	var leadingComma cst.TransientNode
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

func (b *ballerinaParser) parseArgsList() cst.TransientNode {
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

func (b *ballerinaParser) parseArgList(firstArg cst.TransientNode) cst.TransientNode {
	var argsList []cst.TransientNode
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
				return cst.TransientNode{}
			}
			if b.builder.PositionalArgumentExpression(posArg).Kind() == cst.SIMPLE_NAME_REFERENCE {
				missingEqual := b.builder.MissingToken(cst.EQUAL_TOKEN)
				missingIdentifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
				nameRef := b.builder.CreateSimpleNameReferenceNode(missingIdentifier)
				expr := b.builder.PositionalArgumentExpression(posArg)
				simpleNameExpr, ok := expr, cst.TypeOf(expr.Kind()) == cst.TypeSimpleNameReferenceNode
				if !ok {
					b.internalError("parseArgList: expected STSimpleNameReferenceNode")
					return cst.TransientNode{}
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

func (b *ballerinaParser) parseArgEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_PAREN_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ARG_END)
		return b.parseArgEnd()
	}
}

func (b *ballerinaParser) parseArgument() cst.TransientNode {
	var arg cst.TransientNode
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

func (b *ballerinaParser) parseNamedOrPositionalArg() cst.TransientNode {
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

func (b *ballerinaParser) parseObjectTypeDescriptor(objectKeyword cst.TransientNode, objectTypeQualifiers cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_OBJECT_TYPE_DESCRIPTOR)
	openBrace := b.parseOpenBrace()
	objectMemberDescriptors := b.parseObjectMembers(common.PARSER_RULE_CONTEXT_OBJECT_TYPE_MEMBER)
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateObjectTypeDescriptorNode(objectTypeQualifiers, objectKeyword, openBrace,
		objectMemberDescriptors, closeBrace)
}

func (b *ballerinaParser) parseObjectConstructorExpression(annots cst.TransientNode, qualifiers []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseObjectConstructorTypeReference() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACE_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseObjectKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OBJECT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OBJECT_KEYWORD)
		return b.parseObjectKeyword()
	}
}

func (b *ballerinaParser) parseObjectMembers(context common.ParserRuleContext) cst.TransientNode {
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

func (b *ballerinaParser) parseObjectMember(context common.ParserRuleContext) cst.TransientNode {
	var metadata cst.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.EOF_TOKEN,
		cst.CLOSE_BRACE_TOKEN:
		return cst.TransientNode{}
	case cst.ASTERISK_TOKEN,
		cst.PUBLIC_KEYWORD,
		cst.PRIVATE_KEYWORD,
		cst.FINAL_KEYWORD,
		cst.REMOTE_KEYWORD,
		cst.FUNCTION_KEYWORD,
		cst.TRANSACTIONAL_KEYWORD,
		cst.ISOLATED_KEYWORD,
		cst.RESOURCE_KEYWORD:
		metadata = cst.TransientNode{}
	case cst.DOCUMENTATION_STRING,
		cst.AT_TOKEN:
		metadata = b.parseMetaData()
	case cst.RETURN_KEYWORD:
		b.addInvalidNodeToNextToken(b.consume(), &common.ERROR_INVALID_TOKEN)
		return b.parseObjectMember(context)
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			metadata = cst.TransientNode{}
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
			metadata = cst.TransientNode{}
			break
		}
		return b.parseObjectMember(context)
	}
	return b.parseObjectMemberWithoutMeta(metadata, context)
}

func (b *ballerinaParser) parseObjectMemberWithoutMeta(metadata cst.TransientNode, context common.ParserRuleContext) cst.TransientNode {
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

func (b *ballerinaParser) parseObjectMemberWithoutMetaInner(metadata cst.TransientNode, qualifiers []cst.TransientNode, recoveryCtx common.ParserRuleContext, isObjectTypeDesc bool) (cst.TransientNode, []cst.TransientNode) {
	qualifiers = b.parseObjectMemberQualifiers(qualifiers)
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.EOF_TOKEN,
		cst.CLOSE_BRACE_TOKEN:
		if (metadata.IsPresent()) || (len(qualifiers) > 0) {
			return b.createMissingSimpleObjectFieldInner(metadata, qualifiers, isObjectTypeDesc)
		}
		return cst.TransientNode{}, nil
	case cst.PUBLIC_KEYWORD,
		cst.PRIVATE_KEYWORD:
		b.reportInvalidQualifierList(qualifiers)
		var visibilityQualifier cst.TransientNode
		visibilityQualifier = b.consume()
		if isObjectTypeDesc && (visibilityQualifier.Kind() == cst.PRIVATE_KEYWORD) {
			b.addInvalidNodeToNextToken(visibilityQualifier,
				&common.ERROR_PRIVATE_QUALIFIER_IN_OBJECT_MEMBER_DESCRIPTOR)
			visibilityQualifier = cst.TransientNode{}
		}
		return b.parseObjectMethodOrField(metadata, visibilityQualifier, isObjectTypeDesc), qualifiers
	case cst.FUNCTION_KEYWORD:
		visibilityQualifier := cst.TransientNode{}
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
			return b.parseObjectField(metadata, cst.TransientNode{}, qualifiers, isObjectTypeDesc)
		}
		if b.isObjectMethodStart(b.getNextNextToken()) {
			b.addInvalidTokenToNextToken(b.errorHandler.ConsumeInvalidToken())
			return b.parseObjectMemberWithoutMetaInner(metadata, qualifiers, recoveryCtx, isObjectTypeDesc)
		}
		fallthrough
	default:
		if b.isTypeStartingToken(nextToken.Kind()) && (nextToken.Kind() != cst.IDENTIFIER_TOKEN) {
			return b.parseObjectField(metadata, cst.TransientNode{}, qualifiers, isObjectTypeDesc)
		}
		solution := b.recoverWithBlockContext(b.peek(), recoveryCtx)
		if solution.Action == actionKeep {
			return b.parseObjectField(metadata, cst.TransientNode{}, qualifiers, isObjectTypeDesc)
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

func (b *ballerinaParser) isObjectMethodStart(token cst.TransientNode) bool {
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

func (b *ballerinaParser) parseObjectMethodOrField(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, isObjectTypeDesc bool) cst.TransientNode {
	result, _ := b.parseObjectMethodOrFieldInner(metadata, visibilityQualifier, nil, isObjectTypeDesc)
	return result
}

func (b *ballerinaParser) parseObjectMethodOrFieldInner(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers []cst.TransientNode, isObjectTypeDesc bool) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) parseObjectField(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers []cst.TransientNode, isObjectTypeDesc bool) (cst.TransientNode, []cst.TransientNode) {
	objectFieldQualifiers, qualifiers := b.extractObjectFieldQualifiers(qualifiers, isObjectTypeDesc)
	objectFieldQualNodeList := b.builder.List(objectFieldQualifiers)
	ty := b.parseTypeDescriptorWithQualifier(qualifiers, common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER)
	fieldName := b.parseVariableName()
	return b.parseObjectFieldRhs(metadata, visibilityQualifier, objectFieldQualNodeList, ty, fieldName,
		isObjectTypeDesc), qualifiers
}

func (b *ballerinaParser) extractObjectFieldQualifiers(qualifiers []cst.TransientNode, isObjectTypeDesc bool) ([]cst.TransientNode, []cst.TransientNode) {
	var objectFieldQualifiers []cst.TransientNode
	if len(qualifiers) != 0 && (!isObjectTypeDesc) {
		firstQualifier := qualifiers[0]
		if firstQualifier.Kind() == cst.FINAL_KEYWORD {
			objectFieldQualifiers = append(objectFieldQualifiers, qualifiers[0])
			qualifiers = qualifiers[1:]
		}
	}
	return objectFieldQualifiers, qualifiers
}

func (b *ballerinaParser) parseObjectFieldRhs(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers cst.TransientNode, ty cst.TransientNode, fieldName cst.TransientNode, isObjectTypeDesc bool) cst.TransientNode {
	nextToken := b.peek()
	var equalsToken cst.TransientNode
	var expression cst.TransientNode
	var semicolonToken cst.TransientNode
	switch nextToken.Kind() {
	case cst.SEMICOLON_TOKEN:
		equalsToken = cst.TransientNode{}
		expression = cst.TransientNode{}
		semicolonToken = b.parseSemicolon()
	case cst.EQUAL_TOKEN:
		equalsToken = b.parseAssignOp()
		expression = b.parseExpression()
		semicolonToken = b.parseSemicolon()
		if isObjectTypeDesc {
			fieldName = b.builder.WithTrailingSkipped(fieldName, equalsToken,
				&common.ERROR_FIELD_INITIALIZATION_NOT_ALLOWED_IN_OBJECT_TYPE)
			fieldName = b.builder.WithTrailingSkipped(fieldName, expression, nil)
			equalsToken = cst.TransientNode{}
			expression = cst.TransientNode{}
		}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_OBJECT_FIELD_RHS)
		return b.parseObjectFieldRhs(metadata, visibilityQualifier, qualifiers, ty, fieldName,
			isObjectTypeDesc)
	}
	return b.builder.CreateObjectFieldNode(metadata, visibilityQualifier, qualifiers, ty, fieldName,
		equalsToken, expression, semicolonToken)
}

func (b *ballerinaParser) parseObjectMethodOrFuncTypeDesc(metadata cst.TransientNode, visibilityQualifier cst.TransientNode, qualifiers []cst.TransientNode, isObjectTypeDesc bool) cst.TransientNode {
	return b.parseFuncDefOrFuncTypeDesc(metadata, visibilityQualifier, qualifiers, true, isObjectTypeDesc)
}

func (b *ballerinaParser) parseRelativeResourcePath() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RELATIVE_RESOURCE_PATH)
	var pathElementList []cst.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.DOT_TOKEN {
		pathElementList = append(pathElementList, b.consume())
		b.endContext()
		return b.builder.List(pathElementList)
	}
	pathSegment := b.parseResourcePathSegment(true)
	pathElementList = append(pathElementList, pathSegment)
	var leadingSlash cst.TransientNode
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

func (b *ballerinaParser) createResourcePathNodeList(pathElementList []cst.TransientNode) cst.TransientNode {
	if len(pathElementList) == 0 {
		return b.builder.EmptyList()
	}
	var validatedList []cst.TransientNode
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

func (b *ballerinaParser) parseResourcePathSegment(isFirstSegment bool) cst.TransientNode {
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

func (b *ballerinaParser) parseResourcePathParameter() cst.TransientNode {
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

func (b *ballerinaParser) parseOptionalPathParamName() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return b.consume()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_PATH_PARAM_NAME)
		return b.parseOptionalPathParamName()
	}
}

func (b *ballerinaParser) parseOptionalEllipsis() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.consume()
	case cst.IDENTIFIER_TOKEN, cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_PATH_PARAM_ELLIPSIS)
		return b.parseOptionalEllipsis()
	}
}

func (b *ballerinaParser) parseRelativeResourcePathEnd() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN, cst.EOF_TOKEN:
		return cst.TransientNode{}
	case cst.SLASH_TOKEN:
		return b.consume()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RELATIVE_RESOURCE_PATH_END)
		return b.parseRelativeResourcePathEnd()
	}
}

func (b *ballerinaParser) parseIfElseBlock() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_IF_BLOCK)
	ifKeyword := b.parseIfKeyword()
	condition := b.parseExpression()
	ifBody := b.parseBlockNode()
	b.endContext()
	elseBody := b.parseElseBlock()
	return b.builder.CreateIfElseStatementNode(ifKeyword, condition, ifBody, elseBody)
}

func (b *ballerinaParser) parseIfKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IF_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IF_KEYWORD)
		return b.parseIfKeyword()
	}
}

func (b *ballerinaParser) parseElseKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ELSE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ELSE_KEYWORD)
		return b.parseElseKeyword()
	}
}

func (b *ballerinaParser) parseBlockNode() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
	openBrace := b.parseOpenBrace()
	stmts := b.parseStatements()
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateBlockStatementNode(openBrace, stmts, closeBrace)
}

func (b *ballerinaParser) parseElseBlock() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() != cst.ELSE_KEYWORD {
		return cst.TransientNode{}
	}
	elseKeyword := b.parseElseKeyword()
	elseBody := b.parseElseBody()
	return b.builder.CreateElseBlockNode(elseKeyword, elseBody)
}

func (b *ballerinaParser) parseElseBody() cst.TransientNode {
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

func (b *ballerinaParser) parseDoStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_DO_BLOCK)
	doKeyword := b.parseDoKeyword()
	doBody := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateDoStatementNode(doKeyword, doBody, onFailClause)
}

func (b *ballerinaParser) parseWhileStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_WHILE_BLOCK)
	whileKeyword := b.parseWhileKeyword()
	condition := b.parseExpression()
	whileBody := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateWhileStatementNode(whileKeyword, condition, whileBody, onFailClause)
}

func (b *ballerinaParser) parseWhileKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.WHILE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_WHILE_KEYWORD)
		return b.parseWhileKeyword()
	}
}

func (b *ballerinaParser) parsePanicStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_PANIC_STMT)
	panicKeyword := b.parsePanicKeyword()
	expression := b.parseExpression()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreatePanicStatementNode(panicKeyword, expression, semicolon)
}

func (b *ballerinaParser) parsePanicKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.PANIC_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_PANIC_KEYWORD)
		return b.parsePanicKeyword()
	}
}

func (b *ballerinaParser) parseCheckExpression(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	checkingKeyword := b.parseCheckingKeyword()
	expr := b.parseExpressionWithConditional(operatorPrecedenceExpressionAction, isRhsExpr, allowActions, isInConditionalExpr)
	if b.isAction(expr) {
		return b.builder.CreateCheckExpressionNode(cst.CHECK_ACTION, checkingKeyword, expr)
	} else {
		return b.builder.CreateCheckExpressionNode(cst.CHECK_EXPRESSION, checkingKeyword, expr)
	}
}

func (b *ballerinaParser) parseCheckingKeyword() cst.TransientNode {
	token := b.peek()
	if (token.Kind() == cst.CHECK_KEYWORD) || (token.Kind() == cst.CHECKPANIC_KEYWORD) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CHECKING_KEYWORD)
		return b.parseCheckingKeyword()
	}
}

func (b *ballerinaParser) parseContinueStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CONTINUE_STATEMENT)
	continueKeyword := b.parseContinueKeyword()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateContinueStatementNode(continueKeyword, semicolon)
}

func (b *ballerinaParser) parseContinueKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CONTINUE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CONTINUE_KEYWORD)
		return b.parseContinueKeyword()
	}
}

func (b *ballerinaParser) parseFailStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FAIL_STATEMENT)
	failKeyword := b.parseFailKeyword()
	expr := b.parseExpression()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateFailStatementNode(failKeyword, expr, semicolon)
}

func (b *ballerinaParser) parseFailKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FAIL_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FAIL_KEYWORD)
		return b.parseFailKeyword()
	}
}

func (b *ballerinaParser) parseReturnStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RETURN_STMT)
	returnKeyword := b.parseReturnKeyword()
	returnRhs := b.parseReturnStatementRhs(returnKeyword)
	b.endContext()
	return returnRhs
}

func (b *ballerinaParser) parseReturnKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RETURN_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RETURN_KEYWORD)
		return b.parseReturnKeyword()
	}
}

func (b *ballerinaParser) parseBreakStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BREAK_STATEMENT)
	breakKeyword := b.parseBreakKeyword()
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateBreakStatementNode(breakKeyword, semicolon)
}

func (b *ballerinaParser) parseBreakKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BREAK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BREAK_KEYWORD)
		return b.parseBreakKeyword()
	}
}

func (b *ballerinaParser) parseReturnStatementRhs(returnKeyword cst.TransientNode) cst.TransientNode {
	var expr cst.TransientNode
	token := b.peek()
	switch token.Kind() {
	case cst.SEMICOLON_TOKEN:
		expr = cst.TransientNode{}
	default:
		expr = b.parseActionOrExpression()
	}
	semicolon := b.parseSemicolon()
	return b.builder.CreateReturnStatementNode(returnKeyword, expr, semicolon)
}

func (b *ballerinaParser) parseMappingConstructorExpr() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR)
	openBrace := b.parseOpenBrace()
	fields := b.parseMappingConstructorFields()
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateMappingConstructorExpressionNode(openBrace, fields, closeBrace)
}

func (b *ballerinaParser) parseMappingConstructorFields() cst.TransientNode {
	nextToken := b.peek()
	if b.isEndOfMappingConstructor(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	var fields []cst.TransientNode
	field := b.parseMappingField(common.PARSER_RULE_CONTEXT_FIRST_MAPPING_FIELD)
	if field.IsPresent() {
		fields = append(fields, field)
	}
	return b.finishParseMappingConstructorFields(fields)
}

func (b *ballerinaParser) finishParseMappingConstructorFields(fields []cst.TransientNode) cst.TransientNode {
	var nextToken cst.TransientNode
	var mappingFieldEnd cst.TransientNode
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

func (b *ballerinaParser) parseMappingFieldEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseMappingField(fieldContext common.ParserRuleContext) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		readonlyKeyword := cst.TransientNode{}
		return b.parseSpecificFieldWithOptionalValue(readonlyKeyword)
	case cst.STRING_LITERAL_TOKEN:
		readonlyKeyword := cst.TransientNode{}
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
			return cst.TransientNode{}
		}
		fallthrough
	default:
		b.recoverWithBlockContext(nextToken, fieldContext)
		return b.parseMappingField(fieldContext)
	}
}

func (b *ballerinaParser) parseSpecificField(readonlyKeyword cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseQualifiedSpecificField(readonlyKeyword cst.TransientNode) cst.TransientNode {
	key := b.parseStringLiteral()
	colon := b.parseColon()
	valueExpr := b.parseExpression()
	return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
}

func (b *ballerinaParser) parseSpecificFieldWithOptionalValue(readonlyKeyword cst.TransientNode) cst.TransientNode {
	key := b.parseIdentifier(common.PARSER_RULE_CONTEXT_MAPPING_FIELD_NAME)
	return b.parseSpecificFieldRhs(readonlyKeyword, key)
}

func (b *ballerinaParser) parseSpecificFieldRhs(readonlyKeyword cst.TransientNode, key cst.TransientNode) cst.TransientNode {
	var colon cst.TransientNode
	var valueExpr cst.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COLON_TOKEN:
		colon = b.parseColon()
		valueExpr = b.parseExpression()
	case cst.COMMA_TOKEN:
		colon = cst.TransientNode{}
		valueExpr = cst.TransientNode{}
	default:
		if b.isEndOfMappingConstructor(nextToken.Kind()) {
			colon = cst.TransientNode{}
			valueExpr = cst.TransientNode{}
			break
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_SPECIFIC_FIELD_RHS)
		return b.parseSpecificFieldRhs(readonlyKeyword, key)
	}
	return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
}

func (b *ballerinaParser) parseStringLiteral() cst.TransientNode {
	token := b.peek()
	var stringLiteral cst.TransientNode
	if token.Kind() == cst.STRING_LITERAL_TOKEN {
		stringLiteral = b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_STRING_LITERAL_TOKEN)
		return b.parseStringLiteral()
	}
	return b.parseBasicLiteralInner(stringLiteral)
}

func (b *ballerinaParser) parseColon() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COLON_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COLON)
		return b.parseColon()
	}
}

func (b *ballerinaParser) parseReadonlyKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.READONLY_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_READONLY_KEYWORD)
		return b.parseReadonlyKeyword()
	}
}

func (b *ballerinaParser) parseComputedField() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COMPUTED_FIELD_NAME)
	openBracket := b.parseOpenBracket()
	fieldNameExpr := b.parseExpression()
	closeBracket := b.parseCloseBracket()
	b.endContext()
	colon := b.parseColon()
	valueExpr := b.parseExpression()
	return b.builder.CreateComputedNameFieldNode(openBracket, fieldNameExpr, closeBracket, colon, valueExpr)
}

func (b *ballerinaParser) parseOpenBracket() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPEN_BRACKET_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OPEN_BRACKET)
		return b.parseOpenBracket()
	}
}

func (b *ballerinaParser) parseCompoundAssignmentStmtRhs(lvExpr cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseCompoundBinaryOperator() cst.TransientNode {
	token := b.peek()
	if b.isCompoundAssignment(token.Kind()) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COMPOUND_BINARY_OPERATOR)
		return b.parseCompoundBinaryOperator()
	}
}

func (b *ballerinaParser) parseServiceDeclOrVarDecl(metadata cst.TransientNode, publicQualifier cst.TransientNode, qualifiers []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) finishParseServiceDeclOrVarDecl(metadata cst.TransientNode, publicQualifier cst.TransientNode, serviceDeclQualList []cst.TransientNode, serviceKeyword cst.TransientNode, typeDesc cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) extractServiceDeclQualifiers(qualifierList []cst.TransientNode) ([]cst.TransientNode, []cst.TransientNode) {
	var validatedList []cst.TransientNode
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

func (b *ballerinaParser) extractServiceKeyword(qualifierList []cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	if len(qualifierList) == 0 {
		b.internalError("assertion failed")
		return cst.TransientNode{}, nil
	}
	serviceKeyword := qualifierList[0]
	qualifierList = qualifierList[1:]
	if serviceKeyword.Kind() != cst.SERVICE_KEYWORD {
		b.internalError("assertion failed")
		return cst.TransientNode{}, nil
	}
	return serviceKeyword, qualifierList
}

func (b *ballerinaParser) parseServiceDecl(metadata cst.TransientNode, publicQualifier cst.TransientNode, qualList []cst.TransientNode, serviceKeyword cst.TransientNode, serviceType cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseServiceDeclTypeDescriptor(qualifiers []cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN,
		cst.ON_KEYWORD,
		cst.STRING_LITERAL_TOKEN:
		b.reportInvalidQualifierList(qualifiers)
		return cst.TransientNode{}
	default:
		if b.isTypeStartingToken(nextToken.Kind()) {
			return b.parseTypeDescriptorWithQualifier(qualifiers, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_SERVICE)
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_SERVICE_DECL_TYPE)
		return b.parseServiceDeclTypeDescriptor(qualifiers)
	}
}

func (b *ballerinaParser) parseOptionalAbsolutePathOrStringLiteral() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN:
		return b.parseAbsoluteResourcePath()
	case cst.STRING_LITERAL_TOKEN:
		stringLiteralToken := b.consume()
		stringLiteralNode := b.parseBasicLiteralInner(stringLiteralToken)
		return b.builder.List([]cst.TransientNode{stringLiteralNode})
	case cst.ON_KEYWORD:
		return b.builder.EmptyList()
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_ABSOLUTE_PATH)
		return b.parseOptionalAbsolutePathOrStringLiteral()
	}
}

func (b *ballerinaParser) parseAbsoluteResourcePath() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ABSOLUTE_RESOURCE_PATH)
	identifierList := b.builder.Scratch()
	nextToken := b.peek()
	var leadingSlash cst.TransientNode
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

func (b *ballerinaParser) parseAbsoluteResourcePathEnd(isInitialSlash bool) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ON_KEYWORD, cst.EOF_TOKEN:
		return cst.TransientNode{}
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
func (b *ballerinaParser) parseServiceKeyword() cst.TransientNode {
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

func (b *ballerinaParser) parseOnKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ON_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ON_KEYWORD)
		return b.parseOnKeyword()
	}
}

func (b *ballerinaParser) parseListeners() cst.TransientNode {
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

func (b *ballerinaParser) parseListenersMemberEnd() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.OPEN_BRACE_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseListenerDeclaration(metadata cst.TransientNode, qualifier cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseListenerKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LISTENER_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LISTENER_KEYWORD)
		return b.parseListenerKeyword()
	}
}

func (b *ballerinaParser) parseConstantDeclaration(metadata cst.TransientNode, qualifier cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CONSTANT_DECL)
	constKeyword := b.parseConstantKeyword()
	return b.parseConstDecl(metadata, qualifier, constKeyword)
}

func (b *ballerinaParser) parseConstDecl(metadata cst.TransientNode, qualifier cst.TransientNode, constKeyword cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseConstantOrListenerDeclWithOptionalType(metadata cst.TransientNode, qualifier cst.TransientNode, constKeyword cst.TransientNode, isListener bool) cst.TransientNode {
	varNameOrTypeName := b.parseStatementStartIdentifier()
	return b.parseConstantOrListenerDeclRhs(metadata, qualifier, constKeyword, varNameOrTypeName, isListener)
}

func (b *ballerinaParser) parseConstantOrListenerDeclRhs(metadata cst.TransientNode, qualifier cst.TransientNode, keyword cst.TransientNode, typeOrVarName cst.TransientNode, isListener bool) cst.TransientNode {
	if typeOrVarName.Kind() == cst.QUALIFIED_NAME_REFERENCE {
		ty := typeOrVarName
		variableName := b.parseVariableName()
		return b.parseListenerOrConstRhs(metadata, qualifier, keyword, isListener, ty, variableName)
	}
	var ty cst.TransientNode
	var variableName cst.TransientNode
	switch b.peek().Kind() {
	case cst.IDENTIFIER_TOKEN:
		ty = typeOrVarName
		variableName = b.parseVariableName()
	case cst.EQUAL_TOKEN:
		simpleNameNode, ok := typeOrVarName, cst.TypeOf(typeOrVarName.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("parseConstantOrListenerDeclRhs: expected STSimpleNameReferenceNode")
			return cst.TransientNode{}
		}
		variableName = b.builder.SimpleNameReferenceName(simpleNameNode)
		ty = cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_CONST_DECL_RHS)
		return b.parseConstantOrListenerDeclRhs(metadata, qualifier, keyword, typeOrVarName, isListener)
	}
	return b.parseListenerOrConstRhs(metadata, qualifier, keyword, isListener, ty, variableName)
}

func (b *ballerinaParser) parseListenerOrConstRhs(metadata cst.TransientNode, qualifier cst.TransientNode, keyword cst.TransientNode, isListener bool, ty cst.TransientNode, variableName cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseConstantKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CONST_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CONST_KEYWORD)
		return b.parseConstantKeyword()
	}
}

func (b *ballerinaParser) parseTypeofExpression(isRhsExpr bool, isInConditionalExpr bool) cst.TransientNode {
	typeofKeyword := b.parseTypeofKeyword()
	expr := b.parseExpressionWithConditional(operatorPrecedenceUnary, isRhsExpr, false, isInConditionalExpr)
	return b.builder.CreateTypeofExpressionNode(typeofKeyword, expr)
}

func (b *ballerinaParser) parseTypeofKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TYPEOF_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TYPEOF_KEYWORD)
		return b.parseTypeofKeyword()
	}
}

func (b *ballerinaParser) parseOptionalTypeDescriptor(typeDescriptorNode cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_OPTIONAL_TYPE_DESCRIPTOR)
	questionMarkToken := b.parseQuestionMark()
	b.endContext()
	return b.createOptionalTypeDesc(typeDescriptorNode, questionMarkToken)
}

func (b *ballerinaParser) createOptionalTypeDesc(typeDescNode cst.TransientNode, questionMarkToken cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseUnaryExpression(isRhsExpr bool, isInConditionalExpr bool) cst.TransientNode {
	unaryOperator := b.parseUnaryOperator()
	expr := b.parseExpressionWithConditional(operatorPrecedenceUnary, isRhsExpr, false, isInConditionalExpr)
	return b.builder.CreateUnaryExpressionNode(unaryOperator, expr)
}

func (b *ballerinaParser) parseUnaryOperator() cst.TransientNode {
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

func (b *ballerinaParser) parseArrayTypeDescriptor(memberTypeDesc cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ARRAY_TYPE_DESCRIPTOR)
	openBracketToken := b.parseOpenBracket()
	arrayLengthNode := b.parseArrayLength()
	closeBracketToken := b.parseCloseBracket()
	b.endContext()
	return b.createArrayTypeDesc(memberTypeDesc, openBracketToken, arrayLengthNode, closeBracketToken)
}

func (b *ballerinaParser) createArrayTypeDesc(memberTypeDesc cst.TransientNode, openBracketToken cst.TransientNode, arrayLengthNode cst.TransientNode, closeBracketToken cst.TransientNode) cst.TransientNode {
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
			arrayLengthNode = cst.TransientNode{}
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

func (b *ballerinaParser) parseArrayLength() cst.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN,
		cst.HEX_INTEGER_LITERAL_TOKEN,
		cst.ASTERISK_TOKEN:
		return b.parseBasicLiteral()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
	case cst.IDENTIFIER_TOKEN:
		return b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_ARRAY_LENGTH)
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ARRAY_LENGTH)
		return b.parseArrayLength()
	}
}

func (b *ballerinaParser) parseOptionalAnnotations() cst.TransientNode {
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

func (b *ballerinaParser) parseAnnotations() cst.TransientNode {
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

func (b *ballerinaParser) parseAnnotation() cst.TransientNode {
	atToken := b.parseAtToken()
	var annotReference cst.TransientNode
	if b.isPredeclaredIdentifier(b.peek().Kind()) {
		annotReference = b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_ANNOT_REFERENCE)
	} else {
		atToken = b.builder.AddDiagnostic(atToken, &common.ERROR_MISSING_ANNOTATION_NAME)
		annotReference = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		annotReference = b.builder.CreateSimpleNameReferenceNode(annotReference)
	}
	var annotValue cst.TransientNode
	if b.peek().Kind() == cst.OPEN_BRACE_TOKEN {
		annotValue = b.parseMappingConstructorExpr()
	} else {
		annotValue = cst.TransientNode{}
	}
	return b.builder.CreateAnnotationNode(atToken, annotReference, annotValue)
}

func (b *ballerinaParser) parseAtToken() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.AT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_AT)
		return b.parseAtToken()
	}
}

func (b *ballerinaParser) parseMetaData() cst.TransientNode {
	var docString cst.TransientNode
	var annotations cst.TransientNode
	switch b.peek().Kind() {
	case cst.DOCUMENTATION_STRING:
		docString = b.parseMarkdownDocumentation()
		annotations = b.parseOptionalAnnotations()
	case cst.AT_TOKEN:
		docString = cst.TransientNode{}
		annotations = b.parseOptionalAnnotations()
	default:
		return cst.TransientNode{}
	}
	return b.createMetadata(docString, annotations)
}

func (b *ballerinaParser) createMetadata(docString cst.TransientNode, annotations cst.TransientNode) cst.TransientNode {
	if (!annotations.IsPresent()) && (!docString.IsPresent()) {
		return cst.TransientNode{}
	} else {
		return b.builder.CreateMetadataNode(docString, annotations)
	}
}

func (b *ballerinaParser) parseTypeTestExpression(lhsExpr cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
	isOrNotIsKeyword := b.parseIsOrNotIsKeyword()
	typeDescriptor := b.parseTypeDescriptorInExpression(isInConditionalExpr)
	return b.builder.CreateTypeTestExpressionNode(lhsExpr, isOrNotIsKeyword, typeDescriptor)
}

func (b *ballerinaParser) parseIsOrNotIsKeyword() cst.TransientNode {
	token := b.peek()
	if (token.Kind() == cst.IS_KEYWORD) || (token.Kind() == cst.NOT_IS_KEYWORD) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IS_KEYWORD)
		return b.parseIsOrNotIsKeyword()
	}
}

func (b *ballerinaParser) parseLocalTypeDefinitionStatement(annots cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LOCAL_TYPE_DEFINITION_STMT)
	typeKeyword := b.parseTypeKeyword()
	typeName := b.parseTypeName()
	typeDescriptor := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_DEF)
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateLocalTypeDefinitionStatementNode(annots, typeKeyword, typeName, typeDescriptor,
		semicolon)
}

func (b *ballerinaParser) parseExpressionStatement(annots cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
	expression := b.parseActionOrExpressionInLhs(annots)
	return b.getExpressionAsStatement(expression)
}

func (b *ballerinaParser) parseStatementStartWithExpr(annots cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	expr := b.parseActionOrExpressionInLhs(annots)
	return b.parseStatementStartWithExprRhs(expr)
}

func (b *ballerinaParser) parseStatementStartWithExprRhs(expression cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) isPossibleExpressionStatement(expression cst.TransientNode) bool {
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

func (b *ballerinaParser) getExpressionAsStatement(expression cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseArrayTypeDescriptorNode(indexedExpr cst.TransientNode) cst.TransientNode {
	memberTypeDesc := b.getTypeDescFromExpr(b.builder.IndexedExpressionContainerExpression(indexedExpr))
	lengthExprs, ok := b.builder.IndexedExpressionKeyExpression(indexedExpr), b.builder.IndexedExpressionKeyExpression(indexedExpr).Kind() == cst.LIST
	if !ok {
		b.internalError("expected cst.TransientNode")
		return cst.TransientNode{}
	}
	if b.builder.ListLen(lengthExprs) == 0 {
		return b.createArrayTypeDesc(memberTypeDesc, b.builder.IndexedExpressionOpenBracket(indexedExpr), cst.TransientNode{},
			b.builder.IndexedExpressionCloseBracket(indexedExpr))
	}
	lengthExpr := b.builder.ListAt(lengthExprs, 0)
	switch lengthExpr.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		nameRef := lengthExpr
		if b.builder.SimpleNameReferenceName(nameRef).IsMissing() {
			return b.createArrayTypeDesc(memberTypeDesc, b.builder.IndexedExpressionOpenBracket(indexedExpr), cst.TransientNode{},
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
			return cst.TransientNode{}
		}
		indexedExpr = newIndexedExpr
		lengthExpr = cst.TransientNode{}
	}
	return b.createArrayTypeDesc(memberTypeDesc, b.builder.IndexedExpressionOpenBracket(indexedExpr), lengthExpr, b.builder.IndexedExpressionCloseBracket(indexedExpr))
}

func (b *ballerinaParser) parseCallStatement(expression cst.TransientNode) cst.TransientNode {
	return b.parseCallStatementOrCheckStatement(expression)
}

func (b *ballerinaParser) parseCheckStatement(expression cst.TransientNode) cst.TransientNode {
	return b.parseCallStatementOrCheckStatement(expression)
}

func (b *ballerinaParser) parseCallStatementOrCheckStatement(expression cst.TransientNode) cst.TransientNode {
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateExpressionStatementNode(cst.CALL_STATEMENT, expression, semicolon)
}

func (b *ballerinaParser) parseActionStatement(action cst.TransientNode) cst.TransientNode {
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateExpressionStatementNode(cst.ACTION_STATEMENT, action, semicolon)
}

func (b *ballerinaParser) parseClientResourceAccessAction(expression cst.TransientNode, rightArrow cst.TransientNode, slashToken cst.TransientNode, isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CLIENT_RESOURCE_ACCESS_ACTION)
	resourceAccessPath := b.parseOptionalResourceAccessPath(isRhsExpr, isInMatchGuard)
	resourceAccessMethodDot := b.parseOptionalResourceAccessMethodDot(isRhsExpr, isInMatchGuard)
	resourceAccessMethodName := cst.TransientNode{}
	if resourceAccessMethodDot.IsPresent() {
		resourceAccessMethodName = b.builder.CreateSimpleNameReferenceNode(b.parseFunctionName())
	}
	resourceMethodCallArgList := b.parseOptionalResourceAccessActionArgList(isRhsExpr, isInMatchGuard)
	b.endContext()
	return b.builder.CreateClientResourceAccessActionNode(expression, rightArrow, slashToken,
		resourceAccessPath, resourceAccessMethodDot, resourceAccessMethodName, resourceMethodCallArgList)
}

func (b *ballerinaParser) parseOptionalResourceAccessPath(isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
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

func (b *ballerinaParser) parseOptionalResourceAccessMethodDot(isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
	dotToken := cst.TransientNode{}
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

func (b *ballerinaParser) parseOptionalResourceAccessActionArgList(isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
	argList := cst.TransientNode{}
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

func (b *ballerinaParser) parseResourceAccessPath(isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
	var pathSegmentList []cst.TransientNode
	pathSegment := b.parseResourceAccessSegment()
	pathSegmentList = append(pathSegmentList, pathSegment)
	var leadingSlash cst.TransientNode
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

func (b *ballerinaParser) parseResourceAccessSegment() cst.TransientNode {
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

func (b *ballerinaParser) parseComputedOrResourceAccessRestSegment(openBracket cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseResourceAccessSegmentRhs(isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SLASH_TOKEN:
		return b.consume()
	default:
		if b.isEndOfResourceAccessPathSegments(nextToken, isRhsExpr, isInMatchGuard) {
			return cst.TransientNode{}
		}
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RESOURCE_ACCESS_SEGMENT_RHS)
		return b.parseResourceAccessSegmentRhs(isRhsExpr, isInMatchGuard)
	}
}

func (b *ballerinaParser) isEndOfResourceAccessPathSegments(nextToken cst.TransientNode, isRhsExpr bool, isInMatchGuard bool) bool {
	switch nextToken.Kind() {
	case cst.DOT_TOKEN, cst.OPEN_PAREN_TOKEN:
		return true
	default:
		return b.isEndOfActionOrExpression(nextToken, isRhsExpr, isInMatchGuard)
	}
}

func (b *ballerinaParser) parseRemoteMethodCallOrClientResourceAccessOrAsyncSendAction(expression cst.TransientNode, isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
	rightArrow := b.parseRightArrow()
	return b.parseClientResourceAccessOrAsyncSendActionRhs(expression, rightArrow, isRhsExpr, isInMatchGuard)
}

func (b *ballerinaParser) parseClientResourceAccessOrAsyncSendActionRhs(expression cst.TransientNode, rightArrow cst.TransientNode, isRhsExpr bool, isInMatchGuard bool) cst.TransientNode {
	var name cst.TransientNode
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

func (b *ballerinaParser) parseRemoteCallOrAsyncSendEnd(expression cst.TransientNode, rightArrow cst.TransientNode, name cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseAsyncSendAction(expression cst.TransientNode, rightArrow cst.TransientNode, peerWorker cst.TransientNode) cst.TransientNode {
	return b.builder.CreateAsyncSendActionNode(expression, rightArrow, peerWorker)
}

func (b *ballerinaParser) parseRemoteMethodCallAction(expression cst.TransientNode, rightArrow cst.TransientNode, name cst.TransientNode) cst.TransientNode {
	openParenToken := b.parseArgListOpenParenthesis()
	arguments := b.parseArgsList()
	closeParenToken := b.parseArgListCloseParenthesis()
	return b.builder.CreateRemoteMethodCallActionNode(expression, rightArrow, name, openParenToken, arguments,
		closeParenToken)
}

func (b *ballerinaParser) parseRightArrow() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.RIGHT_ARROW_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_RIGHT_ARROW)
		return b.parseRightArrow()
	}
}

func (b *ballerinaParser) parseMapTypeDescriptor(mapKeyword cst.TransientNode) cst.TransientNode {
	typeParameter := b.parseTypeParameter()
	return b.builder.CreateMapTypeDescriptorNode(mapKeyword, typeParameter)
}

func (b *ballerinaParser) parseParameterizedTypeDescriptor(keywordToken cst.TransientNode) cst.TransientNode {
	var typeParamNode cst.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.LT_TOKEN {
		typeParamNode = b.parseTypeParameter()
	} else {
		typeParamNode = cst.TransientNode{}
	}
	parameterizedTypeDescKind := b.getParameterizedTypeDescKind(keywordToken)
	return b.builder.CreateParameterizedTypeDescriptorNode(parameterizedTypeDescKind, keywordToken,
		typeParamNode)
}

func (b *ballerinaParser) getParameterizedTypeDescKind(keywordToken cst.TransientNode) cst.SyntaxKind {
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

func (b *ballerinaParser) parseGTToken() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.GT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_GT)
		return b.parseGTToken()
	}
}

func (b *ballerinaParser) parseLTToken() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_LT)
		return b.parseLTToken()
	}
}

func (b *ballerinaParser) parseNilLiteral() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_NIL_LITERAL)
	openParenthesisToken := b.parseOpenParenthesis()
	closeParenthesisToken := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateNilLiteralNode(openParenthesisToken, closeParenthesisToken)
}

func (b *ballerinaParser) parseAnnotationDeclaration(metadata cst.TransientNode, qualifier cst.TransientNode, constKeyword cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOTATION_DECL)
	annotationKeyword := b.parseAnnotationKeyword()
	annotDecl := b.parseAnnotationDeclFromType(metadata, qualifier, constKeyword, annotationKeyword)
	b.endContext()
	return annotDecl
}

func (b *ballerinaParser) parseAnnotationKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ANNOTATION_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ANNOTATION_KEYWORD)
		return b.parseAnnotationKeyword()
	}
}

func (b *ballerinaParser) parseAnnotationDeclFromType(metadata cst.TransientNode, qualifier cst.TransientNode, constKeyword cst.TransientNode, annotationKeyword cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseAnnotationTag() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANNOTATION_TAG)
		return b.parseAnnotationTag()
	}
}

func (b *ballerinaParser) parseAnnotationDeclWithOptionalType(metadata cst.TransientNode, qualifier cst.TransientNode, constKeyword cst.TransientNode, annotationKeyword cst.TransientNode) cst.TransientNode {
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
		return cst.TransientNode{}
	}
	annotTag := b.builder.SimpleNameReferenceName(simplenameNode)
	return b.parseAnnotationDeclRhs(metadata, qualifier, constKeyword, annotationKeyword, annotTag)
}

func (b *ballerinaParser) parseAnnotationDeclRhs(metadata cst.TransientNode, qualifier cst.TransientNode, constKeyword cst.TransientNode, annotationKeyword cst.TransientNode, typeDescOrAnnotTag cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	var typeDesc cst.TransientNode
	var annotTag cst.TransientNode
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		typeDesc = typeDescOrAnnotTag
		annotTag = b.parseAnnotationTag()
	case cst.SEMICOLON_TOKEN,
		cst.ON_KEYWORD:
		typeDesc = cst.TransientNode{}
		annotTag = typeDescOrAnnotTag
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ANNOT_DECL_RHS)
		return b.parseAnnotationDeclRhs(metadata, qualifier, constKeyword, annotationKeyword, typeDescOrAnnotTag)
	}
	return b.parseAnnotationDeclAttachPoints(metadata, qualifier, constKeyword, annotationKeyword, typeDesc,
		annotTag)
}

func (b *ballerinaParser) parseAnnotationDeclAttachPoints(metadata cst.TransientNode, qualifier cst.TransientNode, constKeyword cst.TransientNode, annotationKeyword cst.TransientNode, typeDesc cst.TransientNode, annotTag cst.TransientNode) cst.TransientNode {
	var onKeyword cst.TransientNode
	var attachPoints cst.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.SEMICOLON_TOKEN:
		onKeyword = cst.TransientNode{}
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

func (b *ballerinaParser) parseAnnotationAttachPoints() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ANNOT_ATTACH_POINTS_LIST)
	var attachPoints []cst.TransientNode
	nextToken := b.peek()
	if b.isEndAnnotAttachPointList(nextToken.Kind()) {
		b.endContext()
		return b.builder.EmptyList()
	}
	attachPoint := b.parseAnnotationAttachPoint()
	attachPoints = append(attachPoints, attachPoint)
	nextToken = b.peek()
	var leadingComma cst.TransientNode
	for !b.isEndAnnotAttachPointList(nextToken.Kind()) {
		leadingComma = b.parseAttachPointEnd()
		if !leadingComma.IsPresent() {
			break
		}
		attachPoints = append(attachPoints, leadingComma)
		attachPoint = b.parseAnnotationAttachPoint()
		if !attachPoint.IsPresent() {
			missingAttachPointIdent := b.builder.MissingToken(cst.TYPE_KEYWORD)
			identList := b.builder.List([]cst.TransientNode{missingAttachPointIdent})
			attachPoint = b.builder.CreateAnnotationAttachPointNode(cst.TransientNode{}, identList)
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

func (b *ballerinaParser) parseAttachPointEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.SEMICOLON_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseAnnotationAttachPoint() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.EOF_TOKEN:
		return cst.TransientNode{}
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
		sourceKeyword := cst.TransientNode{}
		firstIdent := b.consume()
		return b.parseDualAttachPointIdent(sourceKeyword, firstIdent)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ATTACH_POINT)
		return b.parseAnnotationAttachPoint()
	}
}

func (b *ballerinaParser) parseSourceKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SOURCE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SOURCE_KEYWORD)
		return b.parseSourceKeyword()
	}
}

func (b *ballerinaParser) parseAttachPointIdent(sourceKeyword cst.TransientNode) cst.TransientNode {
	switch b.peek().Kind() {
	case cst.ANNOTATION_KEYWORD,
		cst.EXTERNAL_KEYWORD,
		cst.VAR_KEYWORD,
		cst.CONST_KEYWORD,
		cst.LISTENER_KEYWORD,
		cst.WORKER_KEYWORD:
		firstIdent := b.consume()
		identList := b.builder.List([]cst.TransientNode{firstIdent})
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

func (b *ballerinaParser) parseDualAttachPointIdent(sourceKeyword cst.TransientNode, firstIdent cst.TransientNode) cst.TransientNode {
	var secondIdent cst.TransientNode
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
		identList := b.builder.List([]cst.TransientNode{firstIdent})
		return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
	}
	identList := b.builder.List([]cst.TransientNode{firstIdent, secondIdent})
	return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
}

func (b *ballerinaParser) parseRemoteIdent() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.REMOTE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_REMOTE_IDENT)
		return b.parseRemoteIdent()
	}
}

func (b *ballerinaParser) parseServiceAttachPoint(sourceKeyword cst.TransientNode, firstIdent cst.TransientNode) cst.TransientNode {
	var identList cst.TransientNode
	token := b.peek()
	switch token.Kind() {
	case cst.REMOTE_KEYWORD:
		secondIdent := b.parseRemoteIdent()
		thirdIdent := b.parseFunctionIdent()
		identList = b.builder.List([]cst.TransientNode{firstIdent, secondIdent, thirdIdent})
		return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
	case cst.COMMA_TOKEN,
		cst.SEMICOLON_TOKEN:
		identList = b.builder.List([]cst.TransientNode{firstIdent})
		return b.builder.CreateAnnotationAttachPointNode(sourceKeyword, identList)
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SERVICE_IDENT_RHS)
		return b.parseServiceAttachPoint(sourceKeyword, firstIdent)
	}
}

func (b *ballerinaParser) parseIdentAfterObjectIdent() cst.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.FUNCTION_KEYWORD, cst.FIELD_KEYWORD:
		return b.consume()
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IDENT_AFTER_OBJECT_IDENT)
		return b.parseIdentAfterObjectIdent()
	}
}

func (b *ballerinaParser) parseFunctionIdent() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FUNCTION_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FUNCTION_IDENT)
		return b.parseFunctionIdent()
	}
}

func (b *ballerinaParser) parseFieldIdent() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FIELD_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FIELD_IDENT)
		return b.parseFieldIdent()
	}
}

func (b *ballerinaParser) parseXMLNamespaceDeclaration(isModuleVar bool) cst.TransientNode {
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

func (b *ballerinaParser) parseXMLNSKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.XMLNS_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_XMLNS_KEYWORD)
		return b.parseXMLNSKeyword()
	}
}

func (b *ballerinaParser) isValidXMLNameSpaceURI(expr cst.TransientNode) bool {
	switch expr.Kind() {
	case cst.STRING_LITERAL, cst.QUALIFIED_NAME_REFERENCE, cst.SIMPLE_NAME_REFERENCE:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseSimpleConstExpr() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_CONSTANT_EXPRESSION)
	expr := b.parseSimpleConstExprInternal()
	b.endContext()
	return expr
}

func (b *ballerinaParser) parseSimpleConstExprInternal() cst.TransientNode {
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

func (b *ballerinaParser) parseXMLDeclRhs(xmlnsKeyword cst.TransientNode, namespaceUri cst.TransientNode, isModuleVar bool) cst.TransientNode {
	asKeyword := cst.TransientNode{}
	namespacePrefix := cst.TransientNode{}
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

func (b *ballerinaParser) parseNamespacePrefix() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_NAMESPACE_PREFIX)
		return b.parseNamespacePrefix()
	}
}

func (b *ballerinaParser) parseNamedWorkerDeclaration(annots cst.TransientNode, qualifiers []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) getTransactionalKeyword(qualifierList []cst.TransientNode) cst.TransientNode {
	var validatedList []cst.TransientNode
	i := 0
	for ; i < len(qualifierList); i++ {
		qualifier := qualifierList[i]
		nextIndex := (i + 1)
		if b.isSyntaxKindInList(validatedList, qualifier.Kind()) {
			if !qualifier.IsToken() {
				b.internalError("expected STToken")
				return cst.TransientNode{}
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
	var transactionalKeyword cst.TransientNode
	if len(validatedList) == 0 {
		transactionalKeyword = cst.TransientNode{}
	} else {
		transactionalKeyword = validatedList[0]
	}
	return transactionalKeyword
}

func (b *ballerinaParser) parseReturnTypeDescriptor() cst.TransientNode {
	token := b.peek()
	if token.Kind() != cst.RETURNS_KEYWORD {
		return cst.TransientNode{}
	}
	returnsKeyword := b.consume()
	annot := b.parseOptionalAnnotations()
	ty := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_RETURN_TYPE_DESC)
	return b.builder.CreateReturnTypeDescriptorNode(returnsKeyword, annot, ty)
}

func (b *ballerinaParser) parseWorkerKeyword() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.WORKER_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WORKER_KEYWORD)
		return b.parseWorkerKeyword()
	}
}

func (b *ballerinaParser) parseWorkerName() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.IDENTIFIER_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WORKER_NAME)
		return b.parseWorkerName()
	}
}

func (b *ballerinaParser) parseLockStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LOCK_STMT)
	lockKeyword := b.parseLockKeyword()
	blockStatement := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateLockStatementNode(lockKeyword, blockStatement, onFailClause)
}

func (b *ballerinaParser) parseLockKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LOCK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LOCK_KEYWORD)
		return b.parseLockKeyword()
	}
}

func (b *ballerinaParser) parseUnionTypeDescriptor(leftTypeDesc cst.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool) cst.TransientNode {
	pipeToken := b.consume()
	rightTypeDesc := b.parseTypeDescriptorInner(nil, context, isTypedBindingPattern, false,
		typePrecedenceUnion)
	return b.mergeTypesWithUnion(leftTypeDesc, pipeToken, rightTypeDesc)
}

func (b *ballerinaParser) createUnionTypeDesc(leftTypeDesc cst.TransientNode, pipeToken cst.TransientNode, rightTypeDesc cst.TransientNode) cst.TransientNode {
	leftTypeDesc = b.validateForUsageOfVar(leftTypeDesc)
	rightTypeDesc = b.validateForUsageOfVar(rightTypeDesc)
	return b.builder.CreateUnionTypeDescriptorNode(leftTypeDesc, pipeToken, rightTypeDesc)
}

func (b *ballerinaParser) parsePipeToken() cst.TransientNode {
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

func (b *ballerinaParser) parseForkKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FORK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FORK_KEYWORD)
		return b.parseForkKeyword()
	}
}

func (b *ballerinaParser) parseForkStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FORK_STMT)
	forkKeyword := b.parseForkKeyword()
	openBrace := b.parseOpenBrace()
	var workers []cst.TransientNode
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

func (b *ballerinaParser) parseTrapExpression(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	trapKeyword := b.parseTrapKeyword()
	expr := b.parseExpressionWithConditional(operatorPrecedenceTrap, isRhsExpr, allowActions, isInConditionalExpr)
	if b.isAction(expr) {
		return b.builder.CreateTrapExpressionNode(cst.TRAP_ACTION, trapKeyword, expr)
	}
	return b.builder.CreateTrapExpressionNode(cst.TRAP_EXPRESSION, trapKeyword, expr)
}

func (b *ballerinaParser) parseTrapKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TRAP_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TRAP_KEYWORD)
		return b.parseTrapKeyword()
	}
}

func (b *ballerinaParser) parseListConstructorExpr() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LIST_CONSTRUCTOR)
	openBracket := b.parseOpenBracket()
	listMembers := b.parseListMembers()
	closeBracket := b.parseCloseBracket()
	b.endContext()
	return b.builder.CreateListConstructorExpressionNode(openBracket, listMembers, closeBracket)
}

func (b *ballerinaParser) parseListMembers() cst.TransientNode {
	return b.parseSeparatedFieldList(b.isEndOfListConstructor, b.parseListMember, b.parseListConstructorMemberEnd)
}

func (b *ballerinaParser) parseListMembersInner(listMembers []cst.TransientNode) cst.TransientNode {
	var listConstructorMemberEnd cst.TransientNode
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

func (b *ballerinaParser) parseListMember() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.ELLIPSIS_TOKEN {
		return b.parseSpreadMember()
	} else {
		return b.parseExpression()
	}
}

func (b *ballerinaParser) parseSpreadMember() cst.TransientNode {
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

func (b *ballerinaParser) parseListConstructorMemberEnd() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_LIST_CONSTRUCTOR_MEMBER_END)
		return b.parseListConstructorMemberEnd()
	}
}

func (b *ballerinaParser) parseForEachStatement() cst.TransientNode {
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

func (b *ballerinaParser) parseForEachKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FOREACH_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FOREACH_KEYWORD)
		return b.parseForEachKeyword()
	}
}

func (b *ballerinaParser) parseInKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.IN_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_IN_KEYWORD)
		return b.parseInKeyword()
	}
}

func (b *ballerinaParser) parseTypeCastExpr(isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TYPE_CAST)
	ltToken := b.parseLTToken()
	return b.parseTypeCastExprInner(ltToken, isRhsExpr, allowActions, isInConditionalExpr)
}

func (b *ballerinaParser) parseTypeCastExprInner(ltToken cst.TransientNode, isRhsExpr bool, allowActions bool, isInConditionalExpr bool) cst.TransientNode {
	typeCastParam := b.parseTypeCastParam()
	gtToken := b.parseGTToken()
	b.endContext()
	expression := b.parseExpressionWithConditional(operatorPrecedenceExpressionAction, isRhsExpr, allowActions, isInConditionalExpr)
	return b.builder.CreateTypeCastExpressionNode(ltToken, typeCastParam, gtToken, expression)
}

func (b *ballerinaParser) parseTypeCastParam() cst.TransientNode {
	var annot cst.TransientNode
	var ty cst.TransientNode
	token := b.peek()
	switch token.Kind() {
	case cst.AT_TOKEN:
		annot = b.parseOptionalAnnotations()
		token = b.peek()
		if b.isTypeStartingToken(token.Kind()) {
			ty = b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANGLE_BRACKETS)
		} else {
			ty = cst.TransientNode{}
		}
	default:
		annot = cst.TransientNode{}
		ty = b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANGLE_BRACKETS)
	}
	return b.builder.CreateTypeCastParamNode(b.getAnnotations(annot), ty)
}

func (b *ballerinaParser) parseTableConstructorExprRhs(tableKeyword cst.TransientNode, keySpecifier cst.TransientNode) cst.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR)
	openBracket := b.parseOpenBracket()
	rowList := b.parseRowList()
	closeBracket := b.parseCloseBracket()
	return b.builder.CreateTableConstructorExpressionNode(tableKeyword, keySpecifier, openBracket, rowList,
		closeBracket)
}

func (b *ballerinaParser) parseTableKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TABLE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TABLE_KEYWORD)
		return b.parseTableKeyword()
	}
}

func (b *ballerinaParser) parseRowList() cst.TransientNode {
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

func (b *ballerinaParser) parseTableRowEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN, cst.EOF_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TABLE_ROW_END)
		return b.parseTableRowEnd()
	}
}

func (b *ballerinaParser) parseKeySpecifier() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_KEY_SPECIFIER)
	keyKeyword := b.parseKeyKeyword()
	openParen := b.parseOpenParenthesis()
	fieldNames := b.parseFieldNames()
	closeParen := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateKeySpecifierNode(keyKeyword, openParen, fieldNames, closeParen)
}

func (b *ballerinaParser) parseKeyKeyword() cst.TransientNode {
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

func (b *ballerinaParser) getKeyKeyword(token cst.TransientNode) cst.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.KEY_KEYWORD))
}

func (b *ballerinaParser) getUnderscoreKeyword(token cst.TransientNode) cst.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.UNDERSCORE_KEYWORD))
}

func (b *ballerinaParser) parseNaturalKeyword() cst.TransientNode {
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

func (b *ballerinaParser) isNaturalKeyword(node cst.TransientNode) bool {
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

func (b *ballerinaParser) getNaturalKeyword(token cst.TransientNode) cst.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.NATURAL_KEYWORD))
}

func (b *ballerinaParser) parseFieldNames() cst.TransientNode {
	nextToken := b.peek()
	if b.isEndOfFieldNamesList(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	fieldNames := b.builder.Scratch()
	fieldName := b.parseVariableName()
	fieldNames = append(fieldNames, fieldName)
	nextToken = b.peek()
	var leadingComma cst.TransientNode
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

func (b *ballerinaParser) parseErrorKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ERROR_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ERROR_KEYWORD)
		return b.parseErrorKeyword()
	}
}

func (b *ballerinaParser) parseStreamTypeDescriptor(streamKeywordToken cst.TransientNode) cst.TransientNode {
	var streamTypeParamsNode cst.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.LT_TOKEN {
		streamTypeParamsNode = b.parseStreamTypeParamsNode()
	} else {
		streamTypeParamsNode = cst.TransientNode{}
	}
	return b.builder.CreateStreamTypeDescriptorNode(streamKeywordToken, streamTypeParamsNode)
}

func (b *ballerinaParser) parseStreamTypeParamsNode() cst.TransientNode {
	ltToken := b.parseLTToken()
	b.startContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_STREAM_TYPE_DESC)
	leftTypeDescNode := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_STREAM_TYPE_DESC)
	streamTypedesc := b.parseStreamTypeParamsNodeInner(ltToken, leftTypeDescNode)
	b.endContext()
	return streamTypedesc
}

func (b *ballerinaParser) parseStreamTypeParamsNodeInner(ltToken cst.TransientNode, leftTypeDescNode cst.TransientNode) cst.TransientNode {
	var commaToken cst.TransientNode
	var rightTypeDescNode cst.TransientNode
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		commaToken = b.parseComma()
		rightTypeDescNode = b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_STREAM_TYPE_DESC)
	case cst.GT_TOKEN:
		commaToken = cst.TransientNode{}
		rightTypeDescNode = cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_STREAM_TYPE_FIRST_PARAM_RHS)
		return b.parseStreamTypeParamsNodeInner(ltToken, leftTypeDescNode)
	}
	gtToken := b.parseGTToken()
	return b.builder.CreateStreamTypeParamsNode(ltToken, leftTypeDescNode, commaToken, rightTypeDescNode,
		gtToken)
}

func (b *ballerinaParser) parseLetExpression(isRhsExpr bool, isInConditionalExpr bool) cst.TransientNode {
	letKeyword := b.parseLetKeyword()
	letVarDeclarations := b.parseLetVarDeclarations(common.PARSER_RULE_CONTEXT_LET_EXPR_LET_VAR_DECL, isRhsExpr, false)
	inKeyword := b.parseInKeyword()
	letKeyword = b.cloneWithDiagnosticIfListEmpty(letVarDeclarations, letKeyword,
		&common.ERROR_MISSING_LET_VARIABLE_DECLARATION)
	expression := b.parseExpressionWithConditional(operatorPrecedenceRemoteCallAction, isRhsExpr, false,
		isInConditionalExpr)
	return b.builder.CreateLetExpressionNode(letKeyword, letVarDeclarations, inKeyword, expression)
}

func (b *ballerinaParser) parseLetKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LET_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LET_KEYWORD)
		return b.parseLetKeyword()
	}
}

func (b *ballerinaParser) parseLetVarDeclarations(context common.ParserRuleContext, isRhsExpr bool, allowActions bool) cst.TransientNode {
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
	var leadingComma cst.TransientNode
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

func (b *ballerinaParser) parseLetVarDecl(context common.ParserRuleContext, isRhsExpr bool, allowActions bool) cst.TransientNode {
	annot := b.parseOptionalAnnotations()
	typedBindingPattern := b.parseTypedBindingPatternWithContext(common.PARSER_RULE_CONTEXT_LET_EXPR_LET_VAR_DECL)
	assign := b.parseAssignOp()
	var expression cst.TransientNode
	if context == common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL {
		expression = b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, allowActions)
	} else {
		expression = b.parseExpressionWithPrecedence(operatorPrecedenceAnonFuncOrLet, isRhsExpr, false)
	}
	return b.builder.CreateLetVariableDeclarationNode(annot, typedBindingPattern, assign, expression)
}

func (b *ballerinaParser) parseTemplateExpression() cst.TransientNode {
	ty := cst.TransientNode{}
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	content := b.parseTemplateContent()
	endingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	return b.builder.CreateTemplateExpressionNode(cst.RAW_TEMPLATE_EXPRESSION, ty, startingBackTick,
		content, endingBackTick)
}

func (b *ballerinaParser) parseTemplateContent() cst.TransientNode {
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

func (b *ballerinaParser) parseTemplateItem() cst.TransientNode {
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

func (b *ballerinaParser) parseStringTemplateExpression() cst.TransientNode {
	ty := b.parseStringKeyword()
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	content := b.parseTemplateContent()
	endingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_END)
	return b.builder.CreateTemplateExpressionNode(cst.STRING_TEMPLATE_EXPRESSION, ty, startingBackTick,
		content, endingBackTick)
}

func (b *ballerinaParser) parseStringKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.STRING_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_STRING_KEYWORD)
		return b.parseStringKeyword()
	}
}

func (b *ballerinaParser) parseXMLTemplateExpression() cst.TransientNode {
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

func (b *ballerinaParser) parseXMLKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.XML_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_XML_KEYWORD)
		return b.parseXMLKeyword()
	}
}

func (b *ballerinaParser) parseTemplateContentAsXML() cst.TransientNode {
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
				return cst.TransientNode{}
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

func (b *ballerinaParser) parseRegExpTemplateExpression() cst.TransientNode {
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

func (b *ballerinaParser) createMissingTemplateExpressionNode(reKeyword cst.TransientNode, kind cst.SyntaxKind) cst.TransientNode {
	startingBackTick := b.builder.MissingToken(cst.BACKTICK_TOKEN)
	endingBackTick := b.builder.MissingToken(cst.BACKTICK_TOKEN)
	content := b.builder.EmptyList()
	templateExpr := b.builder.CreateTemplateExpressionNode(kind, reKeyword, startingBackTick, content, endingBackTick)
	templateExpr = b.builder.AddDiagnostic(templateExpr, &common.ERROR_MISSING_BACKTICK_STRING)
	return templateExpr
}

//nolint:unparam // regexp templates are unimplemented: the absent result stands for their content
func (b *ballerinaParser) parseTemplateContentAsRegExp() cst.TransientNode {
	b.tokenReader.StartMode(parserModeRegexp)
	b.unimplemented("Regexp parser not implemented")
	return cst.TransientNode{}
}

func (b *ballerinaParser) parseInterpolation() cst.TransientNode {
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

func (b *ballerinaParser) parseInterpolationStart() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.INTERPOLATION_START_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_INTERPOLATION_START_TOKEN)
		return b.parseInterpolationStart()
	}
}

func (b *ballerinaParser) parseBacktickToken(ctx common.ParserRuleContext) cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BACKTICK_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, ctx)
		return b.parseBacktickToken(ctx)
	}
}

func (b *ballerinaParser) parseTableTypeDescriptor(tableKeywordToken cst.TransientNode) cst.TransientNode {
	rowTypeParameterNode := b.parseRowTypeParameter()
	var keyConstraintNode cst.TransientNode
	nextToken := b.peek()
	if isKeyKeyword(b.builder, nextToken) {
		keyKeywordToken := b.getKeyKeyword(b.consume())
		keyConstraintNode = b.parseKeyConstraint(keyKeywordToken)
	} else {
		keyConstraintNode = cst.TransientNode{}
	}
	return b.builder.CreateTableTypeDescriptorNode(tableKeywordToken, rowTypeParameterNode, keyConstraintNode)
}

func (b *ballerinaParser) parseRowTypeParameter() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ROW_TYPE_PARAM)
	rowTypeParameterNode := b.parseTypeParameter()
	b.endContext()
	return rowTypeParameterNode
}

func (b *ballerinaParser) parseTypeParameter() cst.TransientNode {
	ltToken := b.parseLTToken()
	typeNode := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_ANGLE_BRACKETS)
	gtToken := b.parseGTToken()
	return b.builder.CreateTypeParameterNode(ltToken, typeNode, gtToken)
}

func (b *ballerinaParser) parseKeyConstraint(keyKeywordToken cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseKeySpecifierWithKeyKeywordToken(keyKeywordToken cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_KEY_SPECIFIER)
	openParenToken := b.parseOpenParenthesis()
	fieldNamesNode := b.parseFieldNames()
	closeParenToken := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateKeySpecifierNode(keyKeywordToken, openParenToken, fieldNamesNode, closeParenToken)
}

func (b *ballerinaParser) parseKeyTypeConstraint(keyKeywordToken cst.TransientNode) cst.TransientNode {
	typeParameterNode := b.parseTypeParameter()
	return b.builder.CreateKeyTypeConstraintNode(keyKeywordToken, typeParameterNode)
}

func (b *ballerinaParser) parseFunctionTypeDesc(qualifiers []cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_TYPE_DESC)
	functionKeyword := b.parseFunctionKeyword()
	hasFuncSignature := false
	signature := cst.TransientNode{}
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

func (b *ballerinaParser) getLastNodeInList(nodeList []cst.TransientNode) cst.TransientNode {
	return nodeList[len(nodeList)-1]
}

func (b *ballerinaParser) createFuncTypeQualNodeList(qualifierList []cst.TransientNode, functionKeyword cst.TransientNode, hasFuncSignature bool) []cst.TransientNode {
	var validatedList []cst.TransientNode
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
	return []cst.TransientNode{nodeList, functionKeyword}
}

func (b *ballerinaParser) isRegularFuncQual(tokenKind cst.SyntaxKind) bool {
	switch tokenKind {
	case cst.ISOLATED_KEYWORD, cst.TRANSACTIONAL_KEYWORD:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseExplicitFunctionExpression(annots cst.TransientNode, qualifiers []cst.TransientNode, isRhsExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) parseAnonFuncBody(isRhsExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) parseExpressionFuncBody(isAnon bool, isRhsExpr bool) cst.TransientNode {
	rightDoubleArrow := b.parseDoubleRightArrow()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceRemoteCallAction, isRhsExpr, false)
	var semiColon cst.TransientNode
	if isAnon {
		semiColon = cst.TransientNode{}
	} else {
		semiColon = b.parseSemicolon()
	}
	return b.builder.CreateExpressionFunctionBodyNode(rightDoubleArrow, expression, semiColon)
}

func (b *ballerinaParser) parseDoubleRightArrow() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RIGHT_DOUBLE_ARROW_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_EXPR_FUNC_BODY_START)
		return b.parseDoubleRightArrow()
	}
}

func (b *ballerinaParser) parseImplicitAnonFuncWithParams(params cst.TransientNode, isRhsExpr bool) cst.TransientNode {
	switch params.Kind() {
	case cst.SIMPLE_NAME_REFERENCE, cst.INFER_PARAM_LIST:
		break
	case cst.BRACED_EXPRESSION:
		bracedExpr := params
		params = b.getAnonFuncParam(bracedExpr)
	case cst.NIL_LITERAL:
		nilLiteralNode := params
		params = b.builder.CreateImplicitAnonymousFunctionParameters(b.builder.NilLiteralOpenParenToken(nilLiteralNode),
			b.builder.List([]cst.TransientNode{}), b.builder.NilLiteralCloseParenToken(nilLiteralNode))
	default:
		var syntheticParam cst.TransientNode
		syntheticParam = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		syntheticParam = b.builder.WithLeadingSkipped(syntheticParam, params,
			&common.ERROR_INVALID_PARAM_LIST_IN_INFER_ANONYMOUS_FUNCTION_EXPR)
		params = b.builder.CreateSimpleNameReferenceNode(syntheticParam)
	}
	rightDoubleArrow := b.parseDoubleRightArrow()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceRemoteCallAction, isRhsExpr, false)
	return b.builder.CreateImplicitAnonymousFunctionExpressionNode(params, rightDoubleArrow, expression)
}

func (b *ballerinaParser) getAnonFuncParam(bracedExpression cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseImplicitAnonFuncWithOpenParenAndFirstParam(openParen cst.TransientNode, firstParam cst.TransientNode, isRhsExpr bool) cst.TransientNode {
	paramList := b.builder.Scratch()
	paramList = append(paramList, firstParam)
	nextToken := b.peek()
	var paramEnd cst.TransientNode
	var param cst.TransientNode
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

func (b *ballerinaParser) parseImplicitAnonFuncParamEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_PAREN_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseTupleTypeDesc() cst.TransientNode {
	openBracket := b.parseOpenBracket()
	b.startContext(common.PARSER_RULE_CONTEXT_TUPLE_MEMBERS)
	memberTypeDesc := b.parseTupleMemberTypeDescList()
	closeBracket := b.parseCloseBracket()
	b.endContext()
	return b.builder.CreateTupleTypeDescriptorNode(openBracket, memberTypeDesc, closeBracket)
}

func (b *ballerinaParser) parseTupleMemberTypeDescList() cst.TransientNode {
	var typeDescList []cst.TransientNode
	nextToken := b.peek()
	if b.isEndOfTypeList(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	typeDesc := b.parseTupleMember()
	return b.parseTupleTypeMembers(typeDesc, typeDescList)
}

func (b *ballerinaParser) parseTupleTypeMembers(firstMember cst.TransientNode, memberList []cst.TransientNode) cst.TransientNode {
	var tupleMemberRhs cst.TransientNode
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

func (b *ballerinaParser) parseTupleMember() cst.TransientNode {
	annot := b.parseOptionalAnnotations()
	typeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TUPLE)
	return b.createMemberOrRestNode(annot, typeDesc)
}

func (b *ballerinaParser) createMemberOrRestNode(annot cst.TransientNode, typeDesc cst.TransientNode) cst.TransientNode {
	tupleMemberRhs := b.parseTypeDescInTupleRhs()
	if tupleMemberRhs.IsPresent() {
		annotList, ok := annot, annot.Kind() == cst.LIST
		if !ok {
			b.internalError("createMemberOrRestNode: expected cst.TransientNode")
			return cst.TransientNode{}
		}
		if b.builder.ListLen(annotList) != 0 {
			typeDesc = b.builder.WithLeadingSkipped(typeDesc, annot,
				&common.ERROR_ANNOTATIONS_NOT_ALLOWED_FOR_TUPLE_REST_DESCRIPTOR)
		}
		return b.builder.CreateRestDescriptorNode(typeDesc, tupleMemberRhs)
	}
	return b.builder.CreateMemberTypeDescriptorNode(annot, typeDesc)
}

func (b *ballerinaParser) invalidateTypeDescAfterRestDesc(restDescriptor cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseTupleMemberRhs() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_TUPLE_TYPE_MEMBER_RHS)
		return b.parseTupleMemberRhs()
	}
}

func (b *ballerinaParser) parseTypeDescInTupleRhs() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseTableConstructorOrQuery(isRhsExpr bool, allowActions bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR_OR_QUERY_EXPRESSION)
	tableOrQueryExpr := b.parseTableConstructorOrQueryInner(isRhsExpr, allowActions)
	b.endContext()
	return tableOrQueryExpr
}

func (b *ballerinaParser) parseTableConstructorOrQueryInner(isRhsExpr bool, allowActions bool) cst.TransientNode {
	var queryConstructType cst.TransientNode
	switch b.peek().Kind() {
	case cst.FROM_KEYWORD:
		queryConstructType = cst.TransientNode{}
		return b.parseQueryExprRhs(queryConstructType, isRhsExpr, allowActions)
	case cst.TABLE_KEYWORD:
		tableKeyword := b.parseTableKeyword()
		return b.parseTableConstructorOrQueryWithKeyword(tableKeyword, isRhsExpr, allowActions)
	case cst.STREAM_KEYWORD,
		cst.MAP_KEYWORD:
		streamOrMapKeyword := b.consume()
		keySpecifier := cst.TransientNode{}
		queryConstructType = b.parseQueryConstructType(streamOrMapKeyword, keySpecifier)
		return b.parseQueryExprRhs(queryConstructType, isRhsExpr, allowActions)
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_TABLE_CONSTRUCTOR_OR_QUERY_START)
		return b.parseTableConstructorOrQueryInner(isRhsExpr, allowActions)
	}
}

func (b *ballerinaParser) parseTableConstructorOrQueryWithKeyword(tableKeyword cst.TransientNode, isRhsExpr bool, allowActions bool) cst.TransientNode {
	var keySpecifier cst.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.OPEN_BRACKET_TOKEN:
		keySpecifier = cst.TransientNode{}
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

func (b *ballerinaParser) parseTableConstructorOrQueryRhs(tableKeyword cst.TransientNode, keySpecifier cst.TransientNode, isRhsExpr bool, allowActions bool) cst.TransientNode {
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

func (b *ballerinaParser) parseQueryConstructType(keyword cst.TransientNode, keySpecifier cst.TransientNode) cst.TransientNode {
	return b.builder.CreateQueryConstructTypeNode(keyword, keySpecifier)
}

func (b *ballerinaParser) parseQueryExprRhs(queryConstructType cst.TransientNode, isRhsExpr bool, allowActions bool) cst.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_QUERY_EXPRESSION)
	fromClause := b.parseFromClause(isRhsExpr, allowActions)
	var clauses []cst.TransientNode
	var intermediateClause cst.TransientNode
	var selectClause cst.TransientNode
	var collectClause cst.TransientNode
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
	var clause cst.TransientNode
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

func (b *ballerinaParser) isValidIntermediateQueryStart(token cst.TransientNode) bool {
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

func (b *ballerinaParser) parseIntermediateClause(isRhsExpr bool, allowActions bool) cst.TransientNode {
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
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseCollectClause(isRhsExpr bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_COLLECT_CLAUSE)
	collectKeyword := b.parseCollectKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	b.endContext()
	return b.builder.CreateCollectClauseNode(collectKeyword, expression)
}

func (b *ballerinaParser) parseCollectKeyword() cst.TransientNode {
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

func (b *ballerinaParser) getCollectKeyword(token cst.TransientNode) cst.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.COLLECT_KEYWORD))
}

func (b *ballerinaParser) parseJoinKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.JOIN_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_JOIN_KEYWORD)
		return b.parseJoinKeyword()
	}
}

func (b *ballerinaParser) parseEqualsKeyword() cst.TransientNode {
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

func (b *ballerinaParser) parseFromClause(isRhsExpr bool, allowActions bool) cst.TransientNode {
	fromKeyword := b.parseFromKeyword()
	typedBindingPattern := b.parseTypedBindingPatternWithContext(common.PARSER_RULE_CONTEXT_FROM_CLAUSE)
	inKeyword := b.parseInKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, allowActions)
	return b.builder.CreateFromClauseNode(fromKeyword, typedBindingPattern, inKeyword, expression)
}

func (b *ballerinaParser) parseFromKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FROM_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FROM_KEYWORD)
		return b.parseFromKeyword()
	}
}

func (b *ballerinaParser) parseWhereClause(isRhsExpr bool) cst.TransientNode {
	whereKeyword := b.parseWhereKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateWhereClauseNode(whereKeyword, expression)
}

func (b *ballerinaParser) parseWhereKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.WHERE_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_WHERE_KEYWORD)
		return b.parseWhereKeyword()
	}
}

func (b *ballerinaParser) parseLimitKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LIMIT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LIMIT_KEYWORD)
		return b.parseLimitKeyword()
	}
}

func (b *ballerinaParser) parseLetClause(isRhsExpr bool, allowActions bool) cst.TransientNode {
	letKeyword := b.parseLetKeyword()
	letVarDeclarations := b.parseLetVarDeclarations(common.PARSER_RULE_CONTEXT_LET_CLAUSE_LET_VAR_DECL, isRhsExpr,
		allowActions)
	letKeyword = b.cloneWithDiagnosticIfListEmpty(letVarDeclarations, letKeyword,
		&common.ERROR_MISSING_LET_VARIABLE_DECLARATION)
	return b.builder.CreateLetClauseNode(letKeyword, letVarDeclarations)
}

func (b *ballerinaParser) parseGroupByClause(isRhsExpr bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_GROUP_BY_CLAUSE)
	groupKeyword := b.parseGroupKeyword()
	byKeyword := b.parseByKeyword()
	groupingKeys := b.parseGroupingKeyList(isRhsExpr)
	byKeyword = b.cloneWithDiagnosticIfListEmpty(groupingKeys, byKeyword,
		&common.ERROR_MISSING_GROUPING_KEY)
	b.endContext()
	return b.builder.CreateGroupByClauseNode(groupKeyword, byKeyword, groupingKeys)
}

func (b *ballerinaParser) parseGroupKeyword() cst.TransientNode {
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

func (b *ballerinaParser) getGroupKeyword(token cst.TransientNode) cst.TransientNode {
	return b.builder.WithoutDiagnostics(b.builder.Rekind(token, cst.GROUP_KEYWORD))
}

func (b *ballerinaParser) parseOrderKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ORDER_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ORDER_KEYWORD)
		return b.parseOrderKeyword()
	}
}

func (b *ballerinaParser) parseByKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BY_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BY_KEYWORD)
		return b.parseByKeyword()
	}
}

func (b *ballerinaParser) parseOrderByClause(isRhsExpr bool) cst.TransientNode {
	orderKeyword := b.parseOrderKeyword()
	byKeyword := b.parseByKeyword()
	orderKeys := b.parseOrderKeyList(isRhsExpr)
	byKeyword = b.cloneWithDiagnosticIfListEmpty(orderKeys, byKeyword, &common.ERROR_MISSING_ORDER_KEY)
	return b.builder.CreateOrderByClauseNode(orderKeyword, byKeyword, orderKeys)
}

func (b *ballerinaParser) parseGroupingKeyList(isRhsExpr bool) cst.TransientNode {
	groupingKeys := b.builder.Scratch()
	nextToken := b.peek()
	if b.isEndOfGroupByKeyListElement(nextToken) {
		return b.builder.EmptyList()
	}
	groupingKey := b.parseGroupingKey(isRhsExpr)
	groupingKeys = append(groupingKeys, groupingKey)
	nextToken = b.peek()
	var groupingKeyListMemberEnd cst.TransientNode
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

func (b *ballerinaParser) parseOrderKeyList(isRhsExpr bool) cst.TransientNode {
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
	var orderKeyListMemberEnd cst.TransientNode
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

func (b *ballerinaParser) isEndOfGroupByKeyListElement(nextToken cst.TransientNode) bool {
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return false
	case cst.EOF_TOKEN:
		return true
	default:
		return b.isQueryClauseStartToken(nextToken)
	}
}

func (b *ballerinaParser) isEndOfOrderKeys(nextToken cst.TransientNode) bool {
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

func (b *ballerinaParser) isQueryClauseStartToken(nextToken cst.TransientNode) bool {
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

func (b *ballerinaParser) parseGroupingKeyListMemberEnd() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.EOF_TOKEN:
		return cst.TransientNode{}
	default:
		if b.isQueryClauseStartToken(nextToken) {
			return cst.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_GROUPING_KEY_LIST_ELEMENT_END)
		return b.parseGroupingKeyListMemberEnd()
	}
}

func (b *ballerinaParser) parseOrderKeyListMemberEnd() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.EOF_TOKEN:
		return cst.TransientNode{}
	default:
		if b.isQueryClauseStartToken(nextToken) {
			return cst.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ORDER_KEY_LIST_END)
		return b.parseOrderKeyListMemberEnd()
	}
}

func (b *ballerinaParser) parseGroupingKeyVariableDeclaration(isRhsExpr bool) cst.TransientNode {
	groupingKeyElementTypeDesc := b.parseTypeDescriptor(common.PARSER_RULE_CONTEXT_TYPE_DESC_BEFORE_IDENTIFIER_IN_GROUPING_KEY)
	b.startContext(common.PARSER_RULE_CONTEXT_BINDING_PATTERN_STARTING_IDENTIFIER)
	groupingKeySimpleBP := b.createCaptureOrWildcardBP(b.parseVariableName())
	b.endContext()
	equalsToken := b.parseAssignOp()
	groupingKeyExpression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateGroupingKeyVarDeclarationNode(groupingKeyElementTypeDesc, groupingKeySimpleBP,
		equalsToken, groupingKeyExpression)
}

func (b *ballerinaParser) parseGroupingKey(isRhsExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) parseOrderKey(isRhsExpr bool) cst.TransientNode {
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	var orderDirection cst.TransientNode
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ASCENDING_KEYWORD, cst.DESCENDING_KEYWORD:
		orderDirection = b.consume()
	default:
		orderDirection = cst.TransientNode{}
	}
	return b.builder.CreateOrderKeyNode(expression, orderDirection)
}

func (b *ballerinaParser) parseSelectClause(isRhsExpr bool, allowActions bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_SELECT_CLAUSE)
	selectKeyword := b.parseSelectKeyword()
	expression := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, allowActions)
	b.endContext()
	return b.builder.CreateSelectClauseNode(selectKeyword, expression)
}

func (b *ballerinaParser) parseSelectKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SELECT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SELECT_KEYWORD)
		return b.parseSelectKeyword()
	}
}

func (b *ballerinaParser) parseOnConflictClause(isRhsExpr bool) cst.TransientNode {
	nextToken := b.peek()
	if (nextToken.Kind() != cst.ON_KEYWORD) && (nextToken.Kind() != cst.CONFLICT_KEYWORD) {
		return cst.TransientNode{}
	}
	b.startContext(common.PARSER_RULE_CONTEXT_ON_CONFLICT_CLAUSE)
	onKeyword := b.parseOnKeyword()
	conflictKeyword := b.parseConflictKeyword()
	b.endContext()
	expr := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateOnConflictClauseNode(onKeyword, conflictKeyword, expr)
}

func (b *ballerinaParser) parseConflictKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.CONFLICT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_CONFLICT_KEYWORD)
		return b.parseConflictKeyword()
	}
}

func (b *ballerinaParser) parseLimitClause(isRhsExpr bool) cst.TransientNode {
	limitKeyword := b.parseLimitKeyword()
	expr := b.parseExpressionWithPrecedence(operatorPrecedenceQuery, isRhsExpr, false)
	return b.builder.CreateLimitClauseNode(limitKeyword, expr)
}

func (b *ballerinaParser) parseJoinClause(isRhsExpr bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_JOIN_CLAUSE)
	var outerKeyword cst.TransientNode
	nextToken := b.peek()
	if nextToken.Kind() == cst.OUTER_KEYWORD {
		outerKeyword = b.consume()
	} else {
		outerKeyword = cst.TransientNode{}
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

func (b *ballerinaParser) parseOnClause(isRhsExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) createMissingOnClauseNode() cst.TransientNode {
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

func (b *ballerinaParser) parseStartAction(annots cst.TransientNode) cst.TransientNode {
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
		var funcName cst.TransientNode
		funcName = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		funcName = b.builder.CreateSimpleNameReferenceNode(funcName)
		openParenToken := b.builder.MissingToken(cst.OPEN_PAREN_TOKEN)
		closeParenToken := b.builder.MissingToken(cst.CLOSE_PAREN_TOKEN)
		expr = b.builder.CreateFunctionCallExpressionNode(funcName, openParenToken,
			b.builder.EmptyList(), closeParenToken)
	}
	return b.builder.CreateStartActionNode(b.getAnnotations(annots), startKeyword, expr)
}

func (b *ballerinaParser) generateValidExprForStartAction(expr cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseStartKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.START_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_START_KEYWORD)
		return b.parseStartKeyword()
	}
}

func (b *ballerinaParser) parseFlushAction() cst.TransientNode {
	flushKeyword := b.parseFlushKeyword()
	peerWorker := b.parseOptionalPeerWorkerName()
	return b.builder.CreateFlushActionNode(flushKeyword, peerWorker)
}

func (b *ballerinaParser) parseFlushKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.FLUSH_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FLUSH_KEYWORD)
		return b.parseFlushKeyword()
	}
}

func (b *ballerinaParser) parseOptionalPeerWorkerName() cst.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.IDENTIFIER_TOKEN, cst.FUNCTION_KEYWORD:
		return b.builder.CreateSimpleNameReferenceNode(b.consume())
	default:
		return cst.TransientNode{}
	}
}

func (b *ballerinaParser) parseIntersectionTypeDescriptor(leftTypeDesc cst.TransientNode, context common.ParserRuleContext, isTypedBindingPattern bool) cst.TransientNode {
	bitwiseAndToken := b.consume()
	rightTypeDesc := b.parseTypeDescriptorInner(nil, context, isTypedBindingPattern, false,
		typePrecedenceIntersection)
	return b.mergeTypesWithIntersection(leftTypeDesc, bitwiseAndToken, rightTypeDesc)
}

func (b *ballerinaParser) createIntersectionTypeDesc(leftTypeDesc cst.TransientNode, bitwiseAndToken cst.TransientNode, rightTypeDesc cst.TransientNode) cst.TransientNode {
	leftTypeDesc = b.validateForUsageOfVar(leftTypeDesc)
	rightTypeDesc = b.validateForUsageOfVar(rightTypeDesc)
	return b.builder.CreateIntersectionTypeDescriptorNode(leftTypeDesc, bitwiseAndToken, rightTypeDesc)
}

func (b *ballerinaParser) parseSingletonTypeDesc() cst.TransientNode {
	simpleContExpr := b.parseSimpleConstExpr()
	return b.builder.CreateSingletonTypeDescriptorNode(simpleContExpr)
}

func (b *ballerinaParser) parseSignedIntOrFloat() cst.TransientNode {
	operator := b.parseUnaryOperator()
	var literal cst.TransientNode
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

func (b *ballerinaParser) parseSyncSendAction(expression cst.TransientNode) cst.TransientNode {
	syncSendToken := b.parseSyncSendToken()
	peerWorker := b.parsePeerWorkerName()
	return b.builder.CreateSyncSendActionNode(expression, syncSendToken, peerWorker)
}

func (b *ballerinaParser) parsePeerWorkerName() cst.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.IDENTIFIER_TOKEN, cst.FUNCTION_KEYWORD:
		return b.builder.CreateSimpleNameReferenceNode(b.consume())
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_PEER_WORKER_NAME)
		return b.parsePeerWorkerName()
	}
}

func (b *ballerinaParser) parseSyncSendToken() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.SYNC_SEND_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_SYNC_SEND_TOKEN)
		return b.parseSyncSendToken()
	}
}

func (b *ballerinaParser) parseReceiveAction() cst.TransientNode {
	leftArrow := b.parseLeftArrowToken()
	receiveWorkers := b.parseReceiveWorkers()
	return b.builder.CreateReceiveActionNode(leftArrow, receiveWorkers)
}

func (b *ballerinaParser) parseReceiveWorkers() cst.TransientNode {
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

func (b *ballerinaParser) parseSingleOrAlternateReceiveWorkers() cst.TransientNode {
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

func (b *ballerinaParser) parseMultipleReceiveWorkers() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MULTI_RECEIVE_WORKERS)
	openBrace := b.parseOpenBrace()
	receiveFields := b.parseReceiveFields()
	closeBrace := b.parseCloseBrace()
	b.endContext()
	openBrace = b.cloneWithDiagnosticIfListEmpty(receiveFields, openBrace,
		&common.ERROR_MISSING_RECEIVE_FIELD_IN_RECEIVE_ACTION)
	return b.builder.CreateReceiveFieldsNode(openBrace, receiveFields, closeBrace)
}

func (b *ballerinaParser) parseSeparatedFieldList(isEndOfFields func(cst.SyntaxKind) bool, parseField func() cst.TransientNode, parseFieldEnd func() cst.TransientNode) cst.TransientNode {
	if isEndOfFields(b.peek().Kind()) {
		return b.builder.EmptyList()
	}
	fields := []cst.TransientNode{parseField()}
	for !isEndOfFields(b.peek().Kind()) {
		fieldEnd := parseFieldEnd()
		if !fieldEnd.IsPresent() {
			break
		}
		fields = append(fields, fieldEnd, parseField())
	}
	return b.builder.List(fields)
}

func (b *ballerinaParser) parseReceiveFields() cst.TransientNode {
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

func (b *ballerinaParser) parseReceiveFieldEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RECEIVE_FIELD_END)
		return b.parseReceiveFieldEnd()
	}
}

func (b *ballerinaParser) parseReceiveField() cst.TransientNode {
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

func (b *ballerinaParser) createReceiveField(identifier cst.TransientNode) cst.TransientNode {
	if b.peek().Kind() != cst.COLON_TOKEN {
		return b.builder.CreateSimpleNameReferenceNode(identifier)
	}
	identifier = b.builder.CreateSimpleNameReferenceNode(identifier)
	colon := b.parseColon()
	peerWorker := b.parsePeerWorkerName()
	return b.builder.CreateReceiveFieldNode(identifier, colon, peerWorker)
}

func (b *ballerinaParser) parseLeftArrowToken() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.LEFT_ARROW_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_LEFT_ARROW_TOKEN)
		return b.parseLeftArrowToken()
	}
}

func (b *ballerinaParser) parseSignedRightShiftToken() cst.TransientNode {
	firstToken := b.consume()
	if firstToken.Kind() == cst.DOUBLE_GT_TOKEN {
		return firstToken
	}
	endLGToken := b.consume()
	var doubleGTToken cst.TransientNode
	doubleGTToken = b.builder.Merge(cst.DOUBLE_GT_TOKEN, firstToken, endLGToken)
	if b.hasTrailingMinutiae(firstToken) {
		doubleGTToken = b.builder.AddDiagnostic(doubleGTToken, &common.ERROR_NO_WHITESPACES_ALLOWED_IN_RIGHT_SHIFT_OP)
	}
	return doubleGTToken
}

func (b *ballerinaParser) parseUnsignedRightShiftToken() cst.TransientNode {
	firstToken := b.consume()
	if firstToken.Kind() == cst.TRIPPLE_GT_TOKEN {
		return firstToken
	}
	middleGTToken := b.consume()
	endLGToken := b.consume()
	var unsignedRightShiftToken cst.TransientNode
	unsignedRightShiftToken = b.builder.Merge(cst.TRIPPLE_GT_TOKEN, firstToken, endLGToken)
	validOpenGTToken := (!b.hasTrailingMinutiae(firstToken))
	validMiddleGTToken := (!b.hasTrailingMinutiae(middleGTToken))
	if validOpenGTToken && validMiddleGTToken {
		return unsignedRightShiftToken
	}
	unsignedRightShiftToken = b.builder.AddDiagnostic(unsignedRightShiftToken, &common.ERROR_NO_WHITESPACES_ALLOWED_IN_UNSIGNED_RIGHT_SHIFT_OP)
	return unsignedRightShiftToken
}

func (b *ballerinaParser) parseWaitAction() cst.TransientNode {
	waitKeyword := b.parseWaitKeyword()
	if b.peek().Kind() == cst.OPEN_BRACE_TOKEN {
		return b.parseMultiWaitAction(waitKeyword)
	}
	return b.parseSingleOrAlternateWaitAction(waitKeyword)
}

func (b *ballerinaParser) parseWaitKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.WAIT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_WAIT_KEYWORD)
		return b.parseWaitKeyword()
	}
}

func (b *ballerinaParser) parseSingleOrAlternateWaitAction(waitKeyword cst.TransientNode) cst.TransientNode {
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
	var waitFutureExprEnd cst.TransientNode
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

func (b *ballerinaParser) parseWaitFutureExpr() cst.TransientNode {
	waitFutureExpr := b.parseExpressionWithPrecedence(operatorPrecedenceBitwiseOr, true, true)
	if waitFutureExpr.Kind() == cst.MAPPING_CONSTRUCTOR {
		waitFutureExpr = b.builder.AddDiagnostic(waitFutureExpr, &common.ERROR_MAPPING_CONSTRUCTOR_EXPR_AS_A_WAIT_EXPR)
	} else if b.isAction(waitFutureExpr) {
		waitFutureExpr = b.builder.AddDiagnostic(waitFutureExpr, &common.ERROR_ACTION_AS_A_WAIT_EXPR)
	}
	return waitFutureExpr
}

func (b *ballerinaParser) parseWaitFutureExprEnd() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.PIPE_TOKEN:
		return b.parsePipeToken()
	default:
		if b.isEndOfWaitFutureExprList(nextToken.Kind()) || (!b.isValidExpressionStart(nextToken.Kind(), 1)) {
			return cst.TransientNode{}
		}
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WAIT_FUTURE_EXPR_END)
		return b.parseWaitFutureExprEnd()
	}
}

func (b *ballerinaParser) parseMultiWaitAction(waitKeyword cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseWaitFields() cst.TransientNode {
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

func (b *ballerinaParser) parseWaitFieldEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_WAIT_FIELD_END)
		return b.parseWaitFieldEnd()
	}
}

func (b *ballerinaParser) parseWaitField() cst.TransientNode {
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

func (b *ballerinaParser) createQualifiedWaitField(identifier cst.TransientNode) cst.TransientNode {
	if b.peek().Kind() != cst.COLON_TOKEN {
		return identifier
	}
	colon := b.parseColon()
	waitFutureExpr := b.parseWaitFutureExpr()
	return b.builder.CreateWaitFieldNode(identifier, colon, waitFutureExpr)
}

func (b *ballerinaParser) parseAnnotAccessExpression(lhsExpr cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
	annotAccessToken := b.parseAnnotChainingToken()
	annotTagReference := b.parseFieldAccessIdentifier(isInConditionalExpr)
	return b.builder.CreateAnnotAccessExpressionNode(lhsExpr, annotAccessToken, annotTagReference)
}

func (b *ballerinaParser) parseAnnotChainingToken() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ANNOT_CHAINING_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ANNOT_CHAINING_TOKEN)
		return b.parseAnnotChainingToken()
	}
}

func (b *ballerinaParser) parseFieldAccessIdentifier(isInConditionalExpr bool) cst.TransientNode {
	nextToken := b.peek()
	if !b.isPredeclaredIdentifier(nextToken.Kind()) {
		identifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_IDENTIFIER)
		return b.parseQualifiedIdentifierNode(identifier, isInConditionalExpr)
	}
	return b.parseQualifiedIdentifierInner(common.PARSER_RULE_CONTEXT_FIELD_ACCESS_IDENTIFIER, isInConditionalExpr)
}

func (b *ballerinaParser) parseQueryAction(queryConstructType cst.TransientNode, queryPipeline cst.TransientNode, selectClause cst.TransientNode, collectClause cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseDoKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.DO_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_DO_KEYWORD)
		return b.parseDoKeyword()
	}
}

func (b *ballerinaParser) parseOptionalFieldAccessExpression(lhsExpr cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
	optionalFieldAccessToken := b.parseOptionalChainingToken()
	fieldName := b.parseFieldAccessIdentifier(isInConditionalExpr)
	return b.builder.CreateOptionalFieldAccessExpressionNode(lhsExpr, optionalFieldAccessToken, fieldName)
}

func (b *ballerinaParser) parseOptionalChainingToken() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.OPTIONAL_CHAINING_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_OPTIONAL_CHAINING_TOKEN)
		return b.parseOptionalChainingToken()
	}
}

func (b *ballerinaParser) parseConditionalExpression(lhsExpr cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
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

func (b *ballerinaParser) generateConditionalExprForRightMost(lhsExpr cst.TransientNode, questionMark cst.TransientNode, middleExpr cst.TransientNode, rightMostQualifiedNameRef cst.TransientNode) cst.TransientNode {
	qualifiedNameRef, ok := rightMostQualifiedNameRef, cst.TypeOf(rightMostQualifiedNameRef.Kind()) == cst.TypeQualifiedNameReferenceNode
	if !ok {
		b.internalError("expected STQualifiedNameReferenceNode")
		return cst.TransientNode{}
	}
	endExpr := b.builder.CreateSimpleNameReferenceNode(b.builder.QualifiedNameReferenceIdentifier(qualifiedNameRef))
	simpleNameRef := b.getSimpleNameRefNode(b.builder.QualifiedNameReferenceModulePrefix(qualifiedNameRef))
	middleExpr = b.builder.Replace(middleExpr, rightMostQualifiedNameRef, simpleNameRef)
	return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr, b.builder.QualifiedNameReferenceColon(qualifiedNameRef),
		endExpr)
}

func (b *ballerinaParser) generateConditionalExprForLeftMost(lhsExpr cst.TransientNode, questionMark cst.TransientNode, middleExpr cst.TransientNode, leftMostQualifiedNameRef cst.TransientNode) cst.TransientNode {
	qualifiedNameRef, ok := leftMostQualifiedNameRef, cst.TypeOf(leftMostQualifiedNameRef.Kind()) == cst.TypeQualifiedNameReferenceNode
	if !ok {
		b.internalError("expected STQualifiedNameReferenceNode")
		return cst.TransientNode{}
	}
	simpleNameRef := b.builder.CreateSimpleNameReferenceNode(b.builder.QualifiedNameReferenceIdentifier(qualifiedNameRef))
	endExpr := b.builder.Replace(middleExpr, leftMostQualifiedNameRef, simpleNameRef)
	middleExpr = b.getSimpleNameRefNode(b.builder.QualifiedNameReferenceModulePrefix(qualifiedNameRef))
	return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr, b.builder.QualifiedNameReferenceColon(qualifiedNameRef),
		endExpr)
}

func (b *ballerinaParser) parseConditionalExprRhs(lhsExpr cst.TransientNode, questionMark cst.TransientNode, middleExpr cst.TransientNode, isInConditionalExpr bool) cst.TransientNode {
	colon := b.parseColon()
	b.endContext()
	endExpr := b.parseExpressionWithConditional(operatorPrecedenceAnonFuncOrLet, true, false,
		isInConditionalExpr)
	return b.builder.CreateConditionalExpressionNode(lhsExpr, questionMark, middleExpr, colon, endExpr)
}

func (b *ballerinaParser) parseEnumDeclaration(metadata cst.TransientNode, qualifier cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseEnumKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ENUM_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ENUM_KEYWORD)
		return b.parseEnumKeyword()
	}
}

func (b *ballerinaParser) parseEnumMemberList() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ENUM_MEMBER_LIST)
	if b.peek().Kind() == cst.CLOSE_BRACE_TOKEN {
		return b.builder.EmptyList()
	}
	enumMemberList := b.builder.Scratch()
	enumMember := b.parseEnumMember()
	var enumMemberRhs cst.TransientNode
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

func (b *ballerinaParser) parseEnumMember() cst.TransientNode {
	var metadata cst.TransientNode
	switch b.peek().Kind() {
	case cst.DOCUMENTATION_STRING, cst.AT_TOKEN:
		metadata = b.parseMetaData()
	default:
		metadata = cst.TransientNode{}
	}
	identifierNode := b.parseIdentifier(common.PARSER_RULE_CONTEXT_ENUM_MEMBER_NAME)
	return b.parseEnumMemberRhs(metadata, identifierNode)
}

func (b *ballerinaParser) parseEnumMemberRhs(metadata cst.TransientNode, identifierNode cst.TransientNode) cst.TransientNode {
	var equalToken cst.TransientNode
	var constExprNode cst.TransientNode
	switch b.peek().Kind() {
	case cst.EQUAL_TOKEN:
		equalToken = b.parseAssignOp()
		constExprNode = b.parseExpression()
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		equalToken = cst.TransientNode{}
		constExprNode = cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ENUM_MEMBER_RHS)
		return b.parseEnumMemberRhs(metadata, identifierNode)
	}
	return b.builder.CreateEnumMemberNode(metadata, identifierNode, equalToken, constExprNode)
}

func (b *ballerinaParser) parseEnumMemberEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_ENUM_MEMBER_END)
		return b.parseEnumMemberEnd()
	}
}

func (b *ballerinaParser) parseTransactionStmtOrVarDecl(annots cst.TransientNode, qualifiers []cst.TransientNode, transactionKeyword cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) parseTransactionStatement(transactionKeyword cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_TRANSACTION_STMT)
	blockStmt := b.parseBlockNode()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateTransactionStatementNode(transactionKeyword, blockStmt, onFailClause)
}

func (b *ballerinaParser) parseCommitAction() cst.TransientNode {
	commitKeyword := b.parseCommitKeyword()
	return b.builder.CreateCommitActionNode(commitKeyword)
}

func (b *ballerinaParser) parseCommitKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.COMMIT_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_COMMIT_KEYWORD)
		return b.parseCommitKeyword()
	}
}

func (b *ballerinaParser) parseRetryStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_RETRY_STMT)
	retryKeyword := b.parseRetryKeyword()
	retryStmt := b.parseRetryKeywordRhs(retryKeyword)
	return retryStmt
}

func (b *ballerinaParser) parseRetryKeywordRhs(retryKeyword cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.LT_TOKEN:
		return b.parseRetryTypeParamRhs(retryKeyword, b.parseTypeParameter())
	case cst.OPEN_PAREN_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.TRANSACTION_KEYWORD:
		return b.parseRetryTypeParamRhs(retryKeyword, cst.TransientNode{})
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RETRY_KEYWORD_RHS)
		return b.parseRetryKeywordRhs(retryKeyword)
	}
}

func (b *ballerinaParser) parseRetryTypeParamRhs(retryKeyword cst.TransientNode, typeParam cst.TransientNode) cst.TransientNode {
	var args cst.TransientNode
	switch b.peek().Kind() {
	case cst.OPEN_PAREN_TOKEN:
		args = b.parseParenthesizedArgList()
	case cst.OPEN_BRACE_TOKEN,
		cst.TRANSACTION_KEYWORD:
		args = cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_RETRY_TYPE_PARAM_RHS)
		return b.parseRetryTypeParamRhs(retryKeyword, typeParam)
	}
	blockStmt := b.parseRetryBody()
	b.endContext()
	onFailClause := b.parseOptionalOnFailClause()
	return b.builder.CreateRetryStatementNode(retryKeyword, typeParam, args, blockStmt, onFailClause)
}

func (b *ballerinaParser) parseRetryBody() cst.TransientNode {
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

func (b *ballerinaParser) parseOptionalOnFailClause() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.ON_KEYWORD {
		return b.parseOnFailClause()
	}
	if b.isEndOfRegularCompoundStmt(nextToken.Kind()) {
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseOnFailClause() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ON_FAIL_CLAUSE)
	onKeyword := b.parseOnKeyword()
	failKeyword := b.parseFailKeyword()
	typedBindingPattern := b.parseOnfailOptionalBP()
	blockStatement := b.parseBlockNode()
	b.endContext()
	return b.builder.CreateOnFailClauseNode(onKeyword, failKeyword, typedBindingPattern,
		blockStatement)
}

func (b *ballerinaParser) parseOnfailOptionalBP() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.OPEN_BRACE_TOKEN {
		return cst.TransientNode{}
	} else if b.isTypeStartingToken(nextToken.Kind()) {
		return b.parseTypedBindingPattern()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_ON_FAIL_OPTIONAL_BINDING_PATTERN)
		return b.parseOnfailOptionalBP()
	}
}

func (b *ballerinaParser) parseTypedBindingPattern() cst.TransientNode {
	typeDescriptor := b.parseTypeDescriptorWithoutQualifiers(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true, false, typePrecedenceDefault)
	bindingPattern := b.parseBindingPattern()
	return b.builder.CreateTypedBindingPatternNode(typeDescriptor, bindingPattern)
}

func (b *ballerinaParser) parseRetryKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.RETRY_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_RETRY_KEYWORD)
		return b.parseRetryKeyword()
	}
}

func (b *ballerinaParser) parseRollbackStatement() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ROLLBACK_STMT)
	rollbackKeyword := b.parseRollbackKeyword()
	var expression cst.TransientNode
	if b.peek().Kind() == cst.SEMICOLON_TOKEN {
		expression = cst.TransientNode{}
	} else {
		expression = b.parseExpression()
	}
	semicolon := b.parseSemicolon()
	b.endContext()
	return b.builder.CreateRollbackStatementNode(rollbackKeyword, expression, semicolon)
}

func (b *ballerinaParser) parseRollbackKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.ROLLBACK_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_ROLLBACK_KEYWORD)
		return b.parseRollbackKeyword()
	}
}

func (b *ballerinaParser) parseTransactionalExpression() cst.TransientNode {
	transactionalKeyword := b.parseTransactionalKeyword()
	return b.builder.CreateTransactionalExpressionNode(transactionalKeyword)
}

func (b *ballerinaParser) parseTransactionalKeyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.TRANSACTIONAL_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_TRANSACTIONAL_KEYWORD)
		return b.parseTransactionalKeyword()
	}
}

func (b *ballerinaParser) parseByteArrayLiteral() cst.TransientNode {
	var ty cst.TransientNode
	if b.peek().Kind() == cst.BASE16_KEYWORD {
		ty = b.parseBase16Keyword()
	} else {
		ty = b.parseBase64Keyword()
	}
	startingBackTick := b.parseBacktickToken(common.PARSER_RULE_CONTEXT_TEMPLATE_START)
	if startingBackTick.IsMissing() {
		startingBackTick = b.builder.MissingToken(cst.BACKTICK_TOKEN)
		endingBackTick := b.builder.MissingToken(cst.BACKTICK_TOKEN)
		content := cst.TransientNode{}
		byteArrayLiteral := b.builder.CreateByteArrayLiteralNode(ty, startingBackTick, content, endingBackTick)
		byteArrayLiteral = b.builder.AddDiagnostic(byteArrayLiteral, &common.ERROR_MISSING_BYTE_ARRAY_CONTENT)
		return byteArrayLiteral
	}
	content := b.parseByteArrayContent()
	return b.parseByteArrayLiteralWithContent(ty, startingBackTick, content)
}

func (b *ballerinaParser) parseByteArrayLiteralWithContent(typeKeyword cst.TransientNode, startingBackTick cst.TransientNode, byteArrayContent cst.TransientNode) cst.TransientNode {
	content := cst.TransientNode{}
	newStartingBackTick := startingBackTick
	items, ok := byteArrayContent, byteArrayContent.Kind() == cst.LIST
	if !ok {
		b.internalError("byteArrayContent is not a STNodeList")
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseBase16Keyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BASE16_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BASE16_KEYWORD)
		return b.parseBase16Keyword()
	}
}

func (b *ballerinaParser) parseBase64Keyword() cst.TransientNode {
	token := b.peek()
	if token.Kind() == cst.BASE64_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_BASE64_KEYWORD)
		return b.parseBase64Keyword()
	}
}

func (b *ballerinaParser) parseByteArrayContent() cst.TransientNode {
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

func (b *ballerinaParser) parseXMLFilterExpression(lhsExpr cst.TransientNode) cst.TransientNode {
	xmlNamePatternChain := b.parseXMLFilterExpressionRhs()
	return b.builder.CreateXMLFilterExpressionNode(lhsExpr, xmlNamePatternChain)
}

func (b *ballerinaParser) parseXMLFilterExpressionRhs() cst.TransientNode {
	dotLTToken := b.parseDotLTToken()
	return b.parseXMLNamePatternChain(dotLTToken)
}

func (b *ballerinaParser) parseXMLNamePatternChain(startToken cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_XML_NAME_PATTERN)
	xmlNamePattern := b.parseXMLNamePattern()
	gtToken := b.parseGTToken()
	b.endContext()
	startToken = b.cloneWithDiagnosticIfListEmpty(xmlNamePattern, startToken,
		&common.ERROR_MISSING_XML_ATOMIC_NAME_PATTERN)
	return b.builder.CreateXMLNamePatternChainingNode(startToken, xmlNamePattern, gtToken)
}

func (b *ballerinaParser) parseXMLStepExtends() cst.TransientNode {
	nextToken := b.peek()
	if b.isEndOfXMLStepExtend(nextToken.Kind()) {
		return b.builder.EmptyList()
	}
	xmlStepExtendList := b.builder.Scratch()
	b.startContext(common.PARSER_RULE_CONTEXT_XML_STEP_EXTENDS)
	var stepExtension cst.TransientNode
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

func (b *ballerinaParser) parseXMLIndexedStepExtend() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MEMBER_ACCESS_KEY_EXPR)
	openBracket := b.parseOpenBracket()
	keyExpr := b.parseKeyExpr(true)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	return b.builder.CreateXMLStepIndexedExtendNode(openBracket, keyExpr, closeBracket)
}

func (b *ballerinaParser) parseXMLStepMethodCallExtend() cst.TransientNode {
	dotToken := b.parseDotToken()
	methodName := b.parseMethodName()
	parenthesizedArgsList := b.parseParenthesizedArgList()
	return b.builder.CreateXMLStepMethodCallExtendNode(dotToken, methodName, parenthesizedArgsList)
}

func (b *ballerinaParser) parseMethodName() cst.TransientNode {
	if b.isSpecialMethodName(b.peek()) {
		return b.getKeywordAsSimpleNameRef()
	}
	return b.builder.CreateSimpleNameReferenceNode(b.parseIdentifier(common.PARSER_RULE_CONTEXT_IDENTIFIER))
}

func (b *ballerinaParser) parseDotLTToken() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.DOT_LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_DOT_LT_TOKEN)
		return b.parseDotLTToken()
	}
}

func (b *ballerinaParser) parseXMLNamePattern() cst.TransientNode {
	var xmlAtomicNamePatternList []cst.TransientNode
	nextToken := b.peek()
	if b.isEndOfXMLNamePattern(nextToken.Kind()) {
		return b.builder.List(xmlAtomicNamePatternList)
	}
	xmlAtomicNamePattern := b.parseXMLAtomicNamePattern()
	xmlAtomicNamePatternList = append(xmlAtomicNamePatternList, xmlAtomicNamePattern)
	var separator cst.TransientNode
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

func (b *ballerinaParser) parseXMLNamePatternSeparator() cst.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.PIPE_TOKEN:
		return b.consume()
	case cst.GT_TOKEN, cst.EOF_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_XML_NAME_PATTERN_RHS)
		return b.parseXMLNamePatternSeparator()
	}
}

func (b *ballerinaParser) parseXMLAtomicNamePattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_XML_ATOMIC_NAME_PATTERN)
	atomicNamePattern := b.parseXMLAtomicNamePatternBody()
	b.endContext()
	return atomicNamePattern
}

func (b *ballerinaParser) parseXMLAtomicNamePatternBody() cst.TransientNode {
	token := b.peek()
	var identifier cst.TransientNode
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

func (b *ballerinaParser) parseXMLAtomicNameIdentifier(identifier cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseXMLStepExpression(lhsExpr cst.TransientNode) cst.TransientNode {
	xmlStepStart := b.parseXMLStepStart()
	xmlStepExtends := b.parseXMLStepExtends()
	return b.builder.CreateXMLStepExpressionNode(lhsExpr, xmlStepStart, xmlStepExtends)
}

func (b *ballerinaParser) parseXMLStepStart() cst.TransientNode {
	token := b.peek()
	var startToken cst.TransientNode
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

func (b *ballerinaParser) parseSlashLTToken() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.SLASH_LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_SLASH_LT_TOKEN)
		return b.parseSlashLTToken()
	}
}

func (b *ballerinaParser) parseDoubleSlashDoubleAsteriskLTToken() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN)
		return b.parseDoubleSlashDoubleAsteriskLTToken()
	}
}

func (b *ballerinaParser) parseMatchStatement() cst.TransientNode {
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

func (b *ballerinaParser) parseMatchKeyword() cst.TransientNode {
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

func (b *ballerinaParser) parseMatchClause() cst.TransientNode {
	matchPatterns := b.parseMatchPatternList()
	matchGuard := b.parseMatchGuard()
	rightDoubleArrow := b.parseDoubleRightArrow()
	blockStmt := b.parseBlockNode()
	if b.isNodeListEmpty(matchPatterns) {
		identifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		constantPattern := b.builder.CreateSimpleNameReferenceNode(identifier)
		matchPatterns = b.builder.List([]cst.TransientNode{constantPattern})
		errorCode := &common.ERROR_MISSING_MATCH_PATTERN
		if matchGuard.IsPresent() {
			matchGuard = b.builder.AddDiagnostic(matchGuard, errorCode)
		} else {
			rightDoubleArrow = b.builder.AddDiagnostic(rightDoubleArrow, errorCode)
		}
	}
	return b.builder.CreateMatchClauseNode(matchPatterns, matchGuard, rightDoubleArrow, blockStmt)
}

func (b *ballerinaParser) parseMatchGuard() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IF_KEYWORD:
		ifKeyword := b.parseIfKeyword()
		expr := b.parseExpressionWithMatchGuard(defaultOpPrecedence, true, false, true, false)
		return b.builder.CreateMatchGuardNode(ifKeyword, expr)
	case cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_OPTIONAL_MATCH_GUARD)
		return b.parseMatchGuard()
	}
}

func (b *ballerinaParser) parseMatchPatternList() cst.TransientNode {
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

func (b *ballerinaParser) parseMatchPattern() cst.TransientNode {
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

func (b *ballerinaParser) parseMatchPatternListMemberRhs() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.PIPE_TOKEN:
		return b.parsePipeToken()
	case cst.IF_KEYWORD, cst.RIGHT_DOUBLE_ARROW_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_MATCH_PATTERN_LIST_MEMBER_RHS)
		return b.parseMatchPatternListMemberRhs()
	}
}

func (b *ballerinaParser) parseVarTypedBindingPattern() cst.TransientNode {
	varKeyword := b.parseVarKeyword()
	varTypeDesc := b.createBuiltinSimpleNameReference(varKeyword)
	bindingPattern := b.parseBindingPattern()
	return b.builder.CreateTypedBindingPatternNode(varTypeDesc, bindingPattern)
}

func (b *ballerinaParser) parseVarKeyword() cst.TransientNode {
	nextToken := b.peek()
	if nextToken.Kind() == cst.VAR_KEYWORD {
		return b.consume()
	} else {
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_VAR_KEYWORD)
		return b.parseVarKeyword()
	}
}

func (b *ballerinaParser) parseListMatchPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LIST_MATCH_PATTERN)
	openBracketToken := b.parseOpenBracket()
	var matchPatternList []cst.TransientNode
	var listMatchPatternMemberRhs cst.TransientNode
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

func (b *ballerinaParser) parseListMatchPatternMember() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestMatchPattern()
	default:
		return b.parseMatchPattern()
	}
}

func (b *ballerinaParser) parseRestMatchPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_REST_MATCH_PATTERN)
	ellipsisToken := b.parseEllipsis()
	varKeywordToken := b.parseVarKeyword()
	variableName := b.parseVariableName()
	b.endContext()
	simpleNameReferenceNode := b.builder.CreateSimpleNameReferenceNode(variableName)
	return b.builder.CreateRestMatchPatternNode(ellipsisToken, varKeywordToken, simpleNameReferenceNode)
}

func (b *ballerinaParser) parseListMatchPatternMemberRhs() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN, cst.EOF_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_LIST_MATCH_PATTERN_MEMBER_RHS)
		return b.parseListMatchPatternMemberRhs()
	}
}

func (b *ballerinaParser) parseMappingMatchPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_MATCH_PATTERN)
	openBraceToken := b.parseOpenBrace()
	fieldMatchPatterns := b.parseFieldMatchPatternList()
	closeBraceToken := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateMappingMatchPatternNode(openBraceToken, fieldMatchPatterns, closeBraceToken)
}

func (b *ballerinaParser) parseFieldMatchPatternList() cst.TransientNode {
	var fieldMatchPatterns []cst.TransientNode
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

func (b *ballerinaParser) parseFieldMatchPatternListWithPatterns(fieldMatchPatterns []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) createMissingFieldMatchPattern() cst.TransientNode {
	fieldName := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	colon := b.builder.MissingToken(cst.COLON_TOKEN)
	identifier := b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	matchPattern := b.builder.CreateSimpleNameReferenceNode(identifier)
	fieldMatchPatternMember := b.builder.CreateFieldMatchPatternNode(fieldName, colon, matchPattern)
	fieldMatchPatternMember = b.builder.AddDiagnostic(fieldMatchPatternMember, &common.ERROR_MISSING_FIELD_MATCH_PATTERN_MEMBER)
	return fieldMatchPatternMember
}

func (b *ballerinaParser) invalidateExtraFieldMatchPatterns(fieldMatchPatterns []cst.TransientNode) {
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

func (b *ballerinaParser) parseFieldMatchPatternMember() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return b.ParseFieldMatchPattern()
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestMatchPattern()
	case cst.CLOSE_BRACE_TOKEN, cst.EOF_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_FIELD_MATCH_PATTERNS_START)
		return b.parseFieldMatchPatternMember()
	}
}

func (b *ballerinaParser) ParseFieldMatchPattern() cst.TransientNode {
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

func (b *ballerinaParser) parseFieldMatchPatternRhs() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN, cst.EOF_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_FIELD_MATCH_PATTERN_MEMBER_RHS)
		return b.parseFieldMatchPatternRhs()
	}
}

func (b *ballerinaParser) parseErrorMatchPatternOrConsPattern(typeRefOrConstExpr cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseErrorMatchPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_MATCH_PATTERN)
	error := b.consume()
	return b.parseErrorMatchPatternWithErrorKeyword(error)
}

func (b *ballerinaParser) parseErrorMatchPatternWithErrorKeyword(error cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	var typeRef cst.TransientNode
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		typeRef = cst.TransientNode{}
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

func (b *ballerinaParser) parseErrorMatchPatternWithErrorKeywordAndTypeRef(error cst.TransientNode, typeRef cst.TransientNode) cst.TransientNode {
	openParenthesisToken := b.parseOpenParenthesis()
	argListMatchPatternNode := b.parseErrorArgListMatchPatterns()
	closeParenthesisToken := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateErrorMatchPatternNode(error, typeRef, openParenthesisToken,
		argListMatchPatternNode, closeParenthesisToken)
}

func (b *ballerinaParser) parseErrorArgListMatchPatterns() cst.TransientNode {
	var argListMatchPatterns []cst.TransientNode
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
func (b *ballerinaParser) parseErrorFieldMatchPatterns(argListMatchPatterns []cst.TransientNode) []cst.TransientNode {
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

func (b *ballerinaParser) parseErrorArgListMatchPatternEnd(currentCtx common.ParserRuleContext) cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.consume()
	case cst.CLOSE_PAREN_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), currentCtx)
		return b.parseErrorArgListMatchPatternEnd(currentCtx)
	}
}

func (b *ballerinaParser) parseErrorArgListMatchPattern(context common.ParserRuleContext) cst.TransientNode {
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

func (b *ballerinaParser) parseNamedArgOrSimpleMatchPattern() cst.TransientNode {
	constRefExpr := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_MATCH_PATTERN)
	if (constRefExpr.Kind() == cst.QUALIFIED_NAME_REFERENCE) || (b.peek().Kind() != cst.EQUAL_TOKEN) {
		return constRefExpr
	}
	simpleNameNode, ok := constRefExpr, cst.TypeOf(constRefExpr.Kind()) == cst.TypeSimpleNameReferenceNode
	if !ok {
		b.internalError("parseNamedArgOrSimpleMatchPattern: expected STSimpleNameReferenceNode")
		return cst.TransientNode{}
	}
	return b.parseNamedArgMatchPattern(b.builder.SimpleNameReferenceName(simpleNameNode))
}

func (b *ballerinaParser) parseNamedArgMatchPattern(identifier cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseMarkdownDocumentation() cst.TransientNode {
	markdownDocLineList := make([]cst.TransientNode, 0)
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

func (b *ballerinaParser) parseDocumentationString(documentationStringToken cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) appendParsedDocumentationLines(markdownDocLineList []cst.TransientNode, parsedDocLines cst.TransientNode) []cst.TransientNode {
	bucketCount := b.builder.ListLen(parsedDocLines)
	for i := range bucketCount {
		markdownDocLine := b.builder.ListAt(parsedDocLines, i)
		markdownDocLineList = append(markdownDocLineList, markdownDocLine)
	}
	return markdownDocLineList
}

func (b *ballerinaParser) parseStmtStartsWithTypeOrExpr(annots cst.TransientNode, qualifiers []cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	typeOrExpr := b.parseTypedBindingPatternOrExprWithQualifiers(qualifiers, true)
	return b.parseStmtStartsWithTypedBPOrExprRhs(annots, typeOrExpr)
}

func (b *ballerinaParser) parseStmtStartsWithTypedBPOrExprRhs(annots cst.TransientNode, typedBindingPatternOrExpr cst.TransientNode) cst.TransientNode {
	if typedBindingPatternOrExpr.Kind() == cst.TYPED_BINDING_PATTERN {
		b.switchContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
		res, _ := b.parseVarDeclRhs(annots, typedBindingPatternOrExpr)
		return res
	}
	expr := b.getExpression(typedBindingPatternOrExpr)
	expr = b.getExpression(b.parseExpressionRhs(expr, false, true))
	return b.parseStatementStartWithExprRhs(expr)
}

func (b *ballerinaParser) parseTypedBindingPatternOrExpr(allowAssignment bool) cst.TransientNode {
	typeDescQualifiers := make([]cst.TransientNode, 0)
	return b.parseTypedBindingPatternOrExprWithQualifiers(typeDescQualifiers, allowAssignment)
}

func (b *ballerinaParser) parseTypedBindingPatternOrExprWithQualifiers(qualifiers []cst.TransientNode, allowAssignment bool) cst.TransientNode {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	var typeOrExpr cst.TransientNode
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

func (b *ballerinaParser) parseTypedBindingPatternOrExprRhs(typeOrExpr cst.TransientNode, allowAssignment bool) cst.TransientNode {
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

func (b *ballerinaParser) createCaptureBPWithMissingVarName(lhsType cst.TransientNode, separatorToken cst.TransientNode, rhsType cst.TransientNode) cst.TransientNode {
	lhsType = b.getTypeDescFromExpr(lhsType)
	rhsType = b.getTypeDescFromExpr(rhsType)
	newTypeDesc := b.mergeTypes(lhsType, separatorToken, rhsType)
	identifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN), common.PARSER_RULE_CONTEXT_VARIABLE_NAME.GetErrorCode())
	captureBP := b.builder.CreateCaptureBindingPatternNode(identifier)
	return b.builder.CreateTypedBindingPatternNode(newTypeDesc, captureBP)
}

func (b *ballerinaParser) parseTypeBindingPatternStartsWithAmbiguousNode(typeDesc cst.TransientNode) cst.TransientNode {
	typeDesc = b.parseComplexTypeDescriptor(typeDesc, common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true)
	return b.parseTypedBindingPatternTypeRhs(typeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
}

func (b *ballerinaParser) parseTypedBPOrExprStartsWithOpenParenthesis() cst.TransientNode {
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

func (b *ballerinaParser) parseTypedDescOrExprStartsWithOpenParenthesis() cst.TransientNode {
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

func (b *ballerinaParser) parseTypeDescOrExpr() cst.TransientNode {
	return b.parseTypeDescOrExprWithQualifiers(nil)
}

func (b *ballerinaParser) parseTypeDescOrExprWithQualifiers(qualifiers []cst.TransientNode) cst.TransientNode {
	qualifiers = b.parseTypeDescQualifiers(qualifiers)
	nextToken := b.peek()
	var typeOrExpr cst.TransientNode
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

func (b *ballerinaParser) parseTypeOrExprStartWithEmptyParenthesis(openParen cst.TransientNode, closeParen cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseAnonFuncExprOrTypedBPWithFuncType(qualifiers []cst.TransientNode) cst.TransientNode {
	exprOrTypeDesc := b.parseAnonFuncExprOrFuncTypeDesc(qualifiers)
	if b.isAction(exprOrTypeDesc) || b.isExpression(exprOrTypeDesc.Kind()) {
		return exprOrTypeDesc
	}
	return b.parseTypedBindingPatternTypeRhs(exprOrTypeDesc, common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
}

func (b *ballerinaParser) parseAnonFuncExprOrFuncTypeDesc(qualifiers []cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_FUNC_TYPE_DESC_OR_ANON_FUNC)
	var qualifierList cst.TransientNode
	functionKeyword := b.parseFunctionKeyword()
	var funcSignature cst.TransientNode
	if b.peek().Kind() == cst.OPEN_PAREN_TOKEN {
		funcSignature = b.parseFuncSignature(true)
		nodes := b.createFuncTypeQualNodeList(qualifiers, functionKeyword, true)
		qualifierList = nodes[0]
		functionKeyword = nodes[1]
		b.endContext()
		return b.parseAnonFuncExprOrFuncTypeDescWithComponents(qualifierList, functionKeyword, funcSignature)
	}
	funcSignature = cst.TransientNode{}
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

func (b *ballerinaParser) parseAnonFuncExprOrFuncTypeDescWithComponents(qualifierList cst.TransientNode, functionKeyword cst.TransientNode, funcSignature cst.TransientNode) cst.TransientNode {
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
			return cst.TransientNode{}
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

func (b *ballerinaParser) parseTypeDescOrExprRhs(typeOrExpr cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	var typeDesc cst.TransientNode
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

func (b *ballerinaParser) isAmbiguous(node cst.TransientNode) bool {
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

func (b *ballerinaParser) isAllBasicLiterals(node cst.TransientNode) bool {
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

func (b *ballerinaParser) isNumericLiteral(node cst.TransientNode) bool {
	switch node.Kind() {
	case cst.NUMERIC_LITERAL:
		return true
	default:
		return false
	}
}

func (b *ballerinaParser) parseBindingPattern() cst.TransientNode {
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

func (b *ballerinaParser) parseBindingPatternStartsWithIdentifier() cst.TransientNode {
	argNameOrBindingPattern := b.parseQualifiedIdentifier(common.PARSER_RULE_CONTEXT_BINDING_PATTERN_STARTING_IDENTIFIER)
	secondToken := b.peek()
	if secondToken.Kind() == cst.OPEN_PAREN_TOKEN {
		b.startContext(common.PARSER_RULE_CONTEXT_ERROR_BINDING_PATTERN)
		error := b.builder.AddDiagnostic(b.builder.MissingToken(cst.ERROR_KEYWORD),
			common.PARSER_RULE_CONTEXT_ERROR_KEYWORD.GetErrorCode())
		return b.parseErrorBindingPatternWithTypeRef(error, argNameOrBindingPattern)
	}
	if argNameOrBindingPattern.Kind() != cst.SIMPLE_NAME_REFERENCE {
		var identifier cst.TransientNode
		identifier = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
		identifier = b.builder.WithLeadingSkipped(identifier, argNameOrBindingPattern,
			&common.ERROR_FIELD_BP_INSIDE_LIST_BP)
		return b.builder.CreateCaptureBindingPatternNode(identifier)
	}
	simpleNameNode, ok := argNameOrBindingPattern, cst.TypeOf(argNameOrBindingPattern.Kind()) == cst.TypeSimpleNameReferenceNode
	if !ok {
		b.internalError("parseBindingPatternStartsWithIdentifier: expected STSimpleNameReferenceNode")
		return cst.TransientNode{}
	}
	return b.createCaptureOrWildcardBP(b.builder.SimpleNameReferenceName(simpleNameNode))
}

func (b *ballerinaParser) createCaptureOrWildcardBP(varName cst.TransientNode) cst.TransientNode {
	var bindingPattern cst.TransientNode
	if b.isWildcardBP(varName) {
		bindingPattern = b.getWildcardBindingPattern(varName)
	} else {
		bindingPattern = b.builder.CreateCaptureBindingPatternNode(varName)
	}
	return bindingPattern
}

func (b *ballerinaParser) parseListBindingPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_LIST_BINDING_PATTERN)
	openBracket := b.parseOpenBracket()
	listBindingPattern, _ := b.parseListBindingPatternWithOpenBracket(openBracket, nil)
	b.endContext()
	return listBindingPattern
}

func (b *ballerinaParser) parseListBindingPatternWithOpenBracket(openBracket cst.TransientNode, bindingPatternsList []cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) parseListBindingPatternWithFirstMember(openBracket cst.TransientNode, firstMember cst.TransientNode, bindingPatterns []cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	member := firstMember
	token := b.peek()
	var listBindingPatternRhs cst.TransientNode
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

func (b *ballerinaParser) parseListBindingPatternMemberRhs() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseListBindingPatternMember() cst.TransientNode {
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

func (b *ballerinaParser) parseRestBindingPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_REST_BINDING_PATTERN)
	ellipsis := b.parseEllipsis()
	varName := b.parseVariableName()
	b.endContext()
	simpleNameReferenceNode := b.builder.CreateSimpleNameReferenceNode(varName)
	return b.builder.CreateRestBindingPatternNode(ellipsis, simpleNameReferenceNode)
}

func (b *ballerinaParser) parseTypedBindingPatternWithContext(context common.ParserRuleContext) cst.TransientNode {
	return b.parseTypedBindingPatternInner(nil, context)
}

func (b *ballerinaParser) parseTypedBindingPatternInner(qualifiers []cst.TransientNode, context common.ParserRuleContext) cst.TransientNode {
	typeDesc := b.parseTypeDescriptorWithinContext(qualifiers,
		common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN, true, false, typePrecedenceDefault)
	typeBindingPattern := b.parseTypedBindingPatternTypeRhs(typeDesc, context)
	return typeBindingPattern
}

func (b *ballerinaParser) parseMappingBindingPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN)
	openBrace := b.parseOpenBrace()
	token := b.peek()
	if b.isEndOfMappingBindingPattern(token.Kind()) {
		closeBrace := b.parseCloseBrace()
		bindingPatternsNode := b.builder.EmptyList()
		b.endContext()
		return b.builder.CreateMappingBindingPatternNode(openBrace, bindingPatternsNode, closeBrace)
	}
	var bindingPatterns []cst.TransientNode
	prevMember := b.parseMappingBindingPatternMember()
	if prevMember.Kind() != cst.REST_BINDING_PATTERN {
		bindingPatterns = append(bindingPatterns, prevMember)
	}
	res, _ := b.parseMappingBindingPatternInner(openBrace, bindingPatterns, prevMember)
	return res
}

func (b *ballerinaParser) parseMappingBindingPatternInner(openBrace cst.TransientNode, bindingPatterns []cst.TransientNode, prevMember cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	token := b.peek()
	var mappingBindingPatternRhs cst.TransientNode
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

func (b *ballerinaParser) parseMappingBindingPatternMember() cst.TransientNode {
	token := b.peek()
	switch token.Kind() {
	case cst.ELLIPSIS_TOKEN:
		return b.parseRestBindingPattern()
	default:
		return b.parseFieldBindingPattern()
	}
}

func (b *ballerinaParser) parseMappingBindingPatternEnd() cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACE_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(nextToken, common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN_END)
		return b.parseMappingBindingPatternEnd()
	}
}

func (b *ballerinaParser) parseFieldBindingPattern() cst.TransientNode {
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

func (b *ballerinaParser) parseFieldBindingPatternWithName(simpleNameReference cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseErrorTypeDescOrErrorBP(annots cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseAsErrorBindingPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
	return b.parseAssignmentStmtRhs(b.parseErrorBindingPattern())
}

func (b *ballerinaParser) parseAsErrorTypeDesc(annots cst.TransientNode) cst.TransientNode {
	finalKeyword := cst.TransientNode{}
	return b.parseVariableDecl(b.getAnnotations(annots), finalKeyword)
}

func (b *ballerinaParser) parseErrorBindingPattern() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ERROR_BINDING_PATTERN)
	error := b.parseErrorKeyword()
	return b.parseErrorBindingPatternWithKeyword(error)
}

func (b *ballerinaParser) parseErrorBindingPatternWithKeyword(error cst.TransientNode) cst.TransientNode {
	nextToken := b.peek()
	var typeRef cst.TransientNode
	switch nextToken.Kind() {
	case cst.OPEN_PAREN_TOKEN:
		typeRef = cst.TransientNode{}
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

func (b *ballerinaParser) parseErrorBindingPatternWithTypeRef(error cst.TransientNode, typeRef cst.TransientNode) cst.TransientNode {
	openParenthesis := b.parseOpenParenthesis()
	argListBindingPatterns := b.parseErrorArgListBindingPatterns()
	closeParenthesis := b.parseCloseParenthesis()
	b.endContext()
	return b.builder.CreateErrorBindingPatternNode(error, typeRef, openParenthesis,
		argListBindingPatterns, closeParenthesis)
}

func (b *ballerinaParser) parseErrorArgListBindingPatterns() cst.TransientNode {
	var argListBindingPatterns []cst.TransientNode
	if b.isEndOfErrorFieldBindingPatterns() {
		return b.builder.List(argListBindingPatterns)
	}
	return b.parseErrorArgListBindingPatternsWithList(argListBindingPatterns)
}

func (b *ballerinaParser) parseErrorArgListBindingPatternsWithList(argListBindingPatterns []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseErrorArgListBPWithoutErrorMsg(argListBindingPatterns []cst.TransientNode) cst.TransientNode {
	argEnd := b.parseErrorArgsBindingPatternEnd(common.PARSER_RULE_CONTEXT_ERROR_MESSAGE_BINDING_PATTERN_END)
	if !argEnd.IsPresent() {
		// null marks the end of args
		return b.builder.List(argListBindingPatterns)
	}
	secondArg := b.parseErrorArgListBindingPattern(common.PARSER_RULE_CONTEXT_ERROR_MESSAGE_BINDING_PATTERN_RHS, false)
	if !secondArg.IsPresent() { // depending on the recovery context we will not get null here
		b.internalError("assertion failed")
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseErrorArgListBPWithoutErrorMsgAndCause(argListBindingPatterns []cst.TransientNode, lastValidArgKind cst.SyntaxKind) cst.TransientNode {
	for !b.isEndOfErrorFieldBindingPatterns() {
		argEnd := b.parseErrorArgsBindingPatternEnd(common.PARSER_RULE_CONTEXT_ERROR_FIELD_BINDING_PATTERN_END)
		if !argEnd.IsPresent() {
			// null marks the end of args
			break
		}
		currentArg := b.parseErrorArgListBindingPattern(common.PARSER_RULE_CONTEXT_ERROR_FIELD_BINDING_PATTERN, false)
		if !currentArg.IsPresent() { // depending on the recovery context we will not get null here
			b.internalError("assertion failed")
			return cst.TransientNode{}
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

func (b *ballerinaParser) parseErrorArgsBindingPatternEnd(currentCtx common.ParserRuleContext) cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_PAREN_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), currentCtx)
		return b.parseErrorArgsBindingPatternEnd(currentCtx)
	}
}

func (b *ballerinaParser) parseErrorArgListBindingPattern(context common.ParserRuleContext, isFirstArg bool) cst.TransientNode {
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
			return cst.TransientNode{}
		}
		fallthrough
	default:
		b.recoverWithBlockContext(b.peek(), context)
		return b.parseErrorArgListBindingPattern(context, isFirstArg)
	}
}

func (b *ballerinaParser) parseNamedOrSimpleArgBindingPattern(argNameOrSimpleBindingPattern cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseTypedBindingPatternTypeRhs(typeDesc cst.TransientNode, context common.ParserRuleContext) cst.TransientNode {
	return b.parseTypedBindingPatternTypeRhsWithRoot(typeDesc, context, true)
}

func (b *ballerinaParser) parseTypedBindingPatternTypeRhsWithRoot(typeDesc cst.TransientNode, context common.ParserRuleContext, isRoot bool) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.IDENTIFIER_TOKEN, cst.OPEN_BRACE_TOKEN, cst.ERROR_KEYWORD:
		bindingPattern := b.parseBindingPattern()
		return b.builder.CreateTypedBindingPatternNode(typeDesc, bindingPattern)
	case cst.OPEN_BRACKET_TOKEN:
		typedBindingPattern := b.parseTypedBindingPatternOrMemberAccess(typeDesc, true, true, context)
		if typedBindingPattern.Kind() != cst.TYPED_BINDING_PATTERN {
			b.internalError("assertion failed")
			return cst.TransientNode{}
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

func (b *ballerinaParser) parseTypedBindingPatternOrMemberAccess(typeDescOrExpr cst.TransientNode, isTypedBindingPattern bool, allowAssignment bool, context common.ParserRuleContext) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	if b.isBracketedListEnd(b.peek().Kind()) {
		return b.parseAsArrayTypeDesc(typeDescOrExpr, openBracket, cst.TransientNode{}, context)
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
			var memberList []cst.TransientNode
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

func (b *ballerinaParser) parseAsMemberAccessExpr(typeNameOrExpr cst.TransientNode, openBracket cst.TransientNode, member cst.TransientNode) cst.TransientNode {
	member = b.parseExpressionRhs(member, false, true)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	keyExpr := b.builder.List([]cst.TransientNode{member})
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

func (b *ballerinaParser) parseBracketedListMember(isTypedBindingPattern bool) cst.TransientNode {
	nextToken := b.peek()

	switch nextToken.Kind() {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN, cst.HEX_INTEGER_LITERAL_TOKEN, cst.ASTERISK_TOKEN, cst.STRING_LITERAL_TOKEN:
		return b.parseBasicLiteral()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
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

func (b *ballerinaParser) parseAsArrayTypeDesc(typeDesc cst.TransientNode, openBracket cst.TransientNode, member cst.TransientNode, context common.ParserRuleContext) cst.TransientNode {
	typeDesc = b.getTypeDescFromExpr(typeDesc)
	b.switchContext(common.PARSER_RULE_CONTEXT_TYPE_DESC_IN_TYPE_BINDING_PATTERN)
	b.startContext(common.PARSER_RULE_CONTEXT_ARRAY_TYPE_DESCRIPTOR)
	closeBracket := b.parseCloseBracket()
	b.endContext()
	b.endContext()
	return b.parseTypedBindingPatternOrMemberAccessRhs(typeDesc, openBracket, member, closeBracket, true, true,
		context)
}

func (b *ballerinaParser) parseBracketedListMemberEnd() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN:
		return b.parseComma()
	case cst.CLOSE_BRACKET_TOKEN:
		return cst.TransientNode{}
	default:
		b.recoverWithBlockContext(b.peek(), common.PARSER_RULE_CONTEXT_BRACKETED_LIST_MEMBER_END)
		return b.parseBracketedListMemberEnd()
	}
}

func (b *ballerinaParser) parseTypedBindingPatternOrMemberAccessRhs(typeDescOrExpr cst.TransientNode, openBracket cst.TransientNode, member cst.TransientNode, closeBracket cst.TransientNode, isTypedBindingPattern bool, allowAssignment bool, context common.ParserRuleContext) cst.TransientNode {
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
		return cst.TransientNode{}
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

func (b *ballerinaParser) getKeyExpr(member cst.TransientNode) cst.TransientNode {
	if !member.IsPresent() {
		keyIdentifier := b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_KEY_EXPR_IN_MEMBER_ACCESS_EXPR)
		missingVarRef := b.builder.CreateSimpleNameReferenceNode(keyIdentifier)
		return b.builder.List([]cst.TransientNode{missingVarRef})
	}
	return b.builder.List([]cst.TransientNode{member})
}

func (b *ballerinaParser) createTypedBindingPattern(typeDescOrExpr cst.TransientNode, openBracket cst.TransientNode, member cst.TransientNode, closeBracket cst.TransientNode) cst.TransientNode {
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
		bindingPatterns = b.builder.List([]cst.TransientNode{bindingPattern})
	}
	bindingPattern := b.builder.CreateListBindingPatternNode(openBracket, bindingPatterns, closeBracket)
	typeDesc := b.getTypeDescFromExpr(typeDescOrExpr)
	return b.builder.CreateTypedBindingPatternNode(typeDesc, bindingPattern)
}

func (b *ballerinaParser) parseComplexTypeDescInTypedBPOrExprRhs(typeDescOrExpr cst.TransientNode, openBracket cst.TransientNode, member cst.TransientNode, closeBracket cst.TransientNode, isTypedBindingPattern bool) cst.TransientNode {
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

func (b *ballerinaParser) mergeTypes(lhsTypeDesc cst.TransientNode, pipeOrAndToken cst.TransientNode, rhsTypeDesc cst.TransientNode) cst.TransientNode {
	if pipeOrAndToken.Kind() == cst.PIPE_TOKEN {
		return b.mergeTypesWithUnion(lhsTypeDesc, pipeOrAndToken, rhsTypeDesc)
	} else {
		return b.mergeTypesWithIntersection(lhsTypeDesc, pipeOrAndToken, rhsTypeDesc)
	}
}

func (b *ballerinaParser) mergeTypesWithUnion(lhsTypeDesc cst.TransientNode, pipeToken cst.TransientNode, rhsTypeDesc cst.TransientNode) cst.TransientNode {
	if rhsTypeDesc.Kind() == cst.UNION_TYPE_DESC {
		return b.replaceLeftMostUnionWithAUnion(lhsTypeDesc, pipeToken, rhsTypeDesc)
	} else {
		return b.createUnionTypeDesc(lhsTypeDesc, pipeToken, rhsTypeDesc)
	}
}

func (b *ballerinaParser) mergeTypesWithIntersection(lhsTypeDesc cst.TransientNode, bitwiseAndToken cst.TransientNode, rhsTypeDesc cst.TransientNode) cst.TransientNode {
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
func (b *ballerinaParser) replaceLeftMostOperand(typeDesc cst.TransientNode, operator cst.TransientNode, binaryTypeDesc cst.TransientNode, createBinary func(cst.TransientNode, cst.TransientNode, cst.TransientNode) cst.TransientNode) cst.TransientNode {
	var leftTypeDesc cst.TransientNode
	switch cst.TypeOf(binaryTypeDesc.Kind()) {
	case cst.TypeUnionTypeDescriptorNode:
		leftTypeDesc = b.builder.UnionTypeDescriptorLeftTypeDesc(binaryTypeDesc)
	case cst.TypeIntersectionTypeDescriptorNode:
		leftTypeDesc = b.builder.IntersectionTypeDescriptorLeftTypeDesc(binaryTypeDesc)
	default:
		b.internalError("expected a union or intersection type descriptor")
		return cst.TransientNode{}
	}
	var newLeftTypeDesc cst.TransientNode
	if leftTypeDesc.Kind() == binaryTypeDesc.Kind() {
		newLeftTypeDesc = b.replaceLeftMostOperand(typeDesc, operator, leftTypeDesc, createBinary)
	} else {
		newLeftTypeDesc = createBinary(typeDesc, operator, leftTypeDesc)
	}
	return b.builder.Replace(binaryTypeDesc, leftTypeDesc, newLeftTypeDesc)
}

func (b *ballerinaParser) replaceLeftMostUnionWithAUnion(typeDesc cst.TransientNode, pipeToken cst.TransientNode, unionTypeDesc cst.TransientNode) cst.TransientNode {
	return b.replaceLeftMostOperand(typeDesc, pipeToken, unionTypeDesc, b.createUnionTypeDesc)
}

func (b *ballerinaParser) replaceLeftMostUnionWithAIntersection(typeDesc cst.TransientNode, bitwiseAndToken cst.TransientNode, unionTypeDesc cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) replaceLeftMostIntersectionWithAIntersection(typeDesc cst.TransientNode, bitwiseAndToken cst.TransientNode, intersectionTypeDesc cst.TransientNode) cst.TransientNode {
	return b.replaceLeftMostOperand(typeDesc, bitwiseAndToken, intersectionTypeDesc, b.createIntersectionTypeDesc)
}

func (b *ballerinaParser) getArrayTypeDesc(openBracket cst.TransientNode, member cst.TransientNode, closeBracket cst.TransientNode, lhsTypeDesc cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseUnionOrIntersectionToken() cst.TransientNode {
	token := b.peek()
	if (token.Kind() == cst.PIPE_TOKEN) || (token.Kind() == cst.BITWISE_AND_TOKEN) {
		return b.consume()
	} else {
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_UNION_OR_INTERSECTION_TOKEN)
		return b.parseUnionOrIntersectionToken()
	}
}

func (b *ballerinaParser) getBracketedListNodeType(memberNode cst.TransientNode, isTypedBindingPattern bool) cst.SyntaxKind {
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

func (b *ballerinaParser) parseStatementStartsWithOpenBracket(annots cst.TransientNode, possibleMappingField bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_OR_VAR_DECL_STMT)
	return b.parseStatementStartsWithOpenBracketWithRoot(annots, true, possibleMappingField)
}

func (b *ballerinaParser) parseMemberBracketedList() cst.TransientNode {
	annots := b.builder.EmptyList()
	return b.parseStatementStartsWithOpenBracketWithRoot(annots, false, false)
}

func (b *ballerinaParser) parseStatementStartsWithOpenBracketWithRoot(annots cst.TransientNode, isRoot bool, possibleMappingField bool) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_STMT_START_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	var memberList []cst.TransientNode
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

func (b *ballerinaParser) parseStatementStartBracketedListMember() cst.TransientNode {
	return b.parseStatementStartBracketedListMemberWithQualifiers(nil)
}

func (b *ballerinaParser) parseStatementStartBracketedListMemberWithQualifiers(qualifiers []cst.TransientNode) cst.TransientNode {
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
				return cst.TransientNode{}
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

func (b *ballerinaParser) parseRestBindingOrSpreadMember() cst.TransientNode {
	ellipsis := b.parseEllipsis()
	expr := b.parseExpression()
	if expr.Kind() == cst.SIMPLE_NAME_REFERENCE {
		return b.builder.CreateRestBindingPatternNode(ellipsis, expr)
	} else {
		return b.builder.CreateSpreadMemberNode(ellipsis, expr)
	}
}

// return result and modified memberList
func (b *ballerinaParser) parseAsTupleTypeDescOrListConstructor(annots cst.TransientNode, openBracket cst.TransientNode, memberList []cst.TransientNode, member cst.TransientNode, isRoot bool) (cst.TransientNode, []cst.TransientNode) {
	memberList = append(memberList, member)
	memberEnd := b.parseBracketedListMemberEnd()
	var tupleTypeDescOrListCons cst.TransientNode
	if !memberEnd.IsPresent() {
		closeBracket := b.parseCloseBracket()
		tupleTypeDescOrListCons = b.parseTupleTypeDescOrListConstructorRhs(openBracket, memberList, closeBracket, isRoot)
	} else {
		memberList = append(memberList, memberEnd)
		tupleTypeDescOrListCons, memberList = b.parseTupleTypeDescOrListConstructorWithBracketAndMembers(annots, openBracket, memberList, isRoot)
	}
	return tupleTypeDescOrListCons, memberList
}

func (b *ballerinaParser) parseTupleTypeDescOrListConstructor(annots cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	var memberList []cst.TransientNode
	result, _ := b.parseTupleTypeDescOrListConstructorWithBracketAndMembers(annots, openBracket, memberList, false)
	return result
}

func (b *ballerinaParser) parseTupleTypeDescOrListConstructorWithBracketAndMembers(annots cst.TransientNode, openBracket cst.TransientNode, memberList []cst.TransientNode, isRoot bool) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) parseTupleTypeDescOrListConstructorMember(annots cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) getParsingNodeTypeOfTupleTypeOrListCons(memberNode cst.TransientNode) cst.SyntaxKind {
	return b.getStmtStartBracketedListType(memberNode)
}

func (b *ballerinaParser) parseTupleTypeDescOrListConstructorRhs(openBracket cst.TransientNode, members []cst.TransientNode, closeBracket cst.TransientNode, isRoot bool) cst.TransientNode {
	var tupleTypeOrListConst cst.TransientNode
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

func (b *ballerinaParser) parseStmtStartsWithTupleTypeOrExprRhs(annots cst.TransientNode, tupleTypeOrListConst cst.TransientNode, isRoot bool) cst.TransientNode {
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

func (b *ballerinaParser) parseAsTupleTypeDesc(annots cst.TransientNode, openBracket cst.TransientNode, memberList []cst.TransientNode, member cst.TransientNode, isRoot bool) cst.TransientNode {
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

func (b *ballerinaParser) parseAsListBindingPatternWithMemberAndRoot(openBracket cst.TransientNode, memberList []cst.TransientNode, member cst.TransientNode, isRoot bool) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) parseAsListBindingPattern(openBracket cst.TransientNode, memberList []cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	memberList = b.getBindingPatternsList(memberList, true)
	b.switchContext(common.PARSER_RULE_CONTEXT_LIST_BINDING_PATTERN)
	listBindingPattern, memberList := b.parseListBindingPatternWithOpenBracket(openBracket, memberList)
	b.endContext()
	return listBindingPattern, memberList
}

func (b *ballerinaParser) parseAsListBindingPatternOrListConstructor(openBracket cst.TransientNode, memberList []cst.TransientNode, member cst.TransientNode, isRoot bool) (cst.TransientNode, []cst.TransientNode) {
	memberList = append(memberList, member)
	memberEnd := b.parseBracketedListMemberEnd()
	var listBindingPatternOrListCons cst.TransientNode
	if !memberEnd.IsPresent() {
		closeBracket := b.parseCloseBracket()
		listBindingPatternOrListCons = b.parseListBindingPatternOrListConstructorWithCloseBracket(openBracket, memberList, closeBracket, isRoot)
	} else {
		memberList = append(memberList, memberEnd)
		listBindingPatternOrListCons, memberList = b.parseListBindingPatternOrListConstructorInner(openBracket, memberList, isRoot)
	}
	return listBindingPatternOrListCons, memberList
}

func (b *ballerinaParser) getStmtStartBracketedListType(memberNode cst.TransientNode) cst.SyntaxKind {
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

func (b *ballerinaParser) isPossibleErrorBindingPattern(errorConstructor cst.TransientNode) bool {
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

func (b *ballerinaParser) isPosibleArgBindingPattern(arg cst.TransientNode) bool {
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

func (b *ballerinaParser) isPosibleBindingPattern(node cst.TransientNode) bool {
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
func (b *ballerinaParser) parseStatementStartBracketedListRhs(annots cst.TransientNode, openBracket cst.TransientNode, members []cst.TransientNode, closeBracket cst.TransientNode, isRoot bool, possibleMappingField bool) cst.TransientNode {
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

func (b *ballerinaParser) isWildcardBP(node cst.TransientNode) bool {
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

func (b *ballerinaParser) isUnderscoreToken(token cst.TransientNode) bool {
	return b.builder.Text(token) == "_"
}

func (b *ballerinaParser) getWildcardBindingPattern(identifier cst.TransientNode) cst.TransientNode {
	var underscore cst.TransientNode
	switch identifier.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		simpleNameNode, ok := identifier, cst.TypeOf(identifier.Kind()) == cst.TypeSimpleNameReferenceNode
		if !ok {
			b.internalError("getWildcardBindingPattern: expected STSimpleNameReferenceNode")
			return cst.TransientNode{}
		}
		varName := b.builder.SimpleNameReferenceName(simpleNameNode)
		nameToken, ok := varName, varName.IsToken()
		if !ok {
			b.internalError("getWildcardBindingPattern: expected STToken")
			return cst.TransientNode{}
		}
		underscore = b.getUnderscoreKeyword(nameToken)
		return b.builder.CreateWildcardBindingPatternNode(underscore)
	case cst.IDENTIFIER_TOKEN:
		identifierToken, ok := identifier, identifier.IsToken()
		if !ok {
			b.internalError("getWildcardBindingPattern: expected STToken")
			return cst.TransientNode{}
		}
		underscore = b.getUnderscoreKeyword(identifierToken)
		return b.builder.CreateWildcardBindingPatternNode(underscore)
	default:
		b.internalError("getWildcardBindingPattern: expected SIMPLE_NAME_REFERENCE or IDENTIFIER_TOKEN")
		return cst.TransientNode{}
	}
}

func (b *ballerinaParser) parseStatementStartsWithOpenBrace() cst.TransientNode {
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
	var stmt cst.TransientNode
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
		var stmts []cst.TransientNode
		stmts = append(stmts, member)
		statements := b.parseStatementsInner(stmts)
		closeBrace := b.parseCloseBrace()
		b.endContext()
		return b.builder.CreateBlockStatementNode(openBrace, statements, closeBrace)
	}
}

func (b *ballerinaParser) parseStmtAsMappingBindingPatternStart(openBrace cst.TransientNode, firstMappingField cst.TransientNode) cst.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_ASSIGNMENT_STMT)
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN)
	var bindingPatterns []cst.TransientNode
	if firstMappingField.Kind() != cst.REST_BINDING_PATTERN {
		bindingPatterns = append(bindingPatterns, b.getBindingPattern(firstMappingField, false))
	}
	mappingBP, _ := b.parseMappingBindingPatternInner(openBrace, bindingPatterns, firstMappingField)
	return b.parseAssignmentStmtRhs(mappingBP)
}

func (b *ballerinaParser) parseStmtAsMappingConstructorStart(openBrace cst.TransientNode, firstMember cst.TransientNode) cst.TransientNode {
	b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR)
	mappingCons := b.parseAsMappingConstructor(openBrace, nil, firstMember)
	expr := b.parseExpressionRhs(mappingCons, false, true)
	return b.parseStatementStartWithExprRhs(expr)
}

func (b *ballerinaParser) parseAsMappingConstructor(openBrace cst.TransientNode, members []cst.TransientNode, member cst.TransientNode) cst.TransientNode {
	members = append(members, member)
	members = b.getExpressionList(members, true)
	b.switchContext(common.PARSER_RULE_CONTEXT_MAPPING_CONSTRUCTOR)
	fields := b.finishParseMappingConstructorFields(members)
	closeBrace := b.parseCloseBrace()
	b.endContext()
	return b.builder.CreateMappingConstructorExpressionNode(openBrace, fields, closeBrace)
}

func (b *ballerinaParser) parseStmtAsMappingBPOrMappingConsStart(openBrace cst.TransientNode, member cst.TransientNode) cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_MAPPING_BP_OR_MAPPING_CONSTRUCTOR)
	var members []cst.TransientNode
	members = append(members, member)
	var bpOrConstructor cst.TransientNode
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

func (b *ballerinaParser) parseStatementStartingBracedListFirstMember(isOpenBraceMissing bool) cst.TransientNode {
	nextToken := b.peek()
	switch nextToken.Kind() {
	case cst.READONLY_KEYWORD:
		readonlyKeyword := b.parseReadonlyKeyword()
		return b.bracedListMemberStartsWithReadonly(readonlyKeyword)
	case cst.IDENTIFIER_TOKEN:
		readonlyKeyword := cst.TransientNode{}
		return b.parseIdentifierRhsInStmtStartingBrace(readonlyKeyword)
	case cst.STRING_LITERAL_TOKEN:
		key := b.parseStringLiteral()
		if b.peek().Kind() == cst.COLON_TOKEN {
			readonlyKeyword := cst.TransientNode{}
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
			readonlyKeyword := cst.TransientNode{}
			return b.parseIdentifierRhsInStmtStartingBrace(readonlyKeyword)
		}
		b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
		return b.parseStatements()
	}
}

func (b *ballerinaParser) bracedListMemberStartsWithReadonly(readonlyKeyword cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseIdentifierRhsInStmtStartingBrace(readonlyKeyword cst.TransientNode) cst.TransientNode {
	identifier := b.parseIdentifier(common.PARSER_RULE_CONTEXT_VARIABLE_REF)
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		colon := cst.TransientNode{}
		value := cst.TransientNode{}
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

func (b *ballerinaParser) parseQualifiedIdentifierRhsInStmtStartBrace(identifier cst.TransientNode, colon cst.TransientNode) cst.TransientNode {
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
		return b.builder.CreateSpecificFieldNode(cst.TransientNode{}, identifier, colon,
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

func (b *ballerinaParser) getBracedListType(member cst.TransientNode) cst.SyntaxKind {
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

func (b *ballerinaParser) parseMappingBindingPatterOrMappingConstructor() cst.TransientNode {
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

func (b *ballerinaParser) parseMappingBindingPatternOrMappingConstructor(openBrace cst.TransientNode, memberList []cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) parseMappingBindingPatterOrMappingConstructorMember() cst.TransientNode {
	switch b.peek().Kind() {
	case cst.IDENTIFIER_TOKEN:
		key := b.parseIdentifier(common.PARSER_RULE_CONTEXT_MAPPING_FIELD_NAME)
		return b.parseMappingFieldRhs(key)
	case cst.STRING_LITERAL_TOKEN:
		readonlyKeyword := cst.TransientNode{}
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

func (b *ballerinaParser) parseMappingFieldRhs(key cst.TransientNode) cst.TransientNode {
	var colon cst.TransientNode
	var valueExpr cst.TransientNode
	switch b.peek().Kind() {
	case cst.COLON_TOKEN:
		colon = b.parseColon()
		return b.parseMappingFieldValue(key, colon)
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		readonlyKeyword := cst.TransientNode{}
		colon = cst.TransientNode{}
		valueExpr = cst.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, key, colon, valueExpr)
	default:
		token := b.peek()
		b.recoverWithBlockContext(token, common.PARSER_RULE_CONTEXT_FIELD_BINDING_PATTERN_END)
		readonlyKeyword := cst.TransientNode{}
		return b.parseSpecificFieldRhs(readonlyKeyword, key)
	}
}

func (b *ballerinaParser) parseMappingFieldValue(key cst.TransientNode, colon cst.TransientNode) cst.TransientNode {
	var expr cst.TransientNode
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
	readonlyKeyword := cst.TransientNode{}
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

func (b *ballerinaParser) getTypeOfMappingBPOrMappingCons(memberNode cst.TransientNode) cst.SyntaxKind {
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

func (b *ballerinaParser) parseMappingBindingPatternOrMappingConstructorWithCloseBrace(openBrace cst.TransientNode, members []cst.TransientNode, closeBrace cst.TransientNode) cst.TransientNode {
	b.endContext()
	return b.builder.CreateAmbiguousCollectionNode(cst.MAPPING_BP_OR_MAPPING_CONSTRUCTOR, openBrace, b.builder.List(members), closeBrace)
}

func (b *ballerinaParser) parseAsMappingBindingPattern(openBrace cst.TransientNode, members []cst.TransientNode, member cst.TransientNode) (cst.TransientNode, []cst.TransientNode) {
	members = append(members, member)
	members = b.getBindingPatternsList(members, false)
	b.switchContext(common.PARSER_RULE_CONTEXT_MAPPING_BINDING_PATTERN)
	return b.parseMappingBindingPatternInner(openBrace, members, member)
}

func (b *ballerinaParser) parseListBindingPatternOrListConstructor() cst.TransientNode {
	b.startContext(common.PARSER_RULE_CONTEXT_BRACKETED_LIST)
	openBracket := b.parseOpenBracket()
	res, _ := b.parseListBindingPatternOrListConstructorInner(openBracket, nil, false)
	return res
}

// return result, and modified memberList
func (b *ballerinaParser) parseListBindingPatternOrListConstructorInner(openBracket cst.TransientNode, memberList []cst.TransientNode, isRoot bool) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) parseListBindingPatternOrListConstructorMember() cst.TransientNode {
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

func (b *ballerinaParser) getParsingNodeTypeOfListBPOrListCons(memberNode cst.TransientNode) cst.SyntaxKind {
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
func (b *ballerinaParser) parseAsListConstructor(openBracket cst.TransientNode, memberList []cst.TransientNode, member cst.TransientNode, isRoot bool) (cst.TransientNode, []cst.TransientNode) {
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

func (b *ballerinaParser) parseListBindingPatternOrListConstructorWithCloseBracket(openBracket cst.TransientNode, members []cst.TransientNode, closeBracket cst.TransientNode, isRoot bool) cst.TransientNode {
	var lbpOrListCons cst.TransientNode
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

func (b *ballerinaParser) parseMemberRhsInStmtStartWithBrace(identifier cst.TransientNode, colon cst.TransientNode, secondIdentifier cst.TransientNode, secondNameRef cst.TransientNode) cst.TransientNode {
	typedBPOrExpr := b.parseTypedBindingPatternOrMemberAccess(secondNameRef, false, true, common.PARSER_RULE_CONTEXT_AMBIGUOUS_STMT)
	if b.isExpression(typedBPOrExpr.Kind()) {
		return b.parseMemberWithExprInRhs(identifier, colon, secondIdentifier, typedBPOrExpr)
	}
	b.switchContext(common.PARSER_RULE_CONTEXT_BLOCK_STMT)
	b.startContext(common.PARSER_RULE_CONTEXT_VAR_DECL_STMT)
	varDeclQualifiers := []cst.TransientNode{}
	annots := b.builder.EmptyList()
	typedBP, ok := typedBPOrExpr, cst.TypeOf(typedBPOrExpr.Kind()) == cst.TypeTypedBindingPatternNode
	if !ok {
		b.internalError("expected STTypedBindingPatternNode")
		return cst.TransientNode{}
	}
	qualifiedNameRef := b.createQualifiedNameReferenceNode(identifier, colon, secondIdentifier)
	newTypeDesc := b.mergeQualifiedNameWithTypeDesc(qualifiedNameRef, b.builder.TypedBindingPatternTypeDescriptor(typedBP))
	newTypeBP := b.builder.CreateTypedBindingPatternNode(newTypeDesc, b.builder.TypedBindingPatternBindingPattern(typedBP))
	publicQualifier := cst.TransientNode{}
	res, _ := b.parseVarDeclRhsInner(annots, publicQualifier, varDeclQualifiers, newTypeBP, false)
	return res
}

func (b *ballerinaParser) parseMemberWithExprInRhs(identifier cst.TransientNode, colon cst.TransientNode, secondIdentifier cst.TransientNode, memberAccessExpr cst.TransientNode) cst.TransientNode {
	expr := b.parseExpressionRhs(memberAccessExpr, false, true)
	switch b.peek().Kind() {
	case cst.COMMA_TOKEN, cst.CLOSE_BRACE_TOKEN:
		b.switchContext(common.PARSER_RULE_CONTEXT_EXPRESSION_STATEMENT)
		readonlyKeyword := cst.TransientNode{}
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

func (b *ballerinaParser) parseInferredTypeDescDefaultOrExpression() cst.TransientNode {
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

func (b *ballerinaParser) parseInferredTypeDescDefaultOrExpressionInner(ltToken cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) mergeQualifiedNameWithExpr(qualifiedName cst.TransientNode, exprOrAction cst.TransientNode) cst.TransientNode {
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

func (b *ballerinaParser) mergeQualifiedNameWithTypeDesc(qualifiedName cst.TransientNode, typeDesc cst.TransientNode) cst.TransientNode {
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
func (b *ballerinaParser) listElements(list cst.TransientNode) []cst.TransientNode {
	elements := make([]cst.TransientNode, b.builder.ListLen(list))
	for i := range elements {
		elements[i] = b.builder.ListAt(list, i)
	}
	return elements
}

func (b *ballerinaParser) getTupleMemberList(ambiguousList []cst.TransientNode) []cst.TransientNode {
	var tupleMemberList []cst.TransientNode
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

func (b *ballerinaParser) getTypeDescFromExpr(expression cst.TransientNode) cst.TransientNode {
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
		var simpleTypeDescIdentifier cst.TransientNode
		simpleTypeDescIdentifier = b.builder.AddDiagnostic(b.builder.MissingToken(
			cst.IDENTIFIER_TOKEN), &common.ERROR_MISSING_TYPE_DESC)
		simpleTypeDescIdentifier = b.builder.WithTrailingSkipped(simpleTypeDescIdentifier, expression, nil)
		return b.builder.CreateSimpleNameReferenceNode(simpleTypeDescIdentifier)
	}
}

func (b *ballerinaParser) getBindingPatternsList(ambibuousList []cst.TransientNode, isListBP bool) []cst.TransientNode {
	var bindingPatterns []cst.TransientNode
	for _, item := range ambibuousList {
		bindingPatterns = append(bindingPatterns, b.getBindingPattern(item, isListBP))
	}
	return bindingPatterns
}

func (b *ballerinaParser) getBindingPattern(ambiguousNode cst.TransientNode, isListBP bool) cst.TransientNode {
	errorCode := common.ERROR_INVALID_BINDING_PATTERN
	if b.isEmpty(ambiguousNode) {
		return cst.TransientNode{}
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
			return cst.TransientNode{}
		}
		bindingPatternArgName := b.builder.SimpleNameReferenceName(argNameNode)
		return b.builder.CreateNamedArgBindingPatternNode(bindingPatternArgName, b.builder.NamedArgumentEqualsToken(ambiguousNode),
			b.getBindingPattern(b.builder.NamedArgumentExpression(ambiguousNode), false))
	case cst.REST_ARG:
		return b.builder.CreateRestBindingPatternNode(b.builder.RestArgumentEllipsis(ambiguousNode), b.builder.RestArgumentExpression(ambiguousNode))
	default:
		// Convert invalid forms to a binding pattern below.
	}
	var identifier cst.TransientNode
	identifier = b.builder.MissingToken(cst.IDENTIFIER_TOKEN)
	identifier = b.builder.WithLeadingSkipped(identifier, ambiguousNode, &errorCode)
	return b.builder.CreateCaptureBindingPatternNode(identifier)
}

func (b *ballerinaParser) getExpressionList(ambibuousList []cst.TransientNode, isMappingConstructor bool) []cst.TransientNode {
	var exprList []cst.TransientNode
	for _, item := range ambibuousList {
		exprList = append(exprList, b.getExpressionInner(item, isMappingConstructor))
	}
	return exprList
}

func (b *ballerinaParser) getExpression(ambiguousNode cst.TransientNode) cst.TransientNode {
	return b.getExpressionInner(ambiguousNode, false)
}

func (b *ballerinaParser) getExpressionInner(ambiguousNode cst.TransientNode, isInMappingConstructor bool) cst.TransientNode {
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
			var fieldNode cst.TransientNode
			if field.Kind() == cst.QUALIFIED_NAME_REFERENCE {
				readOnlyKeyword := cst.TransientNode{}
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
			return cst.TransientNode{}
		}
		keys, ok := b.builder.IndexedExpressionKeyExpression(indexedExpressionNode), b.builder.IndexedExpressionKeyExpression(indexedExpressionNode).Kind() == cst.LIST
		if !ok {
			b.internalError("getExpressionInner: expected STNodeList")
			return cst.TransientNode{}
		}
		if b.builder.ListLen(keys) != 0 {
			return ambiguousNode
		}
		lhsExpr := b.builder.IndexedExpressionContainerExpression(indexedExpressionNode)
		openBracket := b.builder.IndexedExpressionOpenBracket(indexedExpressionNode)
		closeBracket := b.builder.IndexedExpressionCloseBracket(indexedExpressionNode)
		missingVarRef := b.builder.CreateSimpleNameReferenceNode(b.builder.MissingToken(cst.IDENTIFIER_TOKEN))
		keyExpr := b.builder.List([]cst.TransientNode{missingVarRef})
		closeBracket = b.builder.AddDiagnostic(closeBracket, &common.ERROR_MISSING_KEY_EXPR_IN_MEMBER_ACCESS_EXPR)
		return b.builder.CreateIndexedExpressionNode(lhsExpr, openBracket, keyExpr, closeBracket)
	case cst.SIMPLE_NAME_REFERENCE, cst.QUALIFIED_NAME_REFERENCE, cst.COMPUTED_NAME_FIELD, cst.SPREAD_FIELD, cst.SPREAD_MEMBER:
		return ambiguousNode
	default:
		var simpleVarRef cst.TransientNode
		simpleVarRef = b.builder.AddDiagnostic(b.builder.MissingToken(cst.IDENTIFIER_TOKEN),
			&common.ERROR_MISSING_EXPRESSION)
		simpleVarRef = b.builder.WithTrailingSkipped(simpleVarRef, ambiguousNode, nil)
		return b.builder.CreateSimpleNameReferenceNode(simpleVarRef)
	}
}

func (b *ballerinaParser) getMappingField(identifier cst.TransientNode, colon cst.TransientNode, bindingPatternOrExpr cst.TransientNode) cst.TransientNode {
	simpleNameRef := b.builder.CreateSimpleNameReferenceNode(identifier)
	switch bindingPatternOrExpr.Kind() {
	case cst.LIST_BINDING_PATTERN,
		cst.MAPPING_BINDING_PATTERN:
		return b.builder.CreateFieldBindingPatternFullNode(simpleNameRef, colon, bindingPatternOrExpr)
	case cst.LIST_CONSTRUCTOR, cst.MAPPING_CONSTRUCTOR:
		readonlyKeyword := cst.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, identifier, colon, bindingPatternOrExpr)
	default:
		readonlyKeyword := cst.TransientNode{}
		return b.builder.CreateSpecificFieldNode(readonlyKeyword, identifier, colon, bindingPatternOrExpr)
	}
}

func (b *ballerinaParser) recoverWithBlockContext(nextToken cst.TransientNode, currentCtx common.ParserRuleContext) *solution {
	if b.isInsideABlock(nextToken) {
		return b.recover(nextToken, currentCtx, true)
	} else {
		return b.recover(nextToken, currentCtx, false)
	}
}

func (b *ballerinaParser) isInsideABlock(nextToken cst.TransientNode) bool {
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

func (b *ballerinaParser) isSpecialMethodName(token cst.TransientNode) bool {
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
	builder := cst.NewBuilder(fileName, content)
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

// GetLegacySyntaxTree parses content into a pointer-based syntax tree with the frozen legacy
// parser, attributing it to fileName (used for diagnostics and the syntax tree's text document).
//
//funcusage:test-hook the comparison test parses through the legacy path until slice 4
//shallow:allow the exported entry for tests
func GetLegacySyntaxTree(ctx *context.CompilerContext, fileName string, content string) (*st.SyntaxTree, error) {
	return legacy.GetSyntaxTree(ctx, fileName, content)
}

// getSimpleNameRefNode returns a name reference to identifier: for a builtin type name, a builtin
// simple name reference of that type's type descriptor kind holding the keyword of that name;
// otherwise a simple name reference.
func (b *ballerinaParser) getSimpleNameRefNode(identifier cst.TransientNode) cst.TransientNode {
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
func (b *ballerinaParser) getQualifiedNameRefNode(parentNode cst.TransientNode, leftMost bool) cst.TransientNode {
	if !parentNode.IsPresent() {
		return cst.TransientNode{}
	}
	if parentNode.Kind() == cst.LIST && b.builder.ListLen(parentNode) == 0 {
		return cst.TransientNode{}
	}
	if parentNode.Kind() == cst.QUALIFIED_NAME_REFERENCE {
		switch b.builder.Text(b.builder.QualifiedNameReferenceModulePrefix(parentNode)) {
		case "error", "future", "map", "object", "stream", "table", "transaction", "typedesc", "xml":
			return cst.TransientNode{}
		default:
			return parentNode
		}
	}
	var firstOrLastChild cst.TransientNode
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
	return cst.TransientNode{}
}
