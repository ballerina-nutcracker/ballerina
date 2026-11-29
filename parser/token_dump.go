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
package parser

import (
	"fmt"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/cst"
)

// tokenSexpr renders a token as the --dump-tokens debug output does: its kind, or its literal
// name and text, the width of its text, its flags and diags, the diagnostics the lexer gave it.
func tokenSexpr(b *cst.Builder, token cst.TransientNode, diags []lexerDiagnostic) string {
	var sb strings.Builder
	sb.WriteString("(")
	kind := token.Kind()
	kindStr := kindStrValue(kind)
	if literalName := literalTokenName(kind); literalName != "" {
		kindStr = fmt.Sprintf("%s, \"%s\"", literalName, b.Text(token))
	}
	sb.WriteString(kindStr)
	fmt.Fprintf(&sb, " %d", token.Width())
	flags := 0
	if token.HasDiagnostics() {
		flags |= 0x02
	}
	if token.IsMissing() {
		flags |= 0x04
	}
	fmt.Fprintf(&sb, " 0x%02x (", flags)
	for i, diag := range diags {
		if i > 0 {
			sb.WriteString(" ")
		}
		sb.WriteString(diag.code.DiagnosticId())
		for _, arg := range diag.args {
			fmt.Fprintf(&sb, " %v", arg)
		}
	}
	sb.WriteString("))")
	return sb.String()
}

func literalTokenName(kind cst.SyntaxKind) string {
	switch kind {
	case cst.IDENTIFIER_TOKEN:
		return "ident"
	case cst.STRING_LITERAL_TOKEN:
		return "string"
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN:
		return "int"
	case cst.HEX_INTEGER_LITERAL_TOKEN:
		return "hexInt"
	case cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN:
		return "float"
	case cst.HEX_FLOATING_POINT_LITERAL_TOKEN:
		return "hexFloat"
	case cst.XML_TEXT_CONTENT:
		return "xmlText"
	case cst.TEMPLATE_STRING:
		return "templateString"
	case cst.PROMPT_CONTENT:
		return "promptContent"
	default:
		return ""
	}
}

func kindStrValue(kind cst.SyntaxKind) string {
	if strVal := kind.StrValue(); strVal != "" {
		return strVal
	}
	switch kind {
	case cst.INVALID:
		return "INVALID"
	case cst.MODULE_PART:
		return "MODULE_PART"
	case cst.EOF_TOKEN:
		return "EOF_TOKEN"
	case cst.LIST:
		return "LIST"
	case cst.NONE:
		return "NONE"
	default:
		return fmt.Sprintf("%d", kind.Tag())
	}
}
