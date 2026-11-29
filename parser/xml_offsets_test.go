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
package parser_test

import (
	"testing"

	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// TestXMLInterpolationAtEndOfFileStaysInTheSource parses a file that ends right after the start of
// an XML interpolation and requires every diagnostic range to lie inside the source: the
// placeholder the XML content is read with is longer than what is left of the interpolation. It
// is a Go test because a corpus fixture cannot end inside an interpolation without a newline or
// an error marker after it, which gives the placeholder room.
func TestXMLInterpolationAtEndOfFileStaysInTheSource(t *testing.T) {
	t.Parallel()
	source := "function main() {\n    xml x = xml `<a b=\"1\" ${\"c\"}=\"2\"/>`;\n    xml y = xml `<a b=${"
	cx := context.NewCompilerContext(context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff))
	unit, err := parser.GetSyntaxTree(cx, "eof.bal", source)
	if err != nil {
		t.Fatal(err)
	}
	for site := range unit.DiagnosticSites(unit.Root()) {
		if site.Range.EndOffset > len(source) {
			t.Errorf("%s site at %v, past the end of the %d-byte source", site.Kind, site.Range, len(source))
		}
		for _, d := range site.Diagnostics {
			if d.HasRange() && d.Range().EndOffset > len(source) {
				t.Errorf("diagnostic %s at %v, past the end of the %d-byte source", d.Code().DiagnosticId(), d.Range(), len(source))
			}
		}
	}
}
