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

package nodebuilder

import (
	"fmt"
	"strconv"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// xmlPredefinedEntities are the entities XML 1.0 §4.6 predefines; an xml template declares no others.
var xmlPredefinedEntities = map[string]rune{
	"amp":  '&',
	"lt":   '<',
	"gt":   '>',
	"quot": '"',
	"apos": '\'',
}

// decodeXMLReferences returns the text of an XML character data or attribute value token with its entity and
// character references expanded (XML 1.0 §4.1, §4.6), and reports each reference that is not well-formed. The
// token has no diagnostics, so each `&` starts a reference that ends at the next `;`.
func (n *nodeBuilder) decodeXMLReferences(token cst.Node) string {
	text := n.unit.Text(token)
	if strings.IndexByte(text, '&') < 0 {
		return text
	}
	var b strings.Builder
	b.Grow(len(text))
	for i := 0; i < len(text); {
		amp := strings.IndexByte(text[i:], '&')
		if amp < 0 {
			b.WriteString(text[i:])
			break
		}
		amp += i
		b.WriteString(text[i:amp])
		end := amp + strings.IndexByte(text[amp:], ';') + 1
		name := text[amp+1 : end-1]
		if r, ok := xmlReferenceValue(name); ok {
			b.WriteRune(r)
		} else {
			tokenStart := n.unit.TextRange(token).StartOffset
			pos := diagnostics.NewLocation(n.de(), n.unit.FileName(), tokenStart+amp, tokenStart+end)
			if name[0] == '#' {
				n.cx.SemanticError(fmt.Sprintf("invalid xml character reference '&%s;'", name), pos)
			} else {
				n.cx.SemanticError(fmt.Sprintf("undefined xml entity reference '&%s;'", name), pos)
			}
			b.WriteString(text[amp:end])
		}
		i = end
	}
	return b.String()
}

// xmlReferenceValue returns the character a reference name (the text between `&` and `;`) stands for.
func xmlReferenceValue(name string) (rune, bool) {
	if name[0] != '#' {
		r, ok := xmlPredefinedEntities[name]
		return r, ok
	}
	digits, base := name[1:], 10
	if strings.HasPrefix(digits, "x") {
		digits, base = digits[1:], 16
	}
	if digits == "" {
		return 0, false
	}
	code, err := strconv.ParseUint(digits, base, 32)
	// XML 1.0 production Char.
	isChar := code == 0x9 || code == 0xA || code == 0xD || code >= 0x20 && code <= 0xD7FF ||
		code >= 0xE000 && code <= 0xFFFD || code >= 0x10000 && code <= 0x10FFFF
	if err != nil || !isChar {
		return 0, false
	}
	return rune(code), true
}
