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

// Temporary implementation: read the alias from source until the recovered AST preserves it.

package completion

import (
	"strings"
	"unicode"

	"github.com/ballerina-nutcracker/ballerina/ast"
)

func recoveredQualifiedStatementAlias(c *cursor, statement *ast.BLangBadStmt) (string, bool) {
	loc := statement.GetPosition()
	start, end := loc.StartOffset(), loc.EndOffset()
	text := c.req.Text // Complete has checked this buffer against the sealed source.
	if start < 0 || end > len(text) || start >= end || c.req.Offset <= start || c.req.Offset > end {
		return "", false
	}
	name, ok := c.sm.NameOf(c.req.URI)
	if !ok || loc.FileIndex() != c.sm.Context().DiagnosticEnv().FileIndex(name) {
		return "", false
	}
	tokens := statement.RecoveredTokens()
	if len(tokens) != 1 || tokens[0].Text() != ":" {
		return "", false
	}
	colon := tokens[0].GetPosition()
	if colon.FileIndex() != loc.FileIndex() || colon.StartOffset() < start ||
		colon.EndOffset() != c.req.Offset || colon.EndOffset()-colon.StartOffset() != 1 ||
		text[colon.StartOffset():colon.EndOffset()] != ":" {
		return "", false
	}
	before := text[start:colon.StartOffset()]
	alias := strings.TrimSpace(before)
	if alias == "" {
		return "", false
	}
	aliasStart := strings.Index(before, alias)
	leading, trailing := before[:aliasStart], before[aliasStart+len(alias):]
	// A statement on the same line as preceding code is not a standalone alias.
	if !strings.ContainsAny(leading, "\r\n") && c.sm.Context().DiagnosticEnv().StartColumn(loc) != 0 {
		return "", false
	}
	after := text[c.req.Offset:end]
	if strings.ContainsAny(trailing, "\r\n") || strings.TrimSpace(after) != "" {
		return "", false
	}
	if !strings.ContainsAny(after, "\r\n") && end != len(text) && c.sm.Context().DiagnosticEnv().EndColumn(loc) != 0 {
		return "", false
	}
	identifier := strings.TrimPrefix(alias, "'")
	if identifier == "" {
		return "", false
	}
	for i, r := range identifier {
		if r != '_' && !unicode.IsLetter(r) && (i <= 0 || !unicode.IsDigit(r)) {
			return "", false
		}
	}
	return identifier, true
}
