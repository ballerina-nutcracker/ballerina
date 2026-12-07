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
func acceptedType(cx semtypes.Context, p ast.BindingPatternNode) semtypes.SemType {
	switch p := p.(type) {
	case *ast.BLangCaptureBindingPattern:
		return semtypes.Val
	case *ast.BLangWildCardBindingPattern:
		return semtypes.Any
	case *ast.BLangListBindingPattern:
		members := make([]semtypes.SemType, len(p.Members))
		for i, member := range p.Members {
			members[i] = acceptedType(cx, member)
		}
		return listAcceptedType(cx, members, p.Rest != nil)
	case *ast.BLangMappingBindingPattern:
		fields := make([]semtypes.SemType, len(p.Fields))
		for i, field := range p.Fields {
			fields[i] = acceptedType(cx, field.Pattern)
		}
		md := semtypes.NewMappingDefinition()
		return md.Define(cx.Env(), common.MappingPatternFields(p, fields), semtypes.Val, semtypes.MappingMutability(semtypes.CellMutabilityUnlimited))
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
	atomic := semtypes.ToMappingAtomicType(cx, mapping)
	if atomic == nil {
		return semtypes.SemType{}, false
	}
	var fields []semtypes.Field
	for _, name := range names {
		// Readonly, so that the field's cell is the same as that of a field a closed record does not have, and the
		// rest is a subtype of the record type without the field
		fields = append(fields, semtypes.FieldFrom(name, semtypes.Never, true, true))
	}
	for _, name := range atomic.FieldNames() {
		if !slices.Contains(names, name) {
			ro := semtypes.CellMut(atomic.FieldCell(name)) == semtypes.CellMutabilityNone
			fields = append(fields, semtypes.FieldFrom(name, atomic.FieldInnerVal(name), ro, atomic.IsOptional(cx, name)))
		}
	}
	md := semtypes.NewMappingDefinition()
	return md.Define(cx.Env(), fields, atomic.Rest()), true
}

// bindDefinitionPattern binds the pattern of def, if it has one, against the type of its root variable.
func bindDefinitionPattern(t typeResolver, def *ast.BLangVariableDef) bool {
	return def.Pattern == nil || bindPattern(t, def.Pattern, t.symbolType(def.Var.Symbol()))
}

// bindPattern matches p against a value of type matched: it reports refutability, records
// each sub-pattern's matched type and sets each capture and rest variable's symbol type.
func bindPattern(t typeResolver, p ast.BindingPatternNode, matched semtypes.SemType) bool {
	cx := t.typeContext()
	switch p := p.(type) {
	case *ast.BLangCaptureBindingPattern:
		setPatternType(t, p, matched)
		if p.Var != nil {
			updateSymbolType(t, p.Var, matched)
		}
		return true
	case *ast.BLangWildCardBindingPattern:
		setPatternType(t, p, matched)
		if !semtypes.IsSubtype(cx, matched, semtypes.Any) {
			reportRefutablePattern(t, p, matched)
			return false
		}
		return true
	case *ast.BLangListBindingPattern:
		setPatternType(t, p, matched)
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
		if p.Rest != nil && p.Rest.Ref != nil {
			// The rest list is created with the list type of the variable it is assigned to
			setPatternType(t, p.Rest, semtypes.Intersect(p.Rest.Ref.Type(), semtypes.List))
		} else if p.Rest != nil {
			restTy, isAtomic := listRestType(cx, matched, len(p.Members))
			if !isAtomic {
				t.unimplemented("rest binding pattern on a non-atomic type is not supported", p.Rest.GetPosition())
				return false
			}
			setPatternType(t, p.Rest, restTy)
			updateSymbolType(t, p.Rest.Var, restTy)
		}
		if ok && !semtypes.IsSubtype(cx, matched, acceptedType(cx, p)) {
			// Each member's projection matches its sub-pattern, so the list matches the pattern
			t.internalError("binding pattern members accept their projections but not the matched list", p.GetPosition())
			return false
		}
		return ok
	case *ast.BLangMappingBindingPattern:
		setPatternType(t, p, matched)
		// A mapping with the pattern's fields; whether each field matches is checked by its sub-pattern. Each field
		// is checked on its own, as the subtype test against the shallow accepted type wrongly holds for some
		// records with a rest field, such as `record {| int a; anydata...; |}` against `{| a: Val, b: Val, Val... |}`
		if !hasRequiredFields(cx, matched, p) {
			if field := absentNonNilField(cx, matched, p); field != nil {
				t.unimplemented("binding nil to an absent optional field that cannot be nil is not supported", field.GetPosition())
				return false
			}
			reportRefutablePattern(t, p, matched)
			return false
		}
		ok := true
		for _, field := range p.Fields {
			fieldTy := semtypes.MappingMemberTypeInnerValProj(cx, matched, semtypes.StringConst(field.FieldName.GetValue()))
			setPatternType(t, field, fieldTy)
			ok = bindPattern(t, field.Pattern, fieldTy) && ok
		}
		if p.Rest != nil && p.Rest.Ref != nil {
			// The rest mapping is created with the mapping type of the variable it is assigned to
			setPatternType(t, p.Rest, semtypes.Intersect(p.Rest.Ref.Type(), semtypes.Mapping))
		} else if p.Rest != nil {
			restTy, isAtomic := mappingRestType(cx, matched, p.FieldNames())
			if !isAtomic {
				t.unimplemented("rest binding pattern on a non-atomic type is not supported", p.Rest.GetPosition())
				return false
			}
			setPatternType(t, p.Rest, restTy)
			updateSymbolType(t, p.Rest.Var, restTy)
		}
		// The matched type is not checked against the accepted type as a whole, for the same reason
		return ok
	default:
		t.internalError(fmt.Sprintf("unexpected binding pattern: %T", p), p.GetPosition())
		return false
	}
}

// hasRequiredFields reports whether every value of type matched is a mapping that has each field p names.
func hasRequiredFields(cx semtypes.Context, matched semtypes.SemType, p *ast.BLangMappingBindingPattern) bool {
	if semtypes.IsNever(matched) {
		// No value is matched, as in unreachable code
		return true
	}
	if !semtypes.IsSubtype(cx, matched, semtypes.Mapping) {
		return false
	}
	// Each alternative is checked on its own: an alternative that its negative atoms make empty, such as `map<string>`
	// in `R|map<string>` narrowed by `!is map<string>`, has no value but would make every field possibly absent
	for _, alt := range semtypes.MappingAlternatives(cx, matched) {
		part := semtypes.Intersect(matched, alt.Type())
		if semtypes.IsEmpty(cx, part) {
			continue
		}
		for _, field := range p.Fields {
			if semtypes.ContainsUndef(semtypes.MappingMemberTypeInner(cx, part, semtypes.StringConst(field.FieldName.GetValue()))) {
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
func absentNonNilField(cx semtypes.Context, matched semtypes.SemType, p *ast.BLangMappingBindingPattern) *ast.BLangFieldBindingPattern {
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
		if !semtypes.IsSubtype(cx, semtypes.Nil, acceptedType(cx, field.Pattern)) || !declaresField(cx, matched, alts, name) {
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

// impliedType returns the type implied by the variables of a destructuring pattern. When the type cannot be
// implied, it reports why and returns never.
func impliedType(t typeResolver, p ast.BindingPatternNode) semtypes.SemType {
	ty, failed := common.ImpliedType(t.typeContext(), p)
	switch failed := failed.(type) {
	case nil:
		return ty
	case *ast.BLangListBindingPattern:
		reportInvalidRest(t, failed.Rest, semtypes.List, "list")
	case *ast.BLangMappingBindingPattern:
		cx := t.typeContext()
		refTy := failed.Rest.Ref.Type()
		if atomic := semtypes.ToMappingAtomicType(cx, semtypes.Intersect(refTy, semtypes.Mapping)); atomic != nil {
			name := common.RestRequiredField(cx, failed, atomic)
			t.semanticError(fmt.Sprintf("invalid rest binding pattern variable type '%s': required field '%s' is bound by the pattern", semtypes.ToString(cx, refTy), name), failed.Rest.GetPosition())
		} else {
			reportInvalidRest(t, failed.Rest, semtypes.Mapping, "mapping")
		}
	default:
		t.internalError(fmt.Sprintf("unexpected binding pattern: %T", failed), failed.GetPosition())
	}
	return semtypes.Never
}

// reportInvalidRest reports why the type of the variable of rest implies no type: it has no part of type basic, or
// that part is not atomic.
func reportInvalidRest(t typeResolver, rest *ast.BLangRestBindingPattern, basic semtypes.SemType, basicName string) {
	cx := t.typeContext()
	if refTy := rest.Ref.Type(); semtypes.IsNever(semtypes.Intersect(refTy, basic)) {
		t.semanticError(fmt.Sprintf("invalid rest binding pattern variable type '%s': expected a %s type", semtypes.ToString(cx, refTy), basicName), rest.GetPosition())
	} else {
		t.unimplemented("rest binding pattern on a non-atomic type is not supported", rest.GetPosition())
	}
}

// resolveDestructuringAssignment resolves the right-hand side with the type implied by the pattern's variables as
// its expected type, records each sub-pattern's matched type, and ends the narrowing of each variable assigned.
// Whether the right-hand side has the implied type is checked by semantic analysis.
func resolveDestructuringAssignment(t typeResolver, chain *binding, s *ast.BLangDestructuringAssignment) (statementEffect, bool) {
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
	if rhsTy := s.Expr.Type(); semtypes.IsSubtype(t.typeContext(), rhsTy, implied) && !bindPattern(t, s.Pattern, rhsTy) {
		return statementEffect{}, false
	}
	effect := defaultStmtEffect(sequentialChain(t, rhsResult.effect))
	for _, ref := range refs {
		effect = unnarrowSymbolAt(t, effect.binding, ref.Symbol(), ref.GetPosition())
	}
	return effect, true
}

func reportRefutablePattern(t typeResolver, p ast.BindingPatternNode, matched semtypes.SemType) {
	t.semanticError(fmt.Sprintf("binding pattern may fail to match a value of type '%s'", semtypes.ToString(t.typeContext(), matched)), p.GetPosition())
}
