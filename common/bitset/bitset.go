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

// Package bitset provides an unbounded bit set whose positions are assigned by a Context.
package bitset

import "slices"

const wordBits = 64

// Pos is a bit position: word index and single-bit mask within the word.
type Pos struct {
	word int
	mask uint64
}

// Context assigns dense bit positions to keys. Not safe for concurrent use.
type Context[K comparable] struct {
	parent  *Context[K] // nil if the Context extends no other
	first   int         // index of the first key of this Context, after those of parent
	indices map[K]int
}

func NewContext[K comparable]() *Context[K] {
	return &Context[K]{parent: nil, first: 0, indices: make(map[K]int)}
}

// Extend returns a Context that has the positions of c and assigns new ones after them, so its bit sets can be combined
// with those of c. No key may be interned in c after that. Contexts that extend the same c can be used concurrently.
func (c *Context[K]) Extend() *Context[K] {
	return &Context[K]{parent: c, first: c.size(), indices: make(map[K]int)}
}

func (c *Context[K]) size() int {
	return c.first + len(c.indices)
}

// Intern returns the position of k, assigning the next free index if k is new.
func (c *Context[K]) Intern(k K) Pos {
	if p, ok := c.Lookup(k); ok {
		return p
	}
	i := c.size()
	c.indices[k] = i
	return posOf(i)
}

// Lookup returns the position of k if it has been interned. It never interns.
func (c *Context[K]) Lookup(k K) (Pos, bool) {
	for ; c != nil; c = c.parent {
		if i, ok := c.indices[k]; ok {
			return posOf(i), true
		}
	}
	return Pos{}, false
}

func posOf(i int) Pos {
	return Pos{word: i / wordBits, mask: 1 << (i % wordBits)}
}

// BitSet is an unbounded set of positions; missing words read as zero.
// A BitSet is meaningful only with the Context that assigned its positions and with
// those that extend it; callers must not combine bit sets of unrelated contexts.
type BitSet struct {
	words []uint64
}

func (s *BitSet) Has(p Pos) bool {
	return p.word < len(s.words) && s.words[p.word]&p.mask != 0
}

func (s *BitSet) Set(p Pos) {
	s.grow(p.word + 1)
	s.words[p.word] |= p.mask
}

func (s *BitSet) Clear(p Pos) {
	if p.word < len(s.words) {
		s.words[p.word] &^= p.mask
	}
}

func (s *BitSet) Or(o *BitSet) {
	s.grow(len(o.words))
	for i, w := range o.words {
		s.words[i] |= w
	}
}

// Intersects reports whether s and o have a position in common.
func (s *BitSet) Intersects(o *BitSet) bool {
	for i := range min(len(s.words), len(o.words)) {
		if s.words[i]&o.words[i] != 0 {
			return true
		}
	}
	return false
}

// Clone returns a copy that shares no memory with s.
func (s *BitSet) Clone() BitSet {
	return BitSet{words: slices.Clone(s.words)}
}

func (s *BitSet) IsEmpty() bool {
	for _, w := range s.words {
		if w != 0 {
			return false
		}
	}
	return true
}

func (s *BitSet) grow(n int) {
	if n <= len(s.words) {
		return
	}
	if n <= cap(s.words) {
		old := len(s.words)
		s.words = s.words[:n]
		clear(s.words[old:])
		return
	}
	s.words = append(s.words, make([]uint64, n-len(s.words))...)
}
