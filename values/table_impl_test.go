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
	"fmt"
	"math"
	"reflect"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// tableType returns table<record {| readonly K k; readonly int k2; string v; |}> key(keySequence...).
func tableType(env semtypes.Env, cx semtypes.Context, keyType semtypes.SemType, keySequence ...string) semtypes.SemType {
	md := semtypes.NewMappingDefinition()
	row := md.Define(env, []semtypes.Field{
		semtypes.FieldFrom("k", keyType, true, false),
		semtypes.FieldFrom("k2", semtypes.Int, true, false),
		semtypes.FieldFrom("v", semtypes.String, false, false),
	}, semtypes.Never)
	return semtypes.TableContainingKeySpecifier(cx, row, keySequence)
}

func jsonRow(k BalValue, v string) *Map {
	return NewMap(semtypes.Mapping, &semtypes.MappingAtomicInner, false, []MapEntry{
		{Key: "k", Value: k}, {Key: "k2", Value: int64(0)}, {Key: "v", Value: v},
	})
}

func jsonRows(rows ...*Map) *List {
	members := make([]BalValue, len(rows))
	for i, row := range rows {
		members[i] = row
	}
	return NewList(semtypes.List, &semtypes.ListAtomicInner, false, nil, 0, members)
}

func implName(t Table) string {
	return fmt.Sprintf("%T", t)
}

// Tables built at runtime from a type (filler values, fromJsonWithType, cloneWithType) and clones choose the hash
// implementation exactly when the key sequence is one field whose type is a subtype of nil|boolean|int|string|float.
// It is a Go test because which implementation is built (*hashTable or *genericTable) is not observable from
// Ballerina: lookup results are identical.
func TestTableImplementationChoice(t *testing.T) {
	t.Parallel()
	env := semtypes.CreateTypeEnv()
	cx := semtypes.TypeCheckContext(env)
	cases := []struct {
		name        string
		keyType     semtypes.SemType
		key         BalValue // a key value of keyType
		keySequence []string
		want        string
	}{
		{"int", semtypes.Int, int64(1), []string{"k"}, "*values.hashTable"},
		{"byte", semtypes.Byte, int64(1), []string{"k"}, "*values.hashTable"},
		{"string", semtypes.String, "a", []string{"k"}, "*values.hashTable"},
		{"boolean", semtypes.Boolean, true, []string{"k"}, "*values.hashTable"},
		{"float", semtypes.Float, 1.5, []string{"k"}, "*values.hashTable"},
		{"nilable int", semtypes.Union(semtypes.Int, semtypes.Nil), nil, []string{"k"}, "*values.hashTable"},
		{"simple union", semtypes.Union(semtypes.Union(semtypes.Int, semtypes.String),
			semtypes.Union(semtypes.Float, semtypes.Union(semtypes.Boolean, semtypes.Nil))), "a", []string{"k"}, "*values.hashTable"},
		{"decimal", semtypes.Decimal, int64(1), []string{"k"}, "*values.genericTable"},
		{"int|decimal", semtypes.Union(semtypes.Int, semtypes.Decimal), int64(1), []string{"k"}, "*values.genericTable"},
		{"two fields", semtypes.Int, int64(1), []string{"k", "k2"}, "*values.genericTable"},
		{"keyless", semtypes.Int, int64(1), []string{}, "*values.genericTable"},
	}
	// Subtests run sequentially because they share one semtypes.Context.
	for _, c := range cases {
		t.Run(c.name, func(t *testing.T) {
			ty := tableType(env, cx, c.keyType, c.keySequence...)

			factory, ok := FillerFactoryFor(cx, ty)
			if !ok {
				t.Fatalf("no filler for %s", c.name)
			}
			if got := implName(factory().(Table)); got != c.want {
				t.Errorf("filler: got %s, want %s", got, c.want)
			}

			converted, err := FromJSONWithType(cx, jsonRows(jsonRow(c.key, "a")), ty)
			if err != nil {
				t.Fatalf("fromJsonWithType: %v", err)
			}
			if got := implName(converted.(Table)); got != c.want {
				t.Errorf("fromJsonWithType: got %s, want %s", got, c.want)
			}

			recloned, err := CloneWithType(cx, converted, ty)
			if err != nil {
				t.Fatalf("cloneWithType: %v", err)
			}
			if got := implName(recloned.(Table)); got != c.want {
				t.Errorf("cloneWithType: got %s, want %s", got, c.want)
			}

			if got := implName(Clone(converted).(Table)); got != c.want {
				t.Errorf("clone: got %s, want %s", got, c.want)
			}
		})
	}
}

// A clone and a read-only clone of a hash table each own an index rebuilt from their own rows, so a later write to
// one table's index cannot affect another. It is a Go test because the index is not observable from Ballerina.
func TestHashTableCloneOwnsIndex(t *testing.T) {
	t.Parallel()
	env := semtypes.CreateTypeEnv()
	cx := semtypes.TypeCheckContext(env)
	ty := tableType(env, cx, semtypes.Union(semtypes.Float, semtypes.String), "k")
	converted, err := FromJSONWithType(cx, jsonRows(
		jsonRow("a", "a"), jsonRow(1.5, "float"), jsonRow(math.NaN(), "nan"),
	), ty)
	if err != nil {
		t.Fatalf("fromJsonWithType: %v", err)
	}
	source := converted.(*hashTable)
	copies := map[string]BalValue{"clone": Clone(source), "cloneReadOnly": CloneReadOnly(source)}
	for name, value := range copies {
		t.Run(name, func(t *testing.T) {
			cloned := value.(*hashTable)
			if reflect.ValueOf(cloned.index).Pointer() == reflect.ValueOf(source.index).Pointer() {
				t.Fatal("the copy shares the source's index")
			}
			for i := range source.Len() {
				key, _ := source.Member(i).Get("k")
				member, ok := cloned.Get(key)
				if !ok || member != cloned.Member(i) {
					t.Errorf("Get(%v): got %v, %v; want member %d", key, member, ok, i)
				}
			}
		})
	}
}
