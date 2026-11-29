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

package cst_test

import (
	"os"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/cst"
)

// dumpSource has a CRLF and a lone CR line end, a CR inside a template string, skipped tokens on
// both sides of a token, an unterminated string literal and a comment that ends the file, the minutiae and token values the
// dump renders in their own way.
const dumpSource = "function f() {\r\n    string s = string `a\rb${1}c`;\r    int x = ) 1;\n    string t = \"\n}\n" +
	"function g() { int x = 1 ) ; foo(1,,2); int y = ]; x = (1 ] ; }\nint z = 1 ) );\n// end"

// TestGenerateJSONMatchesThePointerBasedDump checks the --dump-st JSON of dumpSource against
// testdata/dump-st.json, which the pointer-based tree's st.GenerateJSON wrote for the same source
// before that tree was removed. It is a Go test because the dump is a debug output that corpus
// tests do not compare, and the CLI golden's input has none of these cases.
func TestGenerateJSONMatchesThePointerBasedDump(t *testing.T) {
	t.Parallel()
	want, err := os.ReadFile("testdata/dump-st.json")
	if err != nil {
		t.Fatal(err)
	}
	got, err := cst.GenerateJSON(parseForReading(t, "dump.bal", dumpSource), cst.SyntaxKind.String)
	if err != nil {
		t.Fatal(err)
	}
	if got != string(want) {
		t.Errorf("the dump differs from testdata/dump-st.json:\n%s", got)
	}
}
