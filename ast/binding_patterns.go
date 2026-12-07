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

package ast

import "github.com/ballerina-nutcracker/ballerina/semtypes"

func (*bLangBindingPatternBase) isBindingPattern() {}

// SetType sets the type of the value the pattern is matched against.
func (b *bLangBindingPatternBase) SetType(ty semtypes.SemType) {
	b.Ty = ty
}

type (
	// bLangBindingPatternBase is embedded by every binding pattern. Its type is the type of the value the pattern
	// is matched against.
	bLangBindingPatternBase struct {
		bLangNodeBase
		nodeWithTypeBase
	}

	// BLangCaptureBindingPattern binds the matched value to a new variable Var in a declaration, or assigns it to
	// the existing variable Ref in a destructuring assignment. Exactly one of Var and Ref is non-nil.
	BLangCaptureBindingPattern struct {
		bLangBindingPatternBase
		Var *BLangVariable
		Ref *BLangVarRef
	}

	// BLangListBindingPattern matches a list whose members match Members in order.
	BLangListBindingPattern struct {
		bLangBindingPatternBase
		Members []BindingPatternNode
		Rest    *BLangRestBindingPattern
	}

	// BLangMappingBindingPattern matches a mapping that has each field of Fields, whose value matches the field's
	// pattern.
	BLangMappingBindingPattern struct {
		bLangBindingPatternBase
		Fields []*BLangFieldBindingPattern
		Rest   *BLangRestBindingPattern
	}

	// BLangFieldBindingPattern matches the value of field FieldName of a mapping against Pattern. The varname form
	// `{x}` is FieldName x with Pattern a capture of x.
	BLangFieldBindingPattern struct {
		bLangBindingPatternBase
		FieldName BLangIdentifier
		Pattern   BindingPatternNode
	}

	// BLangErrorBindingPattern matches an error whose message matches Message, whose cause matches Cause, if
	// present, and whose detail has each field of Fields, whose value matches the field's pattern. With TypeRef the
	// error must also belong to that type. Message is a wildcard when the pattern has no message, so it is never nil.
	BLangErrorBindingPattern struct {
		bLangBindingPatternBase
		TypeRef *BLangUserDefinedType
		Message BindingPatternNode
		Cause   BindingPatternNode
		Fields  []*BLangNamedArgBindingPattern
		Rest    *BLangRestBindingPattern
	}

	// BLangNamedArgBindingPattern matches the value of detail field ArgName of an error against BindingPattern.
	BLangNamedArgBindingPattern struct {
		bLangBindingPatternBase
		ArgName        *BLangIdentifier
		BindingPattern BindingPatternNode
	}

	// BLangRestBindingPattern binds the members (or fields) its enclosing pattern does not match to a new
	// variable Var in a declaration, or assigns them to the existing variable Ref in a destructuring assignment.
	// Exactly one of Var and Ref is non-nil.
	BLangRestBindingPattern struct {
		bLangBindingPatternBase
		Var *BLangVariable
		Ref *BLangVarRef
	}

	BLangWildCardBindingPattern struct {
		bLangBindingPatternBase
	}
)

func (*BLangWildCardBindingPattern) isWildCardBindingPattern() {}

// FieldNames returns the name of each field of p, in source order. A name may repeat.
func (p *BLangMappingBindingPattern) FieldNames() []string {
	names := make([]string, len(p.Fields))
	for i, field := range p.Fields {
		names[i] = field.FieldName.GetValue()
	}
	return names
}

// FieldNames returns the name of each detail field of p, in source order. A name may repeat.
func (p *BLangErrorBindingPattern) FieldNames() []string {
	names := make([]string, len(p.Fields))
	for i, field := range p.Fields {
		names[i] = field.ArgName.GetValue()
	}
	return names
}

// BindingPatternVariables returns the variables p declares, in source order.
func BindingPatternVariables(p BindingPatternNode) []*BLangVariable {
	var vars []*BLangVariable
	visitPattern(p, func(p BindingPatternNode) {
		if v := patternVar(p); v != nil {
			vars = append(vars, v)
		}
	})
	return vars
}

// BindingPatternRefs returns the variable references p assigns, in source order.
func BindingPatternRefs(p BindingPatternNode) []*BLangVarRef {
	var refs []*BLangVarRef
	visitPattern(p, func(p BindingPatternNode) {
		if ref := patternRef(p); ref != nil {
			refs = append(refs, ref)
		}
	})
	return refs
}

// BindingPatternTypeRefs returns the error type references of the error patterns in p, in source order.
func BindingPatternTypeRefs(p BindingPatternNode) []*BLangUserDefinedType {
	var typeRefs []*BLangUserDefinedType
	visitPattern(p, func(p BindingPatternNode) {
		if p, ok := p.(*BLangErrorBindingPattern); ok && p.TypeRef != nil {
			typeRefs = append(typeRefs, p.TypeRef)
		}
	})
	return typeRefs
}

// Variables returns Var, the `$bp$N` root when d has a pattern, followed by the variables of Pattern.
func (d *BLangVariableDef) Variables() []*BLangVariable {
	if d.Pattern == nil {
		return []*BLangVariable{d.Var}
	}
	return append([]*BLangVariable{d.Var}, BindingPatternVariables(d.Pattern)...)
}

// visitPattern calls visit on p and each pattern nested in it, in source order.
func visitPattern(p BindingPatternNode, visit func(BindingPatternNode)) {
	visit(p)
	switch p := p.(type) {
	case *BLangListBindingPattern:
		for _, member := range p.Members {
			visitPattern(member, visit)
		}
		visitRest(p.Rest, visit)
	case *BLangMappingBindingPattern:
		for _, field := range p.Fields {
			visitPattern(field.Pattern, visit)
		}
		visitRest(p.Rest, visit)
	case *BLangErrorBindingPattern:
		visitPattern(p.Message, visit)
		if p.Cause != nil {
			visitPattern(p.Cause, visit)
		}
		for _, field := range p.Fields {
			visitPattern(field.BindingPattern, visit)
		}
		visitRest(p.Rest, visit)
	}
}

func visitRest(rest *BLangRestBindingPattern, visit func(BindingPatternNode)) {
	if rest != nil {
		visit(rest)
	}
}

func patternVar(p BindingPatternNode) *BLangVariable {
	switch p := p.(type) {
	case *BLangCaptureBindingPattern:
		return p.Var
	case *BLangRestBindingPattern:
		return p.Var
	}
	return nil
}

func patternRef(p BindingPatternNode) *BLangVarRef {
	switch p := p.(type) {
	case *BLangCaptureBindingPattern:
		return p.Ref
	case *BLangRestBindingPattern:
		return p.Ref
	}
	return nil
}

var (
	_ BindingPatternNode = &BLangCaptureBindingPattern{}
	_ BindingPatternNode = &BLangListBindingPattern{}
	_ BindingPatternNode = &BLangMappingBindingPattern{}
	_ BindingPatternNode = &BLangWildCardBindingPattern{}
	_ BindingPatternNode = &BLangErrorBindingPattern{}
	_ BindingPatternNode = &BLangRestBindingPattern{}
)

var (
	_ BLangNode = &BLangCaptureBindingPattern{}
	_ BLangNode = &BLangListBindingPattern{}
	_ BLangNode = &BLangMappingBindingPattern{}
	_ BLangNode = &BLangFieldBindingPattern{}
	_ BLangNode = &BLangErrorBindingPattern{}
	_ BLangNode = &BLangNamedArgBindingPattern{}
	_ BLangNode = &BLangRestBindingPattern{}
	_ BLangNode = &BLangWildCardBindingPattern{}
)

func (*BLangWildCardBindingPattern) actionOrExpression() {}
func (*BLangWildCardBindingPattern) expressionNode()     {}
func (*BLangWildCardBindingPattern) isLExpr()            {}
