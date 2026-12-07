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
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// ImpliedType returns the type implied by the variables of p, the pattern of a destructuring assignment whose
// variable references are typed: a capture implies its variable's type, a wildcard any, a list pattern a closed
// tuple of its members' implied types, followed by the members of its rest variable's list type, a mapping pattern
// an open record of its fields' implied types. When some sub-pattern implies no type, ImpliedType returns it as
// failed: a rest whose variable's type has no list part, or a list part that is not atomic.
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
				return semtypes.SemType{}, p.Rest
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
		md := semtypes.NewMappingDefinition()
		// A field the pattern does not name is not assigned, so it may have any value
		return md.Define(cx.Env(), MappingPatternFields(p, fieldTypes), semtypes.Val), nil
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
