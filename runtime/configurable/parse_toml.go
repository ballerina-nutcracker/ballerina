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

package configurable

import (
	"fmt"
	"slices"
	"strconv"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/common/tomlparser"
	"github.com/ballerina-nutcracker/ballerina/decimal"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

// parseTOML converts v to a value of ty, which is readonly. The kind of v selects the members
// of ty it may become. path names v in error messages.
func parseTOML(tc semtypes.Context, ty semtypes.SemType, path string, v tomlparser.Value) (values.BalValue, error) {
	switch v.Kind() {
	case tomlparser.KindInteger:
		if semtypes.ContainsBasicType(ty, semtypes.Int) {
			return belonging(tc, ty, path, v.Lexeme(), v.Int())
		}
		switch numberTargetsOf(ty) {
		case floatTarget:
			return belonging(tc, ty, path, v.Lexeme(), float64(v.Int()))
		case decimalTarget:
			return belonging(tc, ty, path, v.Lexeme(), decimal.FromInt64(v.Int()))
		case floatTarget | decimalTarget:
			return nil, ambiguityError(tc, ty, path, v.Lexeme())
		default:
			return nil, typeError(tc, ty, path, "int")
		}
	case tomlparser.KindFloat:
		switch numberTargetsOf(ty) {
		case floatTarget:
			return belonging(tc, ty, path, v.Lexeme(), v.Float())
		case decimalTarget:
			d, err := decimal.FromLiteral(strings.ReplaceAll(v.Lexeme(), "_", ""))
			if err != nil {
				return nil, typeError(tc, ty, path, v.Lexeme())
			}
			return belonging(tc, ty, path, v.Lexeme(), d)
		case floatTarget | decimalTarget:
			return nil, ambiguityError(tc, ty, path, v.Lexeme())
		default:
			return nil, typeError(tc, ty, path, "float")
		}
	case tomlparser.KindString:
		// The string part of ty is tried first, then the xml part.
		s := v.String()
		xmlAdmitted := semtypes.ContainsBasicType(ty, semtypes.XML)
		if !semtypes.ContainsBasicType(ty, semtypes.String) && !xmlAdmitted {
			return nil, typeError(tc, ty, path, "string")
		}
		if semtypes.IsSubtype(tc, values.SemTypeForValue(s), ty) {
			return s, nil
		}
		if xmlAdmitted {
			if x, err := values.ParseAsXMLValue(tc, s, values.XMLStrictContentMode, true); err == nil {
				return belonging(tc, ty, path, s, x)
			}
		}
		return nil, typeError(tc, ty, path, s)
	case tomlparser.KindBoolean:
		if !semtypes.ContainsBasicType(ty, semtypes.Boolean) {
			return nil, typeError(tc, ty, path, "boolean")
		}
		return belonging(tc, ty, path, strconv.FormatBool(v.Bool()), v.Bool())
	case tomlparser.KindArray:
		// List alternatives are tried before table alternatives.
		candidates := append(listAlternatives(tc, ty), semtypes.TableAlternatives(tc, semtypes.Intersect(ty, semtypes.Table))...)
		return firstConverting(tc, ty, path, "array", candidates, func(alt semtypes.SemType) (values.BalValue, error) {
			if semtypes.ContainsBasicType(alt, semtypes.List) {
				return parseList(tc, alt, path, v)
			}
			return parseTable(tc, alt, path, v)
		})
	case tomlparser.KindTable:
		return firstConverting(tc, ty, path, "table", mappingAlternatives(tc, ty), func(alt semtypes.SemType) (values.BalValue, error) {
			return parseMapping(tc, alt, path, v)
		})
	default:
		panic("unexpected TOML value kind")
	}
}

// numberTargets is the set of non-int basic types a TOML number may convert to.
type numberTargets uint8

const (
	floatTarget numberTargets = 1 << iota
	decimalTarget
)

func numberTargetsOf(ty semtypes.SemType) numberTargets {
	var targets numberTargets
	if semtypes.ContainsBasicType(ty, semtypes.Float) {
		targets |= floatTarget
	}
	if semtypes.ContainsBasicType(ty, semtypes.Decimal) {
		targets |= decimalTarget
	}
	return targets
}

// belonging returns x if it belongs to ty, and otherwise a type error naming found.
func belonging(tc semtypes.Context, ty semtypes.SemType, path, found string, x values.BalValue) (values.BalValue, error) {
	if !semtypes.IsSubtype(tc, values.SemTypeForValue(x), ty) {
		return nil, typeError(tc, ty, path, found)
	}
	return x, nil
}

// listAlternatives returns the list alternatives of ty.
func listAlternatives(tc semtypes.Context, ty semtypes.SemType) []semtypes.SemType {
	var alts []semtypes.SemType
	for _, alt := range semtypes.ListAlternatives(tc, semtypes.Intersect(ty, semtypes.List)) {
		alts = append(alts, alt.Type())
	}
	return alts
}

// mappingAlternatives returns the mapping alternatives of ty.
func mappingAlternatives(tc semtypes.Context, ty semtypes.SemType) []semtypes.SemType {
	var alts []semtypes.SemType
	for _, alt := range semtypes.MappingAlternatives(tc, semtypes.Intersect(ty, semtypes.Mapping)) {
		alts = append(alts, alt.Type())
	}
	return alts
}

// firstConverting returns the result of the first candidate that convert accepts. If every
// candidate fails, the error of a sole candidate is returned, and otherwise a type error naming
// found.
func firstConverting(tc semtypes.Context, ty semtypes.SemType, path, found string, candidates []semtypes.SemType, convert func(semtypes.SemType) (values.BalValue, error)) (values.BalValue, error) {
	var lastErr error
	for _, candidate := range candidates {
		x, err := convert(candidate)
		if err == nil {
			return x, nil
		}
		lastErr = err
	}
	if len(candidates) == 1 {
		return nil, lastErr
	}
	return nil, typeError(tc, ty, path, found)
}

// parseList converts the TOML array v to a list of the single list type ty, which is readonly.
func parseList(tc semtypes.Context, ty semtypes.SemType, path string, v tomlparser.Value) (values.BalValue, error) {
	atomic := semtypes.ToListAtomicType(tc.Env(), ty)
	elements := v.Elements()
	fixedLen := atomic.FixedLength()
	if semtypes.IsNever(atomic.Rest()) {
		if len(elements) != fixedLen {
			return nil, fmt.Errorf("configurable variable '%s' is expected to have %d members, but found %d", path, fixedLen, len(elements))
		}
	} else if len(elements) < fixedLen {
		return nil, fmt.Errorf("configurable variable '%s' is expected to have at least %d members, but found %d", path, fixedLen, len(elements))
	}
	items := make([]values.BalValue, len(elements))
	for i, element := range elements {
		item, err := parseTOML(tc, atomic.MemberAtInnerVal(i), fmt.Sprintf("%s[%d]", path, i), element)
		if err != nil {
			return nil, err
		}
		items[i] = item
	}
	restFiller, _ := values.FillerFactoryFor(tc, atomic.Rest())
	return values.NewList(ty, atomic, true, restFiller, len(items), items), nil
}

// parseMapping converts the TOML table v to a mapping of the single mapping type ty, which is
// readonly, with its members in the order of v's keys.
func parseMapping(tc semtypes.Context, ty semtypes.SemType, path string, v tomlparser.Value) (values.BalValue, error) {
	atomic := semtypes.ToMappingAtomicType(tc, ty)
	fieldNames := atomic.FieldNames()
	keys := v.Keys()
	entries := make([]values.MapEntry, len(keys))
	for i, key := range keys {
		if !slices.Contains(fieldNames, key) && semtypes.IsNever(atomic.Rest()) {
			return nil, fmt.Errorf("undefined field '%s' provided for closed record in configurable variable '%s'", key, path)
		}
		member, _ := v.Get(key)
		value, err := parseTOML(tc, atomic.FieldInnerVal(key), path+"."+key, member)
		if err != nil {
			return nil, err
		}
		entries[i] = values.MapEntry{Key: key, Value: value}
	}
	for _, name := range fieldNames {
		if !slices.Contains(keys, name) && !atomic.IsOptional(tc, name) {
			return nil, fmt.Errorf("value not provided for required field '%s' in configurable variable '%s'", name, path)
		}
	}
	return values.NewMap(ty, atomic, true, entries), nil
}

// parseTable converts the TOML array v to a table of the single table type ty, which is readonly.
// Each element converts to ty's row type, and rows with equal key values are an error.
func parseTable(tc semtypes.Context, ty semtypes.SemType, path string, v tomlparser.Value) (values.BalValue, error) {
	rowTy := semtypes.TableRowType(tc, ty)
	keySequence, definite := semtypes.TableKeySequence(tc, ty)
	if !definite {
		keySequence = []string{}
	}
	tableTy := semtypes.Intersect(semtypes.TableContainingKeySpecifier(tc, rowTy, keySequence), semtypes.ValReadonly)
	elements := v.Elements()
	rows := make([]*values.Map, len(elements))
	for i, element := range elements {
		row, err := parseTOML(tc, rowTy, fmt.Sprintf("%s[%d]", path, i), element)
		if err != nil {
			return nil, err
		}
		rows[i] = row.(*values.Map)
		for _, earlier := range rows[:i] {
			if values.TableRowKeysEqual(keySequence, earlier, rows[i]) {
				return nil, duplicateKeyError(path, keySequence, rows[i])
			}
		}
	}
	return values.NewGenericTable(tableTy, keySequence, true, rows), nil
}
