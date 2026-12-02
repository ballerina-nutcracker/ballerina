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

// Ported from XMLParserErrorHandler.java.

package parser

import (
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/parser/common"
)

var (
	xmlContentAlternatives = []common.ParserRuleContext{
		common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG,
		common.PARSER_RULE_CONTEXT_XML_TEXT,
		common.PARSER_RULE_CONTEXT_XML_END_TAG,
		common.PARSER_RULE_CONTEXT_XML_COMMENT_START,
		common.PARSER_RULE_CONTEXT_XML_PI,
		common.PARSER_RULE_CONTEXT_XML_CDATA_START,
	}
	xmlAttributesAlternatives = []common.ParserRuleContext{
		common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE,
		common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG_END,
	}
	xmlStartOrEmptyTagEndAlternatives = []common.ParserRuleContext{
		common.PARSER_RULE_CONTEXT_GT_TOKEN,
		common.PARSER_RULE_CONTEXT_SLASH,
	}
	xmlAttributeValueItemAlternatives = []common.ParserRuleContext{
		common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE_VALUE_TEXT,
		common.PARSER_RULE_CONTEXT_XML_QUOTE_END,
	}
	xmlPITargetRHSAlternatives = []common.ParserRuleContext{
		common.PARSER_RULE_CONTEXT_XML_PI_END,
		common.PARSER_RULE_CONTEXT_XML_PI_DATA,
	}
	xmlOptionalCDATAContentAlternatives = []common.ParserRuleContext{
		common.PARSER_RULE_CONTEXT_XML_CDATA_END,
		common.PARSER_RULE_CONTEXT_XML_CDATA_CONTENT,
	}
)

type xmlParserErrorHandler struct {
	abstractParserErrorHandlerBase
	abstractParserErrorHandlerMethods
}

func newXMLParserErrorHandlerFromTokenReader(tokenReader *tokenReader) xmlParserErrorHandler {
	p := xmlParserErrorHandler{
		abstractParserErrorHandlerBase: *newAbstractParserErrorHandlerBase(tokenReader),
	}
	p.Self = &p
	return p
}

func (p *xmlParserErrorHandler) HasAlternativePaths(currentCtx common.ParserRuleContext) bool {
	switch currentCtx {
	case common.PARSER_RULE_CONTEXT_XML_CONTENT,
		common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES,
		common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG_END,
		common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE_VALUE_ITEM,
		common.PARSER_RULE_CONTEXT_XML_PI_TARGET_RHS,
		common.PARSER_RULE_CONTEXT_XML_OPTIONAL_CDATA_CONTENT:
		return true
	default:
		return false
	}
}

func (p *xmlParserErrorHandler) SeekMatch(currentCtx common.ParserRuleContext, lookahead int, currentDepth int, isEntryPoint bool) recoveryResult {
	var hasMatch bool
	var skipRule bool
	matchingRulesCount := 0

	for currentDepth < lookaheadLimit {
		hasMatch = true
		skipRule = false
		nextToken := p.tokenReader.PeekN(lookahead)

		// Skip interpolation head + close brace so any underlying token lines up with the rule.
		if nextToken.Kind() == cst.INTERPOLATION_START_TOKEN {
			lookahead += 2
			nextToken = p.tokenReader.PeekN(lookahead)
		}

		switch currentCtx {
		case common.PARSER_RULE_CONTEXT_EOF:
			hasMatch = nextToken.Kind() == cst.EOF_TOKEN
		case common.PARSER_RULE_CONTEXT_LT_TOKEN:
			hasMatch = nextToken.Kind() == cst.LT_TOKEN
		case common.PARSER_RULE_CONTEXT_GT_TOKEN:
			hasMatch = nextToken.Kind() == cst.GT_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_NAME:
			hasMatch = nextToken.Kind() == cst.IDENTIFIER_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_TEXT:
			hasMatch = nextToken.Kind() == cst.XML_TEXT
		case common.PARSER_RULE_CONTEXT_SLASH:
			hasMatch = nextToken.Kind() == cst.SLASH_TOKEN
		case common.PARSER_RULE_CONTEXT_ASSIGN_OP:
			hasMatch = nextToken.Kind() == cst.EQUAL_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_COMMENT_START:
			hasMatch = nextToken.Kind() == cst.XML_COMMENT_START_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_COMMENT_CONTENT,
			common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE_VALUE_TEXT,
			common.PARSER_RULE_CONTEXT_XML_PI_DATA,
			common.PARSER_RULE_CONTEXT_XML_CDATA_CONTENT:
			hasMatch = nextToken.Kind() == cst.XML_TEXT_CONTENT
		case common.PARSER_RULE_CONTEXT_XML_COMMENT_END:
			hasMatch = nextToken.Kind() == cst.XML_COMMENT_END_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_PI_START:
			hasMatch = nextToken.Kind() == cst.XML_PI_START_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_PI_END:
			hasMatch = nextToken.Kind() == cst.XML_PI_END_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_QUOTE_START,
			common.PARSER_RULE_CONTEXT_XML_QUOTE_END:
			hasMatch = nextToken.Kind() == cst.DOUBLE_QUOTE_TOKEN || nextToken.Kind() == cst.SINGLE_QUOTE_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_CDATA_START:
			hasMatch = nextToken.Kind() == cst.XML_CDATA_START_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_CDATA_END:
			hasMatch = nextToken.Kind() == cst.XML_CDATA_END_TOKEN
		default:
			if p.HasAlternativePaths(currentCtx) {
				result := p.seekMatchInAlternativePaths(currentCtx, lookahead, currentDepth, matchingRulesCount, isEntryPoint)
				return result
			}
			skipRule = true
		}

		if !hasMatch {
			return p.fixAndContinue(currentCtx, lookahead, currentDepth, matchingRulesCount, isEntryPoint)
		}

		currentCtx = p.GetNextRule(currentCtx, lookahead+1)
		if !skipRule {
			currentDepth++
			matchingRulesCount++
			lookahead++
			isEntryPoint = false
		}
	}

	return recoveryResult{
		matches:  matchingRulesCount,
		solution: recoveryFix{Action: actionKeep, Ctx: currentCtx, TokenKind: p.GetExpectedTokenKind(currentCtx), depth: -1},
	}
}

func (p *xmlParserErrorHandler) seekMatchInAlternativePaths(currentCtx common.ParserRuleContext, lookahead int, currentDepth int, matchingRulesCount int, isEntryPoint bool) recoveryResult {
	var alternatives []common.ParserRuleContext
	switch currentCtx {
	case common.PARSER_RULE_CONTEXT_XML_CONTENT:
		alternatives = xmlContentAlternatives
	case common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES:
		alternatives = xmlAttributesAlternatives
	case common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG_END:
		alternatives = xmlStartOrEmptyTagEndAlternatives
	case common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE_VALUE_ITEM:
		alternatives = xmlAttributeValueItemAlternatives
	case common.PARSER_RULE_CONTEXT_XML_PI_TARGET_RHS:
		alternatives = xmlPITargetRHSAlternatives
	case common.PARSER_RULE_CONTEXT_XML_OPTIONAL_CDATA_CONTENT:
		alternatives = xmlOptionalCDATAContentAlternatives
	default:
		p.internalError("XMLParserErrorHandler.seekMatchInAlternativePaths: " + currentCtx.String())
		panic("no XML recovery alternatives")
	}
	return p.seekInAlternativesPaths(lookahead, currentDepth, matchingRulesCount, alternatives, isEntryPoint)
}

func (p *xmlParserErrorHandler) GetNextRule(currentCtx common.ParserRuleContext, nextLookahead int) common.ParserRuleContext {
	switch currentCtx {
	case common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG,
		common.PARSER_RULE_CONTEXT_XML_END_TAG,
		common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES,
		common.PARSER_RULE_CONTEXT_XML_PI:
		p.StartContext(currentCtx)
	}

	switch currentCtx {
	case common.PARSER_RULE_CONTEXT_EOF:
		return common.PARSER_RULE_CONTEXT_EOF
	case common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG,
		common.PARSER_RULE_CONTEXT_XML_END_TAG:
		return common.PARSER_RULE_CONTEXT_LT_TOKEN
	case common.PARSER_RULE_CONTEXT_LT_TOKEN:
		parent := p.GetParentContext()
		switch parent {
		case common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG:
			return common.PARSER_RULE_CONTEXT_XML_NAME
		case common.PARSER_RULE_CONTEXT_XML_END_TAG:
			return common.PARSER_RULE_CONTEXT_SLASH
		}
		p.internalError("< cannot exist in: " + parent.String())
		return common.PARSER_RULE_CONTEXT_EOF
	case common.PARSER_RULE_CONTEXT_GT_TOKEN,
		common.PARSER_RULE_CONTEXT_XML_PI_END:
		p.EndContext()
		return common.PARSER_RULE_CONTEXT_XML_CONTENT
	case common.PARSER_RULE_CONTEXT_XML_NAME:
		parent := p.GetParentContext()
		switch parent {
		case common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG:
			return common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES
		case common.PARSER_RULE_CONTEXT_XML_END_TAG:
			return common.PARSER_RULE_CONTEXT_GT_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES:
			return common.PARSER_RULE_CONTEXT_ASSIGN_OP
		case common.PARSER_RULE_CONTEXT_XML_PI:
			return common.PARSER_RULE_CONTEXT_XML_PI_TARGET_RHS
		}
		p.internalError("XML name cannot exist in: " + parent.String())
		return common.PARSER_RULE_CONTEXT_EOF
	case common.PARSER_RULE_CONTEXT_SLASH:
		parent := p.GetParentContext()
		switch parent {
		case common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES:
			p.EndContext()
			return common.PARSER_RULE_CONTEXT_GT_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG:
			return common.PARSER_RULE_CONTEXT_GT_TOKEN
		case common.PARSER_RULE_CONTEXT_XML_END_TAG:
			return common.PARSER_RULE_CONTEXT_XML_NAME
		}
		p.internalError("slash cannot exist in: " + parent.String())
		return common.PARSER_RULE_CONTEXT_EOF
	case common.PARSER_RULE_CONTEXT_ASSIGN_OP:
		return common.PARSER_RULE_CONTEXT_XML_QUOTE_START
	case common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE:
		return common.PARSER_RULE_CONTEXT_XML_NAME
	case common.PARSER_RULE_CONTEXT_XML_QUOTE_END:
		return common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES
	case common.PARSER_RULE_CONTEXT_XML_COMMENT_START:
		return common.PARSER_RULE_CONTEXT_XML_COMMENT_CONTENT
	case common.PARSER_RULE_CONTEXT_XML_COMMENT_CONTENT:
		return common.PARSER_RULE_CONTEXT_XML_COMMENT_END
	case common.PARSER_RULE_CONTEXT_XML_TEXT,
		common.PARSER_RULE_CONTEXT_XML_COMMENT_END:
		return common.PARSER_RULE_CONTEXT_XML_CONTENT
	case common.PARSER_RULE_CONTEXT_XML_PI:
		return common.PARSER_RULE_CONTEXT_XML_PI_START
	case common.PARSER_RULE_CONTEXT_XML_PI_START:
		return common.PARSER_RULE_CONTEXT_XML_NAME
	case common.PARSER_RULE_CONTEXT_XML_PI_DATA:
		return common.PARSER_RULE_CONTEXT_XML_PI_END
	case common.PARSER_RULE_CONTEXT_XML_QUOTE_START,
		common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE_VALUE_TEXT:
		return common.PARSER_RULE_CONTEXT_XML_ATTRIBUTE_VALUE_ITEM
	case common.PARSER_RULE_CONTEXT_XML_CDATA_START:
		return common.PARSER_RULE_CONTEXT_XML_OPTIONAL_CDATA_CONTENT
	case common.PARSER_RULE_CONTEXT_XML_CDATA_CONTENT:
		return common.PARSER_RULE_CONTEXT_XML_CDATA_END
	case common.PARSER_RULE_CONTEXT_XML_CDATA_END:
		return common.PARSER_RULE_CONTEXT_XML_CONTENT
	}
	p.internalError("cannot find the next rule for: " + currentCtx.String())
	return common.PARSER_RULE_CONTEXT_EOF
}

func (p *xmlParserErrorHandler) GetInsertSolution(ctx common.ParserRuleContext) *solution {
	kind := p.GetExpectedTokenKind(ctx)
	return &solution{recoveryFix: recoveryFix{Action: actionInsert, Ctx: ctx, TokenKind: kind, depth: -1}}
}

func (p *xmlParserErrorHandler) GetExpectedTokenKind(ctx common.ParserRuleContext) cst.SyntaxKind {
	switch ctx {
	case common.PARSER_RULE_CONTEXT_EOF:
		return cst.EOF_TOKEN
	case common.PARSER_RULE_CONTEXT_LT_TOKEN,
		common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG,
		common.PARSER_RULE_CONTEXT_XML_END_TAG:
		return cst.LT_TOKEN
	case common.PARSER_RULE_CONTEXT_GT_TOKEN:
		return cst.GT_TOKEN
	case common.PARSER_RULE_CONTEXT_SLASH:
		return cst.SLASH_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_KEYWORD:
		return cst.XML_KEYWORD
	case common.PARSER_RULE_CONTEXT_XML_NAME:
		return cst.IDENTIFIER_TOKEN
	case common.PARSER_RULE_CONTEXT_ASSIGN_OP:
		return cst.EQUAL_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_START_OR_EMPTY_TAG_END,
		common.PARSER_RULE_CONTEXT_XML_ATTRIBUTES:
		return cst.GT_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_CONTENT,
		common.PARSER_RULE_CONTEXT_XML_TEXT:
		return cst.BACKTICK_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_COMMENT_START:
		return cst.XML_COMMENT_START_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_COMMENT_CONTENT:
		return cst.XML_TEXT_CONTENT
	case common.PARSER_RULE_CONTEXT_XML_COMMENT_END:
		return cst.XML_COMMENT_END_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_PI,
		common.PARSER_RULE_CONTEXT_XML_PI_START:
		return cst.XML_PI_START_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_PI_END:
		return cst.XML_PI_END_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_PI_DATA:
		return cst.XML_TEXT_CONTENT
	case common.PARSER_RULE_CONTEXT_XML_QUOTE_END,
		common.PARSER_RULE_CONTEXT_XML_QUOTE_START:
		return cst.DOUBLE_QUOTE_TOKEN
	case common.PARSER_RULE_CONTEXT_XML_CDATA_END:
		return cst.XML_CDATA_END_TOKEN
	}
	return cst.NONE
}

var (
	_ abstractParserErrorHandler = (*xmlParserErrorHandler)(nil)
	_ parserErrorHandler         = (*xmlParserErrorHandler)(nil)
)
