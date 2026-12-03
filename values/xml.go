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
	"strings"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

type (
	XMLValue interface {
		Type() semtypes.SemType
		Readonly() bool
		XMLString() string
		IterItems() []XMLValue
	}

	XMLElement struct {
		Prefix       string
		LocalName    string
		NamespaceURI string
		// Attributes is keyed by expanded name and includes namespace
		// declarations under the XMLNS namespace URI, so it is the live map
		// returned by lang.xml:getAttributes.
		Attributes *Map
		Children   XMLValue
		semType    semtypes.SemType
		isReadonly bool
	}

	XMLSequence struct {
		Children   []XMLValue
		semType    semtypes.SemType
		isReadonly bool
	}

	XMLProcessingInstruction struct {
		Target     string
		Data       string
		semType    semtypes.SemType
		isReadonly bool
	}

	XMLText struct {
		Body    string
		semType semtypes.SemType
	}

	XMLComment struct {
		Body       string
		semType    semtypes.SemType
		isReadonly bool
	}
)

// XMLItemAt returns the constituent at index, or empty XML if index is at or
// beyond the end of receiver. It panics with a Ballerina error for a negative index.
func XMLItemAt(receiver XMLValue, index int64) XMLValue {
	if index < 0 {
		panic(NewError(semtypes.Error, "XML index out of range", nil, "", nil))
	}
	items := receiver.IterItems()
	if index >= int64(len(items)) {
		return NewXMLText("")
	}
	return items[index]
}

var (
	_ XMLValue = &XMLElement{}
	_ XMLValue = &XMLSequence{}
	_ XMLValue = &XMLProcessingInstruction{}
	_ XMLValue = &XMLText{}
	_ XMLValue = &XMLComment{}
)

func (e *XMLElement) Type() semtypes.SemType { return e.semType }

func (e *XMLElement) Readonly() bool { return e.isReadonly }

func (e *XMLElement) IterItems() []XMLValue { return []XMLValue{e} }

func (e *XMLElement) QualifiedName() string {
	if e.Prefix == "" {
		return e.LocalName
	}
	return e.Prefix + ":" + e.LocalName
}

func (e *XMLElement) ExpandedName() string {
	return ExpandedXMLName(e.NamespaceURI, e.LocalName)
}

func (e *XMLElement) SetExpandedName(name string) {
	if e.isReadonly {
		panic(NewError(semtypes.Error, "cannot mutate readonly XML element", nil, "", nil))
	}
	uri, local, err := ParseExpandedXMLName(name)
	if err != nil || uri == XMLNSNamespaceURI {
		if err == nil {
			err = fmt.Errorf("element name cannot use the XMLNS namespace")
		}
		message := err.Error()
		panic(NewError(semtypes.Error, message, nil, "", nil))
	}
	if uri == "" {
		if value, ok := e.Attributes.Get(ExpandedXMLName(XMLNSNamespaceURI, "xmlns")); ok && value.(string) != "" {
			panic(NewError(semtypes.Error, "unnamespaced XML element conflicts with its local default namespace", nil, "", nil))
		}
	}
	e.Prefix, e.LocalName, e.NamespaceURI = "", local, uri
}

func (e *XMLElement) SetXMLChildren(children XMLValue) {
	if e.isReadonly {
		panic(NewError(semtypes.Error, "cannot mutate readonly XML element", nil, "", nil))
	}
	normalized := NewNormalizedXMLSequence([]XMLValue{children})
	if xmlContainsElement(normalized, e) {
		panic(NewError(semtypes.Error, "XML child cycle", nil, "", nil))
	}
	e.Children = normalized
}

func xmlContainsElement(value XMLValue, target *XMLElement) bool {
	visited := map[*XMLElement]bool{}
	var contains func(XMLValue) bool
	contains = func(value XMLValue) bool {
		for _, item := range value.IterItems() {
			element, ok := item.(*XMLElement)
			if !ok {
				continue
			}
			if element == target {
				return true
			}
			if !visited[element] {
				visited[element] = true
				if contains(element.Children) {
					return true
				}
			}
		}
		return false
	}
	return contains(value)
}

func (e *XMLElement) XMLString() string {
	var b strings.Builder
	e.writeXMLString(&b, newXMLNamespaceState(), 0)
	return b.String()
}

var xmlContentEscaper = strings.NewReplacer(
	"&", "&amp;",
	"<", "&lt;",
	">", "&gt;",
)

var xmlAttributeEscaper = strings.NewReplacer(
	"&", "&amp;",
	"<", "&lt;",
	"\"", "&quot;",
)

var xmlTemplateContentEscaper = strings.NewReplacer(
	"&", "&amp;",
	"<", "&lt;",
	">", "&gt;",
	"\r", "&#13;",
)

var xmlTemplateAttributeEscaper = strings.NewReplacer(
	"&", "&amp;",
	"<", "&lt;",
	"\"", "&quot;",
	"'", "&apos;",
	"\t", "&#9;",
	"\n", "&#10;",
	"\r", "&#13;",
)

// EscapeXMLAttribute escapes characters in XML attribute values quoted with `"`.
//
//shallow:allow public escaping API keeps reusable replacers private
func EscapeXMLAttribute(s string) string {
	return xmlAttributeEscaper.Replace(s)
}

// EscapeXMLTemplateContent escapes an xml template insertion into character data.
//
//shallow:allow public escaping API keeps reusable replacers private
func EscapeXMLTemplateContent(s string) string {
	return xmlTemplateContentEscaper.Replace(s)
}

// EscapeXMLTemplateAttribute escapes an xml template insertion into an attribute value quoted with either `"` or `'`.
//
//shallow:allow public escaping API keeps reusable replacers private
func EscapeXMLTemplateAttribute(s string) string {
	return xmlTemplateAttributeEscaper.Replace(s)
}

func (s *XMLSequence) Type() semtypes.SemType { return s.semType }

func (s *XMLSequence) Readonly() bool { return s.isReadonly }

func (s *XMLSequence) IterItems() []XMLValue { return s.Children }

func (s *XMLSequence) XMLString() string {
	var b strings.Builder
	for _, child := range s.Children {
		b.WriteString(child.XMLString())
	}
	return b.String()
}

func (p *XMLProcessingInstruction) Type() semtypes.SemType { return p.semType }

func (p *XMLProcessingInstruction) Readonly() bool { return p.isReadonly }

func (p *XMLProcessingInstruction) IterItems() []XMLValue { return []XMLValue{p} }

func (p *XMLProcessingInstruction) XMLString() string {
	if strings.Contains(p.Data, "?>") {
		message := fmt.Sprintf("xml processing instruction %q data must not contain '?>'", p.Target)
		panic(NewError(semtypes.Error, message, nil, "", nil))
	}
	return "<?" + p.Target + " " + p.Data + "?>"
}

func (t *XMLText) Type() semtypes.SemType { return t.semType }

func (t *XMLText) Readonly() bool { return true }

func (t *XMLText) IterItems() []XMLValue {
	if t.Body == "" {
		return nil
	}
	return []XMLValue{t}
}

func (t *XMLText) XMLString() string {
	return xmlContentEscaper.Replace(t.Body)
}

func (c *XMLComment) Type() semtypes.SemType { return c.semType }

func (c *XMLComment) Readonly() bool { return c.isReadonly }

func (c *XMLComment) IterItems() []XMLValue { return []XMLValue{c} }

func (c *XMLComment) XMLString() string {
	if strings.Contains(c.Body, "--") || strings.HasSuffix(c.Body, "-") {
		panic(NewError(semtypes.Error, "xml comment body must not contain '--' or end with '-'", nil, "", nil))
	}
	return "<!--" + c.Body + "-->"
}

// NewXMLElement merges namespaces, keyed in printable form ("xmlns" or
// "xmlns:<prefix>"), into the attributes under the XMLNS namespace URI.
func NewXMLElement(tc semtypes.Context, prefix, localName, namespaceURI string, attrs, namespaces *Map, children XMLValue, isReadonly bool) *XMLElement {
	if children == nil {
		children = NewXMLText("")
	}
	children = NewNormalizedXMLSequence([]XMLValue{children})
	ty := semtypes.XMLElement
	if isReadonly {
		ty = semtypes.ReadonlyXMLElement
	}
	return &XMLElement{Prefix: prefix, LocalName: localName, NamespaceURI: namespaceURI, Attributes: mergeXMLAttributes(tc, attrs, namespaces, isReadonly), Children: children, semType: ty, isReadonly: isReadonly}
}

func mergeXMLAttributes(tc semtypes.Context, attrs, namespaces *Map, isReadonly bool) *Map {
	entries := make([]MapEntry, 0, xmlStringMapLen(attrs)+xmlStringMapLen(namespaces))
	if attrs != nil {
		for _, key := range attrs.Keys() {
			value, _ := attrs.Get(key)
			entries = append(entries, MapEntry{Key: key, Value: value})
		}
	}
	if namespaces != nil {
		for _, key := range namespaces.Keys() {
			value, _ := namespaces.Get(key)
			entries = append(entries, MapEntry{Key: ExpandedXMLName(XMLNSNamespaceURI, xmlNamespaceDeclarationLocalName(key)), Value: value})
		}
	}
	return NewXMLStringMap(tc, isReadonly, entries)
}

func xmlStringMapLen(m *Map) int {
	if m == nil {
		return 0
	}
	return m.Len()
}

func xmlNamespaceDeclarationLocalName(key string) string {
	if prefix, ok := strings.CutPrefix(key, "xmlns:"); ok {
		return prefix
	}
	return "xmlns"
}

// xmlNamespaceDeclarationPrefix maps the local name of a namespace
// declaration attribute to the prefix it binds; "xmlns" binds the default
// namespace.
func xmlNamespaceDeclarationPrefix(local string) string {
	if local == "xmlns" {
		return ""
	}
	return local
}

func NewXMLStringMap(tc semtypes.Context, isReadonly bool, entries []MapEntry) *Map {
	md := semtypes.NewMappingDefinition()
	ty := md.Define(tc.Env(), nil, semtypes.String)
	return NewMap(ty, semtypes.ToMappingAtomicType(tc, ty), isReadonly, entries)
}

func NewXMLProcessingInstruction(target, data string, isReadonly bool) *XMLProcessingInstruction {
	ty := semtypes.XMLProcessingInstruction
	if isReadonly {
		ty = semtypes.ReadonlyXMLProcessingInstruction
	}
	return &XMLProcessingInstruction{Target: target, Data: data, semType: ty, isReadonly: isReadonly}
}

func NewValidatedXMLProcessingInstruction(target, data string, isReadonly bool) *XMLProcessingInstruction {
	if err := validateXMLProcessingInstruction(target, data); err != nil {
		message := err.Error()
		panic(NewError(semtypes.Error, message, nil, "", nil))
	}
	return NewXMLProcessingInstruction(target, data, isReadonly)
}

var xmlNeverType = semtypes.XMLSequence(semtypes.Never)

func NewXMLText(body string) *XMLText {
	if body == "" {
		return &XMLText{Body: body, semType: xmlNeverType}
	}
	return &XMLText{Body: body, semType: semtypes.XMLText}
}

func NewXMLComment(body string, isReadonly bool) *XMLComment {
	ty := semtypes.XMLComment
	if isReadonly {
		ty = semtypes.ReadonlyXMLComment
	}
	return &XMLComment{Body: body, semType: ty, isReadonly: isReadonly}
}

func NewValidatedXMLComment(body string, isReadonly bool) *XMLComment {
	if err := validateXMLComment(body); err != nil {
		message := err.Error()
		panic(NewError(semtypes.Error, message, nil, "", nil))
	}
	return NewXMLComment(body, isReadonly)
}

func xmlSequenceProperties(children []XMLValue) (semtypes.SemType, bool) {
	var childUnion = semtypes.Never
	isReadonly := true
	for _, child := range children {
		childUnion = semtypes.Union(childUnion, child.Type())
		isReadonly = isReadonly && child.Readonly()
	}
	return childUnion, isReadonly
}

func newXMLSequence(children []XMLValue, itemType semtypes.SemType, isReadonly bool) *XMLSequence {
	return &XMLSequence{
		Children:   children,
		semType:    semtypes.XMLSequence(itemType),
		isReadonly: isReadonly,
	}
}

// ConcatXML concatenates two canonical XML values.
func ConcatXML(left, right XMLValue) XMLValue {
	leftItems, rightItems := left.IterItems(), right.IterItems()
	if len(leftItems) == 0 {
		return right
	}
	if len(rightItems) == 0 {
		return left
	}
	leftSeq, ok := left.(*XMLSequence)
	if !ok {
		return NewNormalizedXMLSequence([]XMLValue{left, right})
	}
	if _, leftText := leftItems[len(leftItems)-1].(*XMLText); leftText {
		if _, rightText := rightItems[0].(*XMLText); rightText {
			return NewNormalizedXMLSequence([]XMLValue{left, right})
		}
	}
	itemType := semtypes.XMLItemType(leftSeq.semType)
	isReadonly := leftSeq.isReadonly
	for _, item := range rightItems {
		itemType = semtypes.Union(itemType, item.Type())
		isReadonly = isReadonly && item.Readonly()
	}
	children := make([]XMLValue, len(leftSeq.Children), len(leftSeq.Children)+len(rightItems))
	copy(children, leftSeq.Children)
	children = append(children, rightItems...)
	return newXMLSequence(children, itemType, isReadonly)
}

// NewNormalizedXMLSequence builds the canonical XML representation for items.
func NewNormalizedXMLSequence(items []XMLValue) XMLValue {
	normalized := make([]XMLValue, 0, len(items))
	var pendingText strings.Builder
	flushText := func() {
		if pendingText.Len() == 0 {
			return
		}
		normalized = append(normalized, NewXMLText(pendingText.String()))
		pendingText.Reset()
	}
	var appendItem func(XMLValue)
	appendItem = func(item XMLValue) {
		if item == nil {
			return
		}
		if seq, ok := item.(*XMLSequence); ok {
			for _, child := range seq.Children {
				appendItem(child)
			}
			return
		}
		if text, ok := item.(*XMLText); ok {
			if text.Body != "" {
				pendingText.WriteString(text.Body)
			}
			return
		}
		flushText()
		normalized = append(normalized, item)
	}
	for _, item := range items {
		appendItem(item)
	}
	flushText()
	switch len(normalized) {
	case 0:
		return NewXMLText("")
	case 1:
		return normalized[0]
	default:
		itemType, isReadonly := xmlSequenceProperties(normalized)
		return newXMLSequence(normalized, itemType, isReadonly)
	}
}
