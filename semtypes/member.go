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

type Member struct {
	Name       string
	ValueType  SemType
	Kind       MemberKind
	Visibility string
	Immutable  bool
}

type memberTag interface {
	field() Field
}

type MemberKind uint8

const (
	MemberKindField MemberKind = iota
	MemberKindMethod
	MemberKindRemoteMethod
	MemberKindResourceMethod
)

func (k *MemberKind) field() Field {
	switch *k {
	case MemberKindField:
		return Field{name: "kind", typeOf: StringConst("field"), readonly: true, optional: false}
	case MemberKindMethod:
		return Field{name: "kind", typeOf: StringConst("method"), readonly: true, optional: false}
	case MemberKindRemoteMethod:
		return Field{name: "kind", typeOf: StringConst("remote-method"), readonly: true, optional: false}
	case MemberKindResourceMethod:
		return Field{name: "kind", typeOf: StringConst("resource-method"), readonly: true, optional: false}
	default:
		panic("invalid member kind")
	}
}

// toplevel field which matches methods, remote-methods and resource methods.
func allMethodField() Field {
	tys := []string{
		"method",
		"remote-method",
		"resource-method",
	}
	var ty = Never
	for _, each := range tys {
		ty = Union(ty, StringConst(each))
	}
	return Field{name: "kind", typeOf: ty, readonly: true, optional: false}
}

// VisibilityPublic is the visibility region of public members.
const VisibilityPublic = "public"

var visibilityAll = Field{name: "visibility", typeOf: String, readonly: true, optional: false}

func visibilityField(region string) Field {
	return Field{name: "visibility", typeOf: StringConst(region), readonly: true, optional: false}
}

// ObjectMemberKind returns the kind of the member as a subtype of "field"|"method"|"remote-method"|"resource-method"
func ObjectMemberKind(ctx Context, name, ty SemType) SemType {
	ty = objectWithoutEmptyPaths(ctx, ty)
	objectTy := convertObjectToMappingTy(ctx, ty)
	if IsZero(objectTy) {
		return SemType{}
	}
	memberMap := mappingMemberTypeInner(ctx, objectTy, name)
	return mappingMemberTypeInner(ctx, memberMap, StringConst("kind"))
}

// ObjectMemberVisibility returns the type of the member's visibility region string
func ObjectMemberVisibility(ctx Context, name, ty SemType) SemType {
	ty = objectWithoutEmptyPaths(ctx, ty)
	// Reading the member off the sole object atom is much cheaper than projecting the object type.
	if shape := SingleShape(name); shape.IsPresent() {
		if memberName, ok := shape.Get().Value.(string); ok {
			if atom, ok := ObjectPositiveAtom(ctx, ty); ok {
				return MappingMemberTypeInner(ctx, atom.FieldInnerVal(memberName), StringConst("visibility"))
			}
		}
	}
	objectTy := convertObjectToMappingTy(ctx, ty)
	if IsZero(objectTy) {
		return SemType{}
	}
	memberMap := mappingMemberTypeInner(ctx, objectTy, name)
	return mappingMemberTypeInner(ctx, memberMap, StringConst("visibility"))
}

// ObjectHasMember reports whether every object in ty has a member (field or method) named name. It is false when
// ty contains no object or is the top object type.
func ObjectHasMember(ctx Context, name string, ty SemType) bool {
	ty = objectWithoutEmptyPaths(ctx, ty)
	mappingTy := convertObjectToMappingTy(ctx, ty)
	if mappingTy.some() == 0 {
		return false
	}
	return bddEveryPositive(ctx, getComplexSubtypeData(mappingTy, btMapping).(bdd), conjunctionNil, conjunctionNil,
		func(cx Context, pos conjunctionHandle, _ conjunctionHandle) bool {
			// A path is an intersection, so one declaring positive atom suffices. Empty paths were dropped above, and
			// distinct atoms declare no members.
			for h := pos; h != conjunctionNil; h = cx.conjunctionNext(h) {
				if mappingAtomHasFieldByName(cx.MappingAtomType(cx.conjunctionAtom(h)), name) {
					return true
				}
			}
			return false
		})
}

// ObjectMemberType returns the type of the member
func ObjectMemberType(ctx Context, name, ty SemType) SemType {
	ty = objectWithoutEmptyPaths(ctx, ty)
	objectTy := convertObjectToMappingTy(ctx, ty)
	if IsZero(objectTy) {
		return SemType{}
	}
	memberMap := mappingMemberTypeInner(ctx, objectTy, name)
	return mappingMemberTypeInner(ctx, memberMap, StringConst("value"))
}

// ObjectMemberIsImmutable reports whether the member selected by name is an immutable cell in
// every alternative of the object type ty. Members of a readonly object are immutable cells.
func ObjectMemberIsImmutable(ctx Context, name string, ty SemType) bool {
	mappingTy := convertObjectToMappingTy(ctx, ty)
	if IsZero(mappingTy) {
		return false
	}
	alts := MappingAlternatives(ctx, mappingTy)
	if len(alts) == 0 {
		return false
	}
	for _, alt := range alts {
		atomic := alt.Atomic()
		if atomic == nil {
			return false
		}
		if CellMut(atomic.FieldCell(name)) != CellMutabilityNone {
			return false
		}
	}
	return true
}

// objectWithoutEmptyPaths returns the object part of ty without the BDD paths whose atoms make them empty, such as
// the A&C path of (A|B)&C when A and C disagree on a field type. Member projections read each path's positive atoms
// only, so an empty path would otherwise contribute an undeclared member.
func objectWithoutEmptyPaths(cx Context, ty SemType) SemType {
	objectTy := Intersect(ty, Object)
	if objectTy.some() == 0 {
		return objectTy
	}
	var paths []bddPath
	bddPaths(getComplexSubtypeData(objectTy, btObject).(bdd), &paths, bddPathFrom())
	if len(paths) < 2 {
		return objectTy
	}
	var kept bdd
	pruned := false
	for _, path := range paths {
		if IsEmpty(cx, createBasicSemType(btObject, path.bdd)) {
			pruned = true
			continue
		}
		if kept == nil {
			kept = path.bdd
		} else {
			kept = bddUnion(kept, path.bdd)
		}
	}
	if !pruned || kept == nil {
		return objectTy
	}
	return createBasicSemType(btObject, kept)
}

// convertObjectToMappingTy structurally reinterprets the object component as a mapping type.
func convertObjectToMappingTy(_ Context, ty SemType) SemType {
	objectTy := Intersect(ty, Object)
	bdd := subtypeDataAt(objectTy, btObject)
	if isNothingSubtype(bdd) {
		return SemType{}
	}
	return createBasicSemType(btMapping, bdd)
}

func convertMappingToObjectTy(_ Context, ty SemType) SemType {
	mappingTy := Intersect(ty, Mapping)
	bdd := subtypeDataAt(mappingTy, btMapping)
	if isNothingSubtype(bdd) {
		return SemType{}
	}
	return createBasicSemType(btObject, bdd)
}

// MethodValueType returns the type of `obj.name`, where obj has type objectTy and name may be a method of it.
// For each object type in objectTy, a field contributes its type unchanged and a method contributes the type of the
// function value bound to it, whose isolated bit is set only when both the object and the method are isolated.
func MethodValueType(cx Context, objectTy SemType, name string) SemType {
	objectTy = objectWithoutEmptyPaths(cx, objectTy)
	nameTy := StringConst(name)
	covered := Never
	result := Never
	for _, alt := range ObjectAlternatives(cx, objectTy) {
		covered = Union(covered, alt)
		result = Union(result, methodValueTypeOfAlternative(cx, alt, nameTy))
	}
	if !IsSubtype(cx, objectTy, covered) {
		// ObjectAlternatives leaves out the alternatives that have negative atoms.
		return methodValueTypeOfPaths(cx, objectTy, nameTy)
	}
	return result
}

// methodValueTypeOfPaths returns the union of methodValueTypeOfAlternative over the BDD paths of objectTy, which keep
// their negative atoms.
func methodValueTypeOfPaths(cx Context, objectTy, nameTy SemType) SemType {
	var paths []bddPath
	bddPaths(subtypeDataAt(objectTy, btObject).(bdd), &paths, bddPathFrom())
	result := Never
	for _, path := range paths {
		result = Union(result, methodValueTypeOfAlternative(cx, createBasicSemType(btObject, path.bdd), nameTy))
	}
	return result
}

func methodValueTypeOfAlternative(cx Context, objectTy, nameTy SemType) SemType {
	memberTy := ObjectMemberType(cx, nameTy, objectTy)
	kind := ObjectMemberKind(cx, nameTy, objectTy)
	if IsIsolatedObject(cx, objectTy) || IsEmpty(cx, Intersect(kind, StringConst("method"))) {
		return memberTy
	}
	return nonIsolatedFunctionType(cx, memberTy)
}

// nonIsolatedFunctionType returns ty with its function component widened to non-isolated functions of the same
// signatures: each positive function atom is widened and generic atoms are kept. When the function component has a
// negative atom, it is replaced by the non-isolated function type whose parameters and return type are those of the
// whole component.
func nonIsolatedFunctionType(cx Context, ty SemType) SemType {
	fnTy := Intersect(ty, Function)
	if fnTy.some() == 0 {
		return ty
	}
	env := cx.Env()
	result := Never
	valid := bddEveryPositive(cx, getComplexSubtypeData(fnTy, btFunction).(bdd), conjunctionNil, conjunctionNil,
		func(cx Context, pos conjunctionHandle, neg conjunctionHandle) bool {
			if neg != conjunctionNil || pos == conjunctionNil {
				return false
			}
			path := Function
			for ; pos != conjunctionNil; pos = cx.conjunctionNext(pos) {
				path = Intersect(path, nonIsolatedFunctionAtom(cx, env, cx.FunctionAtomType(cx.conjunctionAtom(pos))))
			}
			result = Union(result, path)
			return true
		})
	if !valid {
		params := FunctionParamListType(cx, fnTy)
		result = defineNonIsolatedFunction(env, params, FunctionReturnType(cx, fnTy, params), BooleanConst(false))
	}
	return Union(Diff(ty, Function), result)
}

func nonIsolatedFunctionAtom(cx Context, env Env, atomTy *functionAtomicType) SemType {
	if atomTy.IsGeneric {
		fd := NewFunctionDefinition()
		return fd.DefineGeneric(env, atomTy.ParamType, atomTy.RetType, newFunctionQualifiersFromSemType(atomTy.Qualifiers))
	}
	transactional := ListMemberTypeInnerVal(cx, atomTy.Qualifiers, IntConst(1))
	return defineNonIsolatedFunction(env, atomTy.ParamType, atomTy.RetType, transactional)
}

func defineNonIsolatedFunction(env Env, params, ret, transactional SemType) SemType {
	ld := NewListDefinition()
	qualifiers := newFunctionQualifiersFromSemType(ld.Define(env, []SemType{Boolean, transactional}))
	fd := NewFunctionDefinition()
	return fd.Define(env, params, ret, qualifiers)
}
