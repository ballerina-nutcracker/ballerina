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

// I am not very happy about the way this turned out. In an ideal world what we should be doing is serailize semtypes in to a form
// that is close as possible to ballerina syntax (with negation) then reparse it and re-resolve the type cleanly in a new type env.
// To do this not only we need to serilaize type but type operations more generally, which we currently do in a half-hearted manner for BDDs.
// When we have time we should think about a better way to do this that does not require these speical cases.

import (
	"bytes"
	"cmp"
	"fmt"
	"slices"
)

// BDD DNF representation: union of intersections

// atomEntry refers to an atom. In list, mapping and function BDDs a negative index is a distinct atom, 0
// is the predefined readonly atom, and any other index i is the atom defined by atomic type entry i-1. In
// XML BDDs it is an index into the XML atomic types.
type atomEntry struct {
	isRec bool
	index int32
}

type atomConjunction struct {
	nPosAtoms uint32
	posAtoms  []atomEntry
	nNegAtoms uint32
	negAtoms  []atomEntry
}

type unionOfIntersections struct {
	nConjunctions uint32
	conjunctions  []atomConjunction
}

// Atomic type entries for each BDD kind

type listAtomicTypeEntry struct {
	fixedLength int32
	nInitial    int32
	initial     []TypePoolIndex
	rest        TypePoolIndex
	mut         uint8
}

type mappingAtomicTypeEntry struct {
	nFields int32
	names   []enumerableStringDataEntry
	types   []TypePoolIndex
	muts    []uint8
	rest    TypePoolIndex
	restMut uint8
}

type functionAtomicTypeEntry struct {
	paramType  TypePoolIndex
	retType    TypePoolIndex
	qualifiers TypePoolIndex
	isGeneric  bool
}

type xmlAtomicTypeEntry struct {
	index int32
}

// atomicTypeEntry is the definition of a list, mapping or function atom. Entries are stored in the order
// in which the atoms must be recreated: recursive atoms first, then type atoms, each in creation order.
// BDDs order their nodes by atom, so this preserves the order of the alternatives of a union.
type atomicTypeEntry struct {
	isRec      bool
	definition atomicTypeDefinition
}

// atomicTypeDefinition is a [listAtomicTypeEntry], [mappingAtomicTypeEntry] or [functionAtomicTypeEntry].
type atomicTypeDefinition interface {
	kind() kind
}

func (listAtomicTypeEntry) kind() kind     { return kind_LIST_ATOM }
func (mappingAtomicTypeEntry) kind() kind  { return kind_MAPPING_ATOM }
func (functionAtomicTypeEntry) kind() kind { return kind_FUNCTION_ATOM }

type xmlSubtypeEntry struct {
	primitives int32
	sequence   unionOfIntersections
}

// Serialization: decompose BDD into DNF

type bddSerializationContext struct {
	pool *TypePool
	cx   Context

	// atomKeys holds the atom of each atomic type entry, and atomIndexes the atom index of each of them.
	atomKeys                 []kindedAtomKey
	atomIndexes              map[kindedAtomKey]int32
	xmlAtomMap               map[atomKey]int32
	mappingAtomicTypeIndexes map[*MappingAtomicType]int32

	bp *binaryPool
}

// kindedAtomKey identifies an atom across kinds, which number their recursive atoms separately.
type kindedAtomKey struct {
	kind kind
	key  atomKey
}

func newBddSerializationContext(pool *TypePool, cx Context, bp *binaryPool) *bddSerializationContext {
	return &bddSerializationContext{
		pool:                     pool,
		cx:                       cx,
		atomIndexes:              make(map[kindedAtomKey]int32),
		xmlAtomMap:               make(map[atomKey]int32),
		mappingAtomicTypeIndexes: make(map[*MappingAtomicType]int32),
		bp:                       bp,
	}
}

func (sc *bddSerializationContext) serializeListBdd(bdd bdd) unionOfIntersections {
	return sc.serializeBdd(bdd, kind_LIST_ATOM)
}

func (sc *bddSerializationContext) serializeMappingBdd(bdd bdd) unionOfIntersections {
	return sc.serializeBdd(bdd, kind_MAPPING_ATOM)
}

func (sc *bddSerializationContext) serializeFunctionBdd(bdd bdd) unionOfIntersections {
	return sc.serializeBdd(bdd, kind_FUNCTION_ATOM)
}

func (sc *bddSerializationContext) serializeXmlBdd(bdd bdd) unionOfIntersections {
	return sc.serializeBdd(bdd, kind_XML_ATOM)
}

func (sc *bddSerializationContext) serializeXmlSubtype(xs *xmlSubtype) xmlSubtypeEntry {
	return xmlSubtypeEntry{
		primitives: int32(xs.Primitives),
		sequence:   sc.serializeXmlBdd(xs.Sequence),
	}
}

func (sc *bddSerializationContext) serializeBdd(bdd bdd, atomKind kind) unionOfIntersections {
	var conjs []atomConjunction
	bddEvery(sc.cx, bdd, conjunctionNil, conjunctionNil, func(cx Context, pos conjunctionHandle, neg conjunctionHandle) bool {
		var posAtoms []atomEntry
		for c := pos; c != conjunctionNil; c = cx.conjunctionNext(c) {
			posAtoms = append(posAtoms, sc.resolveAtom(cx.conjunctionAtom(c), atomKind))
		}
		// Reverse since conjunction is built in reverse order by bddEvery
		for i, j := 0, len(posAtoms)-1; i < j; i, j = i+1, j-1 {
			posAtoms[i], posAtoms[j] = posAtoms[j], posAtoms[i]
		}
		var negAtoms []atomEntry
		for c := neg; c != conjunctionNil; c = cx.conjunctionNext(c) {
			negAtoms = append(negAtoms, sc.resolveAtom(cx.conjunctionAtom(c), atomKind))
		}
		for i, j := 0, len(negAtoms)-1; i < j; i, j = i+1, j-1 {
			negAtoms[i], negAtoms[j] = negAtoms[j], negAtoms[i]
		}
		conjs = append(conjs, atomConjunction{
			nPosAtoms: uint32(len(posAtoms)),
			posAtoms:  posAtoms,
			nNegAtoms: uint32(len(negAtoms)),
			negAtoms:  negAtoms,
		})
		return true
	})
	return unionOfIntersections{
		nConjunctions: uint32(len(conjs)),
		conjunctions:  conjs,
	}
}

func (sc *bddSerializationContext) resolveAtom(atom atom, atomKind kind) atomEntry {
	if atomKind == kind_XML_ATOM {
		if idx, ok := sc.xmlAtomMap[atom.canonicalKey()]; ok {
			return atomEntry{isRec: true, index: idx}
		}
		return atomEntry{isRec: false, index: sc.serializeXMLAtom(atom)}
	}
	if recAtom, ok := atom.(*recAtom); ok {
		if recAtom.index() < 0 {
			return atomEntry{isRec: true, index: int32(recAtom.index())}
		}
		if recAtom.index() == bddRecAtomReadonly && atomKind != kind_FUNCTION_ATOM {
			return atomEntry{isRec: false, index: 0}
		}
	}
	key := kindedAtomKey{kind: atomKind, key: atom.canonicalKey()}
	if idx, ok := sc.atomIndexes[key]; ok {
		return atomEntry{isRec: true, index: idx}
	}
	return atomEntry{isRec: false, index: sc.serializeAtom(atom, key)}
}

func (sc *bddSerializationContext) serializeAtom(atom atom, key kindedAtomKey) int32 {
	entryIndex := len(sc.bp.atomicTypes)
	atomIndex := int32(entryIndex + 1)
	// Register the atom first, since its definition may refer to it.
	sc.atomIndexes[key] = atomIndex
	sc.atomKeys = append(sc.atomKeys, key)
	sc.bp.atomicTypes = append(sc.bp.atomicTypes, atomicTypeEntry{isRec: key.key.rec})

	var definition atomicTypeDefinition
	switch key.kind {
	case kind_LIST_ATOM:
		definition = sc.listDefinition(sc.cx.ListAtomType(atom))
	case kind_MAPPING_ATOM:
		at := sc.cx.MappingAtomType(atom)
		sc.mappingAtomicTypeIndexes[at] = atomIndex
		definition = sc.mappingDefinition(at)
	case kind_FUNCTION_ATOM:
		definition = sc.functionDefinition(sc.cx.FunctionAtomType(atom))
	default:
		panic(fmt.Sprintf("unexpected atom kind: %d", key.kind))
	}
	sc.bp.atomicTypes[entryIndex].definition = definition
	return atomIndex
}

func (sc *bddSerializationContext) listDefinition(at *ListAtomicType) listAtomicTypeEntry {
	initial := make([]TypePoolIndex, len(at.members.initial))
	var mut uint8
	for i := range at.members.initial {
		cell := at.members.initial[i]
		initial[i] = sc.pool.Put(cellInner(cell))
		mut = uint8(CellMut(cell))
	}
	rest := sc.pool.Put(cellInner(at.rest))
	if len(at.members.initial) == 0 {
		mut = uint8(CellMut(at.rest))
	}
	return listAtomicTypeEntry{
		fixedLength: int32(at.members.FixedLength),
		nInitial:    int32(len(initial)),
		initial:     initial,
		rest:        rest,
		mut:         mut,
	}
}

func (sc *bddSerializationContext) mappingDefinition(at *MappingAtomicType) mappingAtomicTypeEntry {
	names := make([]enumerableStringDataEntry, len(at.names))
	types := make([]TypePoolIndex, len(at.types))
	muts := make([]uint8, len(at.types))
	for i, name := range at.names {
		b := []byte(name)
		names[i] = enumerableStringDataEntry{len: int32(len(b)), values: b}
		atomTy := at.types[i]
		types[i] = sc.pool.Put(cellInner(atomTy))
		muts[i] = uint8(CellMut(atomTy))
	}
	return mappingAtomicTypeEntry{
		nFields: int32(len(names)),
		names:   names,
		types:   types,
		muts:    muts,
		rest:    sc.pool.Put(cellInner(at.rest)),
		restMut: uint8(CellMut(at.rest)),
	}
}

func (sc *bddSerializationContext) functionDefinition(at *functionAtomicType) functionAtomicTypeEntry {
	return functionAtomicTypeEntry{
		paramType:  sc.pool.Put(at.ParamType),
		retType:    sc.pool.Put(at.RetType),
		qualifiers: sc.pool.Put(at.Qualifiers),
		isGeneric:  at.IsGeneric,
	}
}

func (sc *bddSerializationContext) serializeXMLAtom(atom atom) int32 {
	idx := int32(len(sc.bp.xmlAtomicTypes))
	sc.xmlAtomMap[atom.canonicalKey()] = idx
	sc.bp.xmlAtomicTypes = append(sc.bp.xmlAtomicTypes, xmlAtomicTypeEntry{
		index: int32(atom.index()),
	})
	return idx
}

// orderAtomicTypes sorts the atomic type entries, which are added in the order the BDDs reach them, and
// updates the atom indexes that refer to them.
func (sc *bddSerializationContext) orderAtomicTypes() {
	order := make([]int, len(sc.atomKeys))
	for i := range order {
		order[i] = i
	}
	slices.SortFunc(order, func(i, j int) int {
		return compareCreationOrder(sc.atomKeys[i], sc.atomKeys[j])
	})
	sorted := make([]atomicTypeEntry, len(order))
	newIndexes := make([]int32, len(order)+1)
	for newEntry, oldEntry := range order {
		sorted[newEntry] = sc.bp.atomicTypes[oldEntry]
		newIndexes[oldEntry+1] = int32(newEntry + 1)
	}
	sc.bp.atomicTypes = sorted

	for at, index := range sc.mappingAtomicTypeIndexes {
		sc.mappingAtomicTypeIndexes[at] = newIndexes[index]
	}
	updateAtoms := func(atoms []atomEntry) {
		for i := range atoms {
			if atoms[i].index > 0 {
				atoms[i].index = newIndexes[atoms[i].index]
			}
		}
	}
	for _, bdds := range sc.bp.atomicTypeBdds() {
		for _, dnf := range bdds {
			for _, conj := range dnf.conjunctions {
				updateAtoms(conj.posAtoms)
				updateAtoms(conj.negAtoms)
			}
		}
	}
}

func compareCreationOrder(a, b kindedAtomKey) int {
	if a.key.rec != b.key.rec {
		if a.key.rec {
			return -1
		}
		return 1
	}
	return cmp.Or(
		cmp.Compare(a.key.index, b.key.index),
		cmp.Compare(a.key.gen, b.key.gen),
		cmp.Compare(a.kind, b.kind),
	)
}

// CellMut returns the mutability of a cell.
//
// The argument must be a cell semtype with a single atomic representation: the body indexes
// the first subtype data entry and type asserts it, so a cell with no atomic representation
// panics with an index out of range rather than returning a value. This is the same
// precondition CellInnerVal relies on through cellInner.
//
// Every cell reachable through MappingAtomicType.FieldCell satisfies it: mapping atomics build
// their cells either through cellContainingWithEnvSemTypeCellMutability (MappingDefinition.Define,
// bdd_types deserialization, intersectMapping) or from a predefined cell atom
// (MappingAtomicInner, whose rest is cellSemtypeInner).
func CellMut(cell SemType) CellMutability {
	bdd := cell.subtypeDataList()[0].(bddNode)
	cat := bdd.atom().(*typeAtom).AtomicType.(*cellAtomicType)
	return cat.Mut
}

// Deserialization: reconstruct BDDs from DNF

type bddDeserializationContext struct {
	pool *TypePool
	env  Env
	bp   *binaryPool

	// atoms holds the atom of each atomic type entry.
	atoms    []atom
	xmlAtoms []atom
}

func newBddDeserializationContext(pool *TypePool, env Env, bp *binaryPool) *bddDeserializationContext {
	return &bddDeserializationContext{
		pool:     pool,
		env:      env,
		bp:       bp,
		atoms:    make([]atom, len(bp.atomicTypes)),
		xmlAtoms: make([]atom, len(bp.xmlAtomicTypes)),
	}
}

// createAtoms creates the atoms of all atomic type entries in order, then completes the recursive ones.
// Definitions refer to recursive atoms, so these are created first. Completing them last keeps them from
// creating the type atoms they refer to out of order.
func (dc *bddDeserializationContext) createAtoms() {
	recDefinitions := make([]Definition, len(dc.bp.atomicTypes))
	for i, entry := range dc.bp.atomicTypes {
		if entry.isRec {
			def := newDefinition(entry.definition)
			recDefinitions[i] = def
			dc.atoms[i] = extractAtom(def.GetSemType(dc.env))
		}
	}
	for i, entry := range dc.bp.atomicTypes {
		if !entry.isRec {
			dc.deserializeAtom(int32(i + 1))
		}
	}
	for i, entry := range dc.bp.atomicTypes {
		if entry.isRec {
			dc.define(i, recDefinitions[i])
		}
	}
}

func newDefinition(definition atomicTypeDefinition) Definition {
	switch definition.(type) {
	case listAtomicTypeEntry:
		def := NewListDefinition()
		return &def
	case mappingAtomicTypeEntry:
		def := NewMappingDefinition()
		return &def
	case functionAtomicTypeEntry:
		def := NewFunctionDefinition()
		return &def
	default:
		panic(fmt.Sprintf("unexpected atomic type definition: %T", definition))
	}
}

// define completes def, made by newDefinition for the atomic type entry at entryIndex, and returns its atom.
func (dc *bddDeserializationContext) define(entryIndex int, def Definition) atom {
	switch entry := dc.bp.atomicTypes[entryIndex].definition.(type) {
	case listAtomicTypeEntry:
		return dc.defineList(entry, def.(*ListDefinition))
	case mappingAtomicTypeEntry:
		atom := dc.defineMapping(entry, def.(*MappingDefinition))
		dc.pool.mappingAtomicTypesByIndex[int32(entryIndex+1)] = ContextFrom(dc.env).MappingAtomType(atom)
		return atom
	case functionAtomicTypeEntry:
		return dc.defineFunction(entry, def.(*FunctionDefinition))
	default:
		panic(fmt.Sprintf("unexpected atomic type definition: %T", entry))
	}
}

func (dc *bddDeserializationContext) deserializeType(poolIndex int) SemType {
	if !IsZero(dc.pool.tys[poolIndex]) {
		return dc.pool.tys[poolIndex]
	}
	te := dc.bp.types[poolIndex]
	var subtypeDataList []subtypeData
	for _, sde := range dc.bp.subtypeData[te.subtypeDataStart:te.subtypeDataEnd] {
		var data subtypeData
		switch sde.kind {
		case intSubtypeData:
			data = toIntSubtype(dc.bp.intSubtypes[sde.index])
		case booleanSubtypeData:
			data = toBooleanSubtype(dc.bp.booleanSubtype[sde.index])
		case floatSubtypeData:
			data = toFloatSubtype(dc.bp.floatSubtype[sde.index])
		case decimalSubtypeData:
			data = toDecimalSubtype(dc.bp.decimalSubtype[sde.index])
		case stringSubtypeData:
			data = toStringSubtype(dc.bp.stringSubtype[sde.index])
		case listBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.listBdds[sde.index], dc.deserializeAtom)
		case mappingBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.mappingBdds[sde.index], dc.deserializeAtom)
		case functionBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.functionBdds[sde.index], dc.deserializeAtom)
		case typedescBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.typedescBdds[sde.index], dc.deserializeAtom)
		case errorBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.errorBdds[sde.index], dc.deserializeAtom)
		case tableBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.tableBdds[sde.index], dc.deserializeAtom)
		case objectBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.objectBdds[sde.index], dc.deserializeAtom)
		case streamBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.streamBdds[sde.index], dc.deserializeAtom)
		case futureBddSubtypeData:
			data = dc.deserializeBddFromDnf(dc.bp.futureBdds[sde.index], dc.deserializeAtom)
		case xmlSubtypeData:
			entry := dc.bp.xmlSubtypes[sde.index]
			sequence := dc.deserializeBddFromDnf(entry.sequence, dc.deserializeXmlAtom)
			data = xmlSubtypeFrom(int(entry.primitives), sequence)
		}
		subtypeDataList = append(subtypeDataList, data)
	}
	ty := createComplexSemTypeWithAllBitSetSomeBitSetSubtypeDataList(
		basicTypeBitSet(te.all), basicTypeBitSet(te.some), subtypeDataList,
	)
	dc.pool.tys[poolIndex] = ty
	return ty
}

func (dc *bddDeserializationContext) deserializeBddFromDnf(
	dnf unionOfIntersections,
	deserializeAtom func(int32) atom,
) bdd {
	atoms := make(map[int32]atom)
	for _, conj := range dnf.conjunctions {
		for _, a := range conj.posAtoms {
			if _, ok := atoms[a.index]; !ok {
				atoms[a.index] = deserializeAtom(a.index)
			}
		}
		for _, a := range conj.negAtoms {
			if _, ok := atoms[a.index]; !ok {
				atoms[a.index] = deserializeAtom(a.index)
			}
		}
	}
	return buildBddFromDnf(dnf, atoms)
}

func (dc *bddDeserializationContext) deserializeAtom(atomIndex int32) atom {
	if atomIndex < 0 {
		atom := createDistinctRecAtom(int(atomIndex))
		return &atom
	}
	if atomIndex == 0 {
		ro := createRecAtom(bddRecAtomReadonly)
		return &ro
	}
	entryIndex := int(atomIndex - 1)
	// The slots of ephemeral atoms are reused, so a type atom can refer to one that comes after it.
	if dc.atoms[entryIndex] == nil {
		dc.atoms[entryIndex] = dc.define(entryIndex, newDefinition(dc.bp.atomicTypes[entryIndex].definition))
	}
	return dc.atoms[entryIndex]
}

func (dc *bddDeserializationContext) defineList(entry listAtomicTypeEntry, def *ListDefinition) atom {
	initial := make([]SemType, entry.nInitial)
	for j := range initial {
		initial[j] = dc.resolvePoolType(entry.initial[j])
	}
	rest := dc.resolvePoolType(entry.rest)
	mut := CellMutability(entry.mut)
	return extractAtom(def.Define(dc.env, initial, ListFixedLength(int(entry.fixedLength)), ListRest(rest), ListMutability(mut)))
}

func (dc *bddDeserializationContext) defineMapping(entry mappingAtomicTypeEntry, def *MappingDefinition) atom {
	cellFields := make([]cellField, entry.nFields)
	for j := range cellFields {
		inner := dc.resolvePoolType(entry.types[j])
		mut := CellMutability(entry.muts[j])
		cellFields[j] = cellFieldFrom(string(entry.names[j].values),
			cellContainingWithEnvSemTypeCellMutability(dc.env, inner, mut))
	}
	restInner := dc.resolvePoolType(entry.rest)
	restCell := cellContainingWithEnvSemTypeCellMutability(dc.env, restInner, CellMutability(entry.restMut))
	return extractAtom(def.defineFromCells(dc.env, cellFields, restCell))
}

func (dc *bddDeserializationContext) defineFunction(entry functionAtomicTypeEntry, def *FunctionDefinition) atom {
	paramType := dc.resolvePoolType(entry.paramType)
	retType := dc.resolvePoolType(entry.retType)
	qualifiers := newFunctionQualifiersFromSemType(dc.resolvePoolType(entry.qualifiers))
	if entry.isGeneric {
		return extractAtom(def.DefineGeneric(dc.env, paramType, retType, qualifiers))
	}
	return extractAtom(def.Define(dc.env, paramType, retType, qualifiers))
}

func (dc *bddDeserializationContext) deserializeXmlAtom(atomIndex int32) atom {
	if dc.xmlAtoms[atomIndex] != nil {
		return dc.xmlAtoms[atomIndex]
	}
	entry := dc.bp.xmlAtomicTypes[atomIndex]
	recAtom := createXMLRecAtom(int(entry.index))
	dc.xmlAtoms[atomIndex] = &recAtom
	return &recAtom
}

func (dc *bddDeserializationContext) resolvePoolType(idx TypePoolIndex) SemType {
	if idx <= 0 {
		bits := idx & indexMask
		return basicTypeBitSet(bits).semType()
	}
	return dc.deserializeType(int(idx - 1))
}

func extractAtom(ty SemType) atom {
	cst := ty
	return cst.subtypeDataList()[0].(bddNode).atom()
}

func buildBddFromDnf(dnf unionOfIntersections, atoms map[int32]atom) bdd {
	var result bdd = bddNothing()
	for _, conj := range dnf.conjunctions {
		var term bdd = bddAll()
		for _, a := range conj.posAtoms {
			term = bddIntersect(term, bddAtom(atoms[a.index]))
		}
		for _, a := range conj.negAtoms {
			term = bddDiff(term, bddAtom(atoms[a.index]))
		}
		result = bddUnion(result, term)
	}
	return result
}

// Marshal/unmarshal for BDD types

func marshalAtomEntry(buf *bytes.Buffer, entry atomEntry) {
	write(buf, entry.isRec)
	write(buf, entry.index)
}

func unmarshalAtomEntry(r *bytes.Reader) atomEntry {
	var entry atomEntry
	read(r, &entry.isRec)
	read(r, &entry.index)
	return entry
}

func marshalBddDnf(buf *bytes.Buffer, dnf unionOfIntersections) {
	write(buf, dnf.nConjunctions)
	for _, conj := range dnf.conjunctions {
		write(buf, conj.nPosAtoms)
		for _, a := range conj.posAtoms {
			marshalAtomEntry(buf, a)
		}
		write(buf, conj.nNegAtoms)
		for _, a := range conj.negAtoms {
			marshalAtomEntry(buf, a)
		}
	}
}

func unmarshalBddDnf(r *bytes.Reader) unionOfIntersections {
	var dnf unionOfIntersections
	read(r, &dnf.nConjunctions)
	dnf.conjunctions = make([]atomConjunction, dnf.nConjunctions)
	for i := range dnf.conjunctions {
		read(r, &dnf.conjunctions[i].nPosAtoms)
		dnf.conjunctions[i].posAtoms = make([]atomEntry, dnf.conjunctions[i].nPosAtoms)
		for j := range dnf.conjunctions[i].posAtoms {
			dnf.conjunctions[i].posAtoms[j] = unmarshalAtomEntry(r)
		}
		read(r, &dnf.conjunctions[i].nNegAtoms)
		dnf.conjunctions[i].negAtoms = make([]atomEntry, dnf.conjunctions[i].nNegAtoms)
		for j := range dnf.conjunctions[i].negAtoms {
			dnf.conjunctions[i].negAtoms[j] = unmarshalAtomEntry(r)
		}
	}
	return dnf
}

func marshalAtomicTypes(buf *bytes.Buffer, entries []atomicTypeEntry) {
	write(buf, uint32(len(entries)))
	for _, entry := range entries {
		write(buf, entry.isRec)
		write(buf, uint8(entry.definition.kind()))
		switch definition := entry.definition.(type) {
		case listAtomicTypeEntry:
			marshalListAtomicType(buf, definition)
		case mappingAtomicTypeEntry:
			marshalMappingAtomicType(buf, definition)
		case functionAtomicTypeEntry:
			marshalFunctionAtomicType(buf, definition)
		default:
			panic(fmt.Sprintf("unexpected atomic type definition: %T", definition))
		}
	}
}

func unmarshalAtomicTypes(r *bytes.Reader) []atomicTypeEntry {
	var n uint32
	read(r, &n)
	entries := make([]atomicTypeEntry, n)
	for i := range entries {
		read(r, &entries[i].isRec)
		var atomKind uint8
		read(r, &atomKind)
		switch kind(atomKind) {
		case kind_LIST_ATOM:
			entries[i].definition = unmarshalListAtomicType(r)
		case kind_MAPPING_ATOM:
			entries[i].definition = unmarshalMappingAtomicType(r)
		case kind_FUNCTION_ATOM:
			entries[i].definition = unmarshalFunctionAtomicType(r)
		default:
			panic(fmt.Sprintf("unexpected atom kind: %d", atomKind))
		}
	}
	return entries
}

func marshalListAtomicType(buf *bytes.Buffer, entry listAtomicTypeEntry) {
	write(buf, entry.fixedLength)
	write(buf, entry.nInitial)
	for _, idx := range entry.initial {
		write(buf, int32(idx))
	}
	write(buf, int32(entry.rest))
	write(buf, entry.mut)
}

func unmarshalListAtomicType(r *bytes.Reader) listAtomicTypeEntry {
	var entry listAtomicTypeEntry
	read(r, &entry.fixedLength)
	read(r, &entry.nInitial)
	entry.initial = make([]TypePoolIndex, entry.nInitial)
	for j := range entry.initial {
		var idx int32
		read(r, &idx)
		entry.initial[j] = TypePoolIndex(idx)
	}
	var rest int32
	read(r, &rest)
	entry.rest = TypePoolIndex(rest)
	read(r, &entry.mut)
	return entry
}

func marshalMappingAtomicType(buf *bytes.Buffer, entry mappingAtomicTypeEntry) {
	write(buf, entry.nFields)
	for _, name := range entry.names {
		write(buf, name.len)
		buf.Write(name.values)
	}
	for _, idx := range entry.types {
		write(buf, int32(idx))
	}
	for _, m := range entry.muts {
		write(buf, m)
	}
	rest := int32(entry.rest)
	write(buf, rest)
	write(buf, entry.restMut)
}

func unmarshalMappingAtomicType(r *bytes.Reader) mappingAtomicTypeEntry {
	var entry mappingAtomicTypeEntry
	read(r, &entry.nFields)
	entry.names = make([]enumerableStringDataEntry, entry.nFields)
	for j := range entry.names {
		read(r, &entry.names[j].len)
		entry.names[j].values = make([]byte, entry.names[j].len)
		if _, err := r.Read(entry.names[j].values); err != nil {
			panic(err)
		}
	}
	entry.types = make([]TypePoolIndex, entry.nFields)
	for j := range entry.types {
		var idx int32
		read(r, &idx)
		entry.types[j] = TypePoolIndex(idx)
	}
	entry.muts = make([]uint8, entry.nFields)
	for j := range entry.muts {
		read(r, &entry.muts[j])
	}
	var rest int32
	read(r, &rest)
	entry.rest = TypePoolIndex(rest)
	read(r, &entry.restMut)
	return entry
}

func marshalFunctionAtomicType(buf *bytes.Buffer, entry functionAtomicTypeEntry) {
	write(buf, int32(entry.paramType))
	write(buf, int32(entry.retType))
	write(buf, int32(entry.qualifiers))
	write(buf, entry.isGeneric)
}

func unmarshalFunctionAtomicType(r *bytes.Reader) functionAtomicTypeEntry {
	var entry functionAtomicTypeEntry
	var paramType, retType, qualifiers int32
	read(r, &paramType)
	read(r, &retType)
	read(r, &qualifiers)
	entry.paramType = TypePoolIndex(paramType)
	entry.retType = TypePoolIndex(retType)
	entry.qualifiers = TypePoolIndex(qualifiers)
	read(r, &entry.isGeneric)
	return entry
}
