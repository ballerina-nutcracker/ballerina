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

package parser

import (
	compilercontext "github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/cst/build"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// failedToken is the end-of-file token returned after an internal error.
//
//shallow:allow names the token four internal-error paths return
func failedToken(builder *build.Builder) build.TransientNode {
	return builder.Token(cst.EOF_TOKEN, 0, 0, 0, 0)
}

type tokenReader struct {
	lexer             tokenLexer
	currentToken      build.TransientNode
	tokenBuffer       tokenBuffer
	currentTokenIndex int
	builder           *build.Builder
	ctx               *compilercontext.CompilerContext
	fileName          string
	location          diagnostics.Location
}

func createTokenReader(ctx *compilercontext.CompilerContext, fileName string, lexer tokenLexer, builder *build.Builder) *tokenReader {
	location := diagnostics.NewLocation(ctx.DiagnosticEnv(), fileName, 0, 0)
	t := &tokenReader{
		lexer:    lexer,
		builder:  builder,
		ctx:      ctx,
		fileName: fileName,
		location: location,
		tokenBuffer: tokenBuffer{
			capacity: bufferSize,
			builder:  builder,
			ctx:      ctx,
			location: location,
		},
	}
	t.reset()
	return t
}

// reset discards the read and buffered tokens, for reading the lexer's next input.
func (t *tokenReader) reset() {
	t.currentToken = build.TransientNode{}
	t.currentTokenIndex = 0
	t.tokenBuffer.endIndex = -1
	t.tokenBuffer.startIndex = -1
	t.tokenBuffer.size = 0
}

func (t *tokenReader) internalError(message string) {
	t.ctx.InternalError(message, t.location)
}

func (t *tokenReader) Read() build.TransientNode {
	if t.tokenBuffer.size > 0 {
		t.currentToken = t.tokenBuffer.consume()
	} else {
		t.currentToken = t.lexer.NextToken()
	}
	t.currentTokenIndex++
	return t.currentToken
}

func (t *tokenReader) Peek() build.TransientNode {
	if t.tokenBuffer.size > 0 {
		return t.tokenBuffer.peek()
	}
	token := t.lexer.NextToken()
	t.tokenBuffer.add(token)
	return token
}

func (t *tokenReader) PeekN(n int) build.TransientNode {
	if n >= bufferSize {
		t.internalError("n is too large")
		return failedToken(t.builder)
	}
	remaining := n - t.tokenBuffer.size
	for remaining > 0 {
		t.tokenBuffer.add(t.lexer.NextToken())
		remaining--
	}
	return t.tokenBuffer.peekN(n)
}

func (t *tokenReader) Head() build.TransientNode {
	return t.currentToken
}

func (t *tokenReader) StartMode(mode parserMode) {
	t.lexer.StartMode(mode)
}

func (t *tokenReader) SwitchMode(mode parserMode) {
	t.lexer.SwitchMode(mode)
}

func (t *tokenReader) EndMode() {
	t.lexer.EndMode()
}

func (t *tokenReader) GetCurrentMode() parserMode {
	return t.lexer.GetCurrentMode()
}

func (t *tokenReader) GetCurrentTokenIndex() int {
	return t.currentTokenIndex
}

const bufferSize = 20

type tokenBuffer struct {
	capacity   int
	tokens     [bufferSize]build.TransientNode
	endIndex   int
	startIndex int
	size       int
	builder    *build.Builder
	ctx        *compilercontext.CompilerContext
	location   diagnostics.Location
}

func (t *tokenBuffer) internalError(message string) {
	t.ctx.InternalError(message, t.location)
}

func (t *tokenBuffer) add(token build.TransientNode) {
	if t.size == t.capacity {
		t.internalError("buffer overflow")
		return
	}

	if t.endIndex == t.capacity-1 {
		t.endIndex = 0
	} else {
		t.endIndex++
	}

	if t.size == 0 {
		t.startIndex = t.endIndex
	}

	t.tokens[t.endIndex] = token
	t.size++
}

func (t *tokenBuffer) peek() build.TransientNode {
	return t.tokens[t.startIndex]
}

func (t *tokenBuffer) peekN(n int) build.TransientNode {
	if n > t.size {
		t.internalError("n is too large")
		return failedToken(t.builder)
	}

	index := t.startIndex + n - 1
	if index >= t.capacity {
		index -= t.capacity
	}

	return t.tokens[index]
}

func (t *tokenBuffer) consume() build.TransientNode {
	token := t.tokens[t.startIndex]
	t.size--
	if t.startIndex == t.capacity-1 {
		t.startIndex = 0
	} else {
		t.startIndex++
	}
	return token
}

func (t *tokenBuffer) getCurrentTokenIndex() int {
	return t.startIndex
}
