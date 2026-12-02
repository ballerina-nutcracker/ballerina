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

package bir

import (
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

type BIRNonTerminator = BIRInstruction

type BIRAssignInstruction interface {
	BIRInstruction
	GetLhsOperand() *BIROperand
}

type MappingConstructorEntry interface {
	IsKeyValuePair() bool
	ValueOp() *BIROperand
}

type (
	Move struct {
		birInstructionBase
		RhsOp *BIROperand
	}
	BinaryOp struct {
		birInstructionBase
		Kind   InstructionKind
		RhsOp1 BIROperand
		RhsOp2 BIROperand
	}

	UnaryOp struct {
		birInstructionBase
		Kind  InstructionKind
		RhsOp *BIROperand
	}

	ConstantLoad struct {
		birInstructionBase
		Value any
	}

	FieldAccess struct {
		birInstructionBase
		Kind  InstructionKind
		KeyOp *BIROperand
		RhsOp *BIROperand
	}

	NewArray struct {
		birInstructionBase
		SizeOp     *BIROperand
		Type       semtypes.SemType
		Values     []*BIROperand
		Filler     values.FillerFactory
		IsReadonly bool
	}

	NewMap struct {
		// JBallerina call this NewStruct but prints as NewMap
		birInstructionBase
		Type       semtypes.SemType
		Values     []MappingConstructorEntry
		Defaults   []MappingConstructorDefaultEntry
		IsReadonly bool
	}

	MappingConstructorDefaultEntry struct {
		FieldName         string
		FunctionLookupKey string
	}

	// NewTable constructs a table with the members Rows in order. Kind selects the table implementation.
	NewTable struct {
		birInstructionBase
		Kind        InstructionKind
		Type        semtypes.SemType // inherent type
		KeySequence []string
		Rows        []*BIROperand
		IsReadonly  bool
	}

	NewError struct {
		birInstructionBase
		Type      semtypes.SemType
		TypeName  string
		MessageOp *BIROperand
		CauseOp   *BIROperand
		DetailOp  *BIROperand
	}

	TypeCast struct {
		birInstructionBase
		RhsOp *BIROperand
		// I don't think you need to the type desc part given only way you need to create a new value is with
		// numeric conversions, which can be done with pure types
		Type semtypes.SemType
	}

	TypeTest struct {
		birInstructionBase
		RhsOp      *BIROperand
		Type       semtypes.SemType
		IsNegation bool
	}

	NewObject struct {
		birInstructionBase
		ClassDefRef string
	}

	NewStream struct {
		birInstructionBase
		StreamType semtypes.SemType
		ImplOp     *BIROperand
	}

	StreamNext struct {
		birInstructionBase
		StreamOp *BIROperand
	}

	StreamClose struct {
		birInstructionBase
		StreamOp *BIROperand
	}

	FPLoad struct {
		birInstructionBase
		FunctionLookupKey string
		Type              semtypes.SemType
		IsClosure         bool
	}

	// MethodValueLoad evaluates `obj.name` where the member may be a method of
	// the object ReceiverOp evaluates to. If the object has a method with that
	// name, the result is a function value that calls the method with self
	// bound to the object; otherwise it is the value of the field with that
	// name.
	MethodValueLoad struct {
		birInstructionBase
		ReceiverOp *BIROperand
		Name       string
	}

	PushScopeFrame struct {
		birInstructionBase
		NumLocals int
	}

	PopScopeFrame struct {
		birInstructionBase
	}

	NewXMLElement struct {
		birInstructionBase
		Prefix       string
		LocalName    string
		NamespaceURI string
		ChildrenOp   *BIROperand
		AttrsOp      *BIROperand
		NamespacesOp *BIROperand
	}

	NewXMLPI struct {
		birInstructionBase
		TargetOp *BIROperand
		DataOp   *BIROperand
	}

	NewXMLComment struct {
		birInstructionBase
		BodyOp *BIROperand
	}

	NewXMLText struct {
		birInstructionBase
		BodyOp *BIROperand
	}

	NewXMLSequence struct {
		birInstructionBase
		Children []*BIROperand
	}

	EvalTemplateExpr struct {
		birInstructionBase
		Kind             TemplateKind
		Strings          []string
		LiteralsTotalLen int
		Insertions       []*BIROperand
	}

	XMLFilter struct {
		birInstructionBase
		Source  *BIROperand
		Filters []XMLNamePattern
	}

	XMLNamePattern struct {
		Kind         XMLNamePatternKind
		NamespaceURI string
		Identifier   string
	}
)

type XMLNamePatternKind uint8

const (
	XMLNamePatternKindWildCard XMLNamePatternKind = iota
	XMLNamePatternKindIdentifier
	XMLNamePatternKindQualifiedIdentifier
	XMLNamePatternKindPrefix
)

type TemplateKind uint8

const (
	TemplateKindString TemplateKind = iota
	TemplateKindXML
	TemplateKindRaw
)

type (
	MappingConstructorKeyValueEntry struct {
		keyOp      *BIROperand
		valueOp    *BIROperand
		isComputed bool
	}

	// MappingConstructorSpreadEntry expands an already evaluated source mapping into the
	// mapping under construction, in the source mapping's own iteration order.
	MappingConstructorSpreadEntry struct {
		valueOp *BIROperand
	}
)

var (
	_ BIRAssignInstruction    = &Move{}
	_ BIRAssignInstruction    = &BinaryOp{}
	_ BIRAssignInstruction    = &UnaryOp{}
	_ BIRAssignInstruction    = &ConstantLoad{}
	_ BIRInstruction          = &FieldAccess{}
	_ BIRInstruction          = &NewArray{}
	_ BIRInstruction          = &TypeCast{}
	_ BIRAssignInstruction    = &TypeTest{}
	_ BIRInstruction          = &NewMap{}
	_ BIRAssignInstruction    = &NewTable{}
	_ BIRAssignInstruction    = &NewError{}
	_ BIRAssignInstruction    = &NewObject{}
	_ BIRAssignInstruction    = &NewStream{}
	_ BIRAssignInstruction    = &StreamNext{}
	_ BIRAssignInstruction    = &StreamClose{}
	_ BIRAssignInstruction    = &FPLoad{}
	_ BIRAssignInstruction    = &MethodValueLoad{}
	_ BIRInstruction          = &PushScopeFrame{}
	_ BIRInstruction          = &PopScopeFrame{}
	_ BIRAssignInstruction    = &NewXMLElement{}
	_ BIRAssignInstruction    = &NewXMLPI{}
	_ BIRAssignInstruction    = &NewXMLComment{}
	_ BIRAssignInstruction    = &NewXMLText{}
	_ BIRAssignInstruction    = &NewXMLSequence{}
	_ BIRAssignInstruction    = &EvalTemplateExpr{}
	_ BIRAssignInstruction    = &XMLFilter{}
	_ MappingConstructorEntry = &MappingConstructorKeyValueEntry{}
	_ MappingConstructorEntry = &MappingConstructorSpreadEntry{}
)

func (m *Move) GetLhsOperand() *BIROperand {
	return m.LhsOp
}

func (m *Move) GetKind() InstructionKind {
	return InstructionKindMove
}

func NewMove(fromOperand, toOperand *BIROperand, pos Location) *Move {
	return &Move{
		Pos:   pos,
		LhsOp: toOperand,
		RhsOp: fromOperand,
	}
}

func (b *BinaryOp) GetLhsOperand() *BIROperand {
	return b.LhsOp
}

func (b *BinaryOp) GetKind() InstructionKind {
	return b.Kind
}

func NewBinaryOp(kind InstructionKind, lhsOp, rhsOp1, rhsOp2 *BIROperand, pos Location) *BinaryOp {
	return &BinaryOp{
		Pos:    pos,
		LhsOp:  lhsOp,
		Kind:   kind,
		RhsOp1: *rhsOp1,
		RhsOp2: *rhsOp2,
	}
}

func (u *UnaryOp) GetLhsOperand() *BIROperand {
	return u.LhsOp
}

func (u *UnaryOp) GetKind() InstructionKind {
	return u.Kind
}

func NewUnaryOp(kind InstructionKind, lhsOp, rhsOp *BIROperand, pos Location) *UnaryOp {
	return &UnaryOp{
		Pos:   pos,
		LhsOp: lhsOp,
		Kind:  kind,
		RhsOp: rhsOp,
	}
}

func (c *ConstantLoad) GetLhsOperand() *BIROperand {
	return c.LhsOp
}

func (c *ConstantLoad) GetKind() InstructionKind {
	return InstructionKindConstLoad
}

func NewConstantLoad(lhsOp *BIROperand, value any, pos Location) *ConstantLoad {
	return &ConstantLoad{
		Pos:   pos,
		LhsOp: lhsOp,
		Value: value,
	}
}

func (f *FieldAccess) GetLhsOperand() *BIROperand {
	return f.LhsOp
}

func (f *FieldAccess) GetKind() InstructionKind {
	return f.Kind
}

func NewFieldAccess(kind InstructionKind, lhsOp, keyOp, rhsOp *BIROperand, pos Location) *FieldAccess {
	return &FieldAccess{
		Pos:   pos,
		LhsOp: lhsOp,
		Kind:  kind,
		KeyOp: keyOp,
		RhsOp: rhsOp,
	}
}

func (n *NewArray) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func (n *NewArray) GetKind() InstructionKind {
	return InstructionKindNewArray
}

func NewArrayConstructor(typ semtypes.SemType, lhsOp, sizeOp *BIROperand, values []*BIROperand, filler values.FillerFactory, isReadonly bool, pos Location) *NewArray {
	return &NewArray{
		Pos:        pos,
		LhsOp:      lhsOp,
		Type:       typ,
		SizeOp:     sizeOp,
		Values:     values,
		Filler:     filler,
		IsReadonly: isReadonly,
	}
}

func (t *TypeCast) GetLhsOperand() *BIROperand {
	return t.LhsOp
}

func (t *TypeCast) GetKind() InstructionKind {
	return InstructionKindTypeCast
}

func NewTypeCast(typ semtypes.SemType, lhsOp, rhsOp *BIROperand, pos Location) *TypeCast {
	return &TypeCast{
		Pos:   pos,
		LhsOp: lhsOp,
		Type:  typ,
		RhsOp: rhsOp,
	}
}

func (t *TypeTest) GetLhsOperand() *BIROperand {
	return t.LhsOp
}

func (t *TypeTest) GetKind() InstructionKind {
	return InstructionKindTypeTest
}

func NewTypeTest(typ semtypes.SemType, lhsOp, rhsOp *BIROperand, pos Location) *TypeTest {
	return &TypeTest{
		Pos:   pos,
		LhsOp: lhsOp,
		Type:  typ,
		RhsOp: rhsOp,
	}
}

func (f *FPLoad) GetLhsOperand() *BIROperand {
	return f.LhsOp
}

func (f *FPLoad) GetKind() InstructionKind {
	return InstructionKindFPLoad
}

func (m *MethodValueLoad) GetLhsOperand() *BIROperand {
	return m.LhsOp
}

func (m *MethodValueLoad) GetKind() InstructionKind {
	return InstructionKindMethodValueLoad
}

func (n *NewMap) GetKind() InstructionKind {
	return InstructionKindNewStructure
}

func NewMapConstructor(typ semtypes.SemType, lhsOp *BIROperand, values []MappingConstructorEntry, defaults []MappingConstructorDefaultEntry, isReadonly bool, pos Location) *NewMap {
	return &NewMap{
		Pos:        pos,
		LhsOp:      lhsOp,
		Type:       typ,
		Values:     values,
		Defaults:   defaults,
		IsReadonly: isReadonly,
	}
}

func (n *NewTable) GetKind() InstructionKind {
	return n.Kind
}

func (n *NewTable) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func NewNewTable(kind InstructionKind, lhsOp *BIROperand, ty semtypes.SemType, keySequence []string, rows []*BIROperand, isReadonly bool, pos Location) *NewTable {
	return &NewTable{
		Pos:         pos,
		LhsOp:       lhsOp,
		Kind:        kind,
		Type:        ty,
		KeySequence: keySequence,
		Rows:        rows,
		IsReadonly:  isReadonly,
	}
}

func (n *NewError) GetKind() InstructionKind {
	return InstructionKindNewError
}

func (n *NewError) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func NewErrorConstructor(typ semtypes.SemType, typeName string, lhsOp, messageOp, causeOp, detailOp *BIROperand, pos Location) *NewError {
	return &NewError{
		Pos:       pos,
		LhsOp:     lhsOp,
		Type:      typ,
		TypeName:  typeName,
		MessageOp: messageOp,
		CauseOp:   causeOp,
		DetailOp:  detailOp,
	}
}

func (n *NewMap) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func (n *NewObject) GetKind() InstructionKind {
	return InstructionKindNewInstance
}

func (n *NewObject) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func NewObjectConstructor(classDefRef string, lhsOp *BIROperand, pos Location) *NewObject {
	return &NewObject{
		Pos:         pos,
		LhsOp:       lhsOp,
		ClassDefRef: classDefRef,
	}
}

func (n *NewStream) GetKind() InstructionKind {
	return InstructionKindNewStream
}

func (n *NewStream) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func NewStreamConstructor(streamType semtypes.SemType, lhsOp, implOp *BIROperand, pos Location) *NewStream {
	return &NewStream{
		Pos:        pos,
		LhsOp:      lhsOp,
		StreamType: streamType,
		ImplOp:     implOp,
	}
}

func (n *StreamNext) GetKind() InstructionKind {
	return InstructionKindStreamNext
}

func (n *StreamNext) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func NewStreamNext(lhsOp, streamOp *BIROperand, pos Location) *StreamNext {
	return &StreamNext{
		Pos:      pos,
		LhsOp:    lhsOp,
		StreamOp: streamOp,
	}
}

func (n *StreamClose) GetKind() InstructionKind {
	return InstructionKindStreamClose
}

func (n *StreamClose) GetLhsOperand() *BIROperand {
	return n.LhsOp
}

func NewStreamClose(lhsOp, streamOp *BIROperand, pos Location) *StreamClose {
	return &StreamClose{
		Pos:      pos,
		LhsOp:    lhsOp,
		StreamOp: streamOp,
	}
}

func (p *PushScopeFrame) GetKind() InstructionKind {
	return InstructionKindPushScope
}

func (p *PushScopeFrame) GetLhsOperand() *BIROperand {
	return nil
}

func (p *PopScopeFrame) GetKind() InstructionKind {
	return InstructionKindPopScope
}

func (p *PopScopeFrame) GetLhsOperand() *BIROperand {
	return nil
}

func NewFPLoad(functionLookupKey string, typ semtypes.SemType, lhsOp *BIROperand, pos Location) *FPLoad {
	return &FPLoad{
		Pos:               pos,
		LhsOp:             lhsOp,
		FunctionLookupKey: functionLookupKey,
		Type:              typ,
	}
}

func NewMethodValueLoad(name string, lhsOp, receiverOp *BIROperand, pos Location) *MethodValueLoad {
	return &MethodValueLoad{
		Pos:        pos,
		LhsOp:      lhsOp,
		ReceiverOp: receiverOp,
		Name:       name,
	}
}

func NewMappingConstructorKeyValueEntry(keyOp, valueOp *BIROperand) *MappingConstructorKeyValueEntry {
	return &MappingConstructorKeyValueEntry{
		keyOp:      keyOp,
		valueOp:    valueOp,
		isComputed: false,
	}
}

// NewComputedMappingConstructorKeyValueEntry creates an entry whose key is only known at
// runtime, so the runtime must check it against the other keys and the inherent type.
func NewComputedMappingConstructorKeyValueEntry(keyOp, valueOp *BIROperand) *MappingConstructorKeyValueEntry {
	return &MappingConstructorKeyValueEntry{
		keyOp:      keyOp,
		valueOp:    valueOp,
		isComputed: true,
	}
}

func (m *MappingConstructorKeyValueEntry) IsComputed() bool {
	return m.isComputed
}

func (m *MappingConstructorKeyValueEntry) IsKeyValuePair() bool {
	return true
}

func (m *MappingConstructorKeyValueEntry) ValueOp() *BIROperand {
	return m.valueOp
}

func (m *MappingConstructorKeyValueEntry) KeyOp() *BIROperand {
	return m.keyOp
}

func NewMappingConstructorSpreadEntry(valueOp *BIROperand) *MappingConstructorSpreadEntry {
	return &MappingConstructorSpreadEntry{
		valueOp: valueOp,
	}
}

func (m *MappingConstructorSpreadEntry) IsKeyValuePair() bool {
	return false
}

func (m *MappingConstructorSpreadEntry) ValueOp() *BIROperand {
	return m.valueOp
}

func (n *NewXMLElement) GetLhsOperand() *BIROperand { return n.LhsOp }
func (n *NewXMLElement) GetKind() InstructionKind   { return InstructionKindNewXMLElement }

func NewXMLElementInstr(lhsOp *BIROperand, prefix, localName, namespaceURI string, childrenOp, attrsOp, namespacesOp *BIROperand, pos Location) *NewXMLElement {
	return &NewXMLElement{
		Pos:          pos,
		LhsOp:        lhsOp,
		Prefix:       prefix,
		LocalName:    localName,
		NamespaceURI: namespaceURI,
		ChildrenOp:   childrenOp,
		AttrsOp:      attrsOp,
		NamespacesOp: namespacesOp,
	}
}

func (x *XMLFilter) GetLhsOperand() *BIROperand { return x.LhsOp }
func (x *XMLFilter) GetKind() InstructionKind   { return InstructionKindXMLFilter }

func NewXMLFilterInstr(lhsOp, source *BIROperand, filters []XMLNamePattern, pos Location) *XMLFilter {
	return &XMLFilter{
		Pos:     pos,
		LhsOp:   lhsOp,
		Source:  source,
		Filters: filters,
	}
}

func (n *NewXMLPI) GetLhsOperand() *BIROperand { return n.LhsOp }
func (n *NewXMLPI) GetKind() InstructionKind   { return InstructionKindNewXMLPI }

func NewXMLPIInstr(lhsOp, targetOp, dataOp *BIROperand, pos Location) *NewXMLPI {
	return &NewXMLPI{
		Pos:      pos,
		LhsOp:    lhsOp,
		TargetOp: targetOp,
		DataOp:   dataOp,
	}
}

func (n *NewXMLComment) GetLhsOperand() *BIROperand { return n.LhsOp }
func (n *NewXMLComment) GetKind() InstructionKind   { return InstructionKindNewXMLComment }

func NewXMLCommentInstr(lhsOp, bodyOp *BIROperand, pos Location) *NewXMLComment {
	return &NewXMLComment{
		Pos:    pos,
		LhsOp:  lhsOp,
		BodyOp: bodyOp,
	}
}

func (n *NewXMLText) GetLhsOperand() *BIROperand { return n.LhsOp }
func (n *NewXMLText) GetKind() InstructionKind   { return InstructionKindNewXMLText }

func NewXMLTextInstr(lhsOp, bodyOp *BIROperand, pos Location) *NewXMLText {
	return &NewXMLText{
		Pos:    pos,
		LhsOp:  lhsOp,
		BodyOp: bodyOp,
	}
}

func (n *NewXMLSequence) GetLhsOperand() *BIROperand { return n.LhsOp }
func (n *NewXMLSequence) GetKind() InstructionKind   { return InstructionKindNewXMLSequence }

func NewXMLSequenceInstr(lhsOp *BIROperand, children []*BIROperand, pos Location) *NewXMLSequence {
	return &NewXMLSequence{
		Pos:      pos,
		LhsOp:    lhsOp,
		Children: children,
	}
}

func (e *EvalTemplateExpr) GetLhsOperand() *BIROperand { return e.LhsOp }
func (e *EvalTemplateExpr) GetKind() InstructionKind   { return InstructionKindEvalTemplateExpr }

func NewEvalTemplateExpr(kind TemplateKind, strings []string, insertions []*BIROperand, lhsOp *BIROperand, pos Location) *EvalTemplateExpr {
	literalTotalLen := 0
	for _, each := range strings {
		literalTotalLen += len(each)
	}
	return &EvalTemplateExpr{
		Pos:              pos,
		LhsOp:            lhsOp,
		Kind:             kind,
		Strings:          strings,
		LiteralsTotalLen: literalTotalLen,
		Insertions:       insertions,
	}
}
