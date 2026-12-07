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
	"math"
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
	// withRows returns a table of the same implementation and key sequence whose members are rows in order.
	// When readonly is false it keeps t's inherent type and readonly bit; when true its readonly bit is on
	// and its inherent type is t's intersected with readonly. The table aliases rows, so later writes to rows
	// change its members. Before the table is used, rows must hold members with the same key values, in the
	// same order, as t's members.
	withRows(rows []*Map, readonly bool) Table
	// reindex rebuilds t's lookup structures from its current members. The caller of withRows calls it once
	// the rows hold their members, before the table is used. A no-op for genericTable.
	reindex()
}

// tableBase holds what every table implementation shares and implements SemType, IsReadonly, KeySequence, Len and
// Member.
type tableBase struct {
	ty          semtypes.SemType
	keySequence []string
	readonly    bool
	rows        []*Map
}

func (t *tableBase) SemType() semtypes.SemType { return t.ty }

func (t *tableBase) IsReadonly() bool { return t.readonly }

func (t *tableBase) KeySequence() []string { return t.keySequence }

func (t *tableBase) Len() int { return len(t.rows) }

func (t *tableBase) Member(i int) *Map { return t.rows[i] }

// withRows returns a copy of t whose members are rows, as Table.withRows describes.
func (t *tableBase) withRows(rows []*Map, readonly bool) tableBase {
	if !readonly {
		return tableBase{t.ty, t.keySequence, t.readonly, rows}
	}
	return tableBase{semtypes.Intersect(t.ty, semtypes.ValReadonly), t.keySequence, true, rows}
}

// genericTable keeps its members in order; it is the implementation of InstructionKindNewGenericTable.
type genericTable struct{ tableBase }

var _ Table = &genericTable{}

// NewGenericTable builds a table with the members rows in order. rows already have distinct keys (the compiler
// guarantees it).
func NewGenericTable(ty semtypes.SemType, keySequence []string, readonly bool, rows []*Map) Table {
	return &genericTable{tableBase{ty: ty, keySequence: keySequence, readonly: readonly, rows: rows}}
}

// hashTable indexes its members by the value of its single key field.
type hashTable struct {
	tableBase
	// index maps the hashKey of each member's key value to the member's position in rows. It is derived from rows so
	// that Get takes constant time. Each table owns its index; no other table shares it.
	index map[BalValue]int
}

var _ Table = &hashTable{}

// hashKeyType is the key type of the tables that use the hash implementation.
var hashKeyType = semtypes.Union(semtypes.Union(semtypes.Nil, semtypes.Boolean),
	semtypes.Union(semtypes.Union(semtypes.Int, semtypes.Float), semtypes.String))

// NewHashTable builds a table with the members rows in order and the single key field keyField, which indexes its
// members by key value. rows already have distinct keys. Precondition: IsHashTableType(ty).
func NewHashTable(ty semtypes.SemType, keyField string, readonly bool, rows []*Map) Table {
	return &hashTable{tableBase{ty: ty, keySequence: []string{keyField}, readonly: readonly, rows: rows},
		buildHashIndex(keyField, rows)}
}

// buildHashIndex maps the hashKey of each row's keyField value to the row's position.
func buildHashIndex(keyField string, rows []*Map) map[BalValue]int {
	index := make(map[BalValue]int, len(rows))
	for i, row := range rows {
		value, _ := row.Get(keyField)
		index[hashKey(value)] = i
	}
	return index
}

// IsHashTableType reports whether tables of type ty use the hash implementation: ty has a definite key sequence of
// exactly one field, and its key type is a subtype of ()|boolean|int|float|string.
func IsHashTableType(cx semtypes.Context, ty semtypes.SemType) bool {
	keySequence, ok := semtypes.TableKeySequence(cx, ty)
	if !ok || len(keySequence) != 1 {
		return false
	}
	return semtypes.IsSubtype(cx, semtypes.TableKeyConstraint(cx, ty), hashKeyType)
}

// nanKey is the index key of every NaN float, because a NaN map key never equals itself.
type nanKey struct{}

// hashKey returns the index key of the key value v: nanKey{} for a NaN float, v otherwise.
func hashKey(v BalValue) BalValue {
	if f, ok := v.(float64); ok && math.IsNaN(f) {
		return nanKey{}
	}
	return v
}

func (t *hashTable) withRows(rows []*Map, readonly bool) Table {
	return &hashTable{tableBase: t.tableBase.withRows(rows, readonly)}
}

func (t *hashTable) reindex() {
	t.index = buildHashIndex(t.keySequence[0], t.rows)
}

func (t *hashTable) Get(key BalValue) (*Map, bool) {
	i, ok := t.index[hashKey(key)]
	if !ok {
		return nil, false
	}
	return t.rows[i], true
}

func (t *genericTable) withRows(rows []*Map, readonly bool) Table {
	return &genericTable{t.tableBase.withRows(rows, readonly)}
}

func (t *genericTable) reindex() {}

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

// TableRowKeysEqual reports whether rows a and b have equal values for every field of keySequence. Rows of a keyless
// table never have equal keys.
func TableRowKeysEqual(keySequence []string, a, b *Map) bool {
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
