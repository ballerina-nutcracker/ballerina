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
package cst

import (
	"bytes"
	"encoding/json"
	"fmt"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// GenerateJSON renders the tree of u as JSON, in the format of the parser's --dump-st output:
// for each node its kind, missing flag and diagnostics, and its children or, for a token, its text
// and its leading and trailing minutiae. Minutiae are re-derived from the source bytes of each
// token's minutiae widths, split into runs of whitespace, ends of line and comments, with each
// skipped token at its place.
func GenerateJSON(u *Unit, kindName func(SyntaxKind) string) (string, error) {
	g := jsonGenerator{unit: u, kindName: kindName}
	out, err := json.MarshalIndent(g.node(u.Root()), "", "  ")
	if err != nil {
		return "", fmt.Errorf("cst: marshalling the syntax tree: %w", err)
	}
	return string(out), nil
}

type jsonGenerator struct {
	unit     *Unit
	kindName func(SyntaxKind) string
}

// orderedObject is a JSON object whose fields keep their insertion order.
type orderedObject []jsonField

type jsonField struct {
	key   string
	value any
}

func (o orderedObject) MarshalJSON() ([]byte, error) {
	var buf bytes.Buffer
	buf.WriteByte('{')
	for i, field := range o {
		if i > 0 {
			buf.WriteByte(',')
		}
		key, err := json.Marshal(field.key)
		if err != nil {
			return nil, err
		}
		buf.Write(key)
		buf.WriteByte(':')
		value, err := json.Marshal(field.value)
		if err != nil {
			return nil, err
		}
		buf.Write(value)
	}
	buf.WriteByte('}')
	return buf.Bytes(), nil
}

func (g *jsonGenerator) node(n Node) orderedObject {
	obj := orderedObject{{"kind", g.kindName(n.kind)}}
	if n.IsMissing() {
		obj = append(obj, jsonField{"isMissing", true})
		obj = g.appendDiagnostics(obj, n.HasDiagnostics(), g.unit.Diagnostics(n))
		return g.appendMinutiae(obj, n)
	}
	obj = g.appendDiagnostics(obj, n.HasDiagnostics(), g.unit.Diagnostics(n))
	if !raw.IsTokenKind(n.kind) {
		children := make([]any, 0)
		if n.kind == LIST {
			for child := range g.unit.Elements(n) {
				if child.IsPresent() {
					children = append(children, g.node(child))
				}
			}
		} else {
			for child := range g.unit.Slots(n) {
				if child.IsPresent() {
					children = append(children, g.node(child))
				}
			}
		}
		return append(obj, jsonField{"children", children})
	}
	if !isKeywordKind(n.kind) {
		obj = append(obj, jsonField{"value", g.tokenValue(n.kind, g.unit.Text(n))})
	}
	return g.appendMinutiae(obj, n)
}

// isKeywordKind reports whether tokens of kind have no text of their own in the JSON.
func isKeywordKind(kind SyntaxKind) bool {
	return kind < IDENTIFIER_TOKEN || kind == EOF_TOKEN
}

func (g *jsonGenerator) appendDiagnostics(obj orderedObject, has bool, ds []Diagnostic) orderedObject {
	if !has {
		return obj
	}
	obj = append(obj, jsonField{"hasDiagnostics", true})
	if len(ds) == 0 {
		return obj
	}
	messages := make([]any, 0, len(ds))
	for _, d := range ds {
		messages = append(messages, diagnosticJSONMessage(d.code))
	}
	return append(obj, jsonField{"diagnostics", messages})
}

func diagnosticJSONMessage(code diagnostics.DiagnosticCode) string {
	id := code.DiagnosticId()
	switch id {
	case "BCE0680":
		return "RESOURCE_ACCESS_SEGMENT_IS_NOT_ALLOWED_AFTER_REST_SEGMENT"
	case "BCE0670":
		return "ERROR_FIELD_BP_INSIDE_LIST_BP"
	}
	message := code.MessageKey()
	if message == "" {
		message = id
	}
	return strings.ToUpper(strings.ReplaceAll(message, ".", "_"))
}

func (g *jsonGenerator) tokenValue(kind SyntaxKind, text string) string {
	switch kind {
	case IDENTIFIER_TOKEN, DECIMAL_INTEGER_LITERAL_TOKEN, HEX_INTEGER_LITERAL_TOKEN,
		DECIMAL_FLOATING_POINT_LITERAL_TOKEN, HEX_FLOATING_POINT_LITERAL_TOKEN, PARAMETER_NAME,
		DEPRECATION_LITERAL, INVALID_TOKEN:
		return text
	case STRING_LITERAL_TOKEN:
		last := len(text)
		if last > 0 && strings.HasSuffix(text, "\"") {
			last--
		}
		if len(text) > 0 && last > 1 {
			return text[1:last]
		}
		return ""
	case XML_TEXT, XML_TEXT_CONTENT, TEMPLATE_STRING, RE_LITERAL_CHAR, RE_NUMERIC_ESCAPE,
		RE_CONTROL_ESCAPE, RE_SIMPLE_CHAR_CLASS_CODE, RE_PROPERTY, RE_UNICODE_SCRIPT_START,
		RE_UNICODE_PROPERTY_VALUE, RE_UNICODE_GENERAL_CATEGORY_START, RE_UNICODE_GENERAL_CATEGORY_NAME,
		RE_FLAGS_VALUE, DIGIT, DOCUMENTATION_DESCRIPTION, DOCUMENTATION_STRING, CODE_CONTENT,
		PROMPT_CONTENT:
		text = strings.ReplaceAll(text, "\r\n", "\n")
		return strings.ReplaceAll(text, "\r", "\n")
	default:
		return g.kindName(kind)
	}
}

// appendMinutiae adds the leading and trailing minutiae of a token, when it has any.
func (g *jsonGenerator) appendMinutiae(obj orderedObject, token Node) orderedObject {
	if token.isZeroFull() {
		return obj
	}
	e := &g.unit.entries[token.id]
	leading, trailing := g.unit.minutiaeWidths(token)
	skipped := g.unit.skippedOf(token)
	if leading != 0 {
		obj = append(obj, jsonField{"leadingMinutiae", g.minutiae(e.Start, leading, skipped, false)})
	}
	if trailing != 0 {
		obj = append(obj, jsonField{"trailingMinutiae", g.minutiae(e.End, trailing, skipped, true)})
	}
	return obj
}

// minutiae renders one side of a token's minutiae of the given width, whose edge at the token's
// text is at offset edge: the skipped tokens on that side, in order, each with its own minutiae,
// and the token's own minutiae, which follow leading skipped tokens and precede trailing ones.
func (g *jsonGenerator) minutiae(edge, width uint32, skipped []raw.SkippedToken, trailing bool) []any {
	out := make([]any, 0)
	own := width
	for _, s := range skipped {
		if s.Trailing == trailing {
			own -= min(own, s.FullEnd-s.FullStart)
		}
	}
	if trailing {
		out = g.appendTrivia(out, g.unit.source[edge:edge+own])
	}
	for _, s := range skipped {
		if s.Trailing != trailing {
			continue
		}
		out = g.appendTrivia(out, g.unit.source[s.FullStart:s.Start])
		out = append(out, orderedObject{{"kind", g.kindName(INVALID_NODE_MINUTIAE)}, {"invalidNode", g.skippedToken(s)}})
		out = g.appendTrivia(out, g.unit.source[s.End:s.FullEnd])
	}
	if !trailing {
		out = g.appendTrivia(out, g.unit.source[edge-own:edge])
	}
	return out
}

// skippedToken renders a skipped token as the node that holds it in the minutiae.
func (g *jsonGenerator) skippedToken(s raw.SkippedToken) orderedObject {
	kind := SyntaxKind(s.Kind)
	token := orderedObject{{"kind", g.kindName(kind)}}
	ds := g.unit.diagSpan(s.Diags)
	// A skipped token keeps the diagnostic flag it had, as the pointer-based tree did, even when
	// the skipped tokens that carried the diagnostics are records of their own.
	flagged := s.Flagged || len(ds) != 0
	token = g.appendDiagnostics(token, flagged, ds)
	if !isKeywordKind(kind) {
		text := kind.StrValue()
		if text == "" {
			text = g.unit.source[s.Start:s.End]
		}
		token = append(token, jsonField{"value", g.tokenValue(kind, text)})
	}
	holder := orderedObject{{"kind", g.kindName(INVALID_TOKEN_MINUTIAE_NODE)}}
	holder = g.appendDiagnostics(holder, flagged, nil)
	return append(holder, jsonField{"children", []any{token}})
}

// appendTrivia splits text into whitespace runs, ends of line and comments, as the lexer reads
// minutiae.
func (g *jsonGenerator) appendTrivia(out []any, text string) []any {
	for len(text) > 0 {
		kind := WHITESPACE_MINUTIAE
		n := 1
		switch {
		case text[0] == '\n':
			kind = END_OF_LINE_MINUTIAE
		case text[0] == '\r':
			kind = END_OF_LINE_MINUTIAE
			if len(text) > 1 && text[1] == '\n' {
				n = 2
			}
		case strings.HasPrefix(text, "//"):
			kind = COMMENT_MINUTIAE
			n = strings.IndexAny(text, "\r\n")
			if n < 0 {
				n = len(text)
			}
		default:
			for n < len(text) && !strings.ContainsRune("\r\n", rune(text[n])) && !strings.HasPrefix(text[n:], "//") {
				n++
			}
		}
		out = append(out, orderedObject{{"kind", g.kindName(kind)}, {"value", text[:n]}})
		text = text[n:]
	}
	return out
}
