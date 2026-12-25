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

import (
	"slices"

	"github.com/ballerina-nutcracker/ballerina/decimal"
)

// Filler is a marker interface for all filler values.
type Filler interface {
	isFiller()
}

// SingleValueFiller is the filler for a type whose filler is an immediate
// value (nil, primitive default, or singleton shape).
type SingleValueFiller Value

// MappingFiller represents the filler of an empty mapping atomic type.
type MappingFiller struct {
	Atomic   *MappingAtomicType
	Type     SemType
	Readonly bool
}

// ListFiller represents the filler of a list atomic type. Members holds
// the filler for each fixed-length slot. The runtime growth-filler (used
// when an out-of-range index forces the list to grow) is derived on demand
// from Atomic.Rest().
type ListFiller struct {
	Atomic   *ListAtomicType
	Type     SemType
	Members  []Filler
	Readonly bool
}

// TableFiller represents an empty table of type Type
type TableFiller struct {
	// Type is the inherent type of the empty table: table<row> key(KeySequence), intersected with the filled type.
	Type SemType
	// KeySequence is the filled type's key sequence when it is definite, and empty (keyless) otherwise.
	KeySequence []string
	Readonly    bool
}

// ObjectFiller represents object of type Type
type ObjectFiller struct {
	Type SemType
}

// StreamFiller represents empty stream of type Type
type StreamFiller struct {
	Type SemType
}

// XMLFiller represents empty XML (xml “) of type Type
type XMLFiller struct {
	Type SemType
}

func (SingleValueFiller) isFiller() {}
func (MappingFiller) isFiller()     {}
func (ListFiller) isFiller()        {}
func (TableFiller) isFiller()       {}
func (ObjectFiller) isFiller()      {}
func (StreamFiller) isFiller()      {}
func (XMLFiller) isFiller()         {}

// FillerValue returns the filler value according to https://ballerina.io/spec/lang/master/#FillMember
// return nil if there is no filler value. For an object type it does not check
// the class's init method (see objectFiller).
func FillerValue(cx Context, t SemType) (Filler, bool) {
	if ContainsBasicType(t, Nil) {
		return SingleValueFiller(valueFrom(nil)), true
	}
	if shape := SingleShape(t); !shape.IsEmpty() {
		return SingleValueFiller(shape.Get()), true
	}
	bitset := widenToBasicTypeBits(t)
	if bitCount(bitset) != 1 {
		// Only nil containing unions can have filler values
		return nil, false
	}
	switch bitset {
	case booleanBits:
		return SingleValueFiller(valueFrom(false)), true
	case intBits:
		if IsSubtype(cx, IntConst(0), t) {
			return SingleValueFiller(valueFrom(int64(0))), true
		}
		return nil, false
	case floatBits:
		if IsSubtype(cx, FloatConst(0), t) {
			return SingleValueFiller(valueFrom(float64(0))), true
		}
		return nil, false
	case decimalBits:
		zero := decimal.FromInt64(0)
		if IsSubtype(cx, DecimalConst(*zero), t) {
			return SingleValueFiller(valueFrom(zero)), true
		}
		return nil, false
	case stringBits:
		if IsSubtype(cx, StringConst(""), t) {
			return SingleValueFiller(valueFrom("")), true
		}
		return nil, false
	case listBits:
		return listFiller(cx, t)
	case mappingBits:
		return mappingFiller(cx, t)
	case tableBits:
		return tableFiller(cx, t)
	case objectBits:
		return objectFiller(cx, t)
	case streamBits:
		return StreamFiller{Type: t}, true
	case xmlBits:
		return xmlFiller(cx, t)
	default:
		return nil, false
	}
}

// tableFiller returns an empty table whose inherent type is table<TableRowType(t)> key(ks) ∩ t, where ks is t's key
// sequence when definite and empty otherwise. t has no filler when that intersection is empty (spec 5.9.1), or when
// t is a union of tables, none containing the others, one of which has a key: the spec does not settle that case and,
// like jBallerina, it has none.
func tableFiller(cx Context, t SemType) (Filler, bool) {
	if alternatives := TableAlternatives(cx, t); len(alternatives) > 1 &&
		!slices.ContainsFunc(alternatives, func(alt SemType) bool { return IsSubtype(cx, t, alt) }) &&
		slices.ContainsFunc(alternatives, func(alt SemType) bool { return tableHasKey(cx, alt) }) {
		return nil, false
	}
	keySequence, definite := TableKeySequence(cx, t)
	if !definite {
		keySequence = []string{}
	}
	ty := TableContainingKeySpecifier(cx, TableRowType(cx, t), keySequence)
	if IsSubtype(cx, t, ValReadonly) {
		ty = Intersect(ty, ValReadonly)
	}
	if !IsSubtype(cx, ty, t) {
		ty = Intersect(ty, t)
		if IsEmpty(cx, ty) {
			return nil, false
		}
	}
	return TableFiller{Type: ty, KeySequence: keySequence, Readonly: IsSubtype(cx, ty, ValReadonly)}, true
}

// tableHasKey reports whether t has a key specifier with key fields or a key constraint.
func tableHasKey(cx Context, t SemType) bool {
	keyConstraint := TableKeyConstraint(cx, t)
	return !IsNever(keyConstraint) && !IsSubtype(cx, Val, keyConstraint)
}

func xmlFiller(cx Context, t SemType) (Filler, bool) {
	if IsSubtype(cx, XMLText, t) {
		return XMLFiller{Type: t}, true
	}
	return nil, false
}

// objectFiller doesn't check the class's init method, which isn't part of the
// shape: callers check it with CompilerContext.ClassInitFunctionType (§5.9.1
// FillMember).
func objectFiller(cx Context, t SemType) (Filler, bool) {
	alts := ObjectAlternatives(cx, t)
	if len(alts) != 1 {
		return nil, false
	}
	return ObjectFiller{Type: alts[0]}, true
}

func mappingFiller(cx Context, t SemType) (Filler, bool) {
	mat := ToMappingAtomicType(cx, t)
	if mat == nil {
		return nil, false
	}
	if filler, memoized := cx._fillerMemo[mat]; memoized {
		return filler, filler != nil
	}
	// NOTE: this don't take into account default fields (Which is not a part of type). See #1050
	if !allFieldsOptional(cx, mat) {
		cx._fillerMemo[mat] = nil
		return nil, false
	}
	filler := MappingFiller{Atomic: mat, Type: t, Readonly: IsSubtype(cx, t, ValReadonly)}
	cx._fillerMemo[mat] = filler
	return filler, true
}

func allFieldsOptional(cx Context, mat *MappingAtomicType) bool {
	for _, ty := range mat.types {
		if !isOptionalCell(cx, ty) {
			return false
		}
	}
	return true
}

func listFiller(cx Context, t SemType) (Filler, bool) {
	lat := ToListAtomicType(cx.Env(), t)
	if lat == nil {
		return nil, false
	}
	if filler, memoized := cx._fillerMemo[lat]; memoized {
		return filler, filler != nil
	}
	cx._fillerMemo[lat] = nil

	memberFillers := make([]Filler, lat.members.FixedLength)
	for i := 0; i < lat.members.FixedLength; i++ {
		filler, ok := FillerValue(cx, lat.MemberAtInnerVal(i))
		if !ok {
			return nil, false
		}
		memberFillers[i] = filler
	}
	filler := ListFiller{Atomic: lat, Type: t, Members: memberFillers, Readonly: IsSubtype(cx, t, ValReadonly)}
	cx._fillerMemo[lat] = filler
	return filler, true
}
