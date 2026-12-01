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
	"slices"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// testCode is a diagnostic code for building a unit with diagnostics.
type testCode struct{}

func (testCode) Severity() diagnostics.DiagnosticSeverity { return diagnostics.Error }
func (testCode) DiagnosticId() string                     { return "TEST" }
func (testCode) MessageKey() string                       { return "error.test" }

// TestFinishTrimsTablesToTheirLengths checks that the tables a builder hands to cst.NewUnit do not
// retain the slack its tables grew into; cst.NewUnit trims the diagnostics itself (see
// TestNewUnitTrimsDiagnostics in package cst). It is a Go test because a table's spare capacity
// is not observable from Ballerina source.
func TestFinishTrimsTablesToTheirLengths(t *testing.T) {
	t.Parallel()
	source := "a b c d e f g h i"
	b := NewBuilder("trim.bal", source)
	var members []TransientNode
	for i := 0; i < len(source); i += 2 {
		token := b.Token(cst.IDENTIFIER_TOKEN, i, i+1, 0, min(1, len(source)-i-1))
		token = b.AddDiagnostic(token, testCode{})
		if i > 0 {
			skipped := b.AddDiagnostic(b.Token(cst.INVALID_TOKEN, i, i, 0, 0), testCode{})
			token = b.WithLeadingSkipped(token, skipped, testCode{})
		}
		members = append(members, token)
	}
	root := b.CreateModulePartNode(b.EmptyList(), b.List(members), b.MissingToken(cst.EOF_TOKEN))
	// Give the entry array slack, as growth by append does on large units.
	b.entries = slices.Grow(b.entries, 64)
	grown := b.entries[:cap(b.entries)]
	tables := b.finishTables(root)
	if cap(tables.Entries) != len(tables.Entries) {
		t.Errorf("entries: cap %d, len %d", cap(tables.Entries), len(tables.Entries))
	}
	if &tables.Entries[0] == &grown[0] {
		t.Errorf("entries keep the builder's array of %d entries for %d entries", len(grown), len(tables.Entries))
	}
	if len(tables.Diags) == 0 {
		t.Error("no diagnostics")
	}
	if cap(tables.Skipped) != len(tables.Skipped) || len(tables.Skipped) == 0 {
		t.Errorf("skipped tokens: cap %d, len %d", cap(tables.Skipped), len(tables.Skipped))
	}
	if u := cst.NewUnit(&tables); u.Root().Kind() != cst.MODULE_PART {
		t.Errorf("root %s, want MODULE_PART", u.Root().Kind())
	}
}
