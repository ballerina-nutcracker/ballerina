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

// Ported from XMLParser.java.

package parser

import (
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/build"
	"github.com/ballerina-nutcracker/ballerina/parser/common"
)

type xmlParser struct {
	abstractParser
	interpolationExprs []build.TransientNode
	interpIdx          int
}

func newXMLParser(tokenReader *tokenReader) *xmlParser {
	p := &xmlParser{
		tokenReader:          tokenReader,
		invalidNodeInfoStack: make([]invalidNodeInfo, 0),
		insertedToken:        build.TransientNode{},
		builder:              tokenReader.builder,
	}
	errorHandler := newXMLParserErrorHandlerFromTokenReader(tokenReader)
	p.errorHandler = &errorHandler
	return p
}

// reset prepares the parser to parse the XML content of another template, read by its token
// reader, whose interpolations are interpolationExprs.
func (p *xmlParser) reset(interpolationExprs []build.TransientNode) {
	p.tokenReader.reset()
	p.invalidNodeInfoStack = p.invalidNodeInfoStack[:0]
	p.insertedToken = build.TransientNode{}
	p.interpolationExprs = interpolationExprs
	p.interpIdx = 0
	handler := p.errorHandler.(*xmlParserErrorHandler)
	handler.resetState()
	handler.Self.(*xmlParserErrorHandler).resetState()
}

func (p *xmlParser) Parse() build.TransientNode {
	return p.parseXMLContent(false)
}

func (p *xmlParser) parseXMLContent(isInXMLElement bool) build.TransientNode {
	items := p.builder.Scratch()
	nextToken := p.peek()
	for !p.isEndOfXMLContent(nextToken.Kind(), isInXMLElement) {
		contentItem := p.parseXMLContentItem()
		items = append(items, contentItem)
		nextToken = p.peek()
	}
	itemsList := p.builder.List(items)
	p.builder.Release(items)
	return itemsList
}

func (p *xmlParser) isEndOfXMLContent(kind cst.SyntaxKind, isInXMLElement bool) bool {
	switch kind {
	case cst.EOF_TOKEN, cst.BACKTICK_TOKEN:
		return true
	case cst.LT_TOKEN:
		nextNextKind := p.getNextNextToken().Kind()
		return isInXMLElement && (nextNextKind == cst.SLASH_TOKEN || nextNextKind == cst.LT_TOKEN)
	default:
		return false
	}
}

func (p *xmlParser) parseXMLContentItem() build.TransientNode {
	switch p.peek().Kind() {
	case cst.LT_TOKEN:
		return p.parseXMLElement()
	case cst.XML_COMMENT_START_TOKEN:
		return p.parseXMLComment()
	case cst.XML_PI_START_TOKEN:
		return p.parseXMLPI()
	case cst.INTERPOLATION_START_TOKEN:
		return p.parseInterpolation()
	case cst.XML_CDATA_START_TOKEN:
		return p.parseXMLCdataSection()
	default:
		return p.parseXMLText()
	}
}

func (p *xmlParser) parseInterpolation() build.TransientNode {
	// Consume the synthetic INTERPOLATION_START_TOKEN ("${") and CLOSE_BRACE_TOKEN ("}")
	// emitted around the placeholder, and pull the pre-parsed expression off the queue.
	p.consume()
	p.consume()
	expr := p.interpolationExprs[p.interpIdx]
	p.interpIdx++
	return expr
}

func (p *xmlParser) parseXMLElement() build.TransientNode {
	startTag := p.parseXMLElementStartOrEmptyTag()
	if startTag.Kind() == cst.XML_EMPTY_ELEMENT {
		return startTag
	}

	content := p.parseXMLContent(true)
	endTag := p.parseXMLElementEndTag()
	return p.builder.CreateXMLElementNode(startTag, content, endTag)
}

func (p *xmlParser) parseXMLElementStartOrEmptyTag() build.TransientNode {
	p.startContext(common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG)
	tagOpen := p.parseLTToken()
	name := p.parseXMLNCName()

	p.startContext(common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES)
	attributes := make([]build.TransientNode, 0)
	nextToken := p.peek()
	for !p.isEndOfXMLAttributes(nextToken.Kind()) {
		attribute := p.parseXMLAttribute()
		if attribute.Kind() == cst.INTERPOLATION {
			if len(attributes) == 0 {
				name = p.builder.WithTrailingSkipped(name, attribute,
					&common.ERROR_INTERPOLATION_IS_NOT_ALLOWED_WITHIN_ELEMENT_TAGS)
			} else {
				attributes = p.updateLastNodeInListWithInvalidNode(attributes, attribute,
					&common.ERROR_INTERPOLATION_IS_NOT_ALLOWED_WITHIN_ELEMENT_TAGS)
			}
		} else {
			attributes = append(attributes, attribute)
		}
		nextToken = p.peek()
	}
	p.endContext()

	xmlAttributes := p.builder.List(attributes)
	return p.parseXMLElementTagEnd(tagOpen, name, xmlAttributes)
}

func (p *xmlParser) parseXMLElementTagEnd(tagOpen build.TransientNode, name build.TransientNode, attributes build.TransientNode) build.TransientNode {
	return p.parseXMLElementTagEndWithKind(p.peek().Kind(), tagOpen, name, attributes)
}

func (p *xmlParser) parseXMLElementTagEndWithKind(nextTokenKind cst.SyntaxKind, tagOpen build.TransientNode, name build.TransientNode, attributes build.TransientNode) build.TransientNode {
	switch nextTokenKind {
	case cst.SLASH_TOKEN:
		slash := p.parseSlashTokenForXML()
		tagClose := p.parseGTToken()
		p.endContext()
		return p.builder.CreateXMLEmptyElementNode(tagOpen, name, attributes, slash, tagClose)
	case cst.GT_TOKEN:
		tagClose := p.parseGTToken()
		p.endContext()
		return p.builder.CreateXMLStartTagNode(tagOpen, name, attributes, tagClose)
	default:
		sol := p.recover(p.peek(), common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG_END, false)
		return p.parseXMLElementTagEndWithKind(sol.TokenKind, tagOpen, name, attributes)
	}
}

func (p *xmlParser) parseSlashTokenForXML() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.SLASH_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_SLASH, false)
	return p.parseSlashTokenForXML()
}

func (p *xmlParser) parseXMLElementEndTag() build.TransientNode {
	p.startContext(common.PARSER_RULE_CONTEXT_XML_END_TAG)
	tagOpen := p.parseLTToken()
	slash := p.parseSlashTokenForXML()
	name := p.parseXMLNCName()
	tagClose := p.parseGTToken()
	p.endContext()
	return p.builder.CreateXMLEndTagNode(tagOpen, slash, name, tagClose)
}

func (p *xmlParser) parseLTToken() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.LT_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_LT_TOKEN, false)
	return p.parseLTToken()
}

func (p *xmlParser) parseGTToken() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.GT_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_GT_TOKEN, false)
	return p.parseGTToken()
}

func (p *xmlParser) parseXMLNCName() build.TransientNode {
	token := p.peek()
	switch token.Kind() {
	case cst.IDENTIFIER_TOKEN:
		return p.parseXMLQualifiedIdentifier(p.consume())
	case cst.INTERPOLATION_START_TOKEN:
		interpolation := p.parseInterpolation()
		xmlNCName := p.parseXMLNCName()
		return p.builder.WithLeadingSkipped(xmlNCName, interpolation,
			&common.ERROR_INTERPOLATION_IS_NOT_ALLOWED_FOR_XML_TAG_NAMES)
	default:
		p.recover(token, common.PARSER_RULE_CONTEXT_XML_NAME, false)
		return p.parseXMLNCName()
	}
}

func (p *xmlParser) parseXMLQualifiedIdentifier(identifier build.TransientNode) build.TransientNode {
	nextToken := p.peekN(1)
	if nextToken.Kind() != cst.COLON_TOKEN {
		return p.builder.CreateXMLSimpleNameNode(identifier)
	}

	nextNextToken := p.peekN(2)
	if nextNextToken.Kind() == cst.IDENTIFIER_TOKEN {
		colon := p.consume()
		varOrFuncName := p.builder.CreateXMLSimpleNameNode(p.consume())
		identifier = p.builder.CreateXMLSimpleNameNode(identifier)
		return p.builder.CreateXMLQualifiedNameNode(identifier, colon, varOrFuncName)
	}
	p.addInvalidTokenToNextToken(p.errorHandler.ConsumeInvalidToken())
	return p.parseXMLQualifiedIdentifier(identifier)
}

func (p *xmlParser) isEndOfXMLAttributes(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.EOF_TOKEN,
		cst.BACKTICK_TOKEN,
		cst.GT_TOKEN,
		cst.LT_TOKEN,
		cst.SLASH_TOKEN,
		cst.XML_COMMENT_START_TOKEN,
		cst.XML_PI_START_TOKEN,
		cst.XML_CDATA_START_TOKEN:
		return true
	default:
		return false
	}
}

func (p *xmlParser) parseXMLAttribute() build.TransientNode {
	if p.peek().Kind() == cst.INTERPOLATION_START_TOKEN {
		return p.parseInterpolation()
	}
	attributeName := p.parseXMLNCName()
	equalToken := p.parseAssignOpForXML()
	value := p.parseAttributeValue()
	return p.builder.CreateXMLAttributeNode(attributeName, equalToken, value)
}

func (p *xmlParser) parseAssignOpForXML() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.EQUAL_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_ASSIGN_OP, false)
	return p.parseAssignOpForXML()
}

func (p *xmlParser) parseAttributeValue() build.TransientNode {
	startQuote := p.parseXMLStartQuote(common.PARSER_RULE_CONTEXT_XML_QUOTE_START)
	items := p.builder.Scratch()
	nextToken := p.peek()
	for !p.isEndOfXMLAttributeValue(nextToken.Kind()) {
		contentItem := p.parseXMLCharacterSet()
		items = append(items, contentItem)
		nextToken = p.peek()
	}
	value := p.builder.List(items)
	p.builder.Release(items)
	endQuote := p.parseXMLStartQuote(common.PARSER_RULE_CONTEXT_XML_QUOTE_END)
	return p.builder.CreateXMLAttributeValue(startQuote, value, endQuote)
}

func (p *xmlParser) parseXMLStartQuote(ctx common.ParserRuleContext) build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.DOUBLE_QUOTE_TOKEN || token.Kind() == cst.SINGLE_QUOTE_TOKEN {
		return p.consume()
	}
	p.recover(token, ctx, false)
	return p.parseXMLStartQuote(ctx)
}

func (p *xmlParser) isEndOfXMLAttributeValue(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.EOF_TOKEN,
		cst.BACKTICK_TOKEN,
		cst.LT_TOKEN,
		cst.GT_TOKEN,
		cst.DOUBLE_QUOTE_TOKEN,
		cst.SINGLE_QUOTE_TOKEN,
		cst.IDENTIFIER_TOKEN:
		return true
	default:
		return false
	}
}

func (p *xmlParser) parseXMLText() build.TransientNode {
	switch p.peek().Kind() {
	case cst.INTERPOLATION_START_TOKEN, cst.EOF_TOKEN, cst.BACKTICK_TOKEN, cst.LT_TOKEN:
		return build.TransientNode{}
	default:
		content := p.parseCharData()
		return p.builder.CreateXMLTextNode(content)
	}
}

func (p *xmlParser) parseCharData() build.TransientNode {
	token := p.consume()
	if token.Kind() != cst.XML_TEXT_CONTENT {
		return p.builder.WithoutDiagnostics(p.builder.Rekind(token, cst.XML_TEXT_CONTENT))
	}
	return token
}

func (p *xmlParser) parseXMLComment() build.TransientNode {
	commentStart := p.parseXMLCommentStart()
	items := p.builder.Scratch()
	nextToken := p.peek()
	for !p.isEndOfXMLComment(nextToken.Kind()) {
		contentItem := p.parseXMLCharacterSet()
		items = append(items, contentItem)
		nextToken = p.peek()
	}
	content := p.builder.List(items)
	p.builder.Release(items)
	commentEnd := p.parseXMLCommentEnd()
	return p.builder.CreateXMLComment(commentStart, content, commentEnd)
}

func (p *xmlParser) parseXMLCommentStart() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.XML_COMMENT_START_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_XML_COMMENT_START, false)
	return p.parseXMLCommentStart()
}

func (p *xmlParser) parseXMLCommentEnd() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.XML_COMMENT_END_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_XML_COMMENT_END, false)
	return p.parseXMLCommentEnd()
}

func (p *xmlParser) isEndOfXMLComment(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.EOF_TOKEN, cst.BACKTICK_TOKEN, cst.LT_TOKEN, cst.GT_TOKEN, cst.XML_COMMENT_END_TOKEN:
		return true
	default:
		return false
	}
}

func (p *xmlParser) parseXMLCdataSection() build.TransientNode {
	cdataStart := p.consume()
	items := p.builder.Scratch()
	nextToken := p.peek()
	for !p.isEndOfXMLCdata(nextToken.Kind()) {
		contentItem := p.parseXMLCharacterSet()
		items = append(items, contentItem)
		nextToken = p.peek()
	}
	content := p.builder.List(items)
	p.builder.Release(items)
	cdataEnd := p.parseXMLCdataEnd()
	return p.builder.CreateXMLCDATANode(cdataStart, content, cdataEnd)
}

func (p *xmlParser) isEndOfXMLCdata(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.EOF_TOKEN, cst.BACKTICK_TOKEN, cst.XML_CDATA_END_TOKEN:
		return true
	default:
		return false
	}
}

func (p *xmlParser) parseXMLCdataEnd() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.XML_CDATA_END_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_XML_CDATA_END, false)
	return p.parseXMLCdataEnd()
}

func (p *xmlParser) parseXMLPI() build.TransientNode {
	p.startContext(common.PARSER_RULE_CONTEXT_XML_PI)
	piStart := p.parseXMLPIStart()
	target := p.parseXMLNCName()

	items := p.builder.Scratch()
	nextToken := p.peek()
	for !p.isEndOfXMLPI(nextToken.Kind()) {
		contentItem := p.parseXMLCharacterSet()
		items = append(items, contentItem)
		nextToken = p.peek()
	}
	data := p.builder.List(items)
	p.builder.Release(items)
	piEnd := p.parseXMLPIEnd()
	p.endContext()
	return p.builder.CreateXMLProcessingInstruction(piStart, target, data, piEnd)
}

func (p *xmlParser) parseXMLPIStart() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.XML_PI_START_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_XML_PI_START, false)
	return p.parseXMLPIStart()
}

func (p *xmlParser) parseXMLPIEnd() build.TransientNode {
	token := p.peek()
	if token.Kind() == cst.XML_PI_END_TOKEN {
		return p.consume()
	}
	p.recover(token, common.PARSER_RULE_CONTEXT_XML_PI_END, false)
	return p.parseXMLPIEnd()
}

func (p *xmlParser) isEndOfXMLPI(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.EOF_TOKEN, cst.BACKTICK_TOKEN, cst.LT_TOKEN, cst.GT_TOKEN, cst.XML_PI_END_TOKEN:
		return true
	default:
		return false
	}
}

func (p *xmlParser) parseXMLCharacterSet() build.TransientNode {
	switch p.peek().Kind() {
	case cst.XML_TEXT_CONTENT:
		return p.consume()
	case cst.INTERPOLATION_START_TOKEN:
		return p.parseInterpolation()
	default:
		p.internalError("xmlParser.parseXMLCharacterSet: unexpected token")
		return build.TransientNode{}
	}
}
