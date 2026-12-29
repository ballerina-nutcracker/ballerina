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

package completion

import (
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/ls/core/compile"
	"github.com/ballerina-nutcracker/ballerina/ls/protocol"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

func expectedTypeCompatible(c *cursor, ty, expected semtypes.SemType) bool {
	return semtypes.IsSubtype(semtypes.ContextFrom(c.sm.Context().GetTypeEnv()), ty, expected)
}

func lexicalItems(c *cursor, extras []protocol.CompletionItem) []protocol.CompletionItem {
	set := newItemSet()
	typed := c.sm.Stage() >= compile.StageLocalTypeResolved
	var expectedType semtypes.SemType
	var hasExpectedType bool
	if typed {
		expectedType, hasExpectedType = expectedTypeAt(c)
	}
	compatible := make(map[string]bool)
	for _, item := range extras {
		set.add(item)
	}
	walkScope(c, func(ref model.SymbolRef) {
		kind := c.sm.Context().SymbolKind(ref)
		if !lexicalSymbolKind(kind) {
			return
		}
		name := c.sm.Context().SymbolName(ref)
		item := protocol.CompletionItem{
			Label:      name,
			Kind:       protocol.NewOptional(completionItemKind(kind)),
			InsertText: protocol.NewOptional(name),
		}
		if typed {
			if detail := symbolDetail(c, ref); detail != "" {
				item.Detail = protocol.NewOptional(detail)
			}
		}
		if set.add(item) && hasExpectedType && expectedTypeCompatible(c, symbolType(c, ref), expectedType) {
			compatible[name] = true
		}
	})
	if !hasExpectedType {
		return set.items()
	}
	items := set.itemsRanked(func(item protocol.CompletionItem) bool {
		return compatible[item.Label]
	})
	for index, item := range items {
		relevance := neutralRelevance
		if compatible[item.Label] {
			relevance = relevance.add(1)
		}
		item.SortText = protocol.NewOptional(relevance.sortText())
		items[index] = item
	}
	return items
}

func symbolType(c *cursor, ref model.SymbolRef) semtypes.SemType {
	ty := c.sm.Context().SymbolType(ref)
	if !semtypes.IsZero(ty) {
		return ty
	}
	location := c.sm.Context().SymbolLocation(ref)
	for _, node := range c.chain {
		variable, ok := node.(*ast.BLangVariable)
		if !ok || variable.Name == nil || !sameLocation(variable.Name.GetPosition(), location) {
			continue
		}
		return variable.GetAssociatedType()
	}
	return semtypes.SemType{}
}

func sameLocation(left, right ast.Location) bool {
	return left.FileIndex() == right.FileIndex() && left.StartOffset() == right.StartOffset() && left.EndOffset() == right.EndOffset()
}

func walkScope(c *cursor, visit func(model.SymbolRef)) {
	objectScopes := make(map[model.Scope]bool)
	for _, node := range c.chain {
		switch node := node.(type) {
		case *ast.BLangClassDefinition:
			objectScopes[node.Scope()] = true
		case *ast.BLangService:
			objectScopes[node.Scope()] = true
		}
	}
	seenSpaces := make(map[*model.SymbolSpace]bool)
	visitSpace := func(space *model.SymbolSpace, declarationOrdered bool) {
		if space == nil || seenSpaces[space] {
			return
		}
		seenSpaces[space] = true
		for ref := range space.Symbols() {
			name := c.sm.Context().SymbolName(ref)
			if name == "" || isGeneratedName(name) {
				continue
			}
			// Method symbols use qualified lookup keys and are not bare lexical names.
			if lexicalRef, ok := space.GetSymbol(name); !ok || lexicalRef != ref {
				continue
			}
			loc := c.sm.Context().SymbolLocation(ref)
			if (declarationOrdered && declaredAfterCursor(c, loc)) || declaresVariableAtCursor(c, loc) {
				continue
			}
			visit(ref)
		}
	}
	addScope := func(scope model.Scope) model.Scope {
		switch scope := scope.(type) {
		case *model.BlockScope:
			if !objectScopes[scope] {
				visitSpace(scope.Main, true)
				// Method bodies alias self from the object scope; Symbols only iterates owned symbols.
				if self, ok := scope.Main.GetSymbol("self"); ok && self.SpaceIndex != scope.Main.SpaceIndex() {
					visit(self)
				}
			}
			return scope.Parent
		case *model.ModuleScope:
			visitSpace(scope.Main, false)
			return nil
		case *model.PackageScope:
			for _, space := range scope.MainSpaces {
				visitSpace(space, false)
			}
			if scope.Virtual != nil {
				visitSpace(scope.Virtual.Main, false)
			}
		}
		return nil
	}
	scope := nearestScope(c.chain)
	if scope == nil {
		scope = c.sm.PackageNode().Scope
	}
	for scope != nil {
		scope = addScope(scope)
	}
	if pkgScope := c.sm.PackageNode().Scope; pkgScope != nil {
		addScope(pkgScope)
	}
}

func declaredAfterCursor(c *cursor, loc ast.Location) bool {
	return locationHasUsableOffsets(loc) && loc.StartOffset() > c.req.Offset
}

// A variable is not in scope in its own declaration, including its initializer. A foreach variable is not in
// scope in the foreach collection.
func declaresVariableAtCursor(c *cursor, loc ast.Location) bool {
	for _, node := range c.chain {
		var variable *ast.BLangVariable
		switch node := node.(type) {
		case *ast.BLangVariable:
			variable = node
		case *ast.BLangForeach:
			if node.VariableDef != nil && node.Collection != nil && locationContains(node.Collection.GetPosition(), c.req.Offset) {
				variable = node.VariableDef.Var
			}
		}
		if variable != nil && variable.Name != nil && sameLocation(variable.Name.GetPosition(), loc) {
			return true
		}
	}
	return false
}

func lexicalSymbolKind(kind model.SymbolKind) bool {
	return kind == model.SymbolKindVariable || kind == model.SymbolKindParemeter ||
		kind == model.SymbolKindConstant || kind == model.SymbolKindFunction || kind == model.SymbolKindType
}

func symbolDetail(c *cursor, ref model.SymbolRef) string {
	ty := c.sm.Context().SymbolType(ref)
	if semtypes.IsZero(ty) || c.sm.HasUndefinedType(ref) {
		return ""
	}
	return semtypes.ToString(semtypes.ContextFrom(c.sm.Context().GetTypeEnv()), ty)
}
