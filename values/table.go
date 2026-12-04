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

package values

import (
	"reflect"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// Table is a table value (spec 5.4.3). Implementations differ only in how they find members by key.
type Table interface {
	// SemType returns the inherent type, table<R> key(ks).
	SemType() semtypes.SemType
	IsReadonly() bool
	KeySequence() []string
	Len() int
	// Member returns the i-th member in order.
	Member(i int) *Map
	// Get returns the member whose key value is key: the key field's value for a single key field, or a *List of
	// the key fields' values in key-sequence order for several. A keyless table, or a key of another shape, finds
	// nothing.
	Get(key BalValue) (*Map, bool)
	// withRows returns a table of the same implementation, inherent type, key sequence and readonly bit, whose
	// members are rows in order. The table aliases rows, so later writes to rows change its members.
	withRows(rows []*Map) Table
}

// genericTable keeps its members in order; it is the implementation of InstructionKindNewGenericTable.
type genericTable struct {
	ty          semtypes.SemType
	keySequence []string
	readonly    bool
	rows        []*Map
}

var _ Table = &genericTable{}

// NewGenericTable builds a table with the members rows in order. rows already have distinct keys (the compiler
// guarantees it).
func NewGenericTable(ty semtypes.SemType, keySequence []string, readonly bool, rows []*Map) Table {
	return &genericTable{ty: ty, keySequence: keySequence, readonly: readonly, rows: rows}
}

func (t *genericTable) SemType() semtypes.SemType { return t.ty }

func (t *genericTable) IsReadonly() bool { return t.readonly }

func (t *genericTable) KeySequence() []string { return t.keySequence }

func (t *genericTable) Len() int { return len(t.rows) }

func (t *genericTable) Member(i int) *Map { return t.rows[i] }

func (t *genericTable) withRows(rows []*Map) Table {
	return NewGenericTable(t.ty, t.keySequence, t.readonly, rows)
}

// Get scans the members in order, comparing key values with DeepEquals.
func (t *genericTable) Get(key BalValue) (*Map, bool) {
	switch len(t.keySequence) {
	case 0:
		return nil, false
	case 1:
		field := t.keySequence[0]
		for _, row := range t.rows {
			if value, _ := row.Get(field); DeepEquals(value, key) {
				return row, true
			}
		}
		return nil, false
	}
	keyList, ok := key.(*List)
	if !ok || keyList.Len() != len(t.keySequence) {
		return nil, false
	}
	for _, row := range t.rows {
		if t.rowHasKey(row, keyList) {
			return row, true
		}
	}
	return nil, false
}

// tableRowKeysEqual reports whether rows a and b have equal values for every field of keySequence. Rows of a keyless
// table never have equal keys.
func tableRowKeysEqual(keySequence []string, a, b *Map) bool {
	if len(keySequence) == 0 {
		return false
	}
	for _, field := range keySequence {
		aValue, _ := a.Get(field)
		bValue, _ := b.Get(field)
		if !DeepEquals(aValue, bValue) {
			return false
		}
	}
	return true
}

func (t *genericTable) rowHasKey(row *Map, key *List) bool {
	for i, field := range t.keySequence {
		value, _ := row.Get(field)
		if !DeepEquals(value, key.Get(i)) {
			return false
		}
	}
	return true
}

// tableString renders t in informal style, [R1,R2] (spec 5.9.5).
func tableString(t Table, visited map[uintptr]bool) string {
	return stringifyTable(t, visited, func(v BalValue, visited map[uintptr]bool) string { return toString(v, visited, false) })
}

// tableBalString renders t in expression style, table key(k) [R1,R2] (spec 5.9.5).
func tableBalString(t Table, visited map[uintptr]bool) string {
	return "table key(" + strings.Join(t.KeySequence(), ",") + ") " + stringifyTable(t, visited, BalString)
}

func stringifyTable(t Table, visited map[uintptr]bool, format func(BalValue, map[uintptr]bool) string) string {
	ptr := reflect.ValueOf(t).Pointer()
	if visited[ptr] {
		return "[...]"
	}
	visited[ptr] = true
	defer delete(visited, ptr)
	var b strings.Builder
	b.WriteByte('[')
	for i := range t.Len() {
		if i > 0 {
			b.WriteByte(',')
		}
		b.WriteString(format(t.Member(i), visited))
	}
	b.WriteByte(']')
	return b.String()
}
