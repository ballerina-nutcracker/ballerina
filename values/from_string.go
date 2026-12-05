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
	"errors"
	"fmt"
	"regexp"
	"strconv"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/decimal"
)

var (
	floatStringPattern   = regexp.MustCompile(`^(?:NaN|[+-]?(?:Infinity|(?:(?:0|[1-9][0-9]*)|(?:(?:0|[1-9][0-9]*)\.[0-9]+|\.[0-9]+)(?:[eE][+-]?[0-9]+)?|(?:0|[1-9][0-9]*)[eE][+-]?[0-9]+)))$`)
	decimalStringPattern = regexp.MustCompile(`^[+-]?(?:(?:0|[1-9][0-9]*)(?:\.[0-9]+)?|\.[0-9]+)(?:[eE][+-]?[0-9]+)?$`)
)

// IntFromString parses s as lang.int:fromString does: an optionally signed decimal integer.
func IntFromString(s string) (int64, error) {
	n, err := strconv.ParseInt(s, 10, 64)
	if err != nil {
		return 0, errors.New("'int' from string: invalid number format: " + s)
	}
	return n, nil
}

// FloatFromString parses s as lang.float:fromString does: a DecimalFloatingPointNumber,
// optionally signed, or NaN or Infinity.
func FloatFromString(s string) (float64, error) {
	if !floatStringPattern.MatchString(s) {
		return 0, errors.New("invalid decimal floating point string: " + s)
	}
	return strconv.ParseFloat(s, 64)
}

// DecimalFromString parses s as lang.decimal:fromString does: an optionally signed
// DecimalFloatingPointNumber that a decimal can represent.
func DecimalFromString(s string) (*decimal.Decimal, error) {
	if !decimalStringPattern.MatchString(s) {
		return nil, errors.New("invalid decimal floating point string: " + s)
	}
	d, err := decimal.FromLiteral(s)
	if err != nil {
		return nil, err
	}
	return d, nil
}

// BooleanFromString parses s as lang.boolean:fromString does: true, false, 1 or 0, with
// letters in any case.
func BooleanFromString(s string) (bool, error) {
	switch strings.ToLower(s) {
	case "true", "1":
		return true, nil
	case "false", "0":
		return false, nil
	default:
		return false, fmt.Errorf("%q cannot be converted to boolean", s)
	}
}
