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

package semtypes

import "testing"

// Sharing affects only the size of the serialized pool, which a corpus test cannot observe.
func TestTypePoolPutSharesEqualTypes(t *testing.T) {
	t.Parallel()
	env := CreateTypeEnv()
	listDef := NewListDefinition()
	list := listDef.Define(env, nil, ListRest(Int))
	mappingDef := NewMappingDefinition()
	mapping := mappingDef.Define(env, nil, Int)

	tests := map[string]func() SemType{
		"int singleton":     func() SemType { return IntConst(5) },
		"float singleton":   func() SemType { return FloatConst(1.5) },
		"string singleton":  func() SemType { return StringConst("a") },
		"boolean singleton": func() SemType { return BooleanConst(true) },
		"structured union":  func() SemType { return Union(Union(list, mapping), IntConst(5)) },
	}
	pool := NewTypePool()
	seen := make(map[TypePoolIndex]string)
	for name, create := range tests {
		index := pool.Put(create())
		if again := pool.Put(create()); again != index {
			t.Errorf("%s: second Put returned %d, want %d", name, again, index)
		}
		if other, ok := seen[index]; ok {
			t.Errorf("%s shares index %d with %s", name, index, other)
		}
		seen[index] = name
	}
}

// Which alternatives end up out of order depends on the order in which a program's types are resolved and
// serialized, which a corpus test cannot control.
func TestTypePoolRoundtripPreservesAlternativeOrder(t *testing.T) {
	t.Parallel()
	list := func(env Env, member SemType) SemType {
		def := NewListDefinition()
		return def.Define(env, nil, ListRest(member))
	}
	recursiveList := func(env Env, member SemType) SemType {
		def := NewListDefinition()
		self := def.GetSemType(env)
		return def.Define(env, nil, ListRest(Union(self, member)))
	}
	tests := map[string]func(env Env) (first, second SemType){
		"type atoms": func(env Env) (SemType, SemType) {
			return list(env, Int), list(env, String)
		},
		"recursive atoms": func(env Env) (SemType, SemType) {
			return recursiveList(env, Int), recursiveList(env, String)
		},
		"recursive before type atom": func(env Env) (SemType, SemType) {
			second := list(env, String)
			return recursiveList(env, Int), second
		},
		"nested atoms": func(env Env) (SemType, SemType) {
			return list(env, list(env, Int)), list(env, list(env, String))
		},
	}
	for name, define := range tests {
		t.Run(name, func(t *testing.T) {
			t.Parallel()
			env := CreateTypeEnv()
			first, second := define(env)
			union := Union(first, second)

			pool := NewTypePool()
			// Reach the atoms in the reverse of their creation order.
			pool.Put(second)
			index := pool.Put(union)
			decoded := UnmarshalTypePool(MarshalTypePool(pool, env).Bytes(), env).Get(index)

			cx := ContextFrom(env)
			if !IsSameType(cx, union, decoded) {
				t.Fatalf("got %s, want %s", ToString(cx, decoded), ToString(cx, union))
			}
			want, got := ListAlternatives(cx, union), ListAlternatives(cx, decoded)
			if len(got) != len(want) {
				t.Fatalf("got %d alternatives, want %d", len(got), len(want))
			}
			for i := range want {
				if !IsSameType(cx, want[i].Type(), got[i].Type()) {
					t.Errorf("alternative %d is %s, want %s", i, ToString(cx, got[i].Type()), ToString(cx, want[i].Type()))
				}
			}
		})
	}
}

// A recursive atom is created before the type atoms in its definition, so they must not be created in the
// order in which the definition reaches them.
func TestTypePoolRoundtripPreservesOrderInsideRecursiveAtom(t *testing.T) {
	t.Parallel()
	env := CreateTypeEnv()
	list := func(member SemType) SemType {
		def := NewListDefinition()
		return def.Define(env, nil, ListRest(member))
	}
	first, second := list(Int), list(String)
	def := NewListDefinition()
	self := def.GetSemType(env)
	recursive := def.Define(env, []SemType{second, first}, ListRest(self))
	union := Union(first, second)

	pool := NewTypePool()
	pool.Put(recursive)
	index := pool.Put(union)
	decoded := UnmarshalTypePool(MarshalTypePool(pool, env).Bytes(), env).Get(index)

	cx := ContextFrom(env)
	want, got := ListAlternatives(cx, union), ListAlternatives(cx, decoded)
	if len(got) != len(want) {
		t.Fatalf("got %d alternatives, want %d", len(got), len(want))
	}
	for i := range want {
		if !IsSameType(cx, want[i].Type(), got[i].Type()) {
			t.Errorf("alternative %d is %s, want %s", i, ToString(cx, got[i].Type()), ToString(cx, want[i].Type()))
		}
	}
}

// Like the sharing of types, the sharing of atoms is not visible to a corpus test.
func TestTypePoolSharesEqualAtoms(t *testing.T) {
	t.Parallel()
	env := CreateTypeEnv()
	def := NewListDefinition()
	list := def.Define(env, nil, ListRest(Int))
	// BDDs may hold separate copies of the same atom.
	copied := *extractAtom(list).(*typeAtom)

	pool := NewTypePool()
	pool.Put(list)
	pool.Put(Union(createBasicSemType(btList, bddAtom(&copied)), Int))
	bp, _ := fromTypePool(pool, env)
	if len(bp.atomicTypes) != 1 {
		t.Errorf("serialized %d atomic types, want 1", len(bp.atomicTypes))
	}
}
