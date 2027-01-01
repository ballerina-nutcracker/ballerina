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

package bitset

// These are unit tests because Lookup misses and the sharing of positions and memory are not observable through corpus
// output.

import "testing"

func TestLookup(t *testing.T) {
	t.Parallel()
	c := NewContext[string]()
	want := c.Intern("a")
	if p, ok := c.Lookup("a"); !ok || p != want {
		t.Errorf("Lookup(a) = %v, %v, want %v, true", p, ok, want)
	}
	if _, ok := c.Lookup("b"); ok {
		t.Error("Lookup(b) found an unknown key")
	}
	if len(c.indices) != 1 {
		t.Errorf("len(indices) = %d after Lookup miss, want 1", len(c.indices))
	}
}

func TestExtend(t *testing.T) {
	t.Parallel()
	base := NewContext[int]()
	for i := range 70 {
		base.Intern(i)
	}
	a, b := base.Extend(), base.Extend()
	if a.Intern(69) != posOf(69) {
		t.Error("Extend did not keep the position of a key of the base")
	}
	if a.Intern(100) != posOf(70) || a.Extend().Intern(101) != posOf(71) {
		t.Error("an extension did not assign the next free position")
	}
	if _, ok := b.Lookup(100); ok {
		t.Error("a key of one extension was found in another")
	}
}

func TestCloneSharesNoMemory(t *testing.T) {
	t.Parallel()
	s := setOf(1, 70)
	clone := s.Clone()
	clone.Clear(posOf(70))
	clone.Clear(posOf(500))
	clone.Set(posOf(2))
	assertBits(t, "original", &s, 1, 70)
	assertBits(t, "clone", &clone, 1, 2)
}

func TestIntersects(t *testing.T) {
	t.Parallel()
	s, other, longer := setOf(1, 70), setOf(2), setOf(2, 70, 190)
	if s.Intersects(&other) {
		t.Error("disjoint sets intersect")
	}
	if !s.Intersects(&longer) || !longer.Intersects(&s) {
		t.Error("sets with a common position do not intersect")
	}
}

func setOf(indices ...int) BitSet {
	var s BitSet
	for _, i := range indices {
		s.Set(posOf(i))
	}
	return s
}

func assertBits(t *testing.T, name string, s *BitSet, indices ...int) {
	t.Helper()
	want := make(map[int]bool, len(indices))
	for _, i := range indices {
		want[i] = true
	}
	for i := range len(s.words) * wordBits {
		if s.Has(posOf(i)) != want[i] {
			t.Errorf("%s: Has(%d) = %v, want %v", name, i, s.Has(posOf(i)), want[i])
		}
	}
	for i := range want {
		if !s.Has(posOf(i)) {
			t.Errorf("%s: missing bit %d", name, i)
		}
	}
}
