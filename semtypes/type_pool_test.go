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
