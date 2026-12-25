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

package types

import (
	"fmt"
	"slices"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// acceptedType returns A(p): the type of exactly the values p matches. Structure members are
// CellMutabilityUnlimited cells. Capture and rest accept Val, wildcard accepts Any.
func acceptedType(t typeResolver, p ast.BindingPatternNode) semtypes.SemType {
	cx := t.typeContext()
	switch p := p.(type) {
	case *ast.BLangCaptureBindingPattern:
		return semtypes.Val
	case *ast.BLangWildCardBindingPattern:
		return semtypes.Any
	case *ast.BLangListBindingPattern:
		members := make([]semtypes.SemType, len(p.Members))
		for i, member := range p.Members {
			members[i] = acceptedType(t, member)
		}
		return listAcceptedType(cx, members, p.Rest != nil)
	case *ast.BLangMappingBindingPattern:
		fields := make([]semtypes.SemType, len(p.Fields))
		for i, field := range p.Fields {
			fields[i] = acceptedType(t, field.Pattern)
		}
		return mappingAcceptedType(cx, p.FieldNames(), fields)
	case *ast.BLangErrorBindingPattern:
		fields := make([]semtypes.SemType, len(p.Fields))
		for i, field := range p.Fields {
			fields[i] = acceptedType(t, field.BindingPattern)
		}
		// The type reference is read through t, as a candidate trial does not write it to the AST
		errorTy := semtypes.ErrorWithDetail(mappingAcceptedType(cx, p.FieldNames(), fields))
		if p.TypeRef != nil {
			errorTy = semtypes.Intersect(errorTy, t.typeData(p.TypeRef).Type)
		}
		return errorTy
	default:
		// Unreachable: bindPattern reports any other pattern as an internal error before it computes accepted types
		return semtypes.Never
	}
}

// listAcceptedType returns the list type with the given member types, followed by any number of members when
// hasRest is true.
func listAcceptedType(cx semtypes.Context, members []semtypes.SemType, hasRest bool) semtypes.SemType {
	rest := semtypes.Never
	if hasRest {
		rest = semtypes.Val
	}
	ld := semtypes.NewListDefinition()
	return ld.Define(cx.Env(), members, semtypes.ListRest(rest), semtypes.ListMutability(semtypes.CellMutabilityUnlimited))
}

// mappingAcceptedType returns the mapping type with the given required fields and any other fields.
func mappingAcceptedType(cx semtypes.Context, names []string, fields []semtypes.SemType) semtypes.SemType {
	md := semtypes.NewMappingDefinition()
	return md.Define(cx.Env(), common.MappingPatternFields(names, fields), semtypes.Val, semtypes.MappingMutability(semtypes.CellMutabilityUnlimited))
}

// listRestType returns the type of the list of the members of a list of type t from index n on; ok is false
// when the list part of t is not atomic.
func listRestType(cx semtypes.Context, t semtypes.SemType, n int) (semtypes.SemType, bool) {
	list := semtypes.Intersect(t, semtypes.List)
	if semtypes.IsNever(list) {
		// No value is matched, as in unreachable code
		return semtypes.Never, true
	}
	atomic := semtypes.ToListAtomicType(cx.Env(), list)
	if atomic == nil {
		return semtypes.SemType{}, false
	}
	var members []semtypes.SemType
	for i := n; i < atomic.FixedLength(); i++ {
		members = append(members, atomic.MemberAtInnerVal(i))
	}
	ld := semtypes.NewListDefinition()
	return ld.Define(cx.Env(), members, semtypes.ListRest(atomic.Rest())), true
}

// mappingRestType returns the type of the mapping of the fields of a mapping of type t whose names are not in
// names; ok is false when the mapping part of t is not atomic.
func mappingRestType(cx semtypes.Context, t semtypes.SemType, names []string) (semtypes.SemType, bool) {
	mapping := semtypes.Intersect(t, semtypes.Mapping)
	if semtypes.IsNever(mapping) {
		// No value is matched, as in unreachable code
		return semtypes.Never, true
	}
	return mappingRestTypeOf(cx, semtypes.ToMappingAtomicType(cx, mapping), names, true)
}

// errorDetailRestType returns the type of the mapping of the fields of detail, the readonly detail of an error,
// whose names are not in names; ok is false when detail is not atomic. The mapping is new, so its fields are not
// readonly.
func errorDetailRestType(cx semtypes.Context, detail semtypes.SemType, names []string) (semtypes.SemType, bool) {
	if semtypes.IsNever(detail) {
		// No value is matched, as in unreachable code
		return semtypes.Never, true
	}
	// The detail is the intersection of the detail record's atom with readonly, so it has no single atom
	alternatives := semtypes.MappingAlternatives(cx, detail)
	if len(alternatives) != 1 || alternatives[0].HasNegativeAtoms() {
		return semtypes.SemType{}, false
	}
	return mappingRestTypeOf(cx, alternatives[0].Atomic(), names, false)
}

// mappingRestTypeOf returns the type of the mapping of the fields of a mapping of atomic type atomic whose names are
// not in names; ok is false when atomic is nil. A field of the result is readonly only when keepReadonly is true
// and the field is readonly in atomic.
func mappingRestTypeOf(cx semtypes.Context, atomic *semtypes.MappingAtomicType, names []string, keepReadonly bool) (semtypes.SemType, bool) {
	if atomic == nil {
		return semtypes.SemType{}, false
	}
	var fields []semtypes.Field
	for i, name := range names {
		if slices.Contains(names[:i], name) {
			// A pattern may name a field more than once
			continue
		}
		// Readonly, so that the field's cell is the same as that of a field a closed record does not have, and the
		// rest is a subtype of the record type without the field
		fields = append(fields, semtypes.FieldFrom(name, semtypes.Never, true, true))
	}
	for _, name := range atomic.FieldNames() {
		if !slices.Contains(names, name) {
			ro := keepReadonly && semtypes.CellMut(atomic.FieldCell(name)) == semtypes.CellMutabilityNone
			fields = append(fields, semtypes.FieldFrom(name, atomic.FieldInnerVal(name), ro, atomic.IsOptional(cx, name)))
		}
	}
	md := semtypes.NewMappingDefinition()
	return md.Define(cx.Env(), fields, atomic.Rest()), true
}

// bindDefinitionPattern binds the pattern of def, if it has one, against the type of its root variable.
func bindDefinitionPattern(t typeResolver, def *ast.BLangVariableDef) bool {
	return def.Pattern == nil || bindRootPattern(t, def.Pattern, t.symbolType(def.Var.Symbol()))
}

// bindRootPattern resolves the error type references of p, the pattern of a declaration, then binds p against a
// value of type matched.
func bindRootPattern(t typeResolver, p ast.BindingPatternNode, matched semtypes.SemType) bool {
	return resolveErrorTypeRefs(t, p) && bindPattern(t, p, matched)
}

// bindPattern matches p against a value of type matched: it reports refutability, records
// each sub-pattern's matched type and sets each capture and rest variable's symbol type. The error type references
// in p are already resolved.
func bindPattern(t typeResolver, p ast.BindingPatternNode, matched semtypes.SemType) bool {
	cx := t.typeContext()
	switch p := p.(type) {
	case *ast.BLangCaptureBindingPattern:
		t.setPatternType(p, matched)
		if p.Var != nil {
			updateSymbolType(t, p.Var, matched)
		}
		return true
	case *ast.BLangWildCardBindingPattern:
		t.setPatternType(p, matched)
		if !semtypes.IsSubtype(cx, matched, semtypes.Any) {
			reportRefutablePattern(t, p, matched)
			return false
		}
		return true
	case *ast.BLangListBindingPattern:
		t.setPatternType(p, matched)
		// A list of the pattern's length (at least that length with a rest); whether each member matches is checked
		// by its sub-pattern
		shallow := make([]semtypes.SemType, len(p.Members))
		for i := range shallow {
			shallow[i] = semtypes.Val
		}
		if !semtypes.IsSubtype(cx, matched, listAcceptedType(cx, shallow, p.Rest != nil)) {
			reportRefutablePattern(t, p, matched)
			return false
		}
		ok := true
		for i, member := range p.Members {
			ok = bindPattern(t, member, semtypes.ListProj(cx, matched, semtypes.IntConst(int64(i)))) && ok
		}
		if p.Rest != nil && !bindRest(t, p.Rest, semtypes.List, func() (semtypes.SemType, bool) {
			return listRestType(cx, matched, len(p.Members))
		}) {
			return false
		}
		if ok && !semtypes.IsSubtype(cx, matched, acceptedType(t, p)) {
			// Each member's projection matches its sub-pattern, so the list matches the pattern
			t.internalError("binding pattern members accept their projections but not the matched list", p.GetPosition())
			return false
		}
		return ok
	case *ast.BLangMappingBindingPattern:
		t.setPatternType(p, matched)
		// A mapping with the pattern's fields; whether each field matches is checked by its sub-pattern. Each field
		// is checked on its own, as the subtype test against the shallow accepted type wrongly holds for some
		// records with a rest field, such as `record {| int a; anydata...; |}` against `{| a: Val, b: Val, Val... |}`
		if !semtypes.IsSubtype(cx, matched, semtypes.Mapping) || !hasRequiredFields(cx, matched, p.FieldNames()) {
			if field := absentNonNilField(t, matched, p); field != nil {
				t.unimplemented("binding nil to an absent optional field that cannot be nil is not supported", field.GetPosition())
				return false
			}
			reportRefutablePattern(t, p, matched)
			return false
		}
		ok := true
		for _, field := range p.Fields {
			fieldTy := semtypes.MappingMemberTypeInnerValProj(cx, matched, semtypes.StringConst(field.FieldName.GetValue()))
			t.setPatternType(field, fieldTy)
			ok = bindPattern(t, field.Pattern, fieldTy) && ok
		}
		if p.Rest != nil && !bindRest(t, p.Rest, semtypes.Mapping, func() (semtypes.SemType, bool) {
			return mappingRestType(cx, matched, p.FieldNames())
		}) {
			return false
		}
		// The matched type is not checked against the accepted type as a whole, for the same reason
		return ok
	case *ast.BLangErrorBindingPattern:
		t.setPatternType(p, matched)
		errorTy := semtypes.Error
		if p.TypeRef != nil {
			errorTy = t.typeData(p.TypeRef).Type
		}
		// An error of the type reference with the pattern's detail fields; the detail fields are checked one by one,
		// as for a mapping pattern
		if !semtypes.IsSubtype(cx, matched, errorTy) {
			reportRefutablePattern(t, p, matched)
			return false
		}
		detail := errorDetailType(t, p, matched)
		if !hasRequiredFields(cx, detail, p.FieldNames()) {
			reportRefutablePattern(t, p, matched)
			return false
		}
		ok := true
		for _, part := range common.ErrorPatternParts(p) {
			ok = bindPattern(t, part.Pattern, part.Type) && ok
		}
		for _, field := range p.Fields {
			fieldTy := semtypes.MappingMemberTypeInnerValProj(cx, detail, semtypes.StringConst(field.ArgName.GetValue()))
			t.setPatternType(field, fieldTy)
			ok = bindPattern(t, field.BindingPattern, fieldTy) && ok
		}
		if p.Rest != nil && !bindRest(t, p.Rest, semtypes.Mapping, func() (semtypes.SemType, bool) {
			return errorDetailRestType(cx, detail, p.FieldNames())
		}) {
			return false
		}
		return ok
	default:
		t.internalError(fmt.Sprintf("unexpected binding pattern: %T", p), p.GetPosition())
		return false
	}
}

// bindRest binds rest, the rest of a list, mapping or error pattern, whose new list or mapping, of basic type basic,
// has the type restType returns, or, in a destructuring assignment, the basic part of the type of the variable it
// is assigned to. restType's ok is false when the type is not atomic, which is not supported.
func bindRest(t typeResolver, rest *ast.BLangRestBindingPattern, basic semtypes.SemType, restType func() (semtypes.SemType, bool)) bool {
	if rest.Ref != nil {
		t.setPatternType(rest, semtypes.Intersect(t.nodeType(rest.Ref), basic))
		return true
	}
	restTy, isAtomic := restType()
	if !isAtomic {
		t.unimplemented("rest binding pattern on a non-atomic type is not supported", rest.GetPosition())
		return false
	}
	t.setPatternType(rest, restTy)
	updateSymbolType(t, rest.Var, restTy)
	return true
}

// hasRequiredFields reports whether every value of type mapping, a mapping type, has each field of names.
func hasRequiredFields(cx semtypes.Context, mapping semtypes.SemType, names []string) bool {
	if semtypes.IsNever(mapping) {
		// No value is matched, as in unreachable code
		return true
	}
	// Each alternative is checked on its own: an alternative that its negative atoms make empty, such as `map<string>`
	// in `R|map<string>` narrowed by `!is map<string>`, has no value but would make every field possibly absent
	for _, alt := range semtypes.MappingAlternatives(cx, mapping) {
		part := semtypes.Intersect(mapping, alt.Type())
		if semtypes.IsEmpty(cx, part) {
			continue
		}
		for _, name := range names {
			if semtypes.ContainsUndef(semtypes.MappingMemberTypeInner(cx, part, semtypes.StringConst(name))) {
				return false
			}
		}
	}
	return true
}

// absentNonNilField returns a field of p that every mapping type in matched declares, that may be absent, whose
// type does not contain nil and whose binding pattern can match nil, or nil if there is none. The specification
// matches such an optional field, when absent, with nil; a binding pattern that cannot match nil makes it refutable. A field that is not declared, such as a member of `map<T>`, is left to the refutability check.
// It also returns nil when another field that may be absent makes p refutable, including an optional field whose
// type contains nil, so that refutability is reported whatever the order of the fields.
func absentNonNilField(t typeResolver, matched semtypes.SemType, p *ast.BLangMappingBindingPattern) *ast.BLangFieldBindingPattern {
	cx := t.typeContext()
	if !semtypes.IsSubtype(cx, matched, semtypes.Mapping) {
		return nil
	}
	alts := semtypes.MappingAlternatives(cx, matched)
	var found *ast.BLangFieldBindingPattern
	for _, field := range p.Fields {
		name := field.FieldName.GetValue()
		// The field is read from the non-empty alternatives only, as in hasRequiredFields: an empty alternative,
		// such as `map<string?>` in `(R|map<string?>) & record {| int n; anydata...; |}`, would add its nil
		fieldTy := semtypes.Never
		for _, alt := range alts {
			if part := semtypes.Intersect(matched, alt.Type()); !semtypes.IsEmpty(cx, part) {
				fieldTy = semtypes.Union(fieldTy, semtypes.MappingMemberTypeInner(cx, part, semtypes.StringConst(name)))
			}
		}
		valueTy := semtypes.Diff(fieldTy, semtypes.Undef)
		if !semtypes.ContainsUndef(fieldTy) {
			continue
		}
		if semtypes.IsSubtype(cx, semtypes.Nil, valueTy) {
			// The refutability check rejects every field that may be absent, so it reports this one
			return nil
		}
		if !semtypes.IsSubtype(cx, semtypes.Nil, acceptedType(t, field.Pattern)) || !declaresField(cx, matched, alts, name) {
			return nil
		}
		if found == nil {
			found = field
		}
	}
	return found
}

// declaresField reports whether every non-empty alternative of matched declares the field name.
func declaresField(cx semtypes.Context, matched semtypes.SemType, alts []semtypes.MappingAlternative, name string) bool {
	for _, alt := range alts {
		if semtypes.IsEmpty(cx, semtypes.Intersect(matched, alt.Type())) {
			continue
		}
		declared := false
		if atomic := alt.Atomic(); atomic != nil {
			for _, n := range atomic.FieldNames() {
				declared = declared || n == name
			}
		}
		if !declared {
			return false
		}
	}
	return true
}

// errorDetailType returns the type of the detail of an error of type matched, an error type, which p matches.
func errorDetailType(t typeResolver, p *ast.BLangErrorBindingPattern, matched semtypes.SemType) semtypes.SemType {
	if semtypes.IsNever(matched) {
		// No value is matched, as in unreachable code
		return semtypes.Never
	}
	detail, ok := semtypes.ErrorDetailType(t.typeContext(), matched)
	if !ok {
		t.internalError("error type has no detail type", p.GetPosition())
		return semtypes.Never
	}
	return detail
}

// resolveErrorTypeRefs resolves the type references of the error patterns in p, which must be error types.
func resolveErrorTypeRefs(t typeResolver, p ast.BindingPatternNode) bool {
	for _, typeRef := range ast.BindingPatternTypeRefs(p) {
		ty, _, ok := resolveBType(t, nil, typeRef)
		if !ok {
			return false
		}
		if !semtypes.IsSubtype(t.typeContext(), ty, semtypes.Error) {
			t.semanticError("error type reference must be a subtype of error", typeRef.GetPosition())
			return false
		}
	}
	return true
}

// impliedType returns the type implied by the variables of a destructuring pattern. When the type cannot be
// implied, it reports why and returns never.
func impliedType(t typeResolver, p ast.BindingPatternNode) semtypes.SemType {
	ty, failed := common.ImpliedType(t.typeContext(), p)
	switch failed := failed.(type) {
	case nil:
		return ty
	case *ast.BLangListBindingPattern:
		reportInvalidRest(t, failed.Rest, semtypes.List, "list")
	case *ast.BLangErrorBindingPattern:
		if !reportErrorPatternPart(t, failed) {
			reportInvalidMappingRest(t, failed.Rest, failed.FieldNames())
		}
	case *ast.BLangMappingBindingPattern:
		reportInvalidMappingRest(t, failed.Rest, failed.FieldNames())
	default:
		t.internalError(fmt.Sprintf("unexpected binding pattern: %T", failed), failed.GetPosition())
	}
	return semtypes.Never
}

// reportInvalidMappingRest reports why the type of the variable of rest, the rest of a mapping or error pattern with
// field names names, implies no type: its mapping part requires a field the pattern names, or reportInvalidRest's
// reasons.
func reportInvalidMappingRest(t typeResolver, rest *ast.BLangRestBindingPattern, names []string) {
	cx := t.typeContext()
	refTy := t.nodeType(rest.Ref)
	if atomic := semtypes.ToMappingAtomicType(cx, semtypes.Intersect(refTy, semtypes.Mapping)); atomic != nil {
		name := common.RestRequiredField(cx, names, atomic)
		t.semanticError(fmt.Sprintf("invalid rest binding pattern variable type '%s': required field '%s' is bound by the pattern", semtypes.ToString(cx, refTy), name), rest.GetPosition())
	} else {
		reportInvalidRest(t, rest, semtypes.Mapping, "mapping")
	}
}

// reportErrorPatternPart reports the message or cause pattern of p whose implied type does not contain the type of
// the value it matches: the type of a variable it assigns, or a wildcard or error pattern for the cause, which may
// be nil. It returns false when there is none, so the rest of p implies no type.
func reportErrorPatternPart(t typeResolver, p *ast.BLangErrorBindingPattern) bool {
	cx := t.typeContext()
	for _, part := range common.ErrorPatternParts(p) {
		partTy, _ := common.ImpliedType(cx, part.Pattern)
		if semtypes.IsSubtype(cx, part.Type, partTy) {
			continue
		}
		if capture, ok := part.Pattern.(*ast.BLangCaptureBindingPattern); ok {
			t.semanticError(common.FormatIncompatibleTypeMessage(cx, t.nodeType(capture.Ref), part.Type), capture.GetPosition())
		} else {
			reportRefutablePattern(t, part.Pattern, part.Type)
		}
		return true
	}
	return false
}

// reportInvalidRest reports why the type of the variable of rest implies no type: it has no part of type basic, or
// that part is not atomic.
func reportInvalidRest(t typeResolver, rest *ast.BLangRestBindingPattern, basic semtypes.SemType, basicName string) {
	cx := t.typeContext()
	if refTy := t.nodeType(rest.Ref); semtypes.IsNever(semtypes.Intersect(refTy, basic)) {
		t.semanticError(fmt.Sprintf("invalid rest binding pattern variable type '%s': expected a %s type", semtypes.ToString(cx, refTy), basicName), rest.GetPosition())
	} else {
		t.unimplemented("rest binding pattern on a non-atomic type is not supported", rest.GetPosition())
	}
}

// resolveDestructuringAssignment resolves the right-hand side with the type implied by the pattern's variables as
// its expected type, records each sub-pattern's matched type, and ends the narrowing of each variable assigned.
// Whether the right-hand side has the implied type is checked by semantic analysis.
func resolveDestructuringAssignment(t typeResolver, chain *binding, s *ast.BLangDestructuringAssignment) (statementEffect, bool) {
	if !resolveErrorTypeRefs(t, s.Pattern) {
		return statementEffect{}, false
	}
	refs := ast.BindingPatternRefs(s.Pattern)
	for _, ref := range refs {
		// The variable's own type, not its narrowed type, is what may be assigned to it
		if _, ok := resolveActionOrExpression(t, nil, ref, semtypes.SemType{}); !ok {
			return statementEffect{}, false
		}
	}
	implied := impliedType(t, s.Pattern)
	if semtypes.IsNever(implied) {
		return statementEffect{}, false
	}
	rhsResult, ok := resolveActionOrExpression(t, chain, s.Expr, implied)
	if !ok {
		return statementEffect{}, false
	}
	if rhsTy := t.nodeType(s.Expr); semtypes.IsSubtype(t.typeContext(), rhsTy, implied) && !bindPattern(t, s.Pattern, rhsTy) {
		return statementEffect{}, false
	}
	effect := defaultStmtEffect(sequentialChain(t, rhsResult.effect))
	for _, ref := range refs {
		effect = unnarrowSymbolAt(t, effect.binding, t.nodeSymbol(ref), ref.GetPosition())
	}
	return effect, true
}

func reportRefutablePattern(t typeResolver, p ast.BindingPatternNode, matched semtypes.SemType) {
	t.semanticError(fmt.Sprintf("binding pattern may fail to match a value of type '%s'", semtypes.ToString(t.typeContext(), matched)), p.GetPosition())
}
