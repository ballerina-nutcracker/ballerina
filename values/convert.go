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

package values

import (
	"fmt"
	"slices"

	"github.com/ballerina-nutcracker/ballerina/decimal"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// numericTypes are the basic types tryConvertBasicType can widen or narrow (e.g. int -> float);
// candidateTypes orders an exact match among these before one that would need conversion.
var numericTypes = []semtypes.SemType{semtypes.Int, semtypes.Float, semtypes.Decimal}

// nonStructuralTypes are the scalar basic types besides numerics. tryConvertBasicType has no
// conversion for these, so a candidate either already matches or can never succeed — no need
// for candidateTypes to order them.
var nonStructuralTypes = []semtypes.SemType{
	semtypes.Nil, semtypes.Boolean, semtypes.String, semtypes.XML, semtypes.Error,
}

// CloneWithType implements the cloneWithType abstract operation defined in the Ballerina spec
// (https://ballerina.io/spec/lang/master/#section_16.6).
//
// It constructs a value of targetType by deep-cloning value, applying the following conversions:
//   - the inherent type of any structural value comes from targetType
//   - numeric values may be converted between int, float, and decimal via NumericConvert
//   - missing required fields (with or without defaults) cause a ConversionError; default injection
//     is not yet implemented (tracked as a separate work item)
//
// Cyclic values return a ConversionError: per the cloneWithType contract, the graph structure
// is not preserved and the result is always a tree.
//
// On failure it returns a ConversionError wrapped as *Error.
func CloneWithType(tc semtypes.Context, value BalValue, targetType semtypes.SemType) (BalValue, *Error) {
	return converter{tc: tc}.run(value, targetType)
}

// FromJSONWithType implements the fromJsonWithType operation defined in the Ballerina spec
// (https://ballerina.io/spec/lang/master/#lang.value). It is CloneWithType that also does the inverse of the
// conversions toJson does: a list of mappings converts to a table.
func FromJSONWithType(tc semtypes.Context, value BalValue, targetType semtypes.SemType) (BalValue, *Error) {
	return converter{tc: tc, fromJSON: true}.run(value, targetType)
}

// converter carries what stays fixed through one conversion. fromJSON enables the inverse of toJson's
// conversions.
type converter struct {
	tc       semtypes.Context
	fromJSON bool
}

func (c converter) run(value BalValue, targetType semtypes.SemType) (BalValue, *Error) {
	result, err := c.convert(value, targetType, nil)
	if err != nil {
		return nil, wrapConversionError(err)
	}
	return result, nil
}

// convert converts value to target, trying each of target's basic-type constituents in turn;
// candidateTypes orders exact matches first so a single pass prefers them. A cyclic-reference
// failure short-circuits immediately — value can't convert to anything once cyclic, so it
// shouldn't be buried among unrelated per-candidate mismatches. See conversionFailureFor for
// how any other total failure is reported.
func (c converter) convert(value BalValue, target semtypes.SemType, visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
	tc := c.tc
	candidates := candidateTypes(tc, SemTypeForValue(value), target)
	children := make([]*conversionFailure, 0, len(candidates))
	for _, candidate := range candidates {
		result, err := c.tryConvert(value, candidate, visiting)
		if err == nil {
			return result, nil
		}
		if err.isCyclic {
			return nil, err
		}
		children = append(children, err)
	}
	return nil, conversionFailureFor(tc, value, target, children)
}

// candidateTypes decomposes ty into its per-basic-type constituents (mapping/list/table alternatives
// for a union, plus each matching scalar type), skipping any that are empty under tc. Numeric
// constituents valueTy already satisfies are ordered first, so a caller trying candidates in
// order hits an exact match before one needing numeric conversion; non-numeric constituents are
// left unordered.
func candidateTypes(tc semtypes.Context, valueTy semtypes.SemType, ty semtypes.SemType) []semtypes.SemType {
	var members []semtypes.SemType
	basic := semtypes.WidenToBasicTypes(ty)

	if semtypes.ContainsBasicType(basic, semtypes.Mapping) {
		mappingTy := semtypes.Intersect(ty, semtypes.Mapping)
		for _, alt := range semtypes.MappingAlternatives(tc, mappingTy) {
			members = append(members, alt.Type())
		}
	}
	if semtypes.ContainsBasicType(basic, semtypes.List) {
		listTy := semtypes.Intersect(ty, semtypes.List)
		for _, alt := range semtypes.ListAlternatives(tc, listTy) {
			members = append(members, alt.Type())
		}
	}
	if semtypes.ContainsBasicType(basic, semtypes.Table) {
		members = append(members, semtypes.TableAlternatives(tc, semtypes.Intersect(ty, semtypes.Table))...)
	}

	for _, bt := range nonStructuralTypes {
		if semtypes.ContainsBasicType(basic, bt) {
			member := semtypes.Intersect(ty, bt)
			if !semtypes.IsEmpty(tc, member) {
				members = append(members, member)
			}
		}
	}

	// A non-numeric value can't exactly match a numeric candidate, so skip the IsSubtype check
	// below — every numeric candidate just needs conversion then.
	isNumericValue := semtypes.IsSubtype(tc, valueTy, semtypes.Number)

	// exact holds candidates valueTy already satisfies; needsConversion holds the rest.
	// Appending exact first gives the preferred try-order.
	var exact, needsConversion []semtypes.SemType
	for _, bt := range numericTypes {
		if !semtypes.ContainsBasicType(basic, bt) {
			continue
		}
		member := semtypes.Intersect(ty, bt)
		if isNumericValue && semtypes.IsSubtype(tc, valueTy, member) {
			exact = append(exact, member)
		} else {
			needsConversion = append(needsConversion, member)
		}
	}
	members = append(members, exact...)
	members = append(members, needsConversion...)
	return members
}

// tryConvert converts value to a single, already-decomposed basic-type target (never a union),
// dispatching on value's shape. Only *Map/*List/Table go through cycle detection, since only
// structured values can cycle.
func (c converter) tryConvert(value BalValue, target semtypes.SemType, visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
	tc := c.tc
	var convertStructured func(map[BalValue]struct{}) (BalValue, *conversionFailure)
	switch v := value.(type) {
	case *Map:
		if !semtypes.IsSubtype(tc, target, semtypes.Mapping) {
			return nil, incompatibleConversion(tc, value, target)
		}
		convertStructured = func(visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
			return c.tryConvertMap(v, target, visiting)
		}
	case *List:
		switch {
		case semtypes.IsSubtype(tc, target, semtypes.List):
			convertStructured = func(visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
				return c.tryConvertList(v, target, visiting)
			}
		case c.fromJSON && semtypes.IsSubtype(tc, target, semtypes.Table):
			// toJson turns a table into the list of its members, so fromJsonWithType turns such a list back.
			convertStructured = func(visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
				members := make([]BalValue, v.Len())
				for i := range members {
					members[i] = v.Get(i)
				}
				return c.tryConvertTableMembers(v, members, target, visiting)
			}
		default:
			return nil, incompatibleConversion(tc, value, target)
		}
	case Table:
		if !semtypes.IsSubtype(tc, target, semtypes.Table) {
			return nil, incompatibleConversion(tc, value, target)
		}
		convertStructured = func(visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
			members := make([]BalValue, v.Len())
			for i := range members {
				members[i] = v.Member(i)
			}
			return c.tryConvertTableMembers(v, members, target, visiting)
		}
	default:
		return tryConvertBasicType(tc, v, target)
	}

	visiting, cycleErr := enterCycleCheck(tc, SemTypeForValue(value), value, visiting)
	if cycleErr != nil {
		return nil, cycleErr
	}
	defer delete(visiting, value)
	return convertStructured(visiting)
}

func (c converter) tryConvertMap(source *Map, target semtypes.SemType, visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
	tc := c.tc
	atomic := semtypes.ToMappingAtomicType(tc, target)

	entries := make([]MapEntry, 0, source.Len())
	seen := make(map[string]struct{}, source.Len())

	for _, key := range source.Keys() {
		seen[key] = struct{}{}
		fieldTy := mappingFieldType(tc, target, atomic, key)
		val, _ := source.Get(key)
		converted, err := c.convert(val, fieldTy, visiting)
		if err != nil {
			return nil, err
		}
		entries = append(entries, MapEntry{Key: key, Value: converted})
	}

	for _, name := range atomic.FieldNames() {
		if _, ok := seen[name]; ok {
			continue
		}
		if atomic.IsOptional(tc, name) {
			continue
		}
		// Absence is always an error: nil isn't injected, and defaults aren't supported yet.
		return nil, missingRequiredField(tc, source, target, name)
	}

	readonly := semtypes.IsSubtype(tc, target, semtypes.ValReadonly)
	return NewMap(target, atomic, readonly, entries), nil
}

func (c converter) tryConvertList(source *List, target semtypes.SemType, visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
	tc := c.tc
	atomic := semtypes.ToListAtomicType(tc.Env(), target)

	fixedLen := atomic.FixedLength()
	if semtypes.IsNever(atomic.Rest()) {
		if source.Len() != fixedLen {
			return nil, incompatibleConversion(tc, source, target)
		}
	} else if source.Len() < fixedLen {
		return nil, incompatibleConversion(tc, source, target)
	}

	items := make([]BalValue, source.Len())
	for i := 0; i < source.Len(); i++ {
		memberTy := atomic.MemberAtInnerVal(i)
		converted, err := c.convert(source.Get(i), memberTy, visiting)
		if err != nil {
			return nil, err
		}
		items[i] = converted
	}

	restFiller, _ := FillerFactoryFor(tc, atomic.Rest())
	readonly := semtypes.IsSubtype(tc, target, semtypes.ValReadonly)
	return NewList(target, atomic, readonly, restFiller, len(items), items), nil
}

// tryConvertTableMembers converts members, the members of source in order, to a table of the single table type
// target. Each member converts to target's row type. The result takes its key sequence from target: target's key
// sequence when it is definite, and keyless otherwise. Its inherent type is table<row> key(ks), readonly when target
// is, and must belong to target. Members with equal key values are a conversion failure.
func (c converter) tryConvertTableMembers(source BalValue, members []BalValue, target semtypes.SemType, visiting map[BalValue]struct{}) (BalValue, *conversionFailure) {
	tc := c.tc
	rowTy := semtypes.TableRowType(tc, target)
	keySequence, definite := semtypes.TableKeySequence(tc, target)
	if !definite {
		keySequence = []string{}
	}
	ty := semtypes.TableContainingKeySpecifier(tc, rowTy, keySequence)
	readonly := semtypes.IsSubtype(tc, target, semtypes.ValReadonly)
	if readonly {
		ty = semtypes.Intersect(ty, semtypes.ValReadonly)
	}
	if !semtypes.IsSubtype(tc, ty, target) {
		return nil, incompatibleConversion(tc, source, target)
	}
	rows := make([]*Map, len(members))
	for i, member := range members {
		converted, err := c.convert(member, rowTy, visiting)
		if err != nil {
			return nil, err
		}
		rows[i] = converted.(*Map)
		for _, earlier := range rows[:i] {
			if tableRowKeysEqual(keySequence, earlier, rows[i]) {
				return nil, duplicateTableKey(tc, source, target, keySequence, rows[i])
			}
		}
	}
	if IsHashTableType(tc, ty) {
		return NewHashTable(ty, keySequence[0], readonly, rows), nil
	}
	return NewGenericTable(ty, keySequence, readonly, rows), nil
}

func tryConvertBasicType(tc semtypes.Context, value BalValue, target semtypes.SemType) (BalValue, *conversionFailure) {
	valueTy := SemTypeForValue(value)
	if semtypes.IsSubtype(tc, valueTy, target) {
		return value, nil
	}
	switch value.(type) {
	case int64, float64, *decimal.Decimal:
		converted, numErr := convertNumeric(tc, value, target)
		if numErr != nil {
			return nil, numErr
		}
		if semtypes.IsSubtype(tc, SemTypeForValue(converted), target) {
			return converted, nil
		}
	}
	return nil, incompatibleConversion(tc, value, target)
}

func convertNumeric(tc semtypes.Context, value BalValue, target semtypes.SemType) (BalValue, *conversionFailure) {
	switch {
	case semtypes.IsSubtype(tc, target, semtypes.Byte):
		n, err := numericConvertToInt(value)
		if err != nil {
			return nil, newConversionFailure(err.Error())
		}
		if n >= 0 && n <= 255 {
			return n, nil
		}
		return nil, incompatibleConversion(tc, value, target)
	case semtypes.IsSubtypeSimple(target, semtypes.Int):
		n, err := numericConvertToInt(value)
		if err != nil {
			return nil, newConversionFailure(err.Error())
		}
		return n, nil
	case semtypes.IsSubtypeSimple(target, semtypes.Float):
		// value is guaranteed int64/float64/*decimal.Decimal by tryConvertBasicType's type
		// switch, so numericConvertToFloat can't hit its error case (non-numeric input) here.
		f, _ := numericConvertToFloat(value)
		return f, nil
	default: // DECIMAL
		d, err := numericConvertToDecimal(value)
		if err != nil {
			return nil, newConversionFailure(err.Error())
		}
		return d, nil
	}
}

// enterCycleCheck lazily initialises visiting and checks whether source is already being
// converted in the current recursion stack. The caller must defer delete(visiting, source)
// on success so DAG-shared nodes are not falsely reported as cycles on the second reference.
func enterCycleCheck(tc semtypes.Context, sourceType semtypes.SemType, source BalValue, visiting map[BalValue]struct{}) (map[BalValue]struct{}, *conversionFailure) {
	if visiting == nil {
		visiting = make(map[BalValue]struct{})
	}
	if _, cycle := visiting[source]; cycle {
		return visiting, newCyclicConversionFailure(fmt.Sprintf("'%s' value has cyclic reference", semtypes.ToString(tc, sourceType)))
	}
	visiting[source] = struct{}{}
	return visiting, nil
}

func mappingFieldType(tc semtypes.Context, target semtypes.SemType, atomic *semtypes.MappingAtomicType, key string) semtypes.SemType {
	if slices.Contains(atomic.FieldNames(), key) {
		return atomic.FieldInnerVal(key)
	}
	return semtypes.MappingMemberTypeInnerVal(tc, target, semtypes.StringConst(key))
}

// conversionFailureFor reports why every candidate was rejected. One candidate's failure is
// unambiguous, so it's surfaced as-is (e.g. which record field mismatched); with more than one,
// there's no single thing to blame, so a terse message names the whole target instead.
func conversionFailureFor(tc semtypes.Context, value BalValue, target semtypes.SemType, children []*conversionFailure) *conversionFailure {
	if len(children) == 1 {
		return children[0]
	}
	return incompatibleConversion(tc, value, target)
}
