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

package parser

import (
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/build"
	"github.com/ballerina-nutcracker/ballerina/parser/common"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// documentationParser is a parser for Ballerina documentation (markdown).
// Ballerina flavored markdown (BFM) is supported by the documentation.
// There is no error handler attached to this parser.
// In case of an error, simply missing token will be inserted.
type documentationParser struct {
	abstractParser
}

func newDocumentationParser(tokenReader *tokenReader) *documentationParser {
	parser := &documentationParser{}
	parser.abstractParser = newAbstractParserFromTokenReader(tokenReader)
	return parser
}

// reset prepares the parser to parse another documentation string, read by its token reader.
func (p *documentationParser) reset() {
	p.tokenReader.reset()
	p.invalidNodeInfoStack = p.invalidNodeInfoStack[:0]
	p.insertedToken = build.TransientNode{}
}

func (p *documentationParser) Parse() build.TransientNode {
	return p.parseDocumentationLines()
}

func (p *documentationParser) parseDocumentationLines() build.TransientNode {
	docLines := p.builder.Scratch()
	nextToken := p.peek()
	for nextToken.IsPresent() && nextToken.Kind() == cst.HASH_TOKEN {
		docLines = append(docLines, p.parseSingleDocumentationLine())
		nextToken = p.peek()
	}
	docLinesList := p.builder.List(docLines)
	p.builder.Release(docLines)
	return docLinesList
}

func (p *documentationParser) parseSingleDocumentationLine() build.TransientNode {
	hashToken := p.consume()
	nextToken := p.peek()
	if !nextToken.IsPresent() {
		return p.createMarkdownDocumentationLineNode(hashToken, p.builder.EmptyList())
	}

	switch nextToken.Kind() {
	case cst.PLUS_TOKEN:
		return p.parseParameterDocumentationLine(hashToken)
	case cst.DEPRECATION_LITERAL:
		return p.parseDeprecationDocumentationLine(hashToken)
	case cst.TRIPLE_BACKTICK_TOKEN, cst.DOUBLE_BACKTICK_TOKEN:
		return p.parseCodeBlockOrInlineCodeRef(hashToken)
	default:
		return p.parseDocumentationLine(hashToken)
	}
}

func (p *documentationParser) parseCodeBlockOrInlineCodeRef(startLineHash build.TransientNode) build.TransientNode {
	startBacktick := p.consume()
	nextToken := p.peek()
	if !nextToken.IsPresent() || !p.isInlineCodeRef(nextToken.Kind()) {
		return p.parseCodeBlock(startLineHash, startBacktick)
	}

	inlineCodeNode := p.parseInlineCode(startBacktick)
	docElements := []build.TransientNode{inlineCodeNode}
	p.parseDocElements(&docElements)
	docElementList := p.builder.List(docElements)
	return p.createMarkdownReferenceDocumentationLineNode(startLineHash, docElementList)
}

func (p *documentationParser) isInlineCodeRef(nextTokenKind cst.SyntaxKind) bool {
	nextNext := p.getNextNextToken()
	switch nextTokenKind {
	case cst.HASH_TOKEN:
		return nextNext.IsPresent() && nextNext.Kind() == cst.DOCUMENTATION_DESCRIPTION
	case cst.CODE_CONTENT:
		if !nextNext.IsPresent() {
			return true
		}
		return nextNext.Kind() != cst.HASH_TOKEN
	default:
		return true
	}
}

func (p *documentationParser) parseDeprecationDocumentationLine(hashToken build.TransientNode) build.TransientNode {
	deprecationLiteral := p.consume()
	docElements := p.parseDocumentationElements()
	docElements = append([]build.TransientNode{deprecationLiteral}, docElements...)
	docElementList := p.builder.List(docElements)
	return p.createMarkdownDeprecationDocumentationLineNode(hashToken, docElementList)
}

func (p *documentationParser) parseDocumentationLine(hashToken build.TransientNode) build.TransientNode {
	docElements := p.parseDocumentationElements()
	docElementList := p.builder.List(docElements)

	switch len(docElements) {
	case 0:
		// When documentation line is only a `#` token
		return p.createMarkdownDocumentationLineNode(hashToken, docElementList)
	case 1:
		docElement := docElements[0]
		if docElement.Kind() == cst.DOCUMENTATION_DESCRIPTION {
			return p.createMarkdownDocumentationLineNode(hashToken, docElementList)
		}
		fallthrough
	default:
		return p.createMarkdownReferenceDocumentationLineNode(hashToken, docElementList)
	}
}

func (p *documentationParser) parseDocumentationElements() []build.TransientNode {
	docElements := make([]build.TransientNode, 0)
	p.parseDocElements(&docElements)
	return docElements
}

func (p *documentationParser) parseDocElements(docElements *[]build.TransientNode) {
	var docElement build.TransientNode
	var referenceType build.TransientNode

	nextToken := p.peek()
	for nextToken.IsPresent() && !p.isEndOfIntermediateDocumentation(nextToken.Kind()) {
		switch nextToken.Kind() {
		case cst.DOCUMENTATION_DESCRIPTION:
			docElement = p.consume()
		case cst.CODE_CONTENT:
			token := p.consume()
			docElement = p.convertToDocDescriptionToken(token)
		case cst.DOUBLE_BACKTICK_TOKEN, cst.TRIPLE_BACKTICK_TOKEN:
			docElement = p.parseInlineCode(p.consume())
		case cst.BACKTICK_TOKEN:
			referenceType = build.TransientNode{}
			docElement = p.parseBallerinaNameRefOrInlineCodeRef(referenceType)
		default:
			if p.isDocumentReferenceType(nextToken.Kind()) {
				referenceType = p.consume()
				docElement = p.parseBallerinaNameRefOrInlineCodeRef(referenceType)
			} else {
				// We should not reach here.
				p.consume()
				nextToken = p.peek()
				continue
			}
		}

		*docElements = append(*docElements, docElement)
		nextToken = p.peek()
	}
}

func (p *documentationParser) convertToDocDescriptionToken(token build.TransientNode) build.TransientNode {
	return p.builder.WithoutDiagnostics(p.builder.Rekind(token, cst.DOCUMENTATION_DESCRIPTION))
}

func (p *documentationParser) convertToCodeContentToken(token build.TransientNode) build.TransientNode {
	return p.builder.WithoutDiagnostics(p.builder.Rekind(token, cst.CODE_CONTENT))
}

func (p *documentationParser) parseInlineCode(startBacktick build.TransientNode) build.TransientNode {
	codeDescription := p.parseInlineCodeContentToken()
	endBacktick := p.parseCodeEndBacktick(startBacktick.Kind())
	return p.createInlineCodeReferenceNode(startBacktick, codeDescription, endBacktick)
}

func (p *documentationParser) parseInlineCodeContentToken() build.TransientNode {
	token := p.peek()
	if !token.IsPresent() {
		return p.createMissingTokenWithDiagnostics(cst.CODE_CONTENT)
	}

	if token.Kind() == cst.CODE_CONTENT {
		return p.consume()
	} else if token.Kind() == cst.DOCUMENTATION_DESCRIPTION {
		token = p.consume()
		return p.convertToCodeContentToken(token)
	} else {
		return p.createMissingTokenWithDiagnostics(cst.CODE_CONTENT)
	}
}

func (p *documentationParser) parseCodeBlock(startLineHash build.TransientNode, startBacktick build.TransientNode) build.TransientNode {
	langAttribute := p.parseOptionalLangAttributeToken()
	codeLines := p.parseCodeLines()
	endLineHash := p.parseHashToken()
	endBacktick := p.parseCodeEndBacktick(startBacktick.Kind())

	// Handle any invalid tokens after the code block
	for p.peek().IsPresent() && !p.isEndOfIntermediateDocumentation(p.peek().Kind()) {
		invalidToken := p.consume()
		endBacktick = p.builder.WithTrailingSkipped(endBacktick, invalidToken,
			&common.WARNING_CANNOT_HAVE_DOCUMENTATION_INLINE_WITH_A_CODE_REFERENCE_BLOCK)
	}
	return p.createMarkdownCodeBlockNode(startLineHash, startBacktick, langAttribute, codeLines, endLineHash, endBacktick)
}

func (p *documentationParser) parseOptionalLangAttributeToken() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.CODE_CONTENT {
		return p.consume()
	} else {
		return build.TransientNode{}
	}
}

func (p *documentationParser) parseCodeLines() build.TransientNode {
	codeLineList := p.builder.Scratch()
	for !p.isEndOfCodeLines() {
		codeLineNode := p.parseCodeLine()
		codeLineList = append(codeLineList, codeLineNode)
	}
	codeLineListList := p.builder.List(codeLineList)
	p.builder.Release(codeLineList)
	return codeLineListList
}

func (p *documentationParser) parseCodeLine() build.TransientNode {
	hash := p.parseHashToken()
	var codeDescription build.TransientNode
	nextToken := p.peek()
	if nextToken.IsPresent() && nextToken.Kind() == cst.HASH_TOKEN {
		// We reach here, when the code line is empty
		codeDescription = p.createEmptyCodeContentToken()
	} else {
		codeDescription = p.parseInlineCodeContentToken()
	}
	return p.createMarkdownCodeLineNode(hash, codeDescription)
}

func (p *documentationParser) createEmptyCodeContentToken() build.TransientNode {
	return p.builder.Token(cst.CODE_CONTENT, 0, 0, 0, 0)
}

func (p *documentationParser) parseHashToken() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.HASH_TOKEN {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(cst.HASH_TOKEN)
	}
}

func (p *documentationParser) parseCodeEndBacktick(backtickKind cst.SyntaxKind) build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == backtickKind {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(backtickKind)
	}
}

func (p *documentationParser) isEndOfCodeLines() bool {
	nextToken := p.peek()
	if !nextToken.IsPresent() {
		return true
	}
	if nextToken.Kind() == cst.HASH_TOKEN {
		nextNextToken := p.getNextNextToken()
		if !nextNextToken.IsPresent() {
			return true
		}
		switch nextNextToken.Kind() {
		case cst.CODE_CONTENT, cst.HASH_TOKEN:
			return false
		default:
			return true
		}
	}
	return true
}

func (p *documentationParser) parseBallerinaNameRefOrInlineCodeRef(referenceType build.TransientNode) build.TransientNode {
	startBacktick := p.parseBacktickToken()
	isCodeRef := false
	var contentToken build.TransientNode
	referenceGenre := p.getReferenceGenre(referenceType)
	if p.isBallerinaNameRefTokenSequence(referenceGenre) {
		contentToken = p.parseNameReferenceContent()
	} else {
		contentToken = p.combineAndCreateCodeContentToken()
		if referenceGenre != referenceGenreNoKey {
			contentToken = p.builder.AddDiagnostic(contentToken, &common.WARNING_INVALID_BALLERINA_NAME_REFERENCE)
		} else {
			isCodeRef = true
		}
	}

	endBacktick := p.parseBacktickToken()

	if isCodeRef {
		return p.createInlineCodeReferenceNode(startBacktick, contentToken, endBacktick)
	} else {
		return p.createBallerinaNameReferenceNode(referenceType, startBacktick, contentToken, endBacktick)
	}
}

type referenceGenre int

const (
	referenceGenreNoKey referenceGenre = iota
	referenceGenreSpecialKey
	referenceGenreFunctionKey
)

type lookahead struct {
	offset int
}

func (p *documentationParser) isBallerinaNameRefTokenSequence(refGenre referenceGenre) bool {
	hasMatch := false
	la := &lookahead{offset: 1}

	switch refGenre {
	case referenceGenreSpecialKey:
		// Look for x, m:x match
		hasMatch = p.hasQualifiedIdentifier(la)
	case referenceGenreFunctionKey:
		// Look for x, m:x, x(), m:x(), T.y(), m:T.y() match
		hasMatch = p.hasBacktickExpr(la, true)
	case referenceGenreNoKey:
		// Look for x(), m:x(), T.y(), m:T.y() match
		hasMatch = p.hasBacktickExpr(la, false)
	}

	if !hasMatch {
		return false
	}

	peekToken := p.peekN(la.offset)
	return peekToken.IsPresent() && peekToken.Kind() == cst.BACKTICK_TOKEN
}

func (p *documentationParser) hasBacktickExpr(lookahead *lookahead, isFunctionKey bool) bool {
	if !p.hasQualifiedIdentifier(lookahead) {
		return false
	}

	nextToken := p.peekN(lookahead.offset)
	if !nextToken.IsPresent() {
		return isFunctionKey
	}

	if nextToken.Kind() == cst.OPEN_PAREN_TOKEN {
		return p.hasFuncSignature(lookahead)
	} else if nextToken.Kind() == cst.DOT_TOKEN {
		lookahead.offset++
		if !p.hasIdentifier(lookahead) {
			return false
		}
		return p.hasFuncSignature(lookahead)
	}

	return isFunctionKey
}

func (p *documentationParser) hasFuncSignature(lookahead *lookahead) bool {
	if !p.hasOpenParenthesis(lookahead) {
		return false
	}
	return p.hasCloseParenthesis(lookahead)
}

func (p *documentationParser) hasOpenParenthesis(lookahead *lookahead) bool {
	nextToken := p.peekN(lookahead.offset)
	if nextToken.IsPresent() && nextToken.Kind() == cst.OPEN_PAREN_TOKEN {
		lookahead.offset++
		return true
	}
	return false
}

func (p *documentationParser) hasCloseParenthesis(lookahead *lookahead) bool {
	nextToken := p.peekN(lookahead.offset)
	if nextToken.IsPresent() && nextToken.Kind() == cst.CLOSE_PAREN_TOKEN {
		lookahead.offset++
		return true
	}
	return false
}

func (p *documentationParser) hasQualifiedIdentifier(lookahead *lookahead) bool {
	if !p.hasIdentifier(lookahead) {
		return false
	}

	nextToken := p.peekN(lookahead.offset)
	if nextToken.IsPresent() && nextToken.Kind() == cst.COLON_TOKEN {
		lookahead.offset++
		return p.hasIdentifier(lookahead)
	}

	return true
}

func (p *documentationParser) hasIdentifier(lookahead *lookahead) bool {
	nextToken := p.peekN(lookahead.offset)
	if nextToken.IsPresent() && nextToken.Kind() == cst.IDENTIFIER_TOKEN {
		lookahead.offset++
		return true
	}
	return false
}

func (p *documentationParser) isDocumentReferenceType(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.TYPE_DOC_REFERENCE_TOKEN,
		cst.SERVICE_DOC_REFERENCE_TOKEN,
		cst.VARIABLE_DOC_REFERENCE_TOKEN,
		cst.VAR_DOC_REFERENCE_TOKEN,
		cst.ANNOTATION_DOC_REFERENCE_TOKEN,
		cst.MODULE_DOC_REFERENCE_TOKEN,
		cst.FUNCTION_DOC_REFERENCE_TOKEN,
		cst.PARAMETER_DOC_REFERENCE_TOKEN,
		cst.CONST_DOC_REFERENCE_TOKEN:
		return true
	default:
		return false
	}
}

func (p *documentationParser) parseParameterDocumentationLine(hashToken build.TransientNode) build.TransientNode {
	plusToken := p.consume()
	parameterName := p.parseParameterName()
	dashToken := p.parseMinusToken()

	docElements := p.parseDocumentationElements()
	docElementList := p.builder.List(docElements)

	var kind cst.SyntaxKind
	if parameterName.Kind() == cst.RETURN_KEYWORD {
		kind = cst.MARKDOWN_RETURN_PARAMETER_DOCUMENTATION_LINE
	} else {
		kind = cst.MARKDOWN_PARAMETER_DOCUMENTATION_LINE
	}
	return p.createMarkdownParameterDocumentationLineNode(kind, hashToken, plusToken, parameterName, dashToken, docElementList)
}

func (p *documentationParser) isEndOfIntermediateDocumentation(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.DOCUMENTATION_DESCRIPTION,
		cst.PLUS_TOKEN,
		cst.PARAMETER_NAME,
		cst.MINUS_TOKEN,
		cst.BACKTICK_TOKEN,
		cst.DOUBLE_BACKTICK_TOKEN,
		cst.TRIPLE_BACKTICK_TOKEN,
		cst.CODE_CONTENT,
		cst.RETURN_KEYWORD,
		cst.DEPRECATION_LITERAL:
		return false
	default:
		return !p.isDocumentReferenceType(kind)
	}
}

func (p *documentationParser) parseParameterName() build.TransientNode {
	token := p.peek()
	if !token.IsPresent() {
		return p.createMissingTokenWithDiagnostics(cst.PARAMETER_NAME)
	}
	tokenKind := token.Kind()
	if tokenKind == cst.PARAMETER_NAME || tokenKind == cst.RETURN_KEYWORD {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(cst.PARAMETER_NAME)
	}
}

func (p *documentationParser) parseMinusToken() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.MINUS_TOKEN {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(cst.MINUS_TOKEN)
	}
}

func (p *documentationParser) parseBacktickToken() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.BACKTICK_TOKEN {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(cst.BACKTICK_TOKEN)
	}
}

func (p *documentationParser) getReferenceGenre(referenceType build.TransientNode) referenceGenre {
	if !referenceType.IsPresent() || referenceType.Kind() == cst.NONE {
		return referenceGenreNoKey
	}
	if referenceType.Kind() == cst.FUNCTION_DOC_REFERENCE_TOKEN {
		return referenceGenreFunctionKey
	}
	return referenceGenreSpecialKey
}

func (p *documentationParser) combineAndCreateCodeContentToken() build.TransientNode {
	if !p.peek().IsPresent() || !p.isBacktickExprToken(p.peek().Kind()) {
		return p.createMissingTokenWithDiagnostics(cst.CODE_CONTENT)
	}

	var first build.TransientNode
	for p.peekN(2).IsPresent() && p.isBacktickExprToken(p.peekN(2).Kind()) {
		token := p.consume()
		if !first.IsPresent() {
			first = token
		}
	}
	last := p.consume()
	if !first.IsPresent() {
		first = last
	}

	// We do not capture leading minutiae in DOCUMENTATION_BACKTICK_EXPR lexer mode, so the merged
	// token's minutiae are the trailing minutiae of the last token.
	return p.builder.Merge(cst.CODE_CONTENT, first, last)
}

func (p *documentationParser) isBacktickExprToken(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.DOT_TOKEN,
		cst.COLON_TOKEN,
		cst.OPEN_PAREN_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.IDENTIFIER_TOKEN,
		cst.CODE_CONTENT:
		return true
	default:
		return false
	}
}

func (p *documentationParser) parseNameReferenceContent() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.IDENTIFIER_TOKEN {
		identifier := p.consume()
		return p.parseBacktickExpr(identifier)
	}
	identifier := p.createMissingTokenWithDiagnostics(cst.IDENTIFIER_TOKEN)
	return p.parseBacktickExpr(identifier)
}

func (p *documentationParser) parseBacktickExpr(identifier build.TransientNode) build.TransientNode {
	referenceName := p.parseQualifiedIdentifier(identifier)

	nextToken := p.peek()
	if !nextToken.IsPresent() {
		return referenceName
	}

	switch nextToken.Kind() {
	case cst.DOT_TOKEN:
		dotToken := p.consume()
		return p.parseMethodCall(referenceName, dotToken)
	case cst.OPEN_PAREN_TOKEN:
		return p.parseFuncCall(referenceName)
	default:
		return referenceName
	}
}

func (p *documentationParser) parseQualifiedIdentifier(identifier build.TransientNode) build.TransientNode {
	nextToken := p.peek()
	if nextToken.IsPresent() && nextToken.Kind() == cst.COLON_TOKEN {
		colon := p.consume()
		return p.parseQualifiedIdentifierWithColon(identifier, colon)
	}
	return p.builder.CreateSimpleNameReferenceNode(identifier)
}

func (p *documentationParser) parseQualifiedIdentifierWithColon(identifier build.TransientNode, colon build.TransientNode) build.TransientNode {
	refName := p.parseIdentifier()
	return p.builder.CreateQualifiedNameReferenceNode(identifier, colon, refName)
}

func (p *documentationParser) parseIdentifier() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.IDENTIFIER_TOKEN {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(cst.IDENTIFIER_TOKEN)
	}
}

func (p *documentationParser) parseFuncCall(referenceName build.TransientNode) build.TransientNode {
	openParen := p.parseOpenParenthesis()
	args := p.builder.EmptyList()
	closeParen := p.parseCloseParenthesis()
	return p.builder.CreateFunctionCallExpressionNode(referenceName, openParen, args, closeParen)
}

func (p *documentationParser) parseMethodCall(referenceName build.TransientNode, dotToken build.TransientNode) build.TransientNode {
	methodName := p.parseSimpleNameReference()
	openParen := p.parseOpenParenthesis()
	args := p.builder.EmptyList()
	closeParen := p.parseCloseParenthesis()
	return p.builder.CreateMethodCallExpressionNode(referenceName, dotToken, methodName, openParen, args, closeParen)
}

func (p *documentationParser) parseSimpleNameReference() build.TransientNode {
	identifier := p.parseIdentifier()
	return p.builder.CreateSimpleNameReferenceNode(identifier)
}

func (p *documentationParser) parseOpenParenthesis() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.OPEN_PAREN_TOKEN {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(cst.OPEN_PAREN_TOKEN)
	}
}

func (p *documentationParser) parseCloseParenthesis() build.TransientNode {
	token := p.peek()
	if token.IsPresent() && token.Kind() == cst.CLOSE_PAREN_TOKEN {
		return p.consume()
	} else {
		return p.createMissingTokenWithDiagnostics(cst.CLOSE_PAREN_TOKEN)
	}
}

func (p *documentationParser) createMissingTokenWithDiagnostics(expectedKind cst.SyntaxKind) build.TransientNode {
	warningCode := p.getDocWarningCode(expectedKind)
	return p.builder.AddDiagnostic(p.builder.MissingToken(expectedKind), warningCode)
}

func (p *documentationParser) getDocWarningCode(expectedKind cst.SyntaxKind) diagnostics.DiagnosticCode {
	var code diagnostics.DiagnosticCode
	switch expectedKind {
	case cst.HASH_TOKEN:
		code = &common.WARNING_MISSING_HASH_TOKEN
	case cst.BACKTICK_TOKEN:
		code = &common.WARNING_MISSING_SINGLE_BACKTICK_TOKEN
	case cst.DOUBLE_BACKTICK_TOKEN:
		code = &common.WARNING_MISSING_DOUBLE_BACKTICK_TOKEN
	case cst.TRIPLE_BACKTICK_TOKEN:
		code = &common.WARNING_MISSING_TRIPLE_BACKTICK_TOKEN
	case cst.IDENTIFIER_TOKEN:
		code = &common.WARNING_MISSING_IDENTIFIER_TOKEN
	case cst.OPEN_PAREN_TOKEN:
		code = &common.WARNING_MISSING_OPEN_PAREN_TOKEN
	case cst.CLOSE_PAREN_TOKEN:
		code = &common.WARNING_MISSING_CLOSE_PAREN_TOKEN
	case cst.MINUS_TOKEN:
		code = &common.WARNING_MISSING_HYPHEN_TOKEN
	case cst.PARAMETER_NAME:
		code = &common.WARNING_MISSING_PARAMETER_NAME
	case cst.CODE_CONTENT:
		code = &common.WARNING_MISSING_CODE_REFERENCE
	default:
		code = &common.WARNING_SYNTAX_WARNING
	}
	return code
}

func (p *documentationParser) createMarkdownDocumentationLineNode(hashToken build.TransientNode, documentationElements build.TransientNode) build.TransientNode {
	return p.builder.CreateMarkdownDocumentationLineNode(cst.MARKDOWN_DOCUMENTATION_LINE, hashToken, documentationElements)
}

func (p *documentationParser) createMarkdownDeprecationDocumentationLineNode(hashToken build.TransientNode, documentationElements build.TransientNode) build.TransientNode {
	return p.builder.CreateMarkdownDocumentationLineNode(cst.MARKDOWN_DEPRECATION_DOCUMENTATION_LINE, hashToken, documentationElements)
}

func (p *documentationParser) createMarkdownReferenceDocumentationLineNode(hashToken build.TransientNode, documentationElements build.TransientNode) build.TransientNode {
	return p.builder.CreateMarkdownDocumentationLineNode(cst.MARKDOWN_REFERENCE_DOCUMENTATION_LINE, hashToken, documentationElements)
}

func (p *documentationParser) createMarkdownParameterDocumentationLineNode(kind cst.SyntaxKind, hashToken build.TransientNode, plusToken build.TransientNode, parameterName build.TransientNode, dashToken build.TransientNode, docElementList build.TransientNode) build.TransientNode {
	return p.builder.CreateMarkdownParameterDocumentationLineNode(kind, hashToken, plusToken, parameterName, dashToken, docElementList)
}

func (p *documentationParser) createInlineCodeReferenceNode(startBacktick build.TransientNode, codeReference build.TransientNode, endBacktick build.TransientNode) build.TransientNode {
	return p.builder.CreateInlineCodeReferenceNode(startBacktick, codeReference, endBacktick)
}

func (p *documentationParser) createBallerinaNameReferenceNode(referenceType build.TransientNode, startBacktick build.TransientNode, nameReference build.TransientNode, endBacktick build.TransientNode) build.TransientNode {
	return p.builder.CreateBallerinaNameReferenceNode(referenceType, startBacktick, nameReference, endBacktick)
}

func (p *documentationParser) createMarkdownCodeBlockNode(startLineHashToken build.TransientNode, startBacktick build.TransientNode, langAttribute build.TransientNode, codeLines build.TransientNode, endLineHashToken build.TransientNode, endBacktick build.TransientNode) build.TransientNode {
	return p.builder.CreateMarkdownCodeBlockNode(startLineHashToken, startBacktick, langAttribute, codeLines, endLineHashToken, endBacktick)
}

func (p *documentationParser) createMarkdownCodeLineNode(hashToken build.TransientNode, codeDescription build.TransientNode) build.TransientNode {
	return p.builder.CreateMarkdownCodeLineNode(hashToken, codeDescription)
}
