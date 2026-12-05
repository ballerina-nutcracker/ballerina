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
		if !semtypes.ContainsBasicType(ty, semtypes.String) {
			return nil, typeError(tc, ty, path, "string")
		}
		return belonging(tc, ty, path, v.String(), v.String())
	case tomlparser.KindBoolean:
		if !semtypes.ContainsBasicType(ty, semtypes.Boolean) {
			return nil, typeError(tc, ty, path, "boolean")
		}
		return belonging(tc, ty, path, strconv.FormatBool(v.Bool()), v.Bool())
	case tomlparser.KindArray:
		return nil, typeError(tc, ty, path, "array")
	case tomlparser.KindTable:
		return nil, typeError(tc, ty, path, "table")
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
