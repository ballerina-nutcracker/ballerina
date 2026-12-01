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
	"strings"

	compilercontext "github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/build"
	"github.com/ballerina-nutcracker/ballerina/parser/common"
	"github.com/ballerina-nutcracker/ballerina/tools/text"
)

var deprecatedChars = []rune{'D', 'e', 'p', 'r', 'e', 'c', 'a', 't', 'e', 'd'}

type documentationLexer struct {
	*lexer
	previousBacktickMode parserMode
}

func newDocumentationLexer(ctx *compilercontext.CompilerContext, fileName string, builder *build.Builder) *documentationLexer {
	return &documentationLexer{
		lexer:                newLexer(ctx, fileName, nil, builder),
		previousBacktickMode: parserModeDefaultMode,
	}
}

// reset makes the lexer read the text of documentation, a documentation string token whose text
// is at the source range r. The first token takes the leading minutiae and the diagnostics of
// documentation.
func (dl *documentationLexer) reset(reader text.CharReader, documentation build.TransientNode, r cst.TextRange) {
	dl.lexer.reset(reader, offsetMap{segments: []offsetSegment{{reader: 0, source: r.StartOffset, end: r.EndOffset}}})
	dl.context.seed = documentation
	dl.previousBacktickMode = parserModeDefaultMode
	dl.StartMode(parserModeDocLineStartHash)
}

func (dl *documentationLexer) NextToken() build.TransientNode {
	dl.startLeadingMinutiae()
	var token build.TransientNode
	switch dl.context.mode {
	case parserModeDocLineStartHash:
		dl.processLeadingTrivia()
		token = dl.readDocLineStartHashToken()
	case parserModeDocLineDifferentiator:
		dl.processLeadingTrivia()
		token = dl.readDocLineDifferentiatorToken()
	case parserModeDocInternal:
		token = dl.readDocInternalToken()
	case parserModeDocParameter:
		dl.processLeadingTrivia()
		token = dl.readDocParameterToken()
	case parserModeDocReferenceType:
		dl.processLeadingTrivia()
		token = dl.readDocReferenceTypeToken()
	case parserModeDocSingleBacktickContent:
		token = dl.readSingleBacktickContentToken()
	case parserModeDocDoubleBacktickContent:
		token = dl.readCodeContent(2)
	case parserModeDocTripleBacktickContent:
		token = dl.readCodeContent(3)
	case parserModeDocCodeRefEnd:
		token = dl.readCodeReferenceEndToken()
	case parserModeDocCodeLineStartHash:
		dl.processLeadingTrivia()
		token = dl.readCodeLineStartHashToken()
	default:
		dl.reader.Mark()
		return dl.getDocSyntaxToken(cst.EOF_TOKEN)
	}

	return dl.addLexerDiagnostics(token)
}

func (dl *documentationLexer) peek() rune {
	return dl.reader.Peek()
}

func (dl *documentationLexer) getLexeme() string {
	return dl.reader.GetMarkedChars()
}

func (dl *documentationLexer) isPossibleIdentifierStart(startChar rune) bool {
	return startChar == singleQuote || startChar == backslash || isIdentifierInitialChar(startChar)
}

func (dl *documentationLexer) processIdentifierEnd() {
	reader := dl.reader
	for !reader.IsEOF() {
		nextChar := reader.Peek()
		if isIdentifierFollowingChar(nextChar) {
			reader.Advance()
			continue
		}

		if nextChar != backslash {
			break
		}

		nextChar = reader.PeekN(1)
		switch nextChar {
		case newline, carriageReturn, tab:
			reader.Advance()
			dl.reportLexerError(common.WARNING_INVALID_ESCAPE_SEQUENCE)
		case 'u':
			// NumericEscape
			if reader.PeekN(2) == openBrace {
				dl.processNumericEscape()
			} else {
				reader.AdvanceN(2)
			}
			continue
		default:
			reader.AdvanceN(2)
			continue
		}
		break
	}
}

func (dl *documentationLexer) processNumericEscape() {
	// Process '\ u {'
	dl.reader.AdvanceN(3)

	// Process code-point
	if !isHexDigit(byte(dl.peek())) {
		return
	}

	dl.reader.Advance()
	for isHexDigit(byte(dl.peek())) {
		dl.reader.Advance()
	}

	// Process close brace
	if dl.peek() != closeBrace {
		return
	}

	dl.reader.Advance()
}

func (dl *documentationLexer) processLeadingTrivia() {
	dl.processSyntaxTrivia(true)
}

// processSyntaxTrivia reads whitespace and ends of line; trailing trivia ends after the first end
// of line. It reports whether the last trivia read is an end of line.
func (dl *documentationLexer) processSyntaxTrivia(isLeading bool) bool {
	reader := dl.reader
	endOfLine := false
	for !reader.IsEOF() {
		reader.Mark()
		c := reader.Peek()
		switch c {
		case space, tab, formFeed:
			dl.processWhitespaces()
			endOfLine = false
		case carriageReturn, newline:
			dl.processEndOfLine()
			endOfLine = true
			if isLeading {
				continue
			}
			return endOfLine
		default:
			return endOfLine
		}
	}
	return endOfLine
}

func (dl *documentationLexer) processWhitespaces() {
	reader := dl.reader
	for !reader.IsEOF() {
		c := reader.Peek()
		switch c {
		case space, tab, formFeed:
			reader.Advance()
			continue
		case carriageReturn, newline:
		default:
		}
		break
	}
}

func (dl *documentationLexer) processEndOfLine() {
	reader := dl.reader
	c := reader.Peek()
	switch c {
	case newline:
		reader.Advance()
	case carriageReturn:
		reader.Advance()
		if reader.Peek() == newline {
			reader.Advance()
		}
	default:
		dl.internalError("unreachable")
	}
}

// docToken returns a token of kind whose text is the marked lexeme, with the pending leading
// minutiae and the trailing trivia that follows it. When endModeAtEndOfLine is set and that
// trivia ends with an end of line, the current mode ends.
func (dl *documentationLexer) docToken(kind cst.SyntaxKind, endModeAtEndOfLine bool) build.TransientNode {
	textStart, textEnd := dl.reader.MarkedOffset(), dl.reader.Offset()
	if dl.processSyntaxTrivia(false) && endModeAtEndOfLine {
		dl.EndMode()
	}
	return dl.tokenAt(kind, textStart, textEnd, dl.reader.Offset())
}

func (dl *documentationLexer) getLiteral(tokenKind cst.SyntaxKind) build.TransientNode {
	return dl.docToken(tokenKind, false)
}

func (dl *documentationLexer) getDocSyntaxToken(kind cst.SyntaxKind) build.TransientNode {
	return dl.docToken(kind, true)
}

func (dl *documentationLexer) getDocLiteralToken(kind cst.SyntaxKind) build.TransientNode {
	return dl.docToken(kind, true)
}

func (dl *documentationLexer) getDocIdentifierToken() build.TransientNode {
	return dl.markedToken(cst.IDENTIFIER_TOKEN, false)
}

// getTokenWithEndOfLine returns a token of kind whose text is the marked lexeme and whose
// trailing trivia is the end of line that follows it, if any; it reports whether there is one.
func (dl *documentationLexer) getTokenWithEndOfLine(kind cst.SyntaxKind) (build.TransientNode, bool) {
	textStart, textEnd := dl.reader.MarkedOffset(), dl.reader.Offset()
	nextChar := dl.peek()
	endOfLine := nextChar == newline || nextChar == carriageReturn
	if endOfLine {
		dl.reader.Mark()
		dl.processEndOfLine()
	}
	return dl.tokenAt(kind, textStart, textEnd, dl.reader.Offset()), endOfLine
}

func (dl *documentationLexer) getDocSyntaxTokenWithoutTrivia(kind cst.SyntaxKind) build.TransientNode {
	token, endOfLine := dl.getTokenWithEndOfLine(kind)
	if endOfLine {
		dl.EndMode()
	}
	return token
}

func (dl *documentationLexer) getDocLiteralWithoutTrivia(kind cst.SyntaxKind) build.TransientNode {
	return dl.getDocSyntaxTokenWithoutTrivia(kind)
}

func (dl *documentationLexer) getCodeStartBacktickToken(kind cst.SyntaxKind) build.TransientNode {
	token, endOfLine := dl.getTokenWithEndOfLine(kind)
	if endOfLine {
		dl.previousBacktickMode = dl.context.mode
		dl.SwitchMode(parserModeDocCodeLineStartHash)
	}
	return token
}

func (dl *documentationLexer) getCodeLineStartHashToken() build.TransientNode {
	textStart, textEnd := dl.reader.MarkedOffset(), dl.reader.Offset()

	// Trivia for # in a code line can only have following 3 cases.
	// single whitespace char, newline or single whitespace char followed by a newline
	nextChar := dl.peek()
	switch nextChar {
	case space, tab, formFeed:
		dl.reader.Mark()
		dl.reader.Advance()

		nextChar = dl.peek()
		if nextChar == newline || nextChar == carriageReturn {
			dl.reader.Mark()
			dl.processEndOfLine()
		} else {
			dl.SwitchMode(dl.previousBacktickMode)
		}
	case carriageReturn, newline:
		dl.reader.Mark()
		dl.processEndOfLine()
	default:
		dl.SwitchMode(dl.previousBacktickMode)
	}
	return dl.tokenAt(cst.HASH_TOKEN, textStart, textEnd, dl.reader.Offset())
}

func (dl *documentationLexer) reportLexerError(code common.DiagnosticWarningCode) {
	dl.context.diagnostics = append(dl.context.diagnostics, lexerDiagnostic{code: &code})
}

func (dl *documentationLexer) readDocLineStartHashToken() build.TransientNode {
	dl.reader.Mark()
	if dl.reader.IsEOF() {
		return dl.getDocSyntaxToken(cst.EOF_TOKEN)
	}

	nextChar := dl.peek()
	if nextChar == hash {
		dl.reader.Advance()
		dl.StartMode(parserModeDocLineDifferentiator)
		return dl.getDocSyntaxToken(cst.HASH_TOKEN)
	}

	return dl.getDocSyntaxToken(cst.EOF_TOKEN)
}

func (dl *documentationLexer) readDocLineDifferentiatorToken() build.TransientNode {
	c := dl.peek()
	switch c {
	case plus:
		return dl.processPlusToken()
	case hash:
		dl.SwitchMode(parserModeDocInternal)
		return dl.processDeprecationLiteralToken()
	case backtick:
		if dl.reader.PeekN(1) == backtick {
			return dl.processDoubleOrTripleBacktickToken()
		}
		fallthrough
	default:
		dl.SwitchMode(parserModeDocInternal)
		return dl.readDocInternalToken()
	}
}

func (dl *documentationLexer) processPlusToken() build.TransientNode {
	dl.reader.Advance() // Advance for +
	dl.SwitchMode(parserModeDocParameter)
	return dl.getDocSyntaxToken(cst.PLUS_TOKEN)
}

func (dl *documentationLexer) processDoubleOrTripleBacktickToken() build.TransientNode {
	dl.reader.AdvanceN(2) // Advance for two backticks
	if dl.peek() == backtick {
		dl.reader.Advance()
		dl.SwitchMode(parserModeDocTripleBacktickContent)
		return dl.getCodeStartBacktickToken(cst.TRIPLE_BACKTICK_TOKEN)
	} else {
		dl.SwitchMode(parserModeDocDoubleBacktickContent)
		return dl.getCodeStartBacktickToken(cst.DOUBLE_BACKTICK_TOKEN)
	}
}

func (dl *documentationLexer) processDeprecationLiteralToken() build.TransientNode {
	lookAheadCount := 1
	lookAheadChar := dl.reader.PeekN(lookAheadCount)

	whitespaceCount := 0
	for lookAheadChar == space || lookAheadChar == tab {
		lookAheadCount++
		whitespaceCount++
		lookAheadChar = dl.reader.PeekN(lookAheadCount)
	}

	// Look ahead for a "Deprecated" word match.
	for i := range 10 {
		if lookAheadChar != deprecatedChars[i] {
			// No match. Hence return a documentation internal token.
			return dl.readDocInternalToken()
		}
		lookAheadCount++
		lookAheadChar = dl.reader.PeekN(lookAheadCount)
	}

	dl.processLeadingTrivia()
	dl.reader.Mark()
	dl.reader.Advance()
	dl.reader.AdvanceN(whitespaceCount)
	dl.reader.AdvanceN(10)
	return dl.getDocLiteralWithoutTrivia(cst.DEPRECATION_LITERAL)
}

func (dl *documentationLexer) readDocInternalToken() build.TransientNode {
	dl.reader.Mark()
	if dl.reader.IsEOF() {
		return dl.getDocSyntaxToken(cst.EOF_TOKEN)
	}

	nextChar := dl.peek()
	if nextChar == backtick {
		dl.reader.Advance()
		nextChar = dl.peek()
		if nextChar != backtick {
			dl.SwitchMode(parserModeDocSingleBacktickContent)
			return dl.getDocSyntaxTokenWithoutTrivia(cst.BACKTICK_TOKEN)
		}

		dl.reader.Advance()
		nextChar = dl.peek()
		if nextChar != backtick {
			dl.SwitchMode(parserModeDocDoubleBacktickContent)
			return dl.getCodeStartBacktickToken(cst.DOUBLE_BACKTICK_TOKEN)
		}

		dl.reader.Advance()
		dl.SwitchMode(parserModeDocTripleBacktickContent)
		return dl.getCodeStartBacktickToken(cst.TRIPLE_BACKTICK_TOKEN)
	}

	for !dl.reader.IsEOF() {
		switch nextChar {
		case newline, carriageReturn:
			dl.EndMode()
		case backtick:
		default:
			if isIdentifierInitialChar(nextChar) {
				hasDocumentationReference := dl.processDocumentationReference(nextChar)
				if hasDocumentationReference {
					dl.SwitchMode(parserModeDocReferenceType)
					break
				}
			} else {
				dl.reader.Advance()
			}
			nextChar = dl.peek()
			continue
		}
		break
	}

	if dl.getLexeme() == "" {
		return dl.readDocReferenceTypeToken()
	}
	return dl.getLiteral(cst.DOCUMENTATION_DESCRIPTION)
}

func (dl *documentationLexer) processDocumentationReference(nextChar rune) bool {
	lookAheadChar := nextChar
	lookAheadCount := 0
	var identifier strings.Builder

	for isIdentifierInitialChar(lookAheadChar) {
		identifier.WriteRune(lookAheadChar)
		lookAheadCount++
		lookAheadChar = dl.reader.PeekN(lookAheadCount)
	}

	switch identifier.String() {
	case typeKeyword, service, variable, varKeyword, annotation, module, function, parameter, constKeyword:
		for {
			switch lookAheadChar {
			case space, tab:
				lookAheadCount++
				lookAheadChar = dl.reader.PeekN(lookAheadCount)
				continue
			case backtick:
				if dl.reader.PeekN(lookAheadCount+1) != backtick {
					return true
				}
			default:
			}
			break
		}
		dl.reader.AdvanceN(lookAheadCount)
		return false
	default:
		dl.reader.AdvanceN(lookAheadCount)
		return false
	}
}

func (dl *documentationLexer) readDocParameterToken() build.TransientNode {
	dl.reader.Mark()
	nextChar := dl.peek()
	if dl.isPossibleIdentifierStart(nextChar) {
		if nextChar != backslash {
			dl.reader.Advance()
		}

		dl.processIdentifierEnd()
		var token build.TransientNode
		if dl.getLexeme() == returnKeyword {
			token = dl.getDocSyntaxToken(cst.RETURN_KEYWORD)
		} else {
			token = dl.getDocLiteralToken(cst.PARAMETER_NAME)
		}
		// If the parameter name is not followed by a minus token switch the mode.
		// However, if the parameter name ends with a newline DOC_PARAMETER mode is already ended.
		// Therefore, DOC_LINE_START_HASH is the active mode. In that case do not switch mode.
		if dl.peek() != minus && dl.context.mode != parserModeDocLineStartHash {
			dl.SwitchMode(parserModeDocInternal)
		}
		return token
	} else if nextChar == minus {
		dl.reader.Advance()
		dl.SwitchMode(parserModeDocInternal)
		return dl.getDocSyntaxToken(cst.MINUS_TOKEN)
	} else {
		dl.SwitchMode(parserModeDocInternal)
		return dl.readDocInternalToken()
	}
}

func (dl *documentationLexer) readDocReferenceTypeToken() build.TransientNode {
	dl.reader.Mark()
	nextChar := dl.peek()
	if nextChar == backtick {
		dl.reader.Advance()
		dl.SwitchMode(parserModeDocSingleBacktickContent)
		return dl.getDocSyntaxTokenWithoutTrivia(cst.BACKTICK_TOKEN)
	}

	for isIdentifierInitialChar(dl.peek()) {
		dl.reader.Advance()
	}
	return dl.processReferenceType()
}

func (dl *documentationLexer) processReferenceType() build.TransientNode {
	tokenText := dl.getLexeme()
	switch tokenText {
	case typeKeyword:
		return dl.getDocSyntaxToken(cst.TYPE_DOC_REFERENCE_TOKEN)
	case service:
		return dl.getDocSyntaxToken(cst.SERVICE_DOC_REFERENCE_TOKEN)
	case variable:
		return dl.getDocSyntaxToken(cst.VARIABLE_DOC_REFERENCE_TOKEN)
	case varKeyword:
		return dl.getDocSyntaxToken(cst.VAR_DOC_REFERENCE_TOKEN)
	case annotation:
		return dl.getDocSyntaxToken(cst.ANNOTATION_DOC_REFERENCE_TOKEN)
	case module:
		return dl.getDocSyntaxToken(cst.MODULE_DOC_REFERENCE_TOKEN)
	case function:
		return dl.getDocSyntaxToken(cst.FUNCTION_DOC_REFERENCE_TOKEN)
	case parameter:
		return dl.getDocSyntaxToken(cst.PARAMETER_DOC_REFERENCE_TOKEN)
	case constKeyword:
		return dl.getDocSyntaxToken(cst.CONST_DOC_REFERENCE_TOKEN)
	default:
		return dl.getDocSyntaxToken(cst.EOF_TOKEN)
	}
}

func (dl *documentationLexer) readSingleBacktickContentToken() build.TransientNode {
	dl.reader.Mark()
	nextChar := dl.peek()
	if nextChar == backslash {
		dl.processIdentifierEnd()
		return dl.getDocIdentifierToken()
	}

	dl.reader.Advance()
	switch nextChar {
	case backtick:
		dl.SwitchMode(parserModeDocInternal)
		return dl.getDocSyntaxTokenWithoutTrivia(cst.BACKTICK_TOKEN)
	case dot:
		return dl.getDocSyntaxToken(cst.DOT_TOKEN)
	case colon:
		return dl.getDocSyntaxToken(cst.COLON_TOKEN)
	case openParanthesis:
		return dl.getDocSyntaxToken(cst.OPEN_PAREN_TOKEN)
	case closeParanthesis:
		return dl.getDocSyntaxToken(cst.CLOSE_PAREN_TOKEN)
	default:
		if dl.isPossibleIdentifierStart(nextChar) {
			dl.processIdentifierEnd()
			return dl.getDocIdentifierToken()
		}

		dl.processInvalidChars()
		return dl.getDocLiteralToken(cst.CODE_CONTENT)
	}
}

func (dl *documentationLexer) processInvalidChars() {
	nextChar := dl.peek()
	for !dl.reader.IsEOF() {
		switch nextChar {
		case backtick, newline, carriageReturn:
		default:
			dl.reader.Advance()
			nextChar = dl.peek()
			continue
		}
		break
	}
}

func (dl *documentationLexer) readCodeContent(backtickCount int) build.TransientNode {
	dl.reader.Mark()
	if dl.reader.IsEOF() {
		return dl.getDocSyntaxToken(cst.EOF_TOKEN)
	}

	nextChar := dl.peek()
	for !dl.reader.IsEOF() {
		switch nextChar {
		case backtick:
			count := dl.getBackticksCount()
			if count == backtickCount {
				dl.SwitchMode(parserModeDocCodeRefEnd)
				break
			}
			dl.reader.AdvanceN(count)
			nextChar = dl.peek()
			continue
		case carriageReturn, newline:
			dl.previousBacktickMode = dl.context.mode
			dl.SwitchMode(parserModeDocCodeLineStartHash)
		default:
			dl.reader.Advance()
			nextChar = dl.peek()
			continue
		}
		break
	}

	if dl.getLexeme() == "" {
		// We only reach here for ``<empty_code>`` and ```<empty_code>```
		return dl.readCodeReferenceEndToken()
	}
	return dl.getLiteral(cst.CODE_CONTENT)
}

func (dl *documentationLexer) getBackticksCount() int {
	count := 1
	for dl.reader.PeekN(count) == backtick {
		count += 1
	}
	return count
}

func (dl *documentationLexer) readCodeReferenceEndToken() build.TransientNode {
	dl.SwitchMode(parserModeDocInternal)
	if dl.peek() == backtick {
		dl.reader.Advance()
		if dl.peek() == backtick {
			dl.reader.Advance()
			if dl.peek() == backtick {
				dl.reader.Advance()
				return dl.getDocSyntaxTokenWithoutTrivia(cst.TRIPLE_BACKTICK_TOKEN)
			} else {
				return dl.getDocSyntaxTokenWithoutTrivia(cst.DOUBLE_BACKTICK_TOKEN)
			}
		}
	}
	return dl.getDocSyntaxToken(cst.EOF_TOKEN)
}

func (dl *documentationLexer) readCodeLineStartHashToken() build.TransientNode {
	dl.reader.Mark()
	if dl.reader.IsEOF() {
		return dl.getDocSyntaxToken(cst.EOF_TOKEN)
	}
	nextChar := dl.peek()
	if nextChar == hash {
		dl.reader.Advance()
		return dl.getCodeLineStartHashToken()
	}
	return dl.getDocSyntaxToken(cst.EOF_TOKEN)
}
