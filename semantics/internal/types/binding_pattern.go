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

	"github.com/ballerina-nutcracker/ballerina/ast"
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
		updateSymbolType(t, p.Var, matched)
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
		if p.Rest != nil {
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
	default:
		t.internalError(fmt.Sprintf("unexpected binding pattern: %T", p), p.GetPosition())
		return false
	}
}

func reportRefutablePattern(t typeResolver, p ast.BindingPatternNode, matched semtypes.SemType) {
	t.semanticError(fmt.Sprintf("binding pattern may fail to match a value of type '%s'", semtypes.ToString(t.typeContext(), matched)), p.GetPosition())
}
