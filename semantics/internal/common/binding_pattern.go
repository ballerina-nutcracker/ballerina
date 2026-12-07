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
// any other fields without a rest. When some sub-pattern implies no type, ImpliedType returns it as failed: a list
// or mapping pattern whose rest variable's type has no list or mapping part, or one that is not atomic, or a
// mapping part that requires a field the pattern names.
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
		fields := MappingPatternFields(p, fieldTypes)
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
	default:
		return semtypes.SemType{}, p
	}
}

// MappingPatternFields returns the required fields named by the fields of p, with the given types. A field named
// more than once has the intersection of its types, since the value of the field matches each of its patterns.
func MappingPatternFields(p *ast.BLangMappingBindingPattern, fieldTypes []semtypes.SemType) []semtypes.Field {
	var names []string
	types := make(map[string]semtypes.SemType, len(p.Fields))
	for i, field := range p.Fields {
		name := field.FieldName.GetValue()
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
