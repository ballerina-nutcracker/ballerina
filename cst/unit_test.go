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
	"testing"

	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// moduleCode is a diagnostic code for the tables of a unit with diagnostics.
type moduleCode struct{}

func (moduleCode) Severity() diagnostics.DiagnosticSeverity { return diagnostics.Error }
func (moduleCode) DiagnosticId() string                     { return "TEST" }
func (moduleCode) MessageKey() string                       { return "error.test" }

// TestNewUnitRejectsTablesWithoutARoot checks that NewUnit panics on tables that no finished parse
// gives: a package outside cst can call it, through generic inference, but only with nil or zero
// tables. It is a Go test because no Ballerina source reaches NewUnit other than through the
// parser.
func TestNewUnitRejectsTablesWithoutARoot(t *testing.T) {
	t.Parallel()
	tests := []struct {
		name   string
		tables *raw.Tables
	}{
		{name: "nil", tables: nil},
		{name: "zero", tables: &raw.Tables{}},
		{name: "absent root", tables: &raw.Tables{Entries: []raw.Entry{{Kind: uint16(MODULE_PART)}}}},
		{name: "root of another kind", tables: &raw.Tables{Entries: []raw.Entry{{Kind: uint16(LIST), Bits: raw.BitValid}}}},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			defer func() {
				if recover() == nil {
					t.Error("NewUnit returned a unit")
				}
			}()
			NewUnit(tc.tables)
		})
	}
}

// TestNewUnitTrimsDiagnostics checks that a unit does not retain the slack the builder's
// diagnostic table grew into, and that each diagnostic keeps its code and range. It is a Go test
// because a table's spare capacity is not observable from Ballerina source.
func TestNewUnitTrimsDiagnostics(t *testing.T) {
	t.Parallel()
	diags := make([]raw.Diagnostic, 0, 16)
	diags = append(diags,
		raw.Diagnostic{Code: moduleCode{}, Start: raw.NoRange, End: raw.NoRange},
		raw.Diagnostic{Code: moduleCode{}, Start: 2, End: 3})
	root := raw.Entry{Kind: uint16(MODULE_PART), Bits: raw.BitValid | raw.BitZeroFull | raw.BitOwnDiag | raw.BitSubtreeDiag}
	u := NewUnit(&raw.Tables{
		FileName: "trim.bal",
		Entries:  []raw.Entry{root},
		Diags:    diags,
		DiagRuns: map[uint32]raw.Span{0: {Start: 0, Len: 2}},
	})
	if cap(u.diags) != len(u.diags) {
		t.Errorf("diagnostics: cap %d, len %d", cap(u.diags), len(u.diags))
	}
	got := u.Diagnostics(u.Root())
	if len(got) != 2 || got[0].HasRange() || !got[1].HasRange() || got[1].Range() != (TextRange{StartOffset: 2, EndOffset: 3}) {
		t.Errorf("diagnostics %+v, want one without a range and one at [2, 3)", got)
	}
	if u.FileName() != "trim.bal" {
		t.Errorf("FileName %q", u.FileName())
	}
}
