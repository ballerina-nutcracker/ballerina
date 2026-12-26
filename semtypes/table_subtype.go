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

// A table type is a list BDD relabelled as btTable. Each atom is the 3-tuple
// [row[], keyConstraint, keySequence]:
//   - keyConstraint is a list, so that a keyless table is not empty and belongs to every key<K>:
//     key<K> is K[] (key<never> is the keyless []), key(ks) is the 1-tuple [keyType], keyless is [],
//     and no key constraint is Val;
//   - keySequence is the tuple of key field name singletons for key(ks), [] for keyless, and Val otherwise.
const (
	tableRowIndex = iota
	tableKeyConstraintIndex
	tableKeySequenceIndex
)

// TableKeyTypesAvailable reports whether TableContainingKeySpecifier can read the key field types of row: false
// while a recursive mapping type in row's mapping part is still being defined.
func TableKeyTypesAvailable(cx Context, row SemType) bool {
	if row.some() == 0 {
		return true
	}
	return mappingAtomsDefined(cx, getComplexSubtypeData(row, btMapping).(bdd))
}

func mappingAtomsDefined(cx Context, b bdd) bool {
	node, ok := b.(bddNode)
	if !ok {
		return true
	}
	return cx.MappingAtomType(node.atom()) != nil && mappingAtomsDefined(cx, node.left()) &&
		mappingAtomsDefined(cx, node.middle()) && mappingAtomsDefined(cx, node.right())
}

// TableContaining returns table<row> (no key constraint).
//
//shallow:allow public table constructor supplies the unconstrained key cells and default mutability
func TableContaining(env Env, row SemType) SemType {
	return tableContaining(env, row, Val, Val, CellMutabilityLimited)
}

// TableContainingKeySpecifier returns table<row> key(fields...). An empty fields is the keyless
// table<row> key(): key constraint never, key sequence the empty tuple.
func TableContainingKeySpecifier(cx Context, row SemType, fields []string) SemType {
	env := cx.Env()
	fieldNames := make([]SemType, len(fields))
	fieldTypes := make([]SemType, len(fields))
	for i, field := range fields {
		fieldNames[i] = StringConst(field)
		fieldTypes[i] = MappingMemberTypeInnerVal(cx, row, fieldNames[i])
	}
	keySequenceDef := NewListDefinition()
	keySequence := keySequenceDef.Define(env, fieldNames)
	var keyTypes []SemType
	switch len(fieldTypes) {
	case 0:
	case 1:
		keyTypes = fieldTypes
	default:
		keyTypeDef := NewListDefinition()
		keyTypes = []SemType{keyTypeDef.Define(env, fieldTypes)}
	}
	keyConstraintDef := NewListDefinition()
	keyConstraint := keyConstraintDef.Define(env, keyTypes)
	return tableContaining(env, row, keyConstraint, keySequence, CellMutabilityLimited)
}

// TableContainingKeyConstraint returns table<row> key<key>.
func TableContainingKeyConstraint(cx Context, row SemType, key SemType) SemType {
	keyConstraintDef := NewListDefinition()
	keyConstraint := keyConstraintDef.Define(cx.Env(), nil, ListRest(key))
	return tableContaining(cx.Env(), row, keyConstraint, Val, CellMutabilityLimited)
}

func tableContaining(env Env, row SemType, keyConstraint SemType, keySequence SemType, mut CellMutability) SemType {
	if !IsSubtypeSimple(row, Mapping) {
		panic("assertion failed")
	}
	rowArrayDef := NewListDefinition()
	rowArray := rowArrayDef.Define(env, nil, ListRest(row), ListMutability(mut))
	listDef := NewListDefinition()
	tupleType := listDef.Define(env, []SemType{rowArray, keyConstraint, keySequence})
	bdd := subtypeDataAt(tupleType, btList).(bdd)
	return createBasicSemType(btTable, bdd)
}

// tableAsList reads t's table part as the list type of its [row[], keyConstraint, keySequence] tuples.
func tableAsList(t SemType) SemType {
	return createBasicSemType(btList, subtypeDataAt(t, btTable))
}

func tableTupleMember(cx Context, t SemType, index int) SemType {
	return ListMemberTypeInnerVal(cx, tableAsList(t), IntConst(int64(index)))
}

// TableRowType is the union of the row types of t's table part (Never if t has none).
func TableRowType(cx Context, t SemType) SemType {
	rowArray := tableTupleMember(cx, t, tableRowIndex)
	return Intersect(ListMemberTypeInnerVal(cx, rowArray, Int), Mapping)
}

// TableKeyConstraint is the key-constraint projection of t's table part: the key type for one
// key field, a tuple for several, Never for keyless, Val when unconstrained.
func TableKeyConstraint(cx Context, t SemType) SemType {
	keyConstraint := tableTupleMember(cx, t, tableKeyConstraintIndex)
	if !IsSubtypeSimple(keyConstraint, List) {
		return Val
	}
	return ListMemberTypeInnerVal(cx, keyConstraint, Int)
}

// TableKeySequence returns the field names when every table in t has the same, definite key
// sequence (a tuple of string singletons); ok is false otherwise. Keyless gives ([], true).
func TableKeySequence(cx Context, t SemType) (fields []string, ok bool) {
	if fields, ok := keySequenceFields(cx, tableTupleMember(cx, t, tableKeySequenceIndex)); ok {
		return fields, true
	}
	// The key sequences of separately defined tables are distinct list atoms, even when they are equal.
	alternatives := TableAlternatives(cx, t)
	if len(alternatives) < 2 {
		return nil, false
	}
	for i, alt := range alternatives {
		altFields, ok := keySequenceFields(cx, tableTupleMember(cx, alt, tableKeySequenceIndex))
		if !ok || (i > 0 && !slices.Equal(altFields, fields)) {
			return nil, false
		}
		fields = altFields
	}
	return fields, true
}

func keySequenceFields(cx Context, keySequence SemType) ([]string, bool) {
	lat := ToListAtomicType(cx.Env(), keySequence)
	if lat == nil || !IsNever(CellInnerVal(lat.rest)) {
		return nil, false
	}
	fields := make([]string, lat.members.FixedLength)
	for i := range fields {
		shape := SingleShape(CellInnerVal(listMemberAt(lat.members, lat.rest, i)))
		if shape.IsEmpty() {
			return nil, false
		}
		name, isString := shape.Get().Value.(string)
		if !isString {
			return nil, false
		}
		fields[i] = name
	}
	return fields, true
}

// TableAlternatives splits t's table part into its alternatives, as ListAlternatives does for lists.
func TableAlternatives(cx Context, t SemType) []SemType {
	listAlternatives := ListAlternatives(cx, tableAsList(t))
	alternatives := make([]SemType, len(listAlternatives))
	for i, alt := range listAlternatives {
		alternatives[i] = createBasicSemType(btTable, subtypeDataAt(alt.Type(), btList))
	}
	return alternatives
}
