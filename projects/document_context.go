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

package projects

import (
	"strings"
	"sync"

	common "github.com/ballerina-nutcracker/ballerina/common"
	compilercontext "github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/tools/text"
)

// documentContext holds internal state for a Document.
// It manages lazy loading of syntax tree and text document.
type documentContext struct {
	documentConfig    DocumentConfig
	name              string
	diagKeyPrefix     string // composes with name to produce a unique DiagnosticEnv key
	disableSyntaxTree bool

	// Lazy-loaded with sync.Once
	syntaxTree     *cst.Unit
	textDocument   text.TextDocument
	syntaxTreeOnce sync.Once
	textDocOnce    sync.Once
}

// newDocumentContext creates a documentContext from DocumentConfig.
// diagKeyPrefix is prepended to the bare name to form a globally-unique key used
// by DiagnosticEnv and SyntaxTree.FilePath. Pass "" for current-package files.
func newDocumentContext(documentConfig DocumentConfig, disableSyntaxTree bool, diagKeyPrefix string) *documentContext {
	return &documentContext{
		documentConfig:    documentConfig,
		name:              documentConfig.Name(),
		diagKeyPrefix:     diagKeyPrefix,
		disableSyntaxTree: disableSyntaxTree,
	}
}

// documentID returns the document identifier.
func (d *documentContext) documentID() DocumentID {
	return d.documentConfig.DocumentID()
}

// getName returns the bare document filename (Document.Name()).
func (d *documentContext) getName() string {
	return d.name
}

// registrationKey returns the unique key used by DiagnosticEnv and stored in
// SyntaxTree.FilePath. For current-package files this is just the bare name;
// for external dependencies it is "<org>/<moduleName>/<version>::<name>";
// for workspace members it is "<member>/<name>".
func (d *documentContext) registrationKey() string {
	if d.diagKeyPrefix == "" {
		return d.name
	}
	return d.diagKeyPrefix + d.name
}

// parseContent parses the content string and returns its syntax tree.
func (d *documentContext) parseContent(cx *compilercontext.CompilerContext, content string) *cst.Unit {
	var syntaxTree *cst.Unit
	parse := func() {
		syntaxTree, _ = parser.GetSyntaxTree(cx, d.registrationKey(), content)
	}
	if d.diagKeyPrefix != "" {
		common.WithSuppressedDebug(parse)
	} else {
		parse()
	}
	return syntaxTree
}

// parse parses the document and returns the syntax tree.
// Uses lazy loading with sync.Once for memoization when disableSyntaxTree is false.
// When disableSyntaxTree is true, parsing happens on every call (no caching).
func (d *documentContext) parse(cx *compilercontext.CompilerContext) *cst.Unit {
	if d.disableSyntaxTree {
		// Parse every time without caching
		return d.parseContent(cx, d.content())
	}

	d.syntaxTreeOnce.Do(func() {
		d.syntaxTree = d.parseContent(cx, d.content())
	})
	return d.syntaxTree
}

// getTextDocument returns the text document (lazy loaded).
// When disableSyntaxTree is false, the text document is cached.
func (d *documentContext) getTextDocument() text.TextDocument {
	if d.disableSyntaxTree {
		return d.getTextDocumentInternal()
	}

	d.textDocOnce.Do(func() {
		d.textDocument = d.getTextDocumentInternal()
	})
	return d.textDocument
}

// getTextDocumentInternal creates a TextDocument from the document content.
func (d *documentContext) getTextDocumentInternal() text.TextDocument {
	return text.TextDocumentFromText(d.content())
}

// content returns the document content from the config.
func (d *documentContext) content() string {
	return d.documentConfig.Content()
}

// getDocumentConfig returns the underlying document configuration.
func (d *documentContext) getDocumentConfig() DocumentConfig {
	return d.documentConfig
}

// duplicate creates a copy of the context (for modification).
// The duplicated context preserves the disableSyntaxTree setting.
func (d *documentContext) duplicate() *documentContext {
	return &documentContext{
		documentConfig:    d.documentConfig,
		name:              d.name,
		diagKeyPrefix:     d.diagKeyPrefix,
		disableSyntaxTree: d.disableSyntaxTree,
	}
}

func (d *documentContext) moduleLoadRequests(cx *compilercontext.CompilerContext) []*moduleLoadRequest {
	unit := d.parse(cx)
	if unit == nil {
		return nil
	}

	var requests []*moduleLoadRequest
	imports := cst.GetModulePartImports(unit, unit.Root())
	for importDecl := range unit.Elements(imports) {
		request := extractModuleLoadRequest(unit, importDecl)
		if request != nil {
			requests = append(requests, request)
		}
	}
	return requests
}

func extractModuleLoadRequest(unit *cst.Unit, importDecl cst.Node) *moduleLoadRequest {
	// Get organization name (optional)
	var orgName *PackageOrg
	if orgNameNode := cst.GetImportDeclarationOrgName(unit, importDecl); orgNameNode.IsPresent() {
		if orgNameToken := cst.GetImportOrgNameOrgName(unit, orgNameNode); orgNameToken.IsPresent() {
			// Handle quoted identifiers - strip the leading ' character
			text := unit.Text(orgNameToken)
			if len(text) > 0 && text[0] == '\'' {
				text = text[1:]
			}
			org := NewPackageOrg(text)
			orgName = &org
		}
	}

	// Build module name by joining the identifiers, skipping the dot separators.
	var moduleNameParts []string
	for ident := range unit.Elements(cst.GetImportDeclarationModuleName(unit, importDecl)) {
		if ident.Kind() != cst.IDENTIFIER_TOKEN {
			continue
		}
		// Handle quoted identifiers - strip the leading ' character
		text := unit.Text(ident)
		if len(text) > 0 && text[0] == '\'' {
			text = text[1:]
		}
		moduleNameParts = append(moduleNameParts, text)
	}
	moduleName := strings.Join(moduleNameParts, ".")

	return newModuleLoadRequest(orgName, moduleName)
}
