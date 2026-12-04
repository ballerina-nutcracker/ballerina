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
	"fmt"
	"math"
	"slices"
	"strconv"
	"strings"
	"unicode"
)

// PathParamTypes is int|string|float|boolean|decimal.
var PathParamTypes = (booleanBits | intBits | floatBits | decimalBits | stringBits).semType()

// canonicalName returns a name for t such that canonicalName(t1) == canonicalName(t2)
// exactly when IsSameType(t1, t2). t must be a non-empty subtype of
// int|string|float|boolean|decimal; canonicalName panics otherwise.
func canonicalName(t SemType) string {
	if IsNever(t) || !IsSubtypeSimple(t, PathParamTypes) {
		panic(fmt.Sprintf("canonicalName: %s is not a non-empty subtype of int|string|float|boolean|decimal",
			basicTypeToString(widenToBasicTypeBits(t))))
	}
	var parts []string
	for _, code := range []basicTypeCode{btBoolean, btInt, btFloat, btDecimal, btString} {
		var part string
		switch data := subtypeDataAt(t, code).(type) {
		case allOrNothingSubtype:
			if !data.isAll {
				continue
			}
			part = basicTypeToString(basicTypeBitSet(1 << code.Code()))
		case booleanSubtype:
			part = strconv.FormatBool(data.Value)
		case intSubtype:
			part = intCanonicalName(data)
		case floatSubtype:
			part = floatCanonicalName(data)
		case decimalSubtype:
			part = decimalCanonicalName(data)
		case stringSubtype:
			part = stringCanonicalName(data)
		default:
			panic(fmt.Sprintf("canonicalName: unexpected subtype data for %s", code.String()))
		}
		parts = append(parts, part)
	}
	return strings.Join(parts, "|")
}

var namedIntRanges = []struct {
	r    intRange
	name string
}{
	{rangeFrom(-128, 127), "int:Signed8"},
	{rangeFrom(-32768, 32767), "int:Signed16"},
	{rangeFrom(-2147483648, 2147483647), "int:Signed32"},
	{rangeFrom(0, 255), "int:Unsigned8"},
	{rangeFrom(0, 65535), "int:Unsigned16"},
	{rangeFrom(0, 4294967295), "int:Unsigned32"},
}

func intCanonicalName(st intSubtype) string {
	var ranges []intRange
	for _, r := range st.Ranges {
		ranges = rangeUnionPush(ranges, r)
	}
	if len(ranges) == 1 && ranges[0].Min == minValue && ranges[0].Max == maxValue {
		return "int"
	}
	parts := make([]string, len(ranges))
	for i, r := range ranges {
		parts[i] = intRangeCanonicalName(r)
	}
	return strings.Join(parts, "|")
}

func intRangeCanonicalName(r intRange) string {
	if r.Min == r.Max {
		return strconv.FormatInt(r.Min, 10)
	}
	for _, named := range namedIntRanges {
		if named.r == r {
			return named.name
		}
	}
	return strconv.FormatInt(r.Min, 10) + ".." + strconv.FormatInt(r.Max, 10)
}

func floatCanonicalName(st floatSubtype) string {
	var values []string
	nan := false
	for _, v := range st.values {
		if math.IsNaN(v.value) {
			nan = true
			continue
		}
		values = append(values, floatCanonicalValue(v.value))
	}
	if nan {
		values = append(values, "float:NaN")
	}
	return enumerableCanonicalName("float", st.allowed, values)
}

// floatCanonicalValue returns the source form of a non-NaN float: the shortest decimal form that
// round-trips, with at least one fractional digit, in exponent notation outside [1e-3, 1e7), and
// with -0.0 written as 0.0.
func floatCanonicalValue(v float64) string {
	switch {
	case math.IsInf(v, 1):
		return "float:Infinity"
	case math.IsInf(v, -1):
		return "-float:Infinity"
	case v == 0:
		return "0.0"
	}
	sign := ""
	if v < 0 {
		sign = "-"
		v = -v
	}
	sci := strconv.FormatFloat(v, 'e', -1, 64)
	mantissa, expStr, _ := strings.Cut(sci, "e")
	exp, _ := strconv.Atoi(expStr)
	digits := strings.Replace(mantissa, ".", "", 1)
	if exp < -3 || exp >= 7 {
		frac := digits[1:]
		if frac == "" {
			frac = "0"
		}
		return sign + digits[:1] + "." + frac + "E" + strconv.Itoa(exp)
	}
	var intPart, fracPart string
	if exp < 0 {
		intPart = "0"
		fracPart = strings.Repeat("0", -exp-1) + digits
	} else if exp+1 >= len(digits) {
		intPart = digits + strings.Repeat("0", exp+1-len(digits))
	} else {
		intPart = digits[:exp+1]
		fracPart = digits[exp+1:]
	}
	if fracPart == "" {
		fracPart = "0"
	}
	return sign + intPart + "." + fracPart
}

func decimalCanonicalName(st decimalSubtype) string {
	values := make([]string, len(st.values))
	for i, v := range st.values {
		values[i] = v.value.NumericString() + "d"
	}
	return enumerableCanonicalName("decimal", st.allowed, values)
}

// stringCanonicalName returns "string" or "string!{...}" when the type excludes a list of strings,
// and otherwise names its one-char and other strings separately, followed by its listed values.
func stringCanonicalName(st stringSubtype) string {
	charValues := stringLiterals(st.charData.values)
	nonCharValues := stringLiterals(st.nonCharData.values)
	if !st.charData.allowed && !st.nonCharData.allowed {
		values := append(charValues, nonCharValues...)
		slices.Sort(values)
		return enumerableCanonicalName("string", false, values)
	}
	var parts, listed []string
	if st.charData.allowed {
		listed = append(listed, charValues...)
	} else {
		parts = append(parts, enumerableCanonicalName("string:Char", false, charValues))
	}
	if st.nonCharData.allowed {
		listed = append(listed, nonCharValues...)
	} else {
		parts = append(parts, enumerableCanonicalName("string&!string:Char", false, nonCharValues))
	}
	slices.Sort(listed)
	return strings.Join(append(parts, listed...), "|")
}

// stringLiterals returns the values as Ballerina string literals, in the order given.
func stringLiterals(values []enumerableType[string]) []string {
	literals := make([]string, len(values))
	for i, v := range values {
		var sb strings.Builder
		sb.WriteByte('"')
		for _, r := range v.Value() {
			switch {
			case r == '"' || r == '\\':
				sb.WriteByte('\\')
				sb.WriteRune(r)
			case r == '\n':
				sb.WriteString(`\n`)
			case r == '\t':
				sb.WriteString(`\t`)
			case r == '\r':
				sb.WriteString(`\r`)
			case unicode.IsControl(r):
				fmt.Fprintf(&sb, `\u{%X}`, r)
			default:
				sb.WriteRune(r)
			}
		}
		sb.WriteByte('"')
		literals[i] = sb.String()
	}
	return literals
}

// enumerableCanonicalName joins allowed values with "|", or writes excluded values as
// universe!{v1,v2}, or just universe when none is excluded.
func enumerableCanonicalName(universe string, allowed bool, values []string) string {
	if allowed {
		return strings.Join(values, "|")
	}
	if len(values) == 0 {
		return universe
	}
	return universe + "!{" + strings.Join(values, ",") + "}"
}
