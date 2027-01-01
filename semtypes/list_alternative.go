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

type ListMemberInfo struct {
	Index     int
	ValueType SemType
}

// ListAlternative represents a single alternative path through a union of list types.
// Unlike MappingAlternative which uses slices for both pos and neg, ListAlternative
// uses a single pointer for pos because it represents the intersection of all positive
// atoms in a BDD path.
type ListAlternative struct {
	semType SemType
	pos     *ListAtomicType
	neg     []*ListAtomicType
}

func (a ListAlternative) Type() SemType {
	return a.semType
}

func (a ListAlternative) HasNegativeAtoms() bool {
	return len(a.neg) > 0
}

func ListAlternatives(cx Context, t SemType) []ListAlternative {
	if t.some() == 0 {
		if (t.all() & List.all()) == 0 {
			return nil
		}
		return []ListAlternative{{
			semType: List,
			pos:     nil,
			neg:     nil,
		}}
	}

	paths := []bddPath{}
	bddPaths(getComplexSubtypeData(t, btList).(bdd), &paths, bddPathFrom())
	alts := []ListAlternative{}
	for _, bddPath := range paths {
		posAtoms := make([]*ListAtomicType, len(bddPath.pos))
		for i := 0; i < len(bddPath.pos); i++ {
			posAtoms[i] = cx.ListAtomType(bddPath.pos[i])
		}
		intersectionSemType, intersectionAtomType, ok := intersectListAtoms(cx.Env(), posAtoms)
		if ok {
			negAtoms := make([]*ListAtomicType, len(bddPath.neg))
			for i := 0; i < len(bddPath.neg); i++ {
				negAtoms[i] = cx.ListAtomType(bddPath.neg[i])
			}
			alts = append(alts, ListAlternative{
				semType: intersectionSemType,
				pos:     &intersectionAtomType,
				neg:     negAtoms,
			})
		}
	}
	return alts
}

func intersectListAtoms(env Env, atoms []*ListAtomicType) (SemType, ListAtomicType, bool) {
	if len(atoms) == 0 {
		return SemType{}, ListAtomicType{}, false
	}
	atom := atoms[0]
	for i := 1; i < len(atoms); i++ {
		next := atoms[i]
		members, rest, ok := listIntersectWith(env, atom.members, atom.rest, next.members, next.rest)
		if !ok {
			return SemType{}, ListAtomicType{}, false
		}
		for i := range members.initial {
			if IsNever(cellInner(members.initial[i])) {
				return SemType{}, ListAtomicType{}, false
			}
		}
		atom = &ListAtomicType{
			members: members,
			rest:    rest,
		}
	}
	typeAtom := env.listAtom(atom)
	ty := createBasicSemType(btList, bddAtom(typeAtom))
	return ty, *atom, true
}

// ListAlternativeAllowsMembers checks if a list alternative allows the given members
// by validating both the length and the type of each member. Note in nballerina this was determined purely by length
// ignoring the type.
func ListAlternativeAllowsMembers(cx Context, alt ListAlternative, members []ListMemberInfo) bool {
	pos := alt.pos
	length := len(members)

	if pos != nil {
		minLength := pos.members.FixedLength
		restInner := CellInnerVal(pos.rest)

		if IsNever(restInner) {
			// Fixed length - must match exactly
			if length != minLength {
				return false
			}
		} else {
			// Variable length - must meet minimum
			if length < minLength {
				return false
			}
		}

		for _, m := range members {
			ty := pos.MemberAtInnerVal(m.Index)
			if IsNever(ty) || !IsSubtype(cx, m.ValueType, ty) {
				return false
			}
		}
	}

	// No positive constraint
	if len(alt.neg) > 0 {
		// We don't handle negative constraints for length checking
		panic("unexpected negative atom in list alternative")
	}

	return true
}

// ListSpreadEnd returns the index in atomic that follows the members a spread operand of type operandTy supplies
// from index start on, capped at the fixed length of atomic. An operand without a fixed length is taken to supply
// every remaining fixed member.
func ListSpreadEnd(cx Context, atomic *ListAtomicType, start int, operandTy SemType) int {
	length, ok := FixedListLength(cx, operandTy)
	if !ok {
		return atomic.FixedLength()
	}
	return start + min(length, atomic.FixedLength()-start)
}

// FixedListLength returns the length shared by every list in t, if there is one. Parts of t that are not lists are
// ignored.
func FixedListLength(cx Context, t SemType) (int, bool) {
	lists := Intersect(t, List)
	length := -1
	for _, alt := range ListAlternatives(cx, lists) {
		// Narrowing can leave an alternative that no list in t belongs to.
		if IsEmpty(cx, Intersect(lists, alt.Type())) {
			continue
		}
		if alt.pos == nil || !IsNever(alt.pos.Rest()) || (length != -1 && alt.pos.FixedLength() != length) {
			return 0, false
		}
		length = alt.pos.FixedLength()
	}
	return length, length != -1
}
