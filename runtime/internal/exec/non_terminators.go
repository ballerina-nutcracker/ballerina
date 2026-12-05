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

package exec

import (
	"errors"
	"fmt"
	"unicode/utf8"
	"unsafe"

	"github.com/ballerina-nutcracker/ballerina/bir"
	"github.com/ballerina-nutcracker/ballerina/runtime/extern"
	"github.com/ballerina-nutcracker/ballerina/runtime/internal/modules"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

func execMove(ctx *extern.Context, moveIns *bir.Move, frame *Frame) {
	setOperandValue(ctx, moveIns.LhsOp, frame, getOperandValue(ctx, moveIns.RhsOp, frame))
}

func execNewArray(ctx *extern.Context, newArray *bir.NewArray, frame *Frame) {
	size := 0
	if newArray.SizeOp != nil {
		size = int(getOperandValue(ctx, newArray.SizeOp, frame).(int64))
	}
	initial := make([]values.BalValue, len(newArray.Values))
	for i, value := range newArray.Values {
		initial[i] = getOperandValue(ctx, value, frame)
	}
	atomic := semtypes.ToListAtomicType(ctx.TypeEnv(), newArray.Type)
	list := values.NewList(newArray.Type, atomic, newArray.IsReadonly, newArray.Filler, size, initial)
	setOperandValue(ctx, newArray.LhsOp, frame, list)
}

func execNewMap(ctx *extern.Context, newMap *bir.NewMap, frame *Frame) {
	atomic := semtypes.ToMappingAtomicType(ctx.TypeCtx(), newMap.Type)
	if atomic == nil {
		panic("mapping inherent type has no atomic representation")
	}
	seen := make(map[string]struct{}, len(newMap.Values))
	entries := make([]values.MapEntry, 0, len(newMap.Values)+len(newMap.Defaults))
	var computedEntries []values.MapEntry
	for _, entry := range newMap.Values {
		if !entry.IsKeyValuePair() {
			// The assertion is unchecked because semantic analysis has already
			// rejected any spread operand whose static type is not a mapping,
			// so the operand always evaluates to a *values.Map here.
			source := getOperandValue(ctx, entry.ValueOp(), frame).(*values.Map)
			for _, key := range source.Keys() {
				value, _ := source.Get(key)
				seen[key] = struct{}{}
				entries = append(entries, values.MapEntry{Key: key, Value: value})
			}
			continue
		}
		kv := entry.(*bir.MappingConstructorKeyValueEntry)
		keyStr := getOperandValue(ctx, kv.KeyOp(), frame).(string)
		valueVal := getOperandValue(ctx, kv.ValueOp(), frame)
		if kv.IsComputed() {
			computedEntries = append(computedEntries, values.MapEntry{Key: keyStr, Value: valueVal})
			continue
		}
		seen[keyStr] = struct{}{}
		entries = append(entries, values.MapEntry{Key: keyStr, Value: valueVal})
	}
	for _, def := range newMap.Defaults {
		if _, exists := seen[def.FieldName]; exists {
			continue
		}
		fn := ctx.Env.Registry.(*modules.Registry).GetBIRFunction(def.FunctionLookupKey)
		val := executeFunction(ctx, fn, nil, frame)
		entries = append(entries, values.MapEntry{Key: def.FieldName, Value: val})
	}
	for _, entry := range computedEntries {
		if !semtypes.IsSubtype(ctx.TypeCtx(), values.SemTypeForValue(entry.Value), atomic.FieldInnerVal(entry.Key)) {
			panic(values.NewError(semtypes.Error, "inherent type violation", nil, "", nil))
		}
		entries = append(entries, entry)
	}
	m := values.NewMap(newMap.Type, atomic, newMap.IsReadonly, entries)
	setOperandValue(ctx, newMap.GetLhsOperand(), frame, m)
}

func execNewGenericTable(ctx *extern.Context, newTable *bir.NewTable, frame *Frame) {
	rows := make([]*values.Map, len(newTable.Rows))
	for i, row := range newTable.Rows {
		rows[i] = getOperandValue(ctx, row, frame).(*values.Map)
	}
	table := values.NewGenericTable(newTable.Type, newTable.KeySequence, newTable.IsReadonly, rows)
	setOperandValue(ctx, newTable.GetLhsOperand(), frame, table)
}

// execNewHashTable builds a hash table; KeySequence has exactly one field.
func execNewHashTable(ctx *extern.Context, newTable *bir.NewTable, frame *Frame) {
	rows := make([]*values.Map, len(newTable.Rows))
	for i, row := range newTable.Rows {
		rows[i] = getOperandValue(ctx, row, frame).(*values.Map)
	}
	table := values.NewHashTable(newTable.Type, newTable.KeySequence[0], newTable.IsReadonly, rows)
	setOperandValue(ctx, newTable.GetLhsOperand(), frame, table)
}

func execNewError(ctx *extern.Context, newError *bir.NewError, frame *Frame) {
	msgVal := getOperandValue(ctx, newError.MessageOp, frame)
	message := msgVal.(string)

	var cause values.BalValue
	if newError.CauseOp != nil {
		cause = getOperandValue(ctx, newError.CauseOp, frame)
	}

	var detailMap *values.Map
	if newError.DetailOp != nil {
		detailMap = getOperandValue(ctx, newError.DetailOp, frame).(*values.Map)
	}
	errVal := values.NewError(newError.Type, message, cause, newError.TypeName, detailMap)
	setOperandValue(ctx, newError.GetLhsOperand(), frame, errVal)
}

func execNewObject(ctx *extern.Context, newObject *bir.NewObject, frame *Frame) {
	// The method-key and resource tables are identical for every instance of a
	// class and never mutated after construction, so they are precomputed once
	// per class and shared by reference (see modules.ClassTemplate). Only the
	// per-instance field map is allocated here.
	tmpl := ctx.Env.Registry.(*modules.Registry).GetClassTemplate(newObject.ClassDefRef)
	fieldValues := make(map[string]values.BalValue, tmpl.FieldCount)
	objType := newObject.GetLhsOperand().VariableDcl.GetType()
	obj := values.NewObject(objType, fieldValues, tmpl.MethodKeys, tmpl.RTable, tmpl.Annotations, tmpl.IsReadonly)
	setOperandValue(ctx, newObject.GetLhsOperand(), frame, obj)
}

func execArrayStore(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	list := getOperandValue(ctx, access.LhsOp, frame).(*values.List)
	idx := int(getOperandValue(ctx, access.KeyOp, frame).(int64))
	if idx < 0 {
		message := fmt.Sprintf("invalid array index: %d", idx)
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	list.FillingSet(ctx.TypeCtx(), idx, getOperandValue(ctx, access.RhsOp, frame))
}

func execArrayLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	list := getOperandValue(ctx, access.RhsOp, frame).(*values.List)
	idx := int(getOperandValue(ctx, access.KeyOp, frame).(int64))
	if idx < 0 || idx >= list.Len() {
		message := fmt.Sprintf("invalid array index: %d", idx)
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	setOperandValue(ctx, access.LhsOp, frame, list.Get(idx))
}

func execArrayFillingLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	list := getOperandValue(ctx, access.RhsOp, frame).(*values.List)
	idx := int(getOperandValue(ctx, access.KeyOp, frame).(int64))
	if idx < 0 {
		message := fmt.Sprintf("invalid array index: %d", idx)
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	setOperandValue(ctx, access.LhsOp, frame, list.FillingGet(idx))
}

func execMapStore(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	container := getOperandValue(ctx, access.LhsOp, frame)
	keyStr := getOperandValue(ctx, access.KeyOp, frame).(string)
	if container == nil {
		message := fmt.Sprintf("missing key: %q", keyStr)
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	m := container.(*values.Map)
	valueVal := getOperandValue(ctx, access.RhsOp, frame)
	if valueVal == nil && m.ShouldDeleteOnNilStore(ctx.TypeCtx(), keyStr) {
		m.Delete(ctx.TypeCtx(), keyStr)
		return
	}
	m.Put(ctx.TypeCtx(), keyStr, valueVal)
}

func execMapFillingLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	container := getOperandValue(ctx, access.RhsOp, frame)
	key := getOperandValue(ctx, access.KeyOp, frame).(string)
	if container == nil {
		message := fmt.Sprintf("missing key: %q", key)
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	setOperandValue(ctx, access.LhsOp, frame, container.(*values.Map).FillingGet(ctx.TypeCtx(), key))
}

func execMapLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	container := getOperandValue(ctx, access.RhsOp, frame)
	key := getOperandValue(ctx, access.KeyOp, frame).(string)
	if container == nil {
		setOperandValue(ctx, access.LhsOp, frame, nil)
		return
	}
	value, _ := container.(*values.Map).Get(key)
	setOperandValue(ctx, access.LhsOp, frame, value)
}

func execObjectStore(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	obj := getOperandValue(ctx, access.LhsOp, frame).(*values.Object)
	field := getOperandValue(ctx, access.KeyOp, frame).(string)
	value := getOperandValue(ctx, access.RhsOp, frame)
	if obj.IsReadonly() && !isInitializingStore(obj, access.LhsOp.Address, frame) {
		panic(values.NewError(semtypes.Error, "inherent type violation: cannot mutate readonly value", nil, "", nil))
	}
	obj.Put(field, value)
}

// isInitializingStore reports whether the store target at address is the self of
// obj's own init method, the only place fields of a readonly object may be stored.
func isInitializingStore(obj *values.Object, address bir.Address, frame *Frame) bool {
	if address.FrameIndex != selfLocalIndex {
		return false
	}
	initKey, ok := obj.MethodLookupKey("init")
	if !ok {
		return false
	}
	owner := resolveFrame(frame, address)
	return owner.FunctionKey() == initKey && owner.Local(selfLocalIndex) == values.BalValue(obj)
}

func execObjectLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	obj := getOperandValue(ctx, access.RhsOp, frame).(*values.Object)
	field := getOperandValue(ctx, access.KeyOp, frame).(string)
	value, _ := obj.Get(field)
	setOperandValue(ctx, access.LhsOp, frame, value)
}

func execStringLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	s := getOperandValue(ctx, access.RhsOp, frame).(string)
	idx := getOperandValue(ctx, access.KeyOp, frame).(int64)
	char, ok := codePointAt(s, idx)
	if !ok {
		message := fmt.Sprintf("string index out of range: index: %d, size: %d", idx, utf8.RuneCountInString(s))
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	setOperandValue(ctx, access.LhsOp, frame, char)
}

func execXMLLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	receiver := getOperandValue(ctx, access.RhsOp, frame).(values.XMLValue)
	index := getOperandValue(ctx, access.KeyOp, frame).(int64)
	setOperandValue(ctx, access.LhsOp, frame, values.XMLItemAt(receiver, index))
}

func execTableLoad(ctx *extern.Context, access *bir.FieldAccess, frame *Frame) {
	table := getOperandValue(ctx, access.RhsOp, frame).(values.Table)
	key := getOperandValue(ctx, access.KeyOp, frame)
	if member, ok := table.Get(key); ok {
		setOperandValue(ctx, access.LhsOp, frame, member)
		return
	}
	setOperandValue(ctx, access.LhsOp, frame, nil)
}

func codePointAt(s string, idx int64) (string, bool) {
	if idx < 0 || idx >= int64(len(s)) {
		return "", false
	}
	for offset := range s {
		if idx == 0 {
			_, size := utf8.DecodeRuneInString(s[offset:])
			return s[offset : offset+size], true
		}
		idx--
	}
	return "", false
}

func execTypeCast(ctx *extern.Context, typeCast *bir.TypeCast, frame *Frame) {
	sourceValue := getOperandValue(ctx, typeCast.RhsOp, frame)
	result := castValue(ctx, sourceValue, typeCast.Type)
	setOperandValue(ctx, typeCast.LhsOp, frame, result)
}

func execFPLoad(ctx *extern.Context, fpLoad *bir.FPLoad, frame *Frame) {
	fn := &values.Function{
		Type:      fpLoad.Type,
		LookupKey: fpLoad.FunctionLookupKey,
	}
	if fpLoad.IsClosure {
		frame.MarkEscaped()
		fn.ParentFrame = frame
	}
	setOperandValue(ctx, fpLoad.LhsOp, frame, fn)
}

func execMethodValueLoad(ctx *extern.Context, load *bir.MethodValueLoad, frame *Frame) {
	obj := getOperandValue(ctx, load.ReceiverOp, frame).(*values.Object)
	lookupKey, isMethod := obj.MethodLookupKey(load.Name)
	if !isMethod {
		// The receiver's static type is a union of objects in which the member
		// is a method of some and a field of others; this object has the field.
		value, _ := obj.Get(load.Name)
		setOperandValue(ctx, load.LhsOp, frame, value)
		return
	}
	fn := &values.Function{
		Type:      semtypes.MethodValueType(ctx.TypeCtx(), obj.Type, load.Name),
		LookupKey: lookupKey,
		Receiver:  obj,
	}
	setOperandValue(ctx, load.LhsOp, frame, fn)
}

func execTypeTest(ctx *extern.Context, typeTest *bir.TypeTest, frame *Frame) {
	sourceValue := getOperandValue(ctx, typeTest.RhsOp, frame)
	valueType := values.SemTypeForValue(sourceValue)
	typeCtx := ctx.TypeCtx()
	matches := semtypes.IsSubtype(typeCtx, valueType, typeTest.Type) != typeTest.IsNegation
	setOperandValue(ctx, typeTest.LhsOp, frame, matches)
}

func castValue(ctx *extern.Context, value values.BalValue, targetType semtypes.SemType) values.BalValue {
	converted, err := values.CastValue(ctx.TypeCtx(), value, targetType)
	if err == nil {
		return converted
	}
	if errors.Is(err, values.ErrBadTypeCast) {
		panic(values.NewError(semtypes.Error, "bad type cast", nil, "", nil))
	}

	message := err.Error()
	panic(values.NewError(semtypes.Error, message, nil, "", nil))
}

func execNewXMLText(ctx *extern.Context, instr *bir.NewXMLText, frame *Frame) {
	body := getOperandValue(ctx, instr.BodyOp, frame).(string)
	setOperandValue(ctx, instr.LhsOp, frame, values.NewXMLText(body))
}

func execNewXMLComment(ctx *extern.Context, instr *bir.NewXMLComment, frame *Frame) {
	body := getOperandValue(ctx, instr.BodyOp, frame).(string)
	setOperandValue(ctx, instr.LhsOp, frame, values.NewXMLComment(body, xmlResultReadonly(ctx, instr.LhsOp)))
}

func execNewXMLPI(ctx *extern.Context, instr *bir.NewXMLPI, frame *Frame) {
	target := getOperandValue(ctx, instr.TargetOp, frame).(string)
	data := getOperandValue(ctx, instr.DataOp, frame).(string)
	setOperandValue(ctx, instr.LhsOp, frame, values.NewXMLProcessingInstruction(target, data, xmlResultReadonly(ctx, instr.LhsOp)))
}

func execNewXMLElement(ctx *extern.Context, instr *bir.NewXMLElement, frame *Frame) {
	var children values.XMLValue
	if instr.ChildrenOp != nil {
		raw := getOperandValue(ctx, instr.ChildrenOp, frame)
		v, ok := raw.(values.XMLValue)
		if !ok {
			panic(fmt.Sprintf("invariant violation: NewXMLElement children operand %v is not an XMLValue (got %T)", instr.ChildrenOp, raw))
		}
		children = v
	}
	var attrs *values.Map
	if instr.AttrsOp != nil {
		attrs = getOperandValue(ctx, instr.AttrsOp, frame).(*values.Map)
	}
	var namespaces *values.Map
	if instr.NamespacesOp != nil {
		namespaces = getOperandValue(ctx, instr.NamespacesOp, frame).(*values.Map)
	}
	setOperandValue(ctx, instr.LhsOp, frame, values.NewXMLElement(ctx.TypeCtx(), instr.Prefix, instr.LocalName, instr.NamespaceURI, attrs, namespaces, children, xmlResultReadonly(ctx, instr.LhsOp)))
}

func execXMLFilter(ctx *extern.Context, instr *bir.XMLFilter, frame *Frame) {
	source := getOperandValue(ctx, instr.Source, frame)
	setOperandValue(ctx, instr.LhsOp, frame, filterXML(source, instr.Filters))
}

func xmlResultReadonly(ctx *extern.Context, op *bir.BIROperand) bool {
	return semtypes.IsSubtype(ctx.TypeCtx(), op.VariableDcl.GetType(), semtypes.ValReadonly)
}

func execEvalTemplateExpr(ctx *extern.Context, instr *bir.EvalTemplateExpr, frame *Frame) {
	n := len(instr.Insertions)
	buf := make([]byte, 0, instr.LiteralsTotalLen+8*n)
	for i := range n {
		buf = append(buf, instr.Strings[i]...)
		buf = append(buf, values.String(getOperandValue(ctx, instr.Insertions[i], frame), nil)...)
	}
	buf = append(buf, instr.Strings[n]...)
	var result string
	if len(buf) > 0 {
		result = unsafe.String(&buf[0], len(buf))
	}
	switch instr.Kind {
	case bir.TemplateKindString:
		setOperandValue(ctx, instr.LhsOp, frame, result)
	case bir.TemplateKindXML:
		xmlValue, err := values.ParseAsXMLValue(ctx.TypeCtx(), result, values.XMLTemplateMode, true)
		if err != nil {
			panic(err)
		}
		setOperandValue(ctx, instr.LhsOp, frame, xmlValue)
	default:
		panic(fmt.Sprintf("unsupported template kind: %d", instr.Kind))
	}
}

func execNewXMLSequence(ctx *extern.Context, instr *bir.NewXMLSequence, frame *Frame) {
	items := make([]values.XMLValue, 0, len(instr.Children))
	for i, op := range instr.Children {
		val := getOperandValue(ctx, op, frame)
		x, ok := val.(values.XMLValue)
		if !ok {
			panic(fmt.Sprintf("invariant violation: NewXMLSequence child %d operand %v is not an XMLValue (got %T)", i, op, val))
		}
		items = append(items, x)
	}
	setOperandValue(ctx, instr.LhsOp, frame, values.NewNormalizedXMLSequence(items))
}
