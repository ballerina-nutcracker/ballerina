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

import "slices"

type ListAtomicType struct {
	members fixedLengthArray
	rest    SemType
}

var _ AtomicType = &ListAtomicType{}

func newListAtomicTypeFromMembersRest(members fixedLengthArray, rest SemType) ListAtomicType {
	this := ListAtomicType{}
	this.members = members
	this.rest = rest
	return this
}

//shallow:allow semantic constructor keeps list-atomic construction consistent across type operations
func listAtomicTypeFrom(members fixedLengthArray, rest SemType) ListAtomicType {
	return newListAtomicTypeFromMembersRest(members, rest)
}

func (l *ListAtomicType) atomKind() kind {
	return kind_LIST_ATOM
}

func (atomic *ListAtomicType) FixedLength() int {
	return atomic.members.FixedLength
}

func (atomic *ListAtomicType) MemberAtInnerVal(index int) SemType {
	return CellInnerVal(atomic.MemberAt(index))
}

func (atomic *ListAtomicType) MemberAt(index int) SemType {
	return listMemberAt(atomic.members, atomic.rest, index)
}

func (atomic *ListAtomicType) Rest() SemType {
	return CellInnerVal(atomic.rest)
}

// Slice returns the type of the lists holding members start up to end of atomic. A slice that reaches the fixed
// length also has the rest type. end must be between start and the fixed length.
func (atomic *ListAtomicType) Slice(env Env, start, end int) SemType {
	members := make([]SemType, min(end-start, len(atomic.members.initial)))
	for i := range members {
		members[i] = atomic.MemberAtInnerVal(start + i)
	}
	rest := Never
	if end == atomic.FixedLength() {
		rest = atomic.Rest()
	}
	ld := NewListDefinition()
	return ld.Define(env, members, ListFixedLength(end-start), ListRest(rest))
}

// FixedMembersHaveFillersFrom reports whether every fixed member from index start on has a filler value.
func (atomic *ListAtomicType) FixedMembersHaveFillersFrom(cx Context, start int) bool {
	initialEnd := min(atomic.FixedLength(), len(atomic.members.initial))
	for i := start; i < initialEnd; i++ {
		if _, ok := FillerValue(cx, atomic.MemberAtInnerVal(i)); !ok {
			return false
		}
	}
	if initialEnd == atomic.FixedLength() || start == atomic.FixedLength() {
		return true
	}
	// The remaining fixed members all repeat the last initial member.
	_, ok := FillerValue(cx, atomic.MemberAtInnerVal(max(start, initialEnd)))
	return ok
}

// InitialMembers returns a copy of the member cells the list was defined with. It reads the atom's data, not
// the type: R[0] and T[0] denote the same empty set, yet each keeps the member it was written with.
func (atomic *ListAtomicType) InitialMembers() []SemType {
	return slices.Clone(atomic.members.initial)
}
