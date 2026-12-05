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

	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

// textTypes are the basic types a command line argument can give a value of.
var textTypes = semtypes.Union(semtypes.Boolean, semtypes.Union(semtypes.Int, semtypes.Union(semtypes.Float,
	semtypes.Union(semtypes.Decimal, semtypes.Union(semtypes.String, semtypes.XML)))))

// parseText converts text, given on the command line, to a value of ty, which is readonly. text
// is parsed as each basic type of ty, and exactly one of the results must belong to ty. path
// names the value in error messages.
func parseText(tc semtypes.Context, ty semtypes.SemType, path, text string) (values.BalValue, error) {
	if !semtypes.IsSubtype(tc, semtypes.WidenToBasicTypes(semtypes.Diff(ty, semtypes.Nil)), textTypes) {
		return nil, fmt.Errorf("value for configurable variable '%s' with type '%s' is not supported as a command line argument", path, semtypes.ToString(tc, ty))
	}
	var results []values.BalValue
	add := func(x values.BalValue, err error) {
		if err == nil && semtypes.IsSubtype(tc, values.SemTypeForValue(x), ty) {
			results = append(results, x)
		}
	}
	if semtypes.ContainsBasicType(ty, semtypes.Boolean) {
		add(values.BooleanFromString(text))
	}
	if semtypes.ContainsBasicType(ty, semtypes.Int) {
		add(values.IntFromString(text))
	}
	if semtypes.ContainsBasicType(ty, semtypes.Float) {
		add(values.FloatFromString(text))
	}
	if semtypes.ContainsBasicType(ty, semtypes.Decimal) {
		add(values.DecimalFromString(text))
	}
	if semtypes.ContainsBasicType(ty, semtypes.String) {
		add(text, nil)
	}
	if semtypes.ContainsBasicType(ty, semtypes.XML) {
		add(values.ParseAsXMLValue(tc, text, values.XMLStrictContentMode, true))
	}
	switch len(results) {
	case 1:
		return results[0], nil
	case 0:
		return nil, typeError(tc, ty, path, text)
	default:
		return nil, ambiguityError(tc, ty, path, text)
	}
}
