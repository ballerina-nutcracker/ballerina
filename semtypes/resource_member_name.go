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

import "strings"

const resourceMemberPrefix = "$resource$"

// ResourceSegment is one resource path segment: a literal name (Param is zero)
// or a path parameter of type Param, which must be a non-empty subtype of PathParamTypes.
// Rest marks a rest parameter; only the last segment may have it.
type ResourceSegment struct {
	Name  string
	Param SemType
	Rest  bool
}

// ResourceMemberName returns the object member name of a resource method:
// "$resource$" + accessor, then "$" + segment per segment, where a segment is
// the literal name, "[" + canonicalName(Param) + "]", or "[" + canonicalName(Param) + "...]".
// In the accessor and each segment "\" and "$" are escaped as "\\" and "\$"; a
// literal name that starts with "[" has it escaped as "\[". The accessor is never a
// parameter, so a leading "[" in it is not escaped.
func ResourceMemberName(accessor string, path []ResourceSegment) string {
	var sb strings.Builder
	sb.WriteString(resourceMemberPrefix)
	writeEscapedResourceSegment(&sb, accessor)
	for _, seg := range path {
		sb.WriteByte('$')
		if IsZero(seg.Param) {
			if strings.HasPrefix(seg.Name, "[") {
				sb.WriteByte('\\')
			}
			writeEscapedResourceSegment(&sb, seg.Name)
			continue
		}
		sb.WriteByte('[')
		writeEscapedResourceSegment(&sb, canonicalName(seg.Param))
		if seg.Rest {
			sb.WriteString("...")
		}
		sb.WriteByte(']')
	}
	return sb.String()
}

func writeEscapedResourceSegment(sb *strings.Builder, s string) {
	for i := range len(s) {
		if s[i] == '\\' || s[i] == '$' {
			sb.WriteByte('\\')
		}
		sb.WriteByte(s[i])
	}
}

// ResourceMemberDisplayName returns the source form of a name produced by
// ResourceMemberName: accessor, a space, then the segments joined by "/", or "."
// for the empty path, e.g. "get items/[int:Unsigned8]/[string...]". The accessor
// and literal segments are written as identifiers, with "\" before each ASCII
// character other than a letter, a digit or "_", so a literal never looks like a
// path parameter. It returns false for any other name.
func ResourceMemberDisplayName(name string) (string, bool) {
	rest, ok := strings.CutPrefix(name, resourceMemberPrefix)
	if !ok {
		return "", false
	}
	parts, ok := splitResourceMemberName(rest)
	if !ok || parts[0].text == "" {
		return "", false
	}
	var sb strings.Builder
	writeResourceIdentifier(&sb, parts[0].text)
	if len(parts) == 1 {
		sb.WriteString(" .")
		return sb.String(), true
	}
	for i, part := range parts[1:] {
		if i == 0 {
			sb.WriteByte(' ')
		} else {
			sb.WriteByte('/')
		}
		if part.param {
			sb.WriteString(part.text)
		} else {
			writeResourceIdentifier(&sb, part.text)
		}
	}
	return sb.String(), true
}

type resourceNamePart struct {
	text  string
	param bool
}

// splitResourceMemberName splits a member name after its prefix at each unescaped "$" into unescaped parts. A
// part is a parameter when it starts with an unescaped "[".
func splitResourceMemberName(s string) ([]resourceNamePart, bool) {
	var parts []resourceNamePart
	var sb strings.Builder
	param := false
	escaped := false
	for i := range len(s) {
		c := s[i]
		switch {
		case escaped:
			if c != '\\' && c != '$' && c != '[' {
				return nil, false
			}
			sb.WriteByte(c)
			escaped = false
		case c == '\\':
			escaped = true
		case c == '$':
			parts = append(parts, resourceNamePart{text: sb.String(), param: param})
			sb.Reset()
			param = false
		default:
			if c == '[' && sb.Len() == 0 {
				param = true
			}
			sb.WriteByte(c)
		}
	}
	if escaped {
		return nil, false
	}
	return append(parts, resourceNamePart{text: sb.String(), param: param}), true
}

func writeResourceIdentifier(sb *strings.Builder, s string) {
	for i := range len(s) {
		c := s[i]
		isIdentifierChar := c >= 0x80 || c == '_' || ('a' <= c && c <= 'z') || ('A' <= c && c <= 'Z') || ('0' <= c && c <= '9')
		if !isIdentifierChar {
			sb.WriteByte('\\')
		}
		sb.WriteByte(c)
	}
}
