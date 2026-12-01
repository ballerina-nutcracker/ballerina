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
)

var qualifiedExpressionHandler = handler{
	// The handler reads only the AST and imported module projections.
	syntaxOnly: true,
	name:       "qualified-expression",
	match:      matchQualifiedExpression,
	build:      buildQualifiedExpression,
}

func matchQualifiedExpression(c *cursor) (any, bool) {
	inFunction := false
	for i, node := range c.chain {
		switch node := node.(type) {
		case *ast.BLangBlockFunctionBody:
			inFunction = true
		case *ast.BLangBadStmt:
			if !inFunction {
				return nil, false
			}
			switch c.chain[i-1].(type) {
			case *ast.BLangBlockFunctionBody, *ast.BLangBlockStmt:
				return recoveredQualifiedStatementAlias(c, node)
			}
		}
	}
	return nil, false
}

func buildQualifiedExpression(c *cursor, match any) []protocol.CompletionItem {
	projection, ok := qualifiedExpressionProjection(c, match.(string))
	if !ok {
		return emptyItems
	}
	ctx := c.sm.Context()
	set := newItemSet()
	for ref := range projection.Symbols.PublicMainSymbols() {
		if ctx.SymbolKind(ref) != model.SymbolKindFunction {
			continue
		}
		name := ctx.SymbolName(ref)
		// Public methods have qualified lookup keys, not module-member names.
		if member, ok := projection.Symbols.GetSymbol(name); !ok || member != ref {
			continue
		}
		item := protocol.CompletionItem{
			Label:      name,
			Kind:       protocol.NewOptional(protocol.CompletionItemKindFunction),
			InsertText: protocol.NewOptional(name),
		}
		if !isUninstantiatedFunction(c, ref) {
			if detail := symbolDetail(c, ref); detail != "" {
				item.Detail = protocol.NewOptional(detail)
			}
		}
		set.add(item)
	}
	return set.items()
}

// An uninstantiated dependent or opaque function has no monomorphic signature to print.
func isUninstantiatedFunction(c *cursor, ref model.SymbolRef) bool {
	switch c.sm.Context().GetSymbol(ref).(type) {
	case *model.OpaqueFunctionSymbol, model.DependentlyTypedFunctionSymbol:
		return true
	}
	return false
}

// Explicit imports win. Without an import for the alias, a predeclared lang module can answer.
func qualifiedExpressionProjection(c *cursor, alias string) (compile.ExternalModuleProjection, bool) {
	if projection, ok := importedModuleProjection(c, alias); ok {
		return projection, true
	}
	for _, imported := range moduleImports(c) {
		if imported.alias == alias {
			return compile.ExternalModuleProjection{}, false
		}
	}
	if mapped := model.MapToLangPrefix(alias); mapped != alias {
		return c.sm.ImportedModuleProjection("ballerina", mapped)
	}
	return compile.ExternalModuleProjection{}, false
}
