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

package tomlparser

import "testing"

// Lexeme is "" for a value that is not a number. No configurable conversion reads the
// lexeme of a non-number, so a corpus test cannot observe it.
func TestLexemeOfNonNumber(t *testing.T) {
	t.Parallel()
	doc, err := ReadString("s = \"1\"\n")
	if err != nil {
		t.Fatal(err)
	}
	s, _ := doc.Root().Get("s")
	if got := s.Lexeme(); got != "" {
		t.Fatalf("lexeme of a string: got %q, want \"\"", got)
	}
}
