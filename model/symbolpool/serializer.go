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

package symbolpool

import (
	"bytes"
	"encoding/binary"
	"fmt"
	"sort"

	balCommon "github.com/ballerina-nutcracker/ballerina/common"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

const symMagic = "\x53\x59\x4d\x42"

const (
	symTagType uint8 = iota
	symTagClass
	symTagValue
	symTagFunction
	symTagDependentlyTypedFunction
	symTagRecord
	symTagObjectType
	symTagAnnotation
	symTagNetworkClass
	symTagResourceMethod
	symTagConstantValue
	symTagOpaque
	symTagErrorType
	symTagDependentlyTypedResourceMethod
)

const (
	typeOpTagIdentity uint8 = iota
	typeOpTagRef
	typeOpTagUnion
	typeOpTagIntersect
	typeOpTagArray
)

const (
	inclusionMemberTagField uint8 = iota
	inclusionMemberTagMethod
	inclusionMemberTagRestType
)

const (
	symbolRefTagEmpty uint8 = iota
	symbolRefTagLocal
	symbolRefTagExternal
)

type serializedSymbolRefKey struct {
	pkg  model.PackageIdentifier
	name string
}

type symbolWriter struct {
	cp              *constantPool
	tp              *semtypes.TypePool
	compilerEnv     *context.CompilerEnvironment
	refMap          map[model.SymbolRef]int
	sigMap          map[model.FunctionSignatureRef]int
	sigRefs         []model.FunctionSignatureRef
	externalRefMap  map[serializedSymbolRefKey]int
	externalRefKeys []serializedSymbolRefKey
}

//funcusage:test-hook symbol serialization is exercised by roundtrip tests until package writing uses it
func Marshal(exported model.ExportedSymbolSpace, env *context.CompilerEnvironment) ([]byte, error) {
	sw := &symbolWriter{
		cp:          newConstantPool(),
		tp:          semtypes.NewTypePool(),
		compilerEnv: env,
	}
	return sw.serialize(exported)
}

// symbolAnnotations returns the annotation values stored for the symbol at the
// given ref. Annotations live on the compiler environment (keyed by ref) rather
// than on the symbol, so the serializer fetches them here to keep them written
// alongside their symbol.
func (sw *symbolWriter) symbolAnnotations(ref model.SymbolRef) values.AnnotationValues {
	return sw.compilerEnv.SymbolAnnotationValues(ref)
}

// recordFieldAnnotations returns the per-field annotation values stored for the
// record type at ref, so they are written alongside their symbol.
func (sw *symbolWriter) recordFieldAnnotations(ref model.SymbolRef) values.FieldAnnotationValues {
	return sw.compilerEnv.RecordFieldAnnotationValues(ref)
}

func (sw *symbolWriter) serialize(exported model.ExportedSymbolSpace) ([]byte, error) {
	mainBody := &bytes.Buffer{}
	if err := sw.writeSymbolSpaces(mainBody, exported.MainSpaces); err != nil {
		return nil, err
	}
	mainRefMap := sw.refMap

	annotationBody := &bytes.Buffer{}
	if err := sw.writeSymbolSpaces(annotationBody, exported.AnnotationSpaces); err != nil {
		return nil, err
	}

	// writeSymbolSpaces rebuilds sw.refMap per call. Mapping defaults and object
	// method tables belong to the main space, and writeObjectMethodTables resolves
	// owners against sw.refMap to decide whether a table owner is local, so the
	// main ref map must be active again before writing them.
	sw.refMap = mainRefMap
	tpEncoding, mappingDefaults, err := sw.encodeMappingDefaults()
	if err != nil {
		return nil, err
	}
	if err := writeMappingDefaults(mainBody, mappingDefaults); err != nil {
		return nil, err
	}
	if err := sw.writeObjectMethodTables(mainBody, tpEncoding); err != nil {
		return nil, err
	}

	buf := &bytes.Buffer{}
	if _, err := buf.Write([]byte(symMagic)); err != nil {
		return nil, fmt.Errorf("writing magic: %v", err)
	}
	tpBytes := tpEncoding.Bytes()
	if err := binary.Write(buf, binary.BigEndian, int64(len(tpBytes))); err != nil {
		return nil, err
	}
	if _, err := buf.Write(tpBytes); err != nil {
		return nil, fmt.Errorf("writing type pool: %v", err)
	}

	cpBytes, err := sw.cp.serialize()
	if err != nil {
		return nil, fmt.Errorf("writing constant pool: %v", err)
	}
	if _, err := buf.Write(cpBytes); err != nil {
		return nil, fmt.Errorf("writing constant pool: %v", err)
	}

	if err := sw.writeExternalSymbolRefPool(buf); err != nil {
		return nil, err
	}
	if _, err := buf.Write(mainBody.Bytes()); err != nil {
		return nil, fmt.Errorf("writing main symbol space: %v", err)
	}
	if _, err := buf.Write(annotationBody.Bytes()); err != nil {
		return nil, fmt.Errorf("writing annotation symbol space: %v", err)
	}

	return buf.Bytes(), nil
}

type serializedMappingDefaults struct {
	atomIndex int32
	encoded   []byte
}

// encodeMappingDefaults encodes the defaults of every mapping atom the type pool
// reaches and marshals the pool. A constant default puts the types of its value
// into the pool, which can reach further atoms, so encoding repeats until a
// marshalled pool reaches no atom left to encode.
func (sw *symbolWriter) encodeMappingDefaults() (semtypes.TypePoolEncoding, []serializedMappingDefaults, error) {
	snapshot := sw.compilerEnv.MappingDefaultsSnapshot()
	encoded := make(map[*semtypes.MappingAtomicType][]byte)
	for {
		tpEncoding := semtypes.MarshalTypePool(sw.tp, sw.compilerEnv.GetTypeEnv())
		pending := pendingMappingDefaults(tpEncoding, snapshot, encoded)
		if len(pending) == 0 {
			return tpEncoding, reachedMappingDefaults(tpEncoding, encoded), nil
		}
		for _, entry := range pending {
			buf := &bytes.Buffer{}
			if err := sw.writeFieldDefaults(buf, snapshot[entry.atom]); err != nil {
				return semtypes.TypePoolEncoding{}, nil, err
			}
			encoded[entry.atom] = buf.Bytes()
		}
	}
}

type pendingMappingDefault struct {
	atomIndex int32
	atom      *semtypes.MappingAtomicType
}

// pendingMappingDefaults returns the atoms reached by tpEncoding whose defaults
// are not encoded yet, ordered by atom index so the pool grows deterministically.
func pendingMappingDefaults(tpEncoding semtypes.TypePoolEncoding,
	snapshot map[*semtypes.MappingAtomicType][]model.FieldDefault,
	encoded map[*semtypes.MappingAtomicType][]byte,
) []pendingMappingDefault {
	var pending []pendingMappingDefault
	for atom, defaults := range snapshot {
		if len(defaults) == 0 {
			continue
		}
		if _, done := encoded[atom]; done {
			continue
		}
		index, ok := tpEncoding.MappingAtomicTypeIndex(atom)
		if !ok {
			continue
		}
		pending = append(pending, pendingMappingDefault{atomIndex: index, atom: atom})
	}
	sort.Slice(pending, func(i, j int) bool {
		return pending[i].atomIndex < pending[j].atomIndex
	})
	return pending
}

func reachedMappingDefaults(tpEncoding semtypes.TypePoolEncoding,
	encoded map[*semtypes.MappingAtomicType][]byte,
) []serializedMappingDefaults {
	entries := make([]serializedMappingDefaults, 0, len(encoded))
	for atom, body := range encoded {
		index, _ := tpEncoding.MappingAtomicTypeIndex(atom)
		entries = append(entries, serializedMappingDefaults{atomIndex: index, encoded: body})
	}
	sort.Slice(entries, func(i, j int) bool {
		return entries[i].atomIndex < entries[j].atomIndex
	})
	return entries
}

func writeMappingDefaults(buf *bytes.Buffer, entries []serializedMappingDefaults) error {
	if err := binary.Write(buf, binary.BigEndian, int64(len(entries))); err != nil {
		return err
	}
	for _, entry := range entries {
		if err := binary.Write(buf, binary.BigEndian, entry.atomIndex); err != nil {
			return err
		}
		if _, err := buf.Write(entry.encoded); err != nil {
			return fmt.Errorf("writing mapping defaults: %v", err)
		}
	}
	return nil
}

func (sw *symbolWriter) writeFieldDefaults(buf *bytes.Buffer, defaults []model.FieldDefault) error {
	if err := binary.Write(buf, binary.BigEndian, int64(len(defaults))); err != nil {
		return err
	}
	for _, fieldDefault := range defaults {
		if err := sw.writeStringCP(buf, fieldDefault.FieldName); err != nil {
			return err
		}
		if err := sw.writeSymbolRef(buf, fieldDefault.FnRef); err != nil {
			return err
		}
		if err := binary.Write(buf, binary.BigEndian, fieldDefault.IsConst); err != nil {
			return err
		}
		if !fieldDefault.IsConst {
			continue
		}
		// The constant codec keeps the shape of nil, scalars and readonly containers.
		if err := sw.writeAnnotationValue(buf, fieldDefault.Value); err != nil {
			return err
		}
	}
	return nil
}

type serializedObjectMethodTable struct {
	atomIndex int32
	table     model.MethodTable
}

func (sw *symbolWriter) writeObjectMethodTables(buf *bytes.Buffer, tpEncoding semtypes.TypePoolEncoding) error {
	var entries []serializedObjectMethodTable
	for atom, table := range sw.compilerEnv.ObjectMethodTableSnapshot() {
		index, ok := tpEncoding.MappingAtomicTypeIndex(atom)
		if !ok {
			if _, local := sw.refMap[table.Owner]; local {
				owner := sw.compilerEnv.GetSymbol(table.Owner)
				_, isObject := owner.(model.ObjectType)
				balCommon.Assert(func() bool { return !isObject || !owner.IsPublic() })
			}
			continue
		}
		entries = append(entries, serializedObjectMethodTable{atomIndex: index, table: table})
	}
	sort.Slice(entries, func(i, j int) bool {
		return entries[i].atomIndex < entries[j].atomIndex
	})
	if err := binary.Write(buf, binary.BigEndian, int64(len(entries))); err != nil {
		return err
	}
	for _, entry := range entries {
		if err := binary.Write(buf, binary.BigEndian, entry.atomIndex); err != nil {
			return err
		}
		if err := sw.writeSymbolRef(buf, entry.table.Owner); err != nil {
			return err
		}
		names := make([]string, 0, len(entry.table.Methods))
		for name := range entry.table.Methods {
			names = append(names, name)
		}
		sort.Strings(names)
		if err := binary.Write(buf, binary.BigEndian, int64(len(names))); err != nil {
			return err
		}
		for _, name := range names {
			if err := sw.writeStringCP(buf, name); err != nil {
				return err
			}
			if err := sw.writeSymbolRef(buf, entry.table.Methods[name]); err != nil {
				return err
			}
		}
	}
	return nil
}

func (sw *symbolWriter) writePackageIdentifier(buf *bytes.Buffer, pkg model.PackageIdentifier) error {
	if err := sw.writeStringCP(buf, pkg.Organization); err != nil {
		return err
	}
	if err := sw.writeStringCP(buf, pkg.Package); err != nil {
		return err
	}
	return sw.writeStringCP(buf, pkg.Version)
}

// symbolSpaceNilSentinel marks a nil space, distinguishing it from a non-nil
// but empty space (which still carries a package identifier).
const symbolSpaceNilSentinel = int64(-1)

func (sw *symbolWriter) writeSymbolSpaces(buf *bytes.Buffer, spaces []*model.SymbolSpace) error {
	spaces = compactSymbolSpaces(spaces)
	if len(spaces) == 0 {
		return binary.Write(buf, binary.BigEndian, symbolSpaceNilSentinel)
	}

	snapshots := make([][]model.SymbolRef, len(spaces))
	totalLen := 0
	for i, space := range spaces {
		for ref := range space.Symbols() {
			snapshots[i] = append(snapshots[i], ref)
		}
		totalLen += len(snapshots[i])
	}
	if err := binary.Write(buf, binary.BigEndian, int64(totalLen)); err != nil {
		return err
	}
	if err := sw.writePackageIdentifier(buf, spaces[0].Pkg); err != nil {
		return err
	}

	sw.refMap = make(map[model.SymbolRef]int, totalLen)
	sw.sigMap = make(map[model.FunctionSignatureRef]int)
	sw.sigRefs = nil
	nextIndex := 0
	for _, refs := range snapshots {
		for _, ref := range refs {
			sw.refMap[ref] = nextIndex
			sw.collectFunctionSignature(ref)
			nextIndex++
		}
	}
	if err := sw.writeFunctionSignatureTable(buf); err != nil {
		return err
	}

	for _, refs := range snapshots {
		for _, ref := range refs {
			sym := sw.compilerEnv.GetSymbol(ref)
			if err := sw.writeSymbol(buf, ref, sym); err != nil {
				return err
			}
		}
	}
	return nil
}

func (sw *symbolWriter) collectFunctionSignature(ref model.SymbolRef) {
	sigRef, ok := sw.compilerEnv.FunctionSignatureRef(ref)
	if !ok {
		return
	}
	sw.collectFunctionSignatureRef(sigRef)
}

func (sw *symbolWriter) collectFunctionSignatureRef(ref model.FunctionSignatureRef) {
	if _, exists := sw.sigMap[ref]; exists {
		return
	}
	sw.sigMap[ref] = len(sw.sigRefs)
	sw.sigRefs = append(sw.sigRefs, ref)
	if returnRef, ok := sw.compilerEnv.ReturnFunctionSignatureRef(ref); ok {
		sw.collectFunctionSignatureRef(returnRef)
	}
}

func (sw *symbolWriter) writeFunctionSignatureTable(buf *bytes.Buffer) error {
	if err := binary.Write(buf, binary.BigEndian, int64(len(sw.sigRefs))); err != nil {
		return err
	}
	for _, ref := range sw.sigRefs {
		if err := sw.writeUntypedFunctionSignature(buf, sw.compilerEnv.GetFunctionSignatureByRef(ref)); err != nil {
			return err
		}
		returnIndex := int64(-1)
		if returnRef, ok := sw.compilerEnv.ReturnFunctionSignatureRef(ref); ok {
			index, found := sw.sigMap[returnRef]
			if !found {
				return fmt.Errorf("return function signature reference not present in signature table: %v", returnRef)
			}
			returnIndex = int64(index)
		}
		if err := binary.Write(buf, binary.BigEndian, returnIndex); err != nil {
			return err
		}
	}
	return nil
}

func compactSymbolSpaces(spaces []*model.SymbolSpace) []*model.SymbolSpace {
	result := make([]*model.SymbolSpace, 0, len(spaces))
	for _, space := range spaces {
		if space != nil {
			result = append(result, space)
		}
	}
	return result
}

func (sw *symbolWriter) writeSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym model.Symbol) error {
	if op, ok := sym.(model.OpaqueSymbol); ok {
		if err := binary.Write(buf, binary.BigEndian, symTagOpaque); err != nil {
			return err
		}
		if err := binary.Write(buf, binary.BigEndian, int32(op.OpaqueID())); err != nil {
			return err
		}
		return sw.writeFunctionSignatureIndex(buf, ref)
	}
	switch s := sym.(type) {
	case *model.NetworkClassSymbol:
		return sw.writeClassSymbol(buf, symTagNetworkClass, s, sw.symbolAnnotations(ref))
	case model.ClassSymbol:
		return sw.writeClassSymbol(buf, symTagClass, s, sw.symbolAnnotations(ref))
	case *model.RecordSymbol:
		return sw.writeRecordSymbol(buf, s, sw.symbolAnnotations(ref), sw.recordFieldAnnotations(ref))
	case *model.ObjectTypeSymbol:
		return sw.writeObjectTypeSymbol(buf, s, sw.symbolAnnotations(ref))
	case *model.ErrorTypeSymbol:
		return sw.writeErrorTypeSymbol(buf, s, sw.symbolAnnotations(ref))
	case *model.TypeSymbol:
		return sw.writeTypeSymbol(buf, ref, s, sw.symbolAnnotations(ref))
	case *model.ConstantValueSymbol:
		return sw.writeConstantValueSymbol(buf, ref, s)
	case *model.VariableSymbol:
		return sw.writeValueSymbol(buf, ref, s)
	case *model.AnnotationSymbol:
		return sw.writeAnnotationSymbol(buf, s)
	case model.DependentlyTypedResourceMethodSymbol:
		return sw.writeDependentlyTypedResourceMethodSymbol(buf, ref, s)
	case model.ResourceMethodSymbol:
		return sw.writeResourceMethodSymbol(buf, ref, s)
	case model.DependentlyTypedFunctionSymbol:
		return sw.writeDependentlyTypedFunctionSymbol(buf, ref, s)
	case model.FunctionSymbol:
		return sw.writeFunctionSymbol(buf, ref, s)
	default:
		return fmt.Errorf("unsupported symbol type: %T", sym)
	}
}

func (sw *symbolWriter) writeSymbolBase(buf *bytes.Buffer, sym model.Symbol) error {
	return sw.writeSymbolBaseWithType(buf, sym, sym.Type(), sw.writeType)
}

func (sw *symbolWriter) writeObjectSymbolBase(buf *bytes.Buffer, sym model.Symbol) error {
	return sw.writeSymbolBaseWithType(buf, sym, sym.Type(), sw.writeObjectDefinitionType)
}

func (sw *symbolWriter) writeErrorSymbolBase(buf *bytes.Buffer, sym model.Symbol) error {
	return sw.writeSymbolBaseWithType(buf, sym, sym.Type(), sw.writeErrorDefinitionType)
}

func (sw *symbolWriter) writeSymbolBaseWithType(buf *bytes.Buffer, sym model.Symbol, ty semtypes.SemType, writeType func(*bytes.Buffer, semtypes.SemType) error) error {
	if err := sw.writeStringCP(buf, sym.Name()); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsPublic()); err != nil {
		return err
	}
	return writeType(buf, ty)
}

func (sw *symbolWriter) writeTypeSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym *model.TypeSymbol, annotations values.AnnotationValues) error {
	if err := binary.Write(buf, binary.BigEndian, symTagType); err != nil {
		return err
	}
	if err := sw.writeSymbolBase(buf, sym); err != nil {
		return err
	}
	if err := sw.writeAnnotationValues(buf, annotations); err != nil {
		return err
	}
	if err := sw.writeInclusionMembers(buf, nil); err != nil {
		return err
	}
	return sw.writeFunctionSignatureIndex(buf, ref)
}

func (sw *symbolWriter) writeRecordSymbol(
	buf *bytes.Buffer,
	sym *model.RecordSymbol,
	annotations values.AnnotationValues,
	fieldAnnotations values.FieldAnnotationValues,
) error {
	if err := binary.Write(buf, binary.BigEndian, symTagRecord); err != nil {
		return err
	}
	if err := sw.writeSymbolBase(buf, sym); err != nil {
		return err
	}
	if err := sw.writeAnnotationValues(buf, annotations); err != nil {
		return err
	}
	if err := sw.writeFieldAnnotationValues(buf, fieldAnnotations); err != nil {
		return err
	}
	return sw.writeInclusionMembers(buf, sym.Members())
}

func (sw *symbolWriter) writeObjectTypeSymbol(buf *bytes.Buffer, sym *model.ObjectTypeSymbol, annotations values.AnnotationValues) error {
	if err := binary.Write(buf, binary.BigEndian, symTagObjectType); err != nil {
		return err
	}
	if err := sw.writeObjectSymbolBase(buf, sym); err != nil {
		return err
	}
	if err := sw.writeAnnotationValues(buf, annotations); err != nil {
		return err
	}
	if err := sw.writeInclusionMembers(buf, sym.Members()); err != nil {
		return err
	}
	return sw.writeDistinctTypeIDs(buf, sym.DistinctTypeIDs())
}

func (sw *symbolWriter) writeErrorTypeSymbol(buf *bytes.Buffer, sym *model.ErrorTypeSymbol, annotations values.AnnotationValues) error {
	if err := binary.Write(buf, binary.BigEndian, symTagErrorType); err != nil {
		return err
	}
	if err := sw.writeErrorSymbolBase(buf, sym); err != nil {
		return err
	}
	if err := sw.writeAnnotationValues(buf, annotations); err != nil {
		return err
	}
	return sw.writeDistinctTypeIDs(buf, sym.DistinctTypeIDs())
}

func (sw *symbolWriter) writeDistinctTypeIDs(buf *bytes.Buffer, ids []int) error {
	if err := binary.Write(buf, binary.BigEndian, int64(len(ids))); err != nil {
		return err
	}
	for _, id := range ids {
		ref, ok := sw.compilerEnv.DistinctTypeSymbolRef(id)
		if !ok {
			return fmt.Errorf("missing symbol ref for distinct type id %d", id)
		}
		if err := sw.writeSymbolRef(buf, ref); err != nil {
			return err
		}
	}
	return nil
}

func (sw *symbolWriter) writeInclusionMembers(buf *bytes.Buffer, members []model.InclusionMember) error {
	if err := binary.Write(buf, binary.BigEndian, int64(len(members))); err != nil {
		return err
	}
	for _, m := range members {
		switch member := m.(type) {
		case *model.FieldDescriptor:
			if err := binary.Write(buf, binary.BigEndian, inclusionMemberTagField); err != nil {
				return err
			}
			if err := sw.writeStringCP(buf, member.MemberName()); err != nil {
				return err
			}
			if err := sw.writeType(buf, member.MemberType()); err != nil {
				return err
			}
			if err := binary.Write(buf, binary.BigEndian, member.IsPublic()); err != nil {
				return err
			}
			var flags uint8
			if member.IsReadonly() {
				flags |= 1
			}
			if member.IsOptional() {
				flags |= 2
			}
			if member.HasDefault() {
				flags |= 4
			}
			if member.IsFinal() {
				flags |= 8
			}
			if err := binary.Write(buf, binary.BigEndian, flags); err != nil {
				return err
			}
		case *model.MethodDescriptor:
			if err := binary.Write(buf, binary.BigEndian, inclusionMemberTagMethod); err != nil {
				return err
			}
			if err := sw.writeStringCP(buf, member.MemberName()); err != nil {
				return err
			}
			if err := sw.writeType(buf, member.MemberType()); err != nil {
				return err
			}

			if err := binary.Write(buf, binary.BigEndian, uint8(member.MemberKind())); err != nil {
				return err
			}
			if err := binary.Write(buf, binary.BigEndian, member.IsPublic()); err != nil {
				return err
			}
			if err := sw.writeSymbolRef(buf, member.MethodRef); err != nil {
				return err
			}
		case *model.RestTypeDescriptor:
			if err := binary.Write(buf, binary.BigEndian, inclusionMemberTagRestType); err != nil {
				return err
			}
			if err := sw.writeType(buf, member.MemberType()); err != nil {
				return err
			}
		default:
			return fmt.Errorf("unknown inclusion member type: %T", m)
		}
	}
	return nil
}

func (sw *symbolWriter) writeSymbolRef(buf *bytes.Buffer, ref model.SymbolRef) error {
	if ref.IsEmpty() {
		return binary.Write(buf, binary.BigEndian, symbolRefTagEmpty)
	}
	if idx, ok := sw.refMap[ref]; ok {
		if err := binary.Write(buf, binary.BigEndian, symbolRefTagLocal); err != nil {
			return err
		}
		return binary.Write(buf, binary.BigEndian, int32(idx))
	}
	idx := sw.externalSymbolRefIndex(ref)
	if err := binary.Write(buf, binary.BigEndian, symbolRefTagExternal); err != nil {
		return err
	}
	return binary.Write(buf, binary.BigEndian, int32(idx))
}

func (sw *symbolWriter) externalSymbolRefIndex(ref model.SymbolRef) int {
	key := serializedSymbolRefKey{
		pkg:  sw.compilerEnv.SymbolPackage(ref),
		name: sw.compilerEnv.SymbolName(ref),
	}
	if sw.externalRefMap == nil {
		sw.externalRefMap = make(map[serializedSymbolRefKey]int)
	}
	if idx, ok := sw.externalRefMap[key]; ok {
		return idx
	}
	idx := len(sw.externalRefKeys)
	sw.externalRefMap[key] = idx
	sw.externalRefKeys = append(sw.externalRefKeys, key)
	sw.cp.addString(key.pkg.Organization)
	sw.cp.addString(key.pkg.Package)
	sw.cp.addString(key.pkg.Version)
	sw.cp.addString(key.name)
	return idx
}

func (sw *symbolWriter) writeExternalSymbolRefPool(buf *bytes.Buffer) error {
	if err := binary.Write(buf, binary.BigEndian, int64(len(sw.externalRefKeys))); err != nil {
		return err
	}
	for _, key := range sw.externalRefKeys {
		if err := sw.writePackageIdentifier(buf, key.pkg); err != nil {
			return err
		}
		if err := sw.writeStringCP(buf, key.name); err != nil {
			return err
		}
	}
	return nil
}

func (sw *symbolWriter) writeClassSymbol(buf *bytes.Buffer, tag uint8, sym model.ClassSymbol, annotations values.AnnotationValues) error {
	if err := binary.Write(buf, binary.BigEndian, tag); err != nil {
		return err
	}
	if err := sw.writeObjectSymbolBase(buf, sym); err != nil {
		return err
	}
	if err := sw.writeAnnotationValues(buf, annotations); err != nil {
		return err
	}
	if err := sw.writeInclusionMembers(buf, sym.Members()); err != nil {
		return err
	}
	if err := sw.writeDistinctTypeIDs(buf, sym.DistinctTypeIDs()); err != nil {
		return err
	}
	if tag == symTagNetworkClass {
		refs := sym.(*model.NetworkClassSymbol).ResourceMethods()
		if err := binary.Write(buf, binary.BigEndian, int64(len(refs))); err != nil {
			return err
		}
		for _, ref := range refs {
			if err := sw.writeSymbolRef(buf, ref); err != nil {
				return err
			}
		}
	}
	return nil
}

func (sw *symbolWriter) writeValueSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym *model.VariableSymbol) error {
	if err := binary.Write(buf, binary.BigEndian, symTagValue); err != nil {
		return err
	}
	return sw.writeValueSymbolBody(buf, ref, sym)
}

func (sw *symbolWriter) writeValueSymbolBody(buf *bytes.Buffer, ref model.SymbolRef, sym *model.VariableSymbol) error {
	if err := sw.writeSymbolBase(buf, sym); err != nil {
		return err
	}

	if err := binary.Write(buf, binary.BigEndian, sym.Kind() == model.SymbolKindConstant); err != nil {
		return err
	}

	if err := binary.Write(buf, binary.BigEndian, sym.Kind() == model.SymbolKindParemeter); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsFinal()); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsConfigurable()); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsIsolated()); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsTopLevel()); err != nil {
		return err
	}
	return sw.writeFunctionSignatureIndex(buf, ref)
}

func (sw *symbolWriter) writeConstantValueSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym *model.ConstantValueSymbol) error {
	if err := binary.Write(buf, binary.BigEndian, symTagConstantValue); err != nil {
		return err
	}
	if err := sw.writeValueSymbolBody(buf, ref, &sym.VariableSymbol); err != nil {
		return err
	}
	return sw.writeAnnotationValue(buf, sym.ConstantValue())
}

func (sw *symbolWriter) writeAnnotationSymbol(buf *bytes.Buffer, sym *model.AnnotationSymbol) error {
	if err := binary.Write(buf, binary.BigEndian, symTagAnnotation); err != nil {
		return err
	}
	if err := sw.writeSymbolBase(buf, sym); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsConst()); err != nil {
		return err
	}
	keys := sym.AttachPointKeys()
	sort.Strings(keys)
	if err := binary.Write(buf, binary.BigEndian, int64(len(keys))); err != nil {
		return err
	}
	for _, key := range keys {
		if err := sw.writeStringCP(buf, key); err != nil {
			return err
		}
	}
	return nil
}

func (sw *symbolWriter) writeFunctionSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym model.FunctionSymbol) error {
	if err := binary.Write(buf, binary.BigEndian, symTagFunction); err != nil {
		return err
	}
	if err := sw.writeSymbolBase(buf, sym); err != nil {
		return err
	}
	return sw.writeFunctionSignatureBody(buf, ref, sym.TypedSignature())
}

func (sw *symbolWriter) writeFunctionSignatureBody(buf *bytes.Buffer, ref model.SymbolRef, sig model.TypedFunctionSignature) error {
	if err := binary.Write(buf, binary.BigEndian, int64(len(sig.ParamTypes))); err != nil {
		return err
	}
	for _, pt := range sig.ParamTypes {
		if err := sw.writeType(buf, pt); err != nil {
			return err
		}
	}
	if err := sw.writeType(buf, sig.ReturnType); err != nil {
		return err
	}

	if err := binary.Write(buf, binary.BigEndian, !semtypes.IsZero(sig.RestParamType)); err != nil {
		return err
	}
	if !semtypes.IsZero(sig.RestParamType) {
		if err := sw.writeType(buf, sig.RestParamType); err != nil {
			return err
		}
	}
	if err := binary.Write(buf, binary.BigEndian, uint8(sig.Flags)); err != nil {
		return err
	}
	return sw.writeFunctionSignatureIndex(buf, ref)
}

func (sw *symbolWriter) writeResourceMethodSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym model.ResourceMethodSymbol) error {
	if err := binary.Write(buf, binary.BigEndian, symTagResourceMethod); err != nil {
		return err
	}
	if err := sw.writeSymbolBase(buf, sym); err != nil {
		return err
	}
	if err := sw.writeStringCP(buf, sym.MethodName()); err != nil {
		return err
	}
	if err := sw.writeStringCP(buf, sym.CanonicalName()); err != nil {
		return err
	}
	if err := sw.writeType(buf, sym.PathListType()); err != nil {
		return err
	}
	return sw.writeFunctionSignatureBody(buf, ref, sym.TypedSignature())
}

func (sw *symbolWriter) writeDependentlyTypedResourceMethodSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym model.DependentlyTypedResourceMethodSymbol) error {
	if err := binary.Write(buf, binary.BigEndian, symTagDependentlyTypedResourceMethod); err != nil {
		return err
	}
	if err := sw.writeStringCP(buf, sym.Name()); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsPublic()); err != nil {
		return err
	}
	if err := sw.writeStringCP(buf, sym.MethodName()); err != nil {
		return err
	}
	if err := sw.writeStringCP(buf, sym.CanonicalName()); err != nil {
		return err
	}
	if err := sw.writeType(buf, sym.PathListType()); err != nil {
		return err
	}
	paramTypes := sym.ParamTypes()
	if err := binary.Write(buf, binary.BigEndian, int64(len(paramTypes))); err != nil {
		return err
	}
	for _, pt := range paramTypes {
		if err := sw.writeType(buf, pt); err != nil {
			return err
		}
	}
	if err := binary.Write(buf, binary.BigEndian, uint8(sym.FuncFlags())); err != nil {
		return err
	}
	if err := sw.writeFunctionSignatureIndex(buf, ref); err != nil {
		return err
	}
	return sw.writeTypeOp(buf, sym.ReturnType())
}

func (sw *symbolWriter) writeDependentlyTypedFunctionSymbol(buf *bytes.Buffer, ref model.SymbolRef, sym model.DependentlyTypedFunctionSymbol) error {
	if err := binary.Write(buf, binary.BigEndian, symTagDependentlyTypedFunction); err != nil {
		return err
	}
	if err := sw.writeStringCP(buf, sym.Name()); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, sym.IsPublic()); err != nil {
		return err
	}
	paramTypes := sym.ParamTypes()
	if err := binary.Write(buf, binary.BigEndian, int64(len(paramTypes))); err != nil {
		return err
	}
	for _, pt := range paramTypes {
		if err := sw.writeType(buf, pt); err != nil {
			return err
		}
	}
	if err := binary.Write(buf, binary.BigEndian, uint8(sym.FuncFlags())); err != nil {
		return err
	}
	if err := sw.writeFunctionSignatureIndex(buf, ref); err != nil {
		return err
	}
	return sw.writeTypeOp(buf, sym.ReturnType())
}

func (sw *symbolWriter) writeTypeOp(buf *bytes.Buffer, op model.TypeOp) error {
	switch o := op.(type) {
	case *model.IdentityTypeOp:
		if err := binary.Write(buf, binary.BigEndian, typeOpTagIdentity); err != nil {
			return err
		}
		return sw.writeType(buf, o.Type)
	case *model.RefTypeOp:
		if err := binary.Write(buf, binary.BigEndian, typeOpTagRef); err != nil {
			return err
		}
		return binary.Write(buf, binary.BigEndian, int64(o.Index))
	case *model.BinaryTypeOp:
		var tag uint8
		if o.Kind == model.TypeOpUnion {
			tag = typeOpTagUnion
		} else {
			tag = typeOpTagIntersect
		}
		if err := binary.Write(buf, binary.BigEndian, tag); err != nil {
			return err
		}
		if err := sw.writeTypeOp(buf, o.Lhs); err != nil {
			return err
		}
		return sw.writeTypeOp(buf, o.Rhs)
	case *model.ArrayTypeOp:
		if err := binary.Write(buf, binary.BigEndian, typeOpTagArray); err != nil {
			return err
		}
		if err := sw.writeTypeOp(buf, o.Element); err != nil {
			return err
		}
		if err := binary.Write(buf, binary.BigEndian, int64(o.Length)); err != nil {
			return err
		}
		return binary.Write(buf, binary.BigEndian, o.IsOpen)
	default:
		return fmt.Errorf("unsupported TypeOp: %T", op)
	}
}

func (sw *symbolWriter) writeFunctionSignatureIndex(buf *bytes.Buffer, ref model.SymbolRef) error {
	sigRef, ok := sw.compilerEnv.FunctionSignatureRef(ref)
	index := int64(-1)
	if ok {
		sigIndex, found := sw.sigMap[sigRef]
		if !found {
			return fmt.Errorf("function signature reference not present in signature table: %v", sigRef)
		}
		index = int64(sigIndex)
	}
	return binary.Write(buf, binary.BigEndian, index)
}

func (sw *symbolWriter) writeUntypedFunctionSignature(buf *bytes.Buffer, sig model.UntypedFunctionSignature) error {
	if err := binary.Write(buf, binary.BigEndian, sig.HasRest); err != nil {
		return err
	}
	if err := binary.Write(buf, binary.BigEndian, int64(len(sig.ParamNames))); err != nil {
		return err
	}
	for i, name := range sig.ParamNames {
		if err := sw.writeStringCP(buf, name); err != nil {
			return err
		}
		var flag model.ParamFlag
		if i < len(sig.ParamFlags) {
			flag = sig.ParamFlags[i]
		}
		if err := binary.Write(buf, binary.BigEndian, uint8(flag)); err != nil {
			return err
		}
		var dp *model.DefaultableParam
		if i < len(sig.Default) {
			dp = sig.Default[i]
		}
		if err := binary.Write(buf, binary.BigEndian, dp != nil); err != nil {
			return err
		}
		if dp != nil {
			if err := binary.Write(buf, binary.BigEndian, uint8(dp.Kind)); err != nil {
				return err
			}
			if dp.Kind != model.DefaultableParamKindInferredTypedesc {
				if err := sw.writeSymbolRef(buf, dp.Symbol); err != nil {
					return err
				}
			}
		}
		metadata := sig.IncludedRecordMetadata[i]
		if err := binary.Write(buf, binary.BigEndian, metadata != nil); err != nil {
			return err
		}
		if metadata == nil {
			continue
		}
		if err := binary.Write(buf, binary.BigEndian, metadata.IsOpen); err != nil {
			return err
		}
		nFields := len(metadata.RequiredFields) + len(metadata.NeverFields)
		if err := binary.Write(buf, binary.BigEndian, int64(nFields)); err != nil {
			return err
		}
		for _, name := range metadata.RequiredFields {
			if err := sw.writeStringCP(buf, name); err != nil {
				return err
			}
			if err := sw.writeType(buf, semtypes.Val); err != nil {
				return err
			}
		}
		for _, name := range metadata.NeverFields {
			if err := sw.writeStringCP(buf, name); err != nil {
				return err
			}
			if err := sw.writeType(buf, semtypes.Never); err != nil {
				return err
			}
		}
	}
	return nil
}

func (sw *symbolWriter) writeDefaultableParams(buf *bytes.Buffer, info *model.DefaultableParamInfo, paramCount int) error {
	var defaults []int
	for i := range paramCount {
		if _, ok := info.Get(i); ok {
			defaults = append(defaults, i)
		}
	}
	if err := binary.Write(buf, binary.BigEndian, int64(len(defaults))); err != nil {
		return err
	}
	for _, idx := range defaults {
		if err := binary.Write(buf, binary.BigEndian, int64(idx)); err != nil {
			return err
		}
		param, _ := info.Get(idx)
		if err := binary.Write(buf, binary.BigEndian, uint8(param.Kind)); err != nil {
			return err
		}
		if param.Kind == model.DefaultableParamKindInferredTypedesc {
			continue
		}
		if err := sw.writeSymbolRef(buf, param.Symbol); err != nil {
			return err
		}
	}
	return nil
}

func (sw *symbolWriter) writeIncludedRecordParams(buf *bytes.Buffer, info *model.IncludedRecordParamInfo, paramCount int) error {
	var included []int
	if info != nil {
		for i := range paramCount {
			if info.IsIncluded(i) {
				included = append(included, i)
			}
		}
	}
	if err := binary.Write(buf, binary.BigEndian, int64(len(included))); err != nil {
		return err
	}
	for _, idx := range included {
		if err := binary.Write(buf, binary.BigEndian, int64(idx)); err != nil {
			return err
		}
		fields := info.Fields(idx)
		if err := binary.Write(buf, binary.BigEndian, int64(len(fields))); err != nil {
			return err
		}
		for _, name := range fields {
			if err := sw.writeStringCP(buf, name); err != nil {
				return err
			}
		}
	}
	return nil
}

func (sw *symbolWriter) writeStringCP(buf *bytes.Buffer, s string) error {
	return binary.Write(buf, binary.BigEndian, sw.cp.addString(s))
}

func (sw *symbolWriter) writeType(buf *bytes.Buffer, ty semtypes.SemType) error {
	if semtypes.IsZero(ty) {
		return binary.Write(buf, binary.BigEndian, int32(-1))
	}
	return binary.Write(buf, binary.BigEndian, int32(sw.tp.Put(ty)))
}

func (sw *symbolWriter) writeObjectDefinitionType(buf *bytes.Buffer, ty semtypes.SemType) error {
	if semtypes.IsZero(ty) {
		return binary.Write(buf, binary.BigEndian, int32(-1))
	}
	return binary.Write(buf, binary.BigEndian, int32(sw.tp.PutObjectDefinition(ty)))
}

func (sw *symbolWriter) writeErrorDefinitionType(buf *bytes.Buffer, ty semtypes.SemType) error {
	if semtypes.IsZero(ty) {
		return binary.Write(buf, binary.BigEndian, int32(-1))
	}
	return binary.Write(buf, binary.BigEndian, int32(sw.tp.PutErrorDefinition(ty)))
}
