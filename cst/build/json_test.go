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
package build

import (
	"strings"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/cst"
)

// TestGenerateJSONKeepsTheDiagnosticFlagOfASkippedToken checks that a skipped token whose own
// minutiae held a skipped token with a diagnostic keeps its diagnostic flag in the dump, as in the
// pointer-based tree. It is a Go test because the dump is a debug output that corpus tests do not
// compare.
func TestGenerateJSONKeepsTheDiagnosticFlagOfASkippedToken(t *testing.T) {
	t.Parallel()
	source := "q /y"
	b := NewBuilder("flag.bal", source)
	y := b.Token(cst.IDENTIFIER_TOKEN, 3, 4, 0, 0)
	y = b.WithLeadingSkipped(y, b.Token(cst.INVALID_TOKEN, 2, 3, 1, 0), testCode{})
	host := b.WithTrailingSkipped(b.Token(cst.IDENTIFIER_TOKEN, 0, 1, 0, 0), y, nil)
	out, err := cst.GenerateJSON(finish(b, host), func(kind cst.SyntaxKind) string { return kind.String() })
	if err != nil {
		t.Fatal(err)
	}
	holder := out[strings.LastIndex(out, "INVALID_TOKEN_MINUTIAE_NODE"):]
	if !strings.Contains(holder, `"hasDiagnostics": true`) {
		t.Errorf("the skipped y lost its diagnostic flag:\n%s", out)
	}
}
