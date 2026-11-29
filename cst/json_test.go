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
package cst

import (
	"strings"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// TestGenerateJSONKeepsTheDiagnosticFlagOfASkippedToken checks that a skipped token whose own
// minutiae held a skipped token with a diagnostic keeps its diagnostic flag in the dump, as in the
// pointer-based tree. It is a Go test because the dump is a debug output that corpus tests do not
// compare.
func TestGenerateJSONKeepsTheDiagnosticFlagOfASkippedToken(t *testing.T) {
	t.Parallel()
	source := "q /y"
	b := NewBuilder("flag.bal", source)
	y := b.Token(IDENTIFIER_TOKEN, 3, 4, 0, 0)
	y = b.WithLeadingSkipped(y, b.Token(INVALID_TOKEN, 2, 3, 1, 0), testCode{})
	host := b.WithTrailingSkipped(b.Token(IDENTIFIER_TOKEN, 0, 1, 0, 0), y, nil)
	out, err := GenerateJSON(finish(b, host), func(kind SyntaxKind) string { return kind.String() })
	if err != nil {
		t.Fatal(err)
	}
	holder := out[strings.LastIndex(out, "INVALID_TOKEN_MINUTIAE_NODE"):]
	if !strings.Contains(holder, `"hasDiagnostics": true`) {
		t.Errorf("the skipped y lost its diagnostic flag:\n%s", out)
	}
}

// idCode is a diagnostic code with a given id and message key.
type idCode struct{ id, key string }

func (c idCode) Severity() diagnostics.DiagnosticSeverity { return diagnostics.Error }
func (c idCode) DiagnosticId() string                     { return c.id }
func (c idCode) MessageKey() string                       { return c.key }

// TestDiagnosticJSONMessageNamesTheCode checks the diagnostic names the dump prints: the message
// key in upper case with dots as underscores, the id when there is no key, and the two fixed names
// the pointer-based dump gave codes whose key does not match their name. It is a Go test because
// the dump is a debug output that corpus tests do not compare.
func TestDiagnosticJSONMessageNamesTheCode(t *testing.T) {
	t.Parallel()
	tests := []struct {
		code idCode
		want string
	}{
		{idCode{"BCE0001", "error.missing.semicolon"}, "ERROR_MISSING_SEMICOLON"},
		{idCode{"BCE0002", ""}, "BCE0002"},
		{idCode{"BCE0680", "error.resource.access.segment"}, "RESOURCE_ACCESS_SEGMENT_IS_NOT_ALLOWED_AFTER_REST_SEGMENT"},
		{idCode{"BCE0670", "error.field.bp"}, "ERROR_FIELD_BP_INSIDE_LIST_BP"},
	}
	for _, tt := range tests {
		if got := diagnosticJSONMessage(tt.code); got != tt.want {
			t.Errorf("%v: got %q, want %q", tt.code, got, tt.want)
		}
	}
}
