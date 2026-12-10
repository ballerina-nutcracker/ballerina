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

// TestListProjSingletonIndex checks that ListProj with a singleton index projects indices outside the sampled ones.
// It is a Go unit test because it pins ListProj directly at an index that list sampling does not produce, which a
// corpus test reaches only through the type of a binding pattern variable.
func TestListProjSingletonIndex(t *testing.T) {
	t.Parallel()
	tests := []struct {
		name    string
		members []SemType
		rest    SemType
		index   int64
		want    SemType
	}{
		{"[int, int, int, string...] at 2", []SemType{Int, Int, Int}, String, 2, Int},
		{"int[] at 1", nil, Int, 1, Int},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			env := CreateTypeEnv()
			cx := ContextFrom(env)
			ld := NewListDefinition()
			list := ld.Define(env, tc.members, ListRest(tc.rest))
			got := ListProj(cx, list, IntConst(tc.index))
			if !IsSameType(cx, got, tc.want) {
				t.Errorf("ListProj = %s, want %s", ToString(cx, got), ToString(cx, tc.want))
			}
		})
	}
}
