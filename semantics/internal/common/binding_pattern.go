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

package common

import (
	"slices"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// ImpliedType returns the type implied by the variables of p, the pattern of a destructuring assignment whose
// variable references are typed: a capture implies its variable's type, a wildcard any, a list pattern a closed
// tuple of its members' implied types, followed by the members of its rest variable's list type, a mapping pattern
// a record of its fields' implied types, with the other fields and the rest of its rest variable's mapping type, or
// any other fields without a rest, and an error pattern an error of its type reference whose detail is a record
// of its fields' implied types and any other fields. When some sub-pattern implies no type, ImpliedType returns it
// as failed: a list or mapping pattern whose rest variable's type has no list or mapping part, or one that is not
// atomic, or a mapping part that requires a field the pattern names, and an error pattern whose message or cause
// does not imply a supertype of the message's or cause's type.
func ImpliedType(cx semtypes.Context, p ast.BindingPatternNode) (ty semtypes.SemType, failed ast.BindingPatternNode) {
	switch p := p.(type) {
	case *ast.BLangCaptureBindingPattern:
		return p.Ref.Type(), nil
	case *ast.BLangWildCardBindingPattern:
		return semtypes.Any, nil
	case *ast.BLangListBindingPattern:
		members := make([]semtypes.SemType, len(p.Members))
		for i, member := range p.Members {
			if members[i], failed = ImpliedType(cx, member); failed != nil {
				return semtypes.SemType{}, failed
			}
		}
		rest := semtypes.Never
		if p.Rest != nil {
			atomic := semtypes.ToListAtomicType(cx.Env(), semtypes.Intersect(p.Rest.Ref.Type(), semtypes.List))
			if atomic == nil {
				return semtypes.SemType{}, p
			}
			for i := range atomic.FixedLength() {
				members = append(members, atomic.MemberAtInnerVal(i))
			}
			rest = atomic.Rest()
		}
		ld := semtypes.NewListDefinition()
		return ld.Define(cx.Env(), members, semtypes.ListRest(rest)), nil
	case *ast.BLangMappingBindingPattern:
		fieldTypes := make([]semtypes.SemType, len(p.Fields))
		for i, field := range p.Fields {
			if fieldTypes[i], failed = ImpliedType(cx, field.Pattern); failed != nil {
				return semtypes.SemType{}, failed
			}
		}
		fields := MappingPatternFields(MappingPatternFieldNames(p), fieldTypes)
		// Without a rest, a field the pattern does not name is not assigned, so it may have any value
		rest := semtypes.Val
		if p.Rest != nil {
			atomic := semtypes.ToMappingAtomicType(cx, semtypes.Intersect(p.Rest.Ref.Type(), semtypes.Mapping))
			if atomic == nil || RestRequiredField(cx, p, atomic) != "" {
				return semtypes.SemType{}, p
			}
			names := p.FieldNames()
			for _, name := range atomic.FieldNames() {
				if !slices.Contains(names, name) {
					fields = append(fields, semtypes.FieldFrom(name, atomic.FieldInnerVal(name), false, atomic.IsOptional(cx, name)))
				}
			}
			rest = atomic.Rest()
		}
		md := semtypes.NewMappingDefinition()
		return md.Define(cx.Env(), fields, rest), nil
	case *ast.BLangErrorBindingPattern:
		for _, part := range ErrorPatternParts(p) {
			partTy, failed := ImpliedType(cx, part.Pattern)
			if failed != nil {
				return semtypes.SemType{}, failed
			}
			if !semtypes.IsSubtype(cx, part.Type, partTy) {
				return semtypes.SemType{}, p
			}
		}
		fieldTypes := make([]semtypes.SemType, len(p.Fields))
		for i, field := range p.Fields {
			if fieldTypes[i], failed = ImpliedType(cx, field.BindingPattern); failed != nil {
				return semtypes.SemType{}, failed
			}
		}
		md := semtypes.NewMappingDefinition()
		// A detail field the pattern does not name is not assigned, so it may have any value
		return ErrorPatternType(p, md.Define(cx.Env(), MappingPatternFields(ErrorPatternFieldNames(p), fieldTypes), semtypes.Val)), nil
	default:
		return semtypes.SemType{}, p
	}
}

// MappingPatternFields returns the required fields with the given names and types, the fields of a mapping
// pattern or the detail fields of an error pattern. A field named more than once has the intersection of its
// types, since the value of the field matches each of its patterns.
func MappingPatternFields(fieldNames []string, fieldTypes []semtypes.SemType) []semtypes.Field {
	var names []string
	types := make(map[string]semtypes.SemType, len(fieldNames))
	for i, name := range fieldNames {
		if ty, ok := types[name]; ok {
			types[name] = semtypes.Intersect(ty, fieldTypes[i])
			continue
		}
		names = append(names, name)
		types[name] = fieldTypes[i]
	}
	fields := make([]semtypes.Field, len(names))
	for i, name := range names {
		fields[i] = semtypes.FieldFrom(name, types[name], false, false)
	}
	return fields
}

// MappingPatternFieldNames returns the name of each field of p, in source order.
func MappingPatternFieldNames(p *ast.BLangMappingBindingPattern) []string {
	names := make([]string, len(p.Fields))
	for i, field := range p.Fields {
		names[i] = field.FieldName.GetValue()
	}
	return names
}

// ErrorPatternFieldNames returns the name of each detail field of p, in source order.
func ErrorPatternFieldNames(p *ast.BLangErrorBindingPattern) []string {
	names := make([]string, len(p.Fields))
	for i, field := range p.Fields {
		names[i] = field.ArgName.GetValue()
	}
	return names
}

// ErrorPatternType returns the type of the errors of p's type reference, or of any error without one, whose detail
// has type detail.
func ErrorPatternType(p *ast.BLangErrorBindingPattern, detail semtypes.SemType) semtypes.SemType {
	ty := semtypes.ErrorWithDetail(detail)
	if p.TypeRef != nil {
		ty = semtypes.Intersect(ty, p.TypeRef.Type())
	}
	return ty
}

// ErrorPatternPart is the message or cause pattern of an error pattern, with the type of the value it matches.
type ErrorPatternPart struct {
	Pattern ast.BindingPatternNode
	Type    semtypes.SemType
}

// ErrorPatternParts returns the message pattern of p, matched against a string, and its cause pattern, if any,
// matched against an error or nil.
func ErrorPatternParts(p *ast.BLangErrorBindingPattern) []ErrorPatternPart {
	parts := []ErrorPatternPart{{p.Message, semtypes.String}}
	if p.Cause != nil {
		parts = append(parts, ErrorPatternPart{p.Cause, semtypes.Union(semtypes.Error, semtypes.Nil)})
	}
	return parts
}

// RestRequiredField returns a field that restTy, the mapping type of the rest variable of p, requires and p names,
// or "" if there is none. The rest mapping never has a field the pattern names.
func RestRequiredField(cx semtypes.Context, p *ast.BLangMappingBindingPattern, restTy *semtypes.MappingAtomicType) string {
	for _, name := range p.FieldNames() {
		if !restTy.IsOptional(cx, name) {
			return name
		}
	}
	return ""
}
