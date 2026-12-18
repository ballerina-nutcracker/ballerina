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

import (
	"slices"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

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

	BLangErrorBindingPattern struct {
		bLangBindingPatternBase
		ErrorTypeReference         *BLangUserDefinedType
		ErrorMessageBindingPattern *BLangErrorMessageBindingPattern
		ErrorCauseBindingPattern   *BLangErrorCauseBindingPattern
		ErrorFieldBindingPatterns  *BLangErrorFieldBindingPatterns
	}

	BLangErrorMessageBindingPattern struct {
		bLangBindingPatternBase
		SimpleBindingPattern *BLangSimpleBindingPattern
	}
	BLangErrorCauseBindingPattern struct {
		bLangBindingPatternBase
		SimpleBindingPattern *BLangSimpleBindingPattern
		ErrorBindingPattern  *BLangErrorBindingPattern
	}

	BLangErrorFieldBindingPatterns struct {
		bLangBindingPatternBase
		NamedArgBindingPatterns []BLangNamedArgBindingPattern
		RestBindingPattern      *BLangRestBindingPattern
	}
	BLangSimpleBindingPattern struct {
		bLangBindingPatternBase
		CaptureBindingPattern  *BLangCaptureBindingPattern
		WildCardBindingPattern *BLangWildCardBindingPattern
	}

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

// FieldNames returns the names of the fields of p, each once, in source order.
func (p *BLangMappingBindingPattern) FieldNames() []string {
	var names []string
	for _, field := range p.Fields {
		if name := field.FieldName.GetValue(); !slices.Contains(names, name) {
			names = append(names, name)
		}
	}
	return names
}

// BindingPatternVariables returns the variables p declares, in source order.
func BindingPatternVariables(p BindingPatternNode) []*BLangVariable {
	var collector patternVariableCollector
	Walk(&collector, p.(BLangNode))
	return collector.vars
}

// BindingPatternRefs returns the variable references p assigns, in source order.
func BindingPatternRefs(p BindingPatternNode) []*BLangVarRef {
	var collector patternVariableCollector
	Walk(&collector, p.(BLangNode))
	return collector.refs
}

// Variables returns the variables d declares: Var, followed by the variables of Pattern, if any, in source order.
func (d *BLangVariableDef) Variables() []*BLangVariable {
	if d.Pattern == nil {
		return []*BLangVariable{d.Var}
	}
	return append([]*BLangVariable{d.Var}, BindingPatternVariables(d.Pattern)...)
}

type patternVariableCollector struct {
	vars []*BLangVariable
	refs []*BLangVarRef
}

func (c *patternVariableCollector) Visit(node BLangNode) Visitor {
	switch node := node.(type) {
	case *BLangCaptureBindingPattern:
		c.add(node.Var, node.Ref)
		return nil
	case *BLangRestBindingPattern:
		c.add(node.Var, node.Ref)
		return nil
	}
	return c
}

func (c *patternVariableCollector) add(v *BLangVariable, ref *BLangVarRef) {
	if v != nil {
		c.vars = append(c.vars, v)
	} else {
		c.refs = append(c.refs, ref)
	}
}

func (c *patternVariableCollector) VisitTypeData(*TypeData) Visitor { return c }

var (
	_ BindingPatternNode = &BLangCaptureBindingPattern{}
	_ BindingPatternNode = &BLangListBindingPattern{}
	_ BindingPatternNode = &BLangMappingBindingPattern{}
	_ BindingPatternNode = &BLangWildCardBindingPattern{}
	_ BindingPatternNode = &BLangErrorMessageBindingPattern{}
	_ BindingPatternNode = &BLangRestBindingPattern{}
)

var (
	_ BLangNode = &BLangCaptureBindingPattern{}
	_ BLangNode = &BLangListBindingPattern{}
	_ BLangNode = &BLangMappingBindingPattern{}
	_ BLangNode = &BLangFieldBindingPattern{}
	_ BLangNode = &BLangErrorBindingPattern{}
	_ BLangNode = &BLangErrorMessageBindingPattern{}
	_ BLangNode = &BLangErrorCauseBindingPattern{}
	_ BLangNode = &BLangErrorFieldBindingPatterns{}
	_ BLangNode = &BLangSimpleBindingPattern{}
	_ BLangNode = &BLangNamedArgBindingPattern{}
	_ BLangNode = &BLangRestBindingPattern{}
	_ BLangNode = &BLangWildCardBindingPattern{}
)

func (b *BLangErrorBindingPattern) GetErrorTypeReference() *BLangUserDefinedType {
	return b.ErrorTypeReference
}

func (b *BLangErrorBindingPattern) GetErrorMessageBindingPatternNode() *BLangErrorMessageBindingPattern {
	return b.ErrorMessageBindingPattern
}

func (b *BLangErrorBindingPattern) GetErrorCauseBindingPatternNode() *BLangErrorCauseBindingPattern {
	return b.ErrorCauseBindingPattern
}

func (b *BLangErrorBindingPattern) GetErrorFieldBindingPatternsNode() *BLangErrorFieldBindingPatterns {
	return b.ErrorFieldBindingPatterns
}

func (b *BLangErrorMessageBindingPattern) GetSimpleBindingPattern() *BLangSimpleBindingPattern {
	return b.SimpleBindingPattern
}

func (b *BLangErrorCauseBindingPattern) GetSimpleBindingPattern() *BLangSimpleBindingPattern {
	return b.SimpleBindingPattern
}

func (b *BLangErrorCauseBindingPattern) GetErrorBindingPatternNode() *BLangErrorBindingPattern {
	return b.ErrorBindingPattern
}

func (b *BLangSimpleBindingPattern) GetCaptureBindingPattern() *BLangCaptureBindingPattern {
	return b.CaptureBindingPattern
}

func (b *BLangSimpleBindingPattern) GetWildCardBindingPattern() *BLangWildCardBindingPattern {
	return b.WildCardBindingPattern
}

func (b *BLangErrorFieldBindingPatterns) GetNamedArgBindingPatterns() []BLangNamedArgBindingPattern {
	return b.NamedArgBindingPatterns
}

func (b *BLangErrorFieldBindingPatterns) GetRestBindingPattern() *BLangRestBindingPattern {
	return b.RestBindingPattern
}

func (b *BLangNamedArgBindingPattern) GetIdentifier() *BLangIdentifier {
	return b.ArgName
}

func (b *BLangNamedArgBindingPattern) GetBindingPattern() BindingPatternNode {
	return b.BindingPattern
}

func (*BLangWildCardBindingPattern) actionOrExpression() {}
func (*BLangWildCardBindingPattern) expressionNode()     {}
func (*BLangWildCardBindingPattern) isLExpr()            {}
