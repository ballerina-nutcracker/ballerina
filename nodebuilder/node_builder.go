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

// Package nodebuilder provides APIs to convert syntax tree in to abstract syntax tree
package nodebuilder

import (
	"encoding/base64"
	"encoding/hex"
	"fmt"
	"iter"
	"slices"
	"strconv"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"

	balCommon "github.com/ballerina-nutcracker/ballerina/common"
)

type nodeBuilder struct {
	PackageID            *model.PackageID
	anonTypeNameSuffixes []string // Stack for anonymous type name suffixes
	currentCompUnit      *ast.BLangCompilationUnit
	cx                   *context.CompilerContext
	unit                 *cst.Unit
	// withMinutiae selects node ranges that include the surrounding minutiae.
	withMinutiae bool
}

// rangeOf returns the range a node's position covers.
func (n *nodeBuilder) rangeOf(node cst.Node) cst.TextRange {
	if n.withMinutiae {
		return n.unit.TextRangeWithMinutiae(node)
	}
	return n.unit.TextRange(node)
}

func (n *nodeBuilder) de() *diagnostics.DiagnosticEnv {
	return n.cx.DiagnosticEnv()
}

func (n *nodeBuilder) position(node cst.Node) diagnostics.Location {
	if !node.IsPresent() {
		return diagnostics.NewBuiltinLocation()
	}
	return n.getPosition(node)
}

func (n *nodeBuilder) internalError(message string, node cst.Node) {
	n.cx.InternalError(message, n.position(node))
}

func (n *nodeBuilder) unimplemented(message string, node cst.Node) {
	if node.IsPresent() && node.HasDiagnostics() {
		n.reportDiagnosticSites(node)
		return
	}
	n.cx.Unimplemented(message, n.position(node))
}

// reportDiagnosticSites reports each diagnostic in node, which has some, at its own site.
func (n *nodeBuilder) reportDiagnosticSites(node cst.Node) {
	found := false
	for site := range n.unit.DiagnosticSites(node) {
		found = true
		for _, diagnostic := range site.Diagnostics {
			textRange := site.Range
			if diagnostic.HasRange() {
				textRange = diagnostic.Range()
			}
			location := diagnostics.NewLocation(n.de(), n.unit.FileName(), textRange.StartOffset, textRange.EndOffset)
			n.cx.SyntaxError(diagnosticMessage(diagnostic), location)
		}
	}
	if !found {
		n.internalError("node has diagnostics but none were found", node)
	}
}

func newNodeBuilder(cx *context.CompilerContext, pkgID *model.PackageID, unit *cst.Unit, withMinutiae bool) *nodeBuilder {
	nodeBuilder := &nodeBuilder{
		cx:           cx,
		PackageID:    pkgID,
		unit:         unit,
		withMinutiae: withMinutiae,
	}
	return nodeBuilder
}

// expectToken checks a token whose kind and presence are fixed by its slot. A missing keyword or punctuation
// token is reported but accepted, so the enclosing node is still built.
func (n *nodeBuilder) expectToken(tok cst.Node) bool {
	if isRecoverableMissingToken(tok) {
		n.reportMissingToken(tok)
		return true
	}
	return n.expectSignificantToken(tok)
}

func isRecoverableMissingToken(tok cst.Node) bool {
	return tok.IsPresent() && tok.IsMissing() && isKeywordOrPunctuation(tok.Kind())
}

func (n *nodeBuilder) reportMissingToken(tok cst.Node) {
	if tok.HasDiagnostics() {
		n.reportTokenDiagnostics(tok)
		return
	}
	n.cx.SyntaxError(fmt.Sprintf("expected '%s'", tokenText(tok.Kind())), n.getPosition(tok))
}

// expectSignificantToken checks a token whose kind, text or presence decides the AST that is built; any failure,
// including a missing token, fails the enclosing node.
func (n *nodeBuilder) expectSignificantToken(tok cst.Node) bool {
	if !tok.IsPresent() {
		n.internalError("missing required token", cst.Node{})
		return false
	}
	if tok.HasDiagnostics() {
		n.reportTokenDiagnostics(tok)
		return false
	}
	if tok.IsMissing() {
		n.cx.SyntaxError(fmt.Sprintf("expected '%s'", tokenText(tok.Kind())), n.getPosition(tok))
		return false
	}
	return true
}

func (n *nodeBuilder) expectOptionalToken(tok cst.Node) bool {
	return !tok.IsPresent() || n.expectToken(tok)
}

func (n *nodeBuilder) expectOptionalSignificantToken(tok cst.Node) bool {
	return !tok.IsPresent() || n.expectSignificantToken(tok)
}

func (n *nodeBuilder) expectNode(node cst.Node) bool {
	nodeDiagnostics := n.unit.Diagnostics(node)
	if len(nodeDiagnostics) == 0 {
		return true
	}
	for _, diagnostic := range nodeDiagnostics {
		n.cx.SyntaxError(diagnosticMessage(diagnostic), n.getPosition(node))
	}
	return false
}

func (n *nodeBuilder) reportTokenDiagnostics(tok cst.Node) {
	deepest, ok := n.unit.DeepestDiagnosticSite(tok)
	if !ok {
		n.internalError("token has diagnostics but none were found", tok)
		return
	}
	for _, diagnostic := range deepest.Diagnostics {
		n.cx.SyntaxError(diagnosticMessage(diagnostic), n.getPosition(tok))
	}
}

// rejectNode reports a node of a kind its slot does not accept; the node's own diagnostics, which usually explain
// why it is there, take precedence over the internal error.
func (n *nodeBuilder) rejectNode(node cst.Node, message string) {
	switch {
	case !node.IsPresent():
		n.internalError("missing required node", cst.Node{})
		return
	case node.IsToken():
		if !n.expectSignificantToken(node) {
			return
		}
	default:
		if !n.expectNode(node) {
			return
		}
	}
	n.internalError(message, node)
}

func tokenText(kind cst.SyntaxKind) string {
	if text := kind.StrValue(); text != "" {
		return text
	}
	return kind.String()
}

func (n *nodeBuilder) expectSignificantTokens(tokens cst.Node) bool {
	for tok := range n.unit.Elements(tokens) {
		if !n.expectSignificantToken(tok) {
			return false
		}
	}
	return true
}

// missingNode positions a bad node standing in for a required node that the syntax tree lacks; the caller has
// already reported the internal error.
func missingNode[T interface{ SetPosition(diagnostics.Location) }](bad T) T {
	bad.SetPosition(diagnostics.NewBuiltinLocation())
	return bad
}

func (n *nodeBuilder) transformTopLevel(node cst.Node) ast.TopLevelNode {
	topLevel, ok := n.transformTopLevelKind(node)
	if !ok {
		if !node.IsPresent() {
			return ast.NewBLangBadTopLevelNode(diagnostics.NewBuiltinLocation(), ast.BadTopLevelNodeMissing, nil)
		}
		return n.badTopLevel(node)
	}
	return topLevel
}

func (n *nodeBuilder) transformTopLevelKind(node cst.Node) (ast.TopLevelNode, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeImportDeclarationNode:
		return n.transformImportDeclaration(node)
	case cst.TypeFunctionDefinition:
		return n.transformFunctionDefinition(node)
	case cst.TypeListenerDeclarationNode:
		return n.transformListenerDeclaration(node)
	case cst.TypeTypeDefinitionNode:
		return n.transformTypeDefinition(node)
	case cst.TypeServiceDeclarationNode:
		return n.transformServiceDeclaration(node)
	case cst.TypeConstantDeclarationNode:
		return n.transformConstantDeclaration(node)
	case cst.TypeModuleVariableDeclarationNode:
		return n.transformModuleVariableDeclaration(node)
	case cst.TypeAnnotationDeclarationNode:
		return n.transformAnnotationDeclaration(node)
	case cst.TypeModuleXMLNamespaceDeclarationNode:
		return n.transformXMLNamespaceDeclarationNode(node)
	case cst.TypeEnumDeclarationNode:
		return n.transformEnumDeclaration(node)
	case cst.TypeClassDefinitionNode:
		return n.transformClassDefinition(node)
	default:
		n.rejectNode(node, fmt.Sprintf("transformTopLevelKind: unsupported node kind %s", node.Kind()))
		return nil, false
	}
}

func (n *nodeBuilder) transformStatement(node cst.Node) ast.StatementNode {
	stmt, ok := n.transformStatementKind(node)
	if !ok {
		if !node.IsPresent() {
			return ast.NewBLangBadStmt(diagnostics.NewBuiltinLocation(), ast.BadStmtMissing, nil)
		}
		return n.badStmt(node)
	}
	return stmt
}

func (n *nodeBuilder) transformStatementKind(node cst.Node) (ast.StatementNode, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeAssignmentStatementNode:
		return n.transformAssignmentStatement(node)
	case cst.TypeCompoundAssignmentStatementNode:
		return n.transformCompoundAssignmentStatement(node)
	case cst.TypeVariableDeclarationNode:
		return n.transformVariableDeclaration(node)
	case cst.TypeBlockStatementNode:
		return n.transformBlockStatement(node)
	case cst.TypeBreakStatementNode:
		return n.transformBreakStatement(node)
	case cst.TypeFailStatementNode:
		return n.transformFailStatement(node)
	case cst.TypeExpressionStatementNode:
		return n.transformExpressionStatement(node)
	case cst.TypeContinueStatementNode:
		return n.transformContinueStatement(node)
	case cst.TypeIfElseStatementNode:
		return n.transformIfElseStatement(node)
	case cst.TypeWhileStatementNode:
		return n.transformWhileStatement(node)
	case cst.TypePanicStatementNode:
		return n.transformPanicStatement(node)
	case cst.TypeReturnStatementNode:
		return n.transformReturnStatement(node)
	case cst.TypeLocalTypeDefinitionStatementNode:
		return n.transformLocalTypeDefinitionStatement(node)
	case cst.TypeLockStatementNode:
		return n.transformLockStatement(node)
	case cst.TypeForkStatementNode:
		return n.transformForkStatement(node)
	case cst.TypeForEachStatementNode:
		return n.transformForEachStatement(node)
	case cst.TypeXMLNamespaceDeclarationNode:
		return n.transformXMLNamespaceDeclarationNode(node)
	case cst.TypeTransactionStatementNode:
		return n.transformTransactionStatement(node)
	case cst.TypeRollbackStatementNode:
		return n.transformRollbackStatement(node)
	case cst.TypeRetryStatementNode:
		return n.transformRetryStatement(node)
	case cst.TypeMatchStatementNode:
		return n.transformMatchStatement(node)
	case cst.TypeDoStatementNode:
		return n.transformDoStatement(node)
	default:
		n.rejectNode(node, fmt.Sprintf("transformStatementKind: unsupported node kind %s", node.Kind()))
		return nil, false
	}
}

func (n *nodeBuilder) transformActionOrExpr(node cst.Node) ast.BLangActionOrExpression {
	actionOrExpr, ok := n.transformActionOrExprKind(node)
	if !ok {
		if !node.IsPresent() {
			return ast.NewBLangBadExprOrAction(diagnostics.NewBuiltinLocation(), ast.BadExprMissing, nil)
		}
		return n.badExprOrAction(node)
	}
	return actionOrExpr
}

func (n *nodeBuilder) transformActionOrExprKind(node cst.Node) (ast.BLangActionOrExpression, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeRemoteMethodCallActionNode:
		return n.transformRemoteMethodCallAction(node)
	case cst.TypeClientResourceAccessActionNode:
		return n.transformClientResourceAccessAction(node)
	case cst.TypeStartActionNode:
		return n.transformStartAction(node)
	case cst.TypeWaitActionNode:
		return n.transformWaitAction(node)
	case cst.TypeQueryActionNode:
		return n.transformQueryAction(node)
	case cst.TypeAsyncSendActionNode:
		return n.transformAsyncSendAction(node)
	case cst.TypeSyncSendActionNode:
		return n.transformSyncSendAction(node)
	case cst.TypeReceiveActionNode:
		return n.transformReceiveAction(node)
	case cst.TypeCommitActionNode:
		return n.transformCommitAction(node)
	case cst.TypeFlushActionNode:
		return n.transformFlushAction(node)
	case cst.TypeBracedExpressionNode:
		if node.Kind() == cst.BRACED_ACTION {
			return n.transformBracedAction(node)
		}
		return n.transformExprKind(node)
	default:
		return n.transformExprKind(node)
	}
}

func (n *nodeBuilder) transformExpr(node cst.Node) ast.BLangExpression {
	expr, ok := n.transformExprKind(node)
	if !ok {
		if !node.IsPresent() {
			return ast.NewBLangBadExprOrAction(diagnostics.NewBuiltinLocation(), ast.BadExprMissing, nil)
		}
		return n.badExprOrAction(node)
	}
	return expr
}

func (n *nodeBuilder) transformExprKind(node cst.Node) (ast.BLangExpression, bool) {
	if !node.IsPresent() {
		n.internalError("missing action or expression", cst.Node{})
		return nil, false
	}
	kind := node.Kind()
	switch {
	case isSimpleLiteral(kind):
		return n.createSimpleLiteral(node)
	case kind == cst.SIMPLE_NAME_REFERENCE || kind == cst.QUALIFIED_NAME_REFERENCE || kind == cst.IDENTIFIER_TOKEN:
		return n.createVarRef(node)
	case isType(kind):
		// Only a variable-reference naming a module type definition evaluates to a typedesc
		// (spec 6.9); a type descriptor such as the builtin type keyword int is not an expression.
		n.cx.SyntaxError("type descriptor is not an expression", n.getPosition(node))
		return nil, false
	}
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeBracedExpressionNode:
		if node.Kind() == cst.BRACED_ACTION {
			n.rejectNode(node, "transformExprKind: braced action is not an expression")
			return nil, false
		}
		return n.transformBracedExpression(node)
	case cst.TypeBinaryExpressionNode:
		return n.transformBinaryExpression(node)
	case cst.TypeCheckExpressionNode:
		return n.transformCheckExpression(node)
	case cst.TypeFieldAccessExpressionNode:
		return n.transformFieldAccessExpression(node)
	case cst.TypeFunctionCallExpressionNode:
		return n.transformFunctionCallExpression(node)
	case cst.TypeMethodCallExpressionNode:
		return n.transformMethodCallExpression(node)
	case cst.TypeMappingConstructorExpressionNode:
		return n.transformMappingConstructorExpression(node)
	case cst.TypeIndexedExpressionNode:
		return n.transformIndexedExpression(node)
	case cst.TypeTypeofExpressionNode:
		return n.transformTypeofExpression(node)
	case cst.TypeUnaryExpressionNode:
		return n.transformUnaryExpression(node)
	case cst.TypeInferredTypedescDefaultNode:
		return n.transformInferredTypedescDefault(node)
	case cst.TypeObjectConstructorExpressionNode:
		return n.transformObjectConstructorExpression(node)
	case cst.TypeTypeTestExpressionNode:
		return n.transformTypeTestExpression(node)
	case cst.TypeTrapExpressionNode:
		return n.transformTrapExpression(node)
	case cst.TypeListConstructorExpressionNode:
		return n.transformListConstructorExpression(node)
	case cst.TypeTypeCastExpressionNode:
		return n.transformTypeCastExpression(node)
	case cst.TypeTableConstructorExpressionNode:
		return n.transformTableConstructorExpression(node)
	case cst.TypeLetExpressionNode:
		return n.transformLetExpression(node)
	case cst.TypeTemplateExpressionNode:
		return n.transformTemplateExpression(node)
	case cst.TypeExplicitAnonymousFunctionExpressionNode:
		return n.transformExplicitAnonymousFunctionExpression(node)
	case cst.TypeImplicitAnonymousFunctionExpressionNode:
		return n.transformImplicitAnonymousFunctionExpression(node)
	case cst.TypeExplicitNewExpressionNode:
		return n.transformExplicitNewExpression(node)
	case cst.TypeImplicitNewExpressionNode:
		return n.transformImplicitNewExpression(node)
	case cst.TypeQueryExpressionNode:
		return n.transformQueryExpression(node)
	case cst.TypeAnnotAccessExpressionNode:
		return n.transformAnnotAccessExpression(node)
	case cst.TypeOptionalFieldAccessExpressionNode:
		return n.transformOptionalFieldAccessExpression(node)
	case cst.TypeConditionalExpressionNode:
		return n.transformConditionalExpression(node)
	case cst.TypeTransactionalExpressionNode:
		return n.transformTransactionalExpression(node)
	case cst.TypeByteArrayLiteralNode:
		return n.transformByteArrayLiteral(node)
	case cst.TypeXMLFilterExpressionNode:
		return n.transformXMLFilterExpression(node)
	case cst.TypeXMLStepExpressionNode:
		return n.transformXMLStepExpression(node)
	case cst.TypeRequiredExpressionNode:
		return n.transformRequiredExpression(node)
	case cst.TypeErrorConstructorExpressionNode:
		return n.transformErrorConstructorExpression(node)
	case cst.TypeNaturalExpressionNode:
		return n.transformNaturalExpression(node)
	case cst.TypePositionalArgumentNode:
		return n.transformPositionalArgument(node)
	case cst.TypeNamedArgumentNode:
		return n.transformNamedArgument(node)
	case cst.TypeRestArgumentNode:
		return n.transformRestArgument(node)
	case cst.TypeWildcardBindingPatternNode:
		return n.transformWildcardBindingPattern(node)
	case cst.TypeBasicLiteralNode:
		return n.transformBasicLiteral(node)
	default:
		n.rejectNode(node, fmt.Sprintf("transformExprKind: unsupported node kind %s", node.Kind()))
		return nil, false
	}
}

func (n *nodeBuilder) transformType(node cst.Node) ast.BType {
	return n.transformTypeUnder(node, cst.NONE)
}

// transformTypeUnder is transformType for a type descriptor whose parent node has kind parentKind; only an error
// type descriptor depends on its parent.
func (n *nodeBuilder) transformTypeUnder(node cst.Node, parentKind cst.SyntaxKind) ast.BType {
	typeNode, ok := n.transformTypeInner(node, parentKind)
	if !ok {
		if !node.IsPresent() {
			return ast.NewBLangBadTypeNode(diagnostics.NewBuiltinLocation(), ast.BadTypeMissing, nil)
		}
		return n.badTypeNode(node)
	}
	return typeNode
}

func (n *nodeBuilder) transformTypeInner(node cst.Node, parentKind cst.SyntaxKind) (ast.BType, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeBuiltinSimpleNameReferenceNode:
		return n.createBuiltInTypeNode(node)
	case cst.TypeNilTypeDescriptorNode:
		return n.transformNilTypeDescriptor(node)
	case cst.TypeQualifiedNameReferenceNode:
		return n.transformQualifiedTypeReference(node)
	case cst.TypeSimpleNameReferenceNode:
		return n.transformSimpleTypeReference(node)
	case cst.TypeObjectTypeDescriptorNode:
		return n.transformObjectTypeDescriptor(node)
	case cst.TypeRecordTypeDescriptorNode:
		return n.transformRecordTypeDescriptor(node)
	case cst.TypeOptionalTypeDescriptorNode:
		return n.transformOptionalTypeDescriptor(node)
	case cst.TypeMapTypeDescriptorNode:
		return n.transformMapTypeDescriptor(node)
	case cst.TypeUnionTypeDescriptorNode:
		return n.transformUnionTypeDescriptor(node)
	case cst.TypeStreamTypeDescriptorNode:
		return n.transformStreamTypeDescriptor(node)
	case cst.TypeTableTypeDescriptorNode:
		return n.transformTableTypeDescriptor(node)
	case cst.TypeFunctionTypeDescriptorNode:
		return n.transformFunctionTypeDescriptor(node)
	case cst.TypeTupleTypeDescriptorNode:
		return n.transformTupleTypeDescriptor(node)
	case cst.TypeParenthesisedTypeDescriptorNode:
		return n.transformParenthesisedTypeDescriptor(node)
	case cst.TypeIntersectionTypeDescriptorNode:
		return n.transformIntersectionTypeDescriptor(node)
	case cst.TypeSingletonTypeDescriptorNode:
		return n.transformSingletonTypeDescriptor(node)
	case cst.TypeArrayTypeDescriptorNode:
		return n.transformArrayTypeDescriptor(node)
	case cst.TypeTypeReferenceTypeDescNode:
		return n.transformTypeReferenceTypeDesc(node)
	case cst.TypeDistinctTypeDescriptorNode:
		return n.transformDistinctTypeDescriptor(node)
	case cst.TypeParameterizedTypeDescriptorNode:
		return n.transformParameterizedTypeDescriptor(node, parentKind)
	case cst.TypeToken:
		if node.Kind() == cst.IDENTIFIER_TOKEN {
			return n.createUserDefinedTypeFromName(node)
		}
		return n.createBuiltInTypeNodeFromToken(node)
	default:
		n.rejectNode(node, fmt.Sprintf("transformTypeInner: unsupported node kind %s", node.Kind()))
		return nil, false
	}
}

const underscoreKeywordMessage = "'_' is a keyword, and may not be used as an identifier"

func (n *nodeBuilder) transformIdentifier(token cst.Node) ast.IdentifierNode {
	return n.transformIdentifierWith(token, nil, underscoreKeywordMessage)
}

// transformIdentifierWith is transformIdentifier with mapValue (when non-nil) applied to the value of a
// successfully built identifier and underscoreMessage reported for `_`.
func (n *nodeBuilder) transformIdentifierWith(token cst.Node, mapValue func(string) string, underscoreMessage string) ast.IdentifierNode {
	identifier, ok := n.createBLangIdentifierWith(token, underscoreMessage)
	if !ok {
		return n.recoverIdentifier(token)
	}
	if mapValue != nil {
		identifier.Value = mapValue(identifier.Value)
	}
	return &identifier
}

func (n *nodeBuilder) transformModulePrefixIdentifier(token cst.Node) ast.IdentifierNode {
	identifier, ok := n.createBLangModulePrefixIdentifier(token)
	if !ok {
		return n.recoverIdentifier(token)
	}
	return &identifier
}

// recoverIdentifier is the bad identifier the identifier recovery points substitute for a failed token.
func (n *nodeBuilder) recoverIdentifier(token cst.Node) *ast.BLangBadIdentifier {
	if !token.IsPresent() {
		return missingNode(&ast.BLangBadIdentifier{})
	}
	return n.badIdentifier(token)
}

// createBLangIdentifier builds an identifier for a value-typed BLangIdentifier slot, which cannot hold a bad
// identifier; any failure unwinds to the enclosing recovery point.
func (n *nodeBuilder) createBLangIdentifier(token cst.Node) (ast.BLangIdentifier, bool) {
	return n.createBLangIdentifierWith(token, underscoreKeywordMessage)
}

func (n *nodeBuilder) createBLangIdentifierWith(token cst.Node, underscoreMessage string) (ast.BLangIdentifier, bool) {
	if !n.expectToken(token) {
		return ast.BLangIdentifier{}, false
	}
	pos := n.getPosition(token)
	if n.unit.Text(token) == "'" {
		n.cx.InternalError("invalid identifier", pos)
		return ast.BLangIdentifier{}, false
	}
	identifierName := n.unit.Text(token)
	if identifierName == "_" {
		n.cx.SyntaxError(underscoreMessage, pos)
		return ast.BLangIdentifier{}, false
	}
	if identifierName == "'_" {
		// `'_` keeps its quote so that it stays distinct from the wildcard model.IGNORE.
		return ast.NewBLangIdentifier(pos, identifierName, identifierName), true
	}
	return createIdentifier(pos, &identifierName, &identifierName), true
}

func (n *nodeBuilder) createBLangModulePrefixIdentifier(token cst.Node) (ast.BLangIdentifier, bool) {
	if token.IsPresent() && n.unit.Text(token) == "'_" {
		if !n.expectToken(token) {
			return ast.BLangIdentifier{}, false
		}
		identifierName := n.unit.Text(token)
		return createIdentifier(n.getPosition(token), &identifierName, &identifierName), true
	}
	return n.createBLangIdentifier(token)
}

func diagnosticMessage(diagnostic cst.Diagnostic) string {
	return strings.ReplaceAll(strings.TrimPrefix(diagnostic.Code().MessageKey(), "error."), ".", " ")
}

func (n *nodeBuilder) getPosition(node cst.Node) diagnostics.Location {
	textRange := n.rangeOf(node)
	return diagnostics.NewLocation(n.de(), n.unit.FileName(), textRange.StartOffset, textRange.EndOffset)
}

func (n *nodeBuilder) getPositionRange(startNode cst.Node, endNode cst.Node) diagnostics.Location {
	startRange := n.rangeOf(startNode)
	endRange := n.rangeOf(endNode)
	return diagnostics.NewLocation(n.de(), n.unit.FileName(), startRange.StartOffset, endRange.EndOffset)
}

func (n *nodeBuilder) getPositionWithoutMetadata(node cst.Node) diagnostics.Location {
	pos := n.getPosition(node)
	return diagnostics.NewLocation(n.de(), n.unit.FileName(), n.metadataExcludedStartOffset(node, pos.StartOffset()), pos.EndOffset())
}

func (n *nodeBuilder) metadataExcludedStartOffset(node cst.Node, defaultStartOffset int) int {
	var firstChild, secondChild cst.Node
	childIndex := 0
	for child := range n.unit.Slots(node) {
		if childIndex == 0 {
			firstChild = child
			childIndex++
		} else if childIndex == 1 {
			secondChild = child
			break
		}
	}

	if firstChild.IsPresent() && firstChild.Kind() == cst.METADATA && secondChild.IsPresent() {
		return n.rangeOf(secondChild).StartOffset
	}
	return defaultStartOffset
}

type metadataParts struct {
	documentation *ast.BLangMarkdownDocumentation
	annotations   []ast.BLangAnnotationAttachment
}

func (n *nodeBuilder) transformMetadata(metadata cst.Node) (metadataParts, bool) {
	var parts metadataParts
	if !metadata.IsPresent() {
		return parts, true
	}
	if !n.expectNode(metadata) {
		return parts, false
	}
	if docString := cst.GetMetadataDocumentationString(n.unit, metadata); docString.IsPresent() {
		documentation, ok := n.createMarkdownDocumentationAttachment(docString)
		if !ok {
			return parts, false
		}
		parts.documentation = documentation
	}
	annotations, ok := n.transformAnnotations(cst.GetMetadataAnnotations(n.unit, metadata))
	if !ok {
		return parts, false
	}
	parts.annotations = annotations
	return parts, true
}

func applyMetadata(parts metadataParts, target ast.AnnotatableNode) {
	if parts.documentation != nil {
		setDocumentation(target, parts.documentation)
	}
	addAnnotationAttachments(parts.annotations, target)
}

func setDocumentation(target ast.AnnotatableNode, documentation *ast.BLangMarkdownDocumentation) {
	switch target := target.(type) {
	case *ast.BLangAnnotation:
		target.MarkdownDocumentationAttachment = documentation
	case *ast.BLangClassDefinition:
		target.MarkdownDocumentationAttachment = documentation
	case *ast.BLangService:
		target.MarkdownDocumentationAttachment = documentation
	case *ast.BLangVariable:
		target.MarkdownDocumentationAttachment = documentation
	case *ast.BLangFunction:
		target.MarkdownDocumentationAttachment = documentation
	case *ast.BLangResourceMethod:
		target.MarkdownDocumentationAttachment = documentation
	case *ast.BLangMemberTypeDesc:
		target.MarkdownDocumentationAttachment = documentation
	}
}

func (n *nodeBuilder) transformAnnotations(annotations cst.Node) ([]ast.BLangAnnotationAttachment, bool) {
	var attachments []ast.BLangAnnotationAttachment
	for annotation := range n.unit.Elements(annotations) {
		attachment, ok := n.transformAnnotation(annotation)
		if !ok {
			return nil, false
		}
		attachments = append(attachments, *attachment)
	}
	return attachments, true
}

func addAnnotationAttachments(attachments []ast.BLangAnnotationAttachment, target ast.AnnotatableNode) {
	for _, attachment := range attachments {
		target.AddAnnotationAttachment(attachment)
	}
}

func (n *nodeBuilder) createTrueLiteral(pos diagnostics.Location) *ast.BLangLiteral {
	return ast.NewBLangLiteral(pos, ast.LiteralKindBoolean, true, "true", false)
}

type markdownDocumentationBuilder struct {
	doc                    *ast.BLangMarkdownDocumentation
	documentationLines     []ast.BLangMarkdownDocumentationLine
	parameters             []ast.BLangMarkdownParameterDocumentation
	references             []ast.BLangMarkdownReferenceDocumentation
	bLangParaDoc           *ast.BLangMarkdownParameterDocumentation
	bLangReturnParaDoc     *ast.BLangMarkdownReturnParameterDocumentation
	bLangDeprecationDoc    *ast.BLangMarkDownDeprecationDocumentation
	bLangDeprecatedParaDoc *ast.BLangMarkDownDeprecatedParametersDocumentation
}

func (b *markdownDocumentationBuilder) flushParameterDoc() {
	if b.bLangParaDoc == nil {
		return
	}
	if b.bLangDeprecatedParaDoc != nil {
		b.bLangDeprecatedParaDoc.Parameters = append(b.bLangDeprecatedParaDoc.Parameters, *b.bLangParaDoc)
	} else if b.bLangDeprecationDoc != nil {
		b.bLangDeprecatedParaDoc = &ast.BLangMarkDownDeprecatedParametersDocumentation{}
		b.bLangDeprecatedParaDoc.Parameters = append(b.bLangDeprecatedParaDoc.Parameters, *b.bLangParaDoc)
		b.bLangDeprecationDoc = nil
	} else {
		b.parameters = append(b.parameters, *b.bLangParaDoc)
	}
}

// createMarkdownDocumentationAttachment creates a BLangMarkdownDocumentation from a documentation string node
func (n *nodeBuilder) createMarkdownDocumentationAttachment(docStringNode cst.Node) (*ast.BLangMarkdownDocumentation, bool) {
	markdownDocumentationNode := docStringNode
	if cst.TypeOf(docStringNode.Kind()) != cst.TypeMarkdownDocumentationNode {
		n.internalError(fmt.Sprintf("unexpected documentation node %s", docStringNode.Kind()), docStringNode)
		return nil, false
	}
	if !n.expectNode(markdownDocumentationNode) {
		return nil, false
	}

	b := &markdownDocumentationBuilder{
		doc:                &ast.BLangMarkdownDocumentation{},
		documentationLines: []ast.BLangMarkdownDocumentationLine{},
		parameters:         []ast.BLangMarkdownParameterDocumentation{},
		references:         []ast.BLangMarkdownReferenceDocumentation{},
	}
	docLineList := cst.GetMarkdownDocumentationDocumentationLines(n.unit, markdownDocumentationNode)
	for singleDocLine := range n.unit.Elements(docLineList) {
		if !n.addMarkdownDocumentationLine(b, singleDocLine) {
			return nil, false
		}
	}
	b.flushParameterDoc()

	doc := b.doc
	doc.DocumentationLines = b.documentationLines
	doc.Parameters = b.parameters
	doc.References = b.references
	doc.DeprecationDocumentation = b.bLangDeprecationDoc
	doc.DeprecatedParametersDocumentation = b.bLangDeprecatedParaDoc
	doc.SetPosition(n.getPosition(markdownDocumentationNode))
	return doc, true
}

func (n *nodeBuilder) addMarkdownDocumentationLine(b *markdownDocumentationBuilder, singleDocLine cst.Node) bool {
	switch singleDocLine.Kind() {
	case cst.MARKDOWN_DOCUMENTATION_LINE, cst.MARKDOWN_REFERENCE_DOCUMENTATION_LINE:
		docLineNode := singleDocLine
		if !n.expectNode(docLineNode) || !n.expectToken(cst.GetMarkdownDocumentationLineHashToken(n.unit, docLineNode)) {
			return false
		}
		docText, ok := n.addReferencesAndReturnDocumentationText(&b.references, cst.GetMarkdownDocumentationLineDocumentElements(n.unit, docLineNode))
		if !ok {
			return false
		}
		if b.bLangDeprecationDoc != nil {
			b.bLangDeprecationDoc.DeprecationDocumentationLines = append(b.bLangDeprecationDoc.DeprecationDocumentationLines, docText)
		} else if b.bLangReturnParaDoc != nil {
			b.bLangReturnParaDoc.ReturnParameterDocumentationLines = append(b.bLangReturnParaDoc.ReturnParameterDocumentationLines, docText)
		} else if b.bLangParaDoc != nil {
			b.bLangParaDoc.ParameterDocumentationLines = append(b.bLangParaDoc.ParameterDocumentationLines, docText)
		} else {
			bLangDocLine := ast.BLangMarkdownDocumentationLine{}
			bLangDocLine.Text = docText
			bLangDocLine.SetPosition(n.getPosition(docLineNode))
			b.documentationLines = append(b.documentationLines, bLangDocLine)
		}
	case cst.MARKDOWN_PARAMETER_DOCUMENTATION_LINE:
		b.flushParameterDoc()
		parameterDocLineNode := singleDocLine
		if !n.expectNode(parameterDocLineNode) || !n.expectToken(cst.GetMarkdownParameterDocumentationLineHashToken(n.unit, parameterDocLineNode)) ||
			!n.expectToken(cst.GetMarkdownParameterDocumentationLinePlusToken(n.unit, parameterDocLineNode)) {
			return false
		}
		parameterName := cst.GetMarkdownParameterDocumentationLineParameterName(n.unit, parameterDocLineNode)
		if !n.expectToken(parameterName) || !n.expectToken(cst.GetMarkdownParameterDocumentationLineMinusToken(n.unit, parameterDocLineNode)) {
			return false
		}
		b.bLangParaDoc = &ast.BLangMarkdownParameterDocumentation{}
		paraName := &ast.BLangIdentifier{}
		parameterNameValue := unescapeUnicodeCodepoints(n.unit.Text(parameterName))
		paraName.OriginalValue = parameterNameValue
		if n.stringStartsWithSingleQuote(parameterNameValue) {
			parameterNameValue = parameterNameValue[1:]
		}
		paraName.Value = parameterNameValue
		b.bLangParaDoc.ParameterName = paraName
		paraDocText, ok := n.addReferencesAndReturnDocumentationText(&b.references, cst.GetMarkdownParameterDocumentationLineDocumentElements(n.unit, parameterDocLineNode))
		if !ok {
			return false
		}
		b.bLangParaDoc.ParameterDocumentationLines = append(b.bLangParaDoc.ParameterDocumentationLines, paraDocText)
		b.bLangParaDoc.SetPosition(n.getPosition(parameterName))
	case cst.MARKDOWN_RETURN_PARAMETER_DOCUMENTATION_LINE:
		returnParaDocLineNode := singleDocLine
		if !n.expectNode(returnParaDocLineNode) || !n.expectToken(cst.GetMarkdownParameterDocumentationLineHashToken(n.unit, returnParaDocLineNode)) ||
			!n.expectToken(cst.GetMarkdownParameterDocumentationLinePlusToken(n.unit, returnParaDocLineNode)) || !n.expectToken(cst.GetMarkdownParameterDocumentationLineParameterName(n.unit, returnParaDocLineNode)) ||
			!n.expectToken(cst.GetMarkdownParameterDocumentationLineMinusToken(n.unit, returnParaDocLineNode)) {
			return false
		}
		b.bLangReturnParaDoc = &ast.BLangMarkdownReturnParameterDocumentation{}
		returnParaDocText, ok := n.addReferencesAndReturnDocumentationText(&b.references, cst.GetMarkdownParameterDocumentationLineDocumentElements(n.unit, returnParaDocLineNode))
		if !ok {
			return false
		}
		b.bLangReturnParaDoc.ReturnParameterDocumentationLines = append(b.bLangReturnParaDoc.ReturnParameterDocumentationLines, returnParaDocText)
		b.bLangReturnParaDoc.SetPosition(n.getPosition(returnParaDocLineNode))
		b.doc.ReturnParameter = b.bLangReturnParaDoc
	case cst.MARKDOWN_DEPRECATION_DOCUMENTATION_LINE:
		deprecationDocLineNode := singleDocLine
		if !n.expectNode(deprecationDocLineNode) || !n.expectToken(cst.GetMarkdownDocumentationLineHashToken(n.unit, deprecationDocLineNode)) {
			return false
		}
		b.bLangDeprecationDoc = &ast.BLangMarkDownDeprecationDocumentation{}
		lineText, ok := n.deprecationLineText(cst.GetMarkdownDocumentationLineDocumentElements(n.unit, deprecationDocLineNode))
		if !ok {
			return false
		}
		b.bLangDeprecationDoc.AddDeprecationLine("# " + lineText)
		b.bLangDeprecationDoc.SetPosition(n.getPosition(deprecationDocLineNode))
	case cst.MARKDOWN_CODE_BLOCK:
		codeBlockNode := singleDocLine
		return n.transformCodeBlock(&b.documentationLines, codeBlockNode)
	default:
		if singleDocLine.IsToken() {
			return n.expectSignificantToken(singleDocLine)
		}
		if singleDocLine.IsPresent() && !singleDocLine.IsToken() {
			return n.expectNode(singleDocLine)
		}
	}
	return true
}

func (n *nodeBuilder) deprecationLineText(docElements cst.Node) (string, bool) {
	var lineText string
	i := -1
	for element := range n.unit.Elements(docElements) {
		i++
		token := element
		if !element.IsToken() {
			if (element.IsPresent() && !element.IsToken()) && !n.expectNode(element) {
				return "", false
			}
			continue
		}
		if !n.expectSignificantToken(token) {
			return "", false
		}
		if i == 0 {
			lineText = n.unit.Text(token)
		}
	}
	return lineText, true
}

func createIdentifier(pos diagnostics.Location, value, originalValue *string) ast.BLangIdentifier {
	if value == nil {
		return ast.NewBLangIdentifier(pos, "", "")
	}
	identifierValue, _ := normalizedIdentifierValue(*value)
	return ast.NewBLangIdentifier(pos, identifierValue, *originalValue)
}

// resourceNameValue returns the name a resource accessor or path segment identifier denotes, without its
// quote and escapes, so that `'foo`, `\u{66}oo` and `foo` are the same name.
func resourceNameValue(text string) string {
	value, _ := normalizedIdentifierValue(text)
	return unescapeIdentifier(value)
}

func normalizedIdentifierValue(value string) (string, bool) {
	const IDENTIFIER_LITERAL_PREFIX = "'"
	if len(value) > 0 && value[0:1] == IDENTIFIER_LITERAL_PREFIX {
		return value[1:], true
	}
	return value, false
}

func (n *nodeBuilder) createIgnoreIdentifier(node cst.Node) ast.BLangIdentifier {
	pos := n.getPosition(node)
	ignoreValue := string(model.IGNORE)
	identifier := createIdentifier(pos, &ignoreValue, &ignoreValue)
	return identifier
}

func (n *nodeBuilder) transformQualifiedTypeReference(node cst.Node) (*ast.BLangUserDefinedType, bool) {
	if !n.expectNode(node) {
		return nil, false
	}
	pkgAlias, ok := n.createBLangModulePrefixIdentifier(cst.GetQualifiedNameReferenceModulePrefix(n.unit, node))
	if !ok || !n.expectColon(cst.GetQualifiedNameReferenceColon(n.unit, node)) {
		return nil, false
	}
	typeName, ok := n.createBLangIdentifier(cst.GetQualifiedNameReferenceIdentifier(n.unit, node))
	if !ok {
		return nil, false
	}
	return createUserDefinedType(n.getPosition(node), pkgAlias, typeName), true
}

func (n *nodeBuilder) transformSimpleTypeReference(node cst.Node) (*ast.BLangUserDefinedType, bool) {
	if !n.expectNode(node) {
		return nil, false
	}
	return n.createUserDefinedTypeFromName(cst.GetSimpleNameReferenceName(n.unit, node))
}

func (n *nodeBuilder) createUserDefinedTypeFromName(name cst.Node) (*ast.BLangUserDefinedType, bool) {
	typeName, ok := n.createBLangIdentifier(name)
	if !ok {
		return nil, false
	}
	emptyStr := ""
	pkgAlias := createIdentifier(diagnostics.NewBuiltinLocation(), &emptyStr, &emptyStr)
	return createUserDefinedType(n.getPosition(name), pkgAlias, typeName), true
}

// transformTypeReferenceName transforms a name reference that must resolve to a user-defined type, such as a
// type inclusion or an error constructor's type reference.
func (n *nodeBuilder) transformTypeReferenceName(node cst.Node) (*ast.BLangUserDefinedType, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeQualifiedNameReferenceNode:
		return n.transformQualifiedTypeReference(node)
	case cst.TypeSimpleNameReferenceNode:
		return n.transformSimpleTypeReference(node)
	default:
		n.internalError(fmt.Sprintf("type reference must be a user-defined type, found %s", node.Kind()), node)
		return nil, false
	}
}

func (n *nodeBuilder) expectColon(colon cst.Node) bool {
	if colon.IsToken() {
		return n.expectToken(colon)
	}
	if !colon.IsPresent() {
		return n.expectToken(cst.Node{})
	}
	n.internalError(fmt.Sprintf("unexpected colon node %s", colon.Kind()), colon)
	return false
}

// isDeclaredWithVar checks if a type node is declared with var
func isDeclaredWithVar(typeNode cst.Node) bool {
	if !typeNode.IsPresent() || typeNode.Kind() == cst.VAR_TYPE_DESC {
		return true
	}
	return false
}

// transformVarTypeKeyword checks the `var` type keyword of a declaration that infers its type.
func (n *nodeBuilder) transformVarTypeKeyword(typeNode cst.Node) bool {
	switch cst.TypeOf(typeNode.Kind()) {
	case cst.TypeNone:
		return true
	case cst.TypeBuiltinSimpleNameReferenceNode:
		return n.expectNode(typeNode) && n.expectSignificantToken(cst.GetBuiltinSimpleNameReferenceName(n.unit, typeNode))
	case cst.TypeToken:
		return n.expectSignificantToken(typeNode)
	default:
		n.internalError(fmt.Sprintf("unexpected var type node %s", typeNode.Kind()), typeNode)
		return false
	}
}

func (n *nodeBuilder) createBuiltInTypeNode(typeNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(typeNode) {
		return nil, false
	}
	if typeNode.Kind() == cst.VAR_TYPE_DESC {
		n.internalError("createBuiltInTypeNode: unexpected var type descriptor", typeNode)
		return nil, false
	}
	name := cst.GetBuiltinSimpleNameReferenceName(n.unit, typeNode)
	if !n.expectToken(name) {
		return nil, false
	}
	return n.createBuiltInType(typeNode, n.unit.Text(name))
}

func (n *nodeBuilder) transformNilTypeDescriptor(nilTypeDescriptorNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(nilTypeDescriptorNode) || !n.expectToken(cst.GetNilTypeDescriptorOpenParenToken(n.unit, nilTypeDescriptorNode)) ||
		!n.expectToken(cst.GetNilTypeDescriptorCloseParenToken(n.unit, nilTypeDescriptorNode)) {
		return nil, false
	}
	return n.createBuiltInType(nilTypeDescriptorNode, "()")
}

// createBuiltInTypeNodeFromToken handles built-in type keywords that appear as bare tokens (e.g. `map`).
func (n *nodeBuilder) createBuiltInTypeNodeFromToken(token cst.Node) (ast.BType, bool) {
	if !n.expectSignificantToken(token) {
		return nil, false
	}
	return n.createBuiltInType(token, n.unit.Text(token))
}

func (n *nodeBuilder) createBuiltInType(typeNode cst.Node, typeText string) (ast.BType, bool) {
	typeKind, ok := n.stringToTypeKind(typeText, typeNode)
	if !ok {
		return nil, false
	}
	switch typeNode.Kind() {
	case cst.BOOLEAN_TYPE_DESC,
		cst.INT_TYPE_DESC,
		cst.BYTE_TYPE_DESC,
		cst.FLOAT_TYPE_DESC,
		cst.DECIMAL_TYPE_DESC,
		cst.STRING_TYPE_DESC,
		cst.ANY_TYPE_DESC,
		cst.NIL_TYPE_DESC,
		cst.HANDLE_TYPE_DESC,
		cst.ANYDATA_TYPE_DESC,
		cst.READONLY_TYPE_DESC,
		cst.NEVER_TYPE_DESC:
		valueType := ast.BLangValueType{}
		valueType.TypeKind = typeKind
		valueType.SetPosition(n.getPosition(typeNode))
		return &valueType, true
	default:
		builtInValueType := ast.BLangBuiltInRefTypeNode{}
		builtInValueType.TypeKind = typeKind
		builtInValueType.SetPosition(n.getPosition(typeNode))
		return &builtInValueType, true
	}
}

// remoteMethodName mangles the name of an attached remote method; `init` keeps its name so that it is still
// recognized as the initializer.
func remoteMethodName(name string) string {
	if model.Name(name) == model.USER_DEFINED_INIT_SUFFIX {
		return name
	}
	return model.RemoteMethodName(name)
}

// identifierTokenValue returns the normalized value an identifier token spells, or "" when it is absent.
func (n *nodeBuilder) identifierTokenValue(token cst.Node) string {
	if !token.IsPresent() {
		return ""
	}
	value, _ := normalizedIdentifierValue(n.unit.Text(token))
	return value
}

// createBLangNameReference transforms a name reference into its package alias and name identifiers.
func (n *nodeBuilder) createBLangNameReference(node cst.Node) (ast.IdentifierNode, ast.IdentifierNode, bool) {
	var nameToken cst.Node
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeQualifiedNameReferenceNode:
		if !n.expectNode(node) {
			return nil, nil, false
		}
		pkgAlias := n.transformModulePrefixIdentifier(cst.GetQualifiedNameReferenceModulePrefix(n.unit, node))
		if !n.expectColon(cst.GetQualifiedNameReferenceColon(n.unit, node)) {
			return nil, nil, false
		}
		name := n.transformIdentifier(cst.GetQualifiedNameReferenceIdentifier(n.unit, node))
		return pkgAlias, name, true
	case cst.TypeBuiltinSimpleNameReferenceNode:
		if !n.expectNode(node) {
			return nil, nil, false
		}
		nameToken = cst.GetBuiltinSimpleNameReferenceName(n.unit, node)
	case cst.TypeSimpleNameReferenceNode:
		if !n.expectNode(node) {
			return nil, nil, false
		}
		nameToken = cst.GetSimpleNameReferenceName(n.unit, node)
	case cst.TypeToken:
		nameToken = node
	default:
		n.internalError(fmt.Sprintf("unexpected name reference node %s", node.Kind()), node)
		return nil, nil, false
	}

	emptyStr := ""
	pkgAlias := createIdentifier(diagnostics.NewBuiltinLocation(), &emptyStr, &emptyStr)
	name := n.transformIdentifier(nameToken)
	return &pkgAlias, name, true
}

func (n *nodeBuilder) createVarRef(node cst.Node) (*ast.BLangVarRef, bool) {
	pkgAlias, name, ok := n.createBLangNameReference(node)
	if !ok {
		return nil, false
	}
	bLVarRef := &ast.BLangVarRef{}
	bLVarRef.SetPosition(n.getPosition(node))
	bLVarRef.PkgAlias = pkgAlias
	bLVarRef.VariableName = name
	return bLVarRef, true
}

// transformArguments transforms a separated list of call arguments.
func (n *nodeBuilder) transformArguments(arguments cst.Node) ([]ast.BLangExpression, bool) {
	var args []ast.BLangExpression
	for arg, separator := range n.unit.Separated(arguments) {
		args = append(args, n.transformExpr(arg))
		if !n.expectOptionalToken(separator) {
			return nil, false
		}
	}
	return args, true
}

func (n *nodeBuilder) transformParenthesizedArgList(argList cst.Node) ([]ast.BLangExpression, bool) {
	if !n.expectNode(argList) || !n.expectToken(cst.GetParenthesizedArgListOpenParenToken(n.unit, argList)) {
		return nil, false
	}
	args, ok := n.transformArguments(cst.GetParenthesizedArgListArguments(n.unit, argList))
	if !ok || !n.expectToken(cst.GetParenthesizedArgListCloseParenToken(n.unit, argList)) {
		return nil, false
	}
	return args, true
}

// createBLangInvocation creates a BLangInvocation from a name node and parenthesized arguments
func (n *nodeBuilder) createBLangInvocation(nameNode cst.Node, openParen cst.Node, arguments cst.Node, closeParen cst.Node, position diagnostics.Location) (*ast.BLangInvocation, bool) {
	bLInvocation := ast.BLangInvocation{}
	pkgAlias, name, ok := n.createBLangNameReference(nameNode)
	if !ok || !n.expectToken(openParen) {
		return nil, false
	}
	bLInvocation.PkgAlias = pkgAlias
	bLInvocation.Name = name
	args, ok := n.transformArguments(arguments)
	if !ok || !n.expectToken(closeParen) {
		return nil, false
	}
	bLInvocation.ArgExprs = args
	bLInvocation.SetPosition(position)
	return &bLInvocation, true
}

// isSimpleLiteral checks if the syntax kind is a simple literal
func isSimpleLiteral(syntaxKind cst.SyntaxKind) bool {
	switch syntaxKind {
	case cst.STRING_LITERAL, cst.NUMERIC_LITERAL, cst.BOOLEAN_LITERAL, cst.NIL_LITERAL, cst.NULL_LITERAL:
		return true
	default:
		return false
	}
}

// isType checks if the syntax kind is a type descriptor
func isType(nodeKind cst.SyntaxKind) bool {
	switch nodeKind {
	case cst.RECORD_TYPE_DESC,
		cst.OBJECT_TYPE_DESC,
		cst.NIL_TYPE_DESC,
		cst.OPTIONAL_TYPE_DESC,
		cst.ARRAY_TYPE_DESC,
		cst.INT_TYPE_DESC,
		cst.BYTE_TYPE_DESC,
		cst.FLOAT_TYPE_DESC,
		cst.DECIMAL_TYPE_DESC,
		cst.STRING_TYPE_DESC,
		cst.BOOLEAN_TYPE_DESC,
		cst.XML_TYPE_DESC,
		cst.JSON_TYPE_DESC,
		cst.HANDLE_TYPE_DESC,
		cst.ANY_TYPE_DESC,
		cst.ANYDATA_TYPE_DESC,
		cst.NEVER_TYPE_DESC,
		cst.VAR_TYPE_DESC,
		cst.SERVICE_TYPE_DESC,
		cst.MAP_TYPE_DESC,
		cst.UNION_TYPE_DESC,
		cst.ERROR_TYPE_DESC,
		cst.STREAM_TYPE_DESC,
		cst.TABLE_TYPE_DESC,
		cst.FUNCTION_TYPE_DESC,
		cst.TUPLE_TYPE_DESC,
		cst.PARENTHESISED_TYPE_DESC,
		cst.READONLY_TYPE_DESC,
		cst.DISTINCT_TYPE_DESC,
		cst.INTERSECTION_TYPE_DESC,
		cst.SINGLETON_TYPE_DESC,
		cst.TYPE_REFERENCE_TYPE_DESC:
		return true
	default:
		return false
	}
}

// getIntegerLiteral parses integer literals (decimal/hex)
func (n *nodeBuilder) getIntegerLiteral(literal cst.Node, literalTokenKind cst.SyntaxKind, textValue string) (any, bool) {
	switch literalTokenKind {
	case cst.DECIMAL_INTEGER_LITERAL_TOKEN, cst.HEX_INTEGER_LITERAL_TOKEN:
	default:
		n.internalError("unexpected integer literal token kind", literal)
		return nil, false
	}
	value, ok := balCommon.ParseIntLiteral(textValue)
	if !ok {
		n.internalError("failed to parse numeric literal", literal)
		return nil, false
	}
	return value, true
}

// withinByteRange checks if integer is in byte range (0-255)
func withinByteRange(value any) bool {
	switch v := value.(type) {
	case int64:
		return v <= 255 && v >= 0
	case int:
		return v <= 255 && v >= 0
	default:
		return false
	}
}

// isTokenInRegExp checks if token is in regexp context
func isTokenInRegExp(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.RE_LITERAL_CHAR,
		cst.RE_CONTROL_ESCAPE,
		cst.RE_NUMERIC_ESCAPE,
		cst.RE_SIMPLE_CHAR_CLASS_CODE,
		cst.RE_PROPERTY,
		cst.RE_UNICODE_SCRIPT_START,
		cst.RE_UNICODE_PROPERTY_VALUE,
		cst.RE_UNICODE_GENERAL_CATEGORY_START,
		cst.RE_UNICODE_GENERAL_CATEGORY_NAME,
		cst.RE_FLAGS_VALUE,
		cst.DIGIT,
		cst.ASTERISK_TOKEN,
		cst.PLUS_TOKEN,
		cst.QUESTION_MARK_TOKEN,
		cst.DOT_TOKEN,
		cst.OPEN_BRACE_TOKEN,
		cst.CLOSE_BRACE_TOKEN,
		cst.OPEN_BRACKET_TOKEN,
		cst.CLOSE_BRACKET_TOKEN,
		cst.OPEN_PAREN_TOKEN,
		cst.CLOSE_PAREN_TOKEN,
		cst.DOLLAR_TOKEN,
		cst.BITWISE_XOR_TOKEN,
		cst.COLON_TOKEN,
		cst.BACK_SLASH_TOKEN,
		cst.MINUS_TOKEN,
		cst.ESCAPED_MINUS_TOKEN,
		cst.PIPE_TOKEN,
		cst.COMMA_TOKEN:
		return true
	default:
		return false
	}
}

// literalText checks the tokens of a literal node and returns the literal's source text and token kind.
func (n *nodeBuilder) literalText(literal cst.Node) (string, cst.SyntaxKind, bool) {
	switch cst.TypeOf(literal.Kind()) {
	case cst.TypeBasicLiteralNode:
		literalToken := cst.GetBasicLiteralLiteralToken(n.unit, literal)
		if !n.expectNode(literal) || !n.expectToken(literalToken) {
			return "", 0, false
		}
		return n.unit.Text(literalToken), literalToken.Kind(), true
	case cst.TypeNilLiteralNode:
		if !n.expectNode(literal) || !n.expectToken(cst.GetNilLiteralOpenParenToken(n.unit, literal)) || !n.expectToken(cst.GetNilLiteralCloseParenToken(n.unit, literal)) {
			return "", 0, false
		}
		return "", cst.NIL_LITERAL, true
	case cst.TypeToken:
		if !n.expectSignificantToken(literal) {
			return "", 0, false
		}
		return n.unit.Text(literal), literal.Kind(), true
	default:
		n.internalError(fmt.Sprintf("unexpected literal node %s", literal.Kind()), literal)
		return "", 0, false
	}
}

// createSimpleLiteral creates a simple literal from a node
func (n *nodeBuilder) createSimpleLiteral(literal cst.Node) (*ast.BLangLiteral, bool) {
	textValue, literalTokenKind, ok := n.literalText(literal)
	if !ok {
		return nil, false
	}
	return n.createSimpleLiteralFromText(literal, textValue, literalTokenKind)
}

// createSimpleLiteralFromText builds a simple literal from the already-checked text of a literal node.
func (n *nodeBuilder) createSimpleLiteralFromText(literal cst.Node, textValue string, literalTokenKind cst.SyntaxKind) (*ast.BLangLiteral, bool) {
	kind := literal.Kind()
	var literalKind ast.LiteralKind
	var value any
	var originalValue *string
	var ok bool

	// TODO: Verify all types, only string type tested
	if kind == cst.NUMERIC_LITERAL {
		switch literalTokenKind {
		case cst.DECIMAL_INTEGER_LITERAL_TOKEN, cst.HEX_INTEGER_LITERAL_TOKEN:
			literalKind = ast.LiteralKindInt
			value, ok = n.getIntegerLiteral(literal, literalTokenKind, textValue)
			if !ok {
				return nil, false
			}
			originalValue = &textValue
			// TODO: can we fix below?
			if literalTokenKind == cst.HEX_INTEGER_LITERAL_TOKEN && withinByteRange(value) {
				literalKind = ast.LiteralKindByte
			}
		case cst.DECIMAL_FLOATING_POINT_LITERAL_TOKEN:
			// TODO: Check effect of mapping negative(-) numbers as unary-expr
			if balCommon.IsDecimalDiscriminated(textValue) {
				literalKind = ast.LiteralKindDecimal
			} else {
				literalKind = ast.LiteralKindFloat
			}
			value = textValue
			originalValue = &textValue
		default:
			// TODO: Check effect of mapping negative(-) numbers as unary-expr
			literalKind = ast.LiteralKindFloat
			value = balCommon.NormalizeHexFloatLiteral(textValue)
			originalValue = &textValue
		}
		numericLiteral := ast.NewBLangNumericLiteral(
			n.getPosition(literal), literalKind, value, *originalValue, false,
		)
		return &numericLiteral.BLangLiteral, true
	} else if kind == cst.BOOLEAN_LITERAL {
		literalKind = ast.LiteralKindBoolean
		value = strings.ToLower(textValue) == "true"
		originalValue = &textValue
	} else if kind == cst.STRING_LITERAL || kind == cst.XML_TEXT_CONTENT ||
		kind == cst.TEMPLATE_STRING || kind == cst.IDENTIFIER_TOKEN ||
		kind == cst.PROMPT_CONTENT || isTokenInRegExp(kind) {
		text := textValue
		if kind == cst.STRING_LITERAL {
			if len(text) > 1 && text[len(text)-1] == '"' {
				text = text[1 : len(text)-1]
			} else {
				// Missing end quote case
				text = text[1:]
			}
		}

		const identifierLiteralPrefix = "'"
		if kind == cst.IDENTIFIER_TOKEN && strings.HasPrefix(text, identifierLiteralPrefix) {
			text = text[1:]
		}

		if kind != cst.TEMPLATE_STRING && kind != cst.XML_TEXT_CONTENT &&
			kind != cst.PROMPT_CONTENT && !isTokenInRegExp(kind) {
			// Try to unescape, but handle errors gracefully
			// We may reach here when the string literal has syntax diagnostics.
			// Therefore mock the compiler with an empty string on error.
			text = unescapeBackslashEscapes(unescapeUnicodeCodepoints(text))
		}

		literalKind = ast.LiteralKindString
		value = text
		originalValue = &textValue
	} else if kind == cst.NIL_LITERAL {
		literalKind = ast.LiteralKindNil
		value = nil
		originalValue = new(string(model.NIL_VALUE))
	} else if kind == cst.NULL_LITERAL {
		originalValue = new("null")
		literalKind = ast.LiteralKindNil
	} else {
		n.internalError(fmt.Sprintf("unexpected simple literal kind: %v", kind), literal)
		return nil, false
	}
	return ast.NewBLangLiteral(n.getPosition(literal), literalKind, value, *originalValue, false), true
}

func (n *nodeBuilder) transformModulePart(modulePartNode cst.Node) *ast.BLangCompilationUnit {
	compilationUnit := ast.BLangCompilationUnit{}
	n.currentCompUnit = &compilationUnit
	defer func() { n.currentCompUnit = nil }()
	compilationUnit.SetPackageID(n.PackageID)
	pos := n.getPosition(modulePartNode)

	// The module part is above every recovery point, so its own diagnostics are reported and building continues.
	n.expectNode(modulePartNode)

	imports := cst.GetModulePartImports(n.unit, modulePartNode)
	for importDecl := range n.unit.Elements(imports) {
		compilationUnit.AddTopLevelNode(n.transformTopLevel(importDecl))
	}

	members := cst.GetModulePartMembers(n.unit, modulePartNode)
	for member := range n.unit.Elements(members) {
		compilationUnit.AddTopLevelNode(n.transformTopLevel(member))
	}

	if eofToken := cst.GetModulePartEofToken(n.unit, modulePartNode); !n.expectToken(eofToken) {
		if !eofToken.IsPresent() {
			compilationUnit.AddTopLevelNode(ast.NewBLangBadTopLevelNode(diagnostics.NewBuiltinLocation(), ast.BadTopLevelNodeMissing, nil))
		} else {
			compilationUnit.AddTopLevelNode(n.badTopLevel(eofToken))
		}
	}

	fileName := ""
	if !diagnostics.IsLocationEmpty(pos) {
		fileName = n.de().FileName(pos)
	}

	newLocation := diagnostics.NewLocation(n.de(), fileName, 0, 0)
	compilationUnit.SetPosition(newLocation)
	compilationUnit.SetPackageID(n.PackageID)

	return &compilationUnit
}

func (n *nodeBuilder) functionQualifierFlags(qualifierList cst.Node) (model.Flag, bool) {
	var flags model.Flag
	for qualifier := range n.unit.Elements(qualifierList) {
		if !n.expectSignificantToken(qualifier) {
			return 0, false
		}
		switch qualifier.Kind() {
		case cst.PUBLIC_KEYWORD:
			flags |= model.FlagPublic
		case cst.REMOTE_KEYWORD:
			flags |= model.FlagRemote
		case cst.TRANSACTIONAL_KEYWORD:
			flags |= model.FlagTransactional
		case cst.RESOURCE_KEYWORD:
			flags |= model.FlagResource
		case cst.ISOLATED_KEYWORD:
			flags |= model.FlagIsolated
		case cst.PRIVATE_KEYWORD:
			flags |= model.FlagPrivate
		default:
			n.internalError("unexpected function qualifier", qualifier)
			return 0, false
		}
	}
	return flags, true
}

func (n *nodeBuilder) populateFuncSignature(data *ast.InvokableData, funcSignature cst.Node) bool {
	if !n.expectNode(funcSignature) {
		return false
	}
	data.ParamListPosition = diagnostics.NewBuiltinLocation()
	openParen := cst.GetFunctionSignatureOpenParenToken(n.unit, funcSignature)
	closeParen := cst.GetFunctionSignatureCloseParenToken(n.unit, funcSignature)
	if !n.expectToken(openParen) {
		return false
	}
	parameters := cst.GetFunctionSignatureParameters(n.unit, funcSignature)
	for param, separator := range n.unit.Separated(parameters) {
		paramNode, ok := n.transformParameter(param)
		if !ok || !n.expectOptionalToken(separator) {
			return false
		}
		if cst.TypeOf(param.Kind()) == cst.TypeRestParameterNode {
			data.RestParam = paramNode
		} else {
			data.RequiredParams = append(data.RequiredParams, *paramNode)
		}
	}
	if !n.expectToken(closeParen) {
		return false
	}
	data.ParamListPosition = n.getPositionRange(openParen, closeParen)

	retTypeDescNode := cst.GetFunctionSignatureReturnTypeDesc(n.unit, funcSignature)
	if !retTypeDescNode.IsPresent() {
		nilReturnType := &ast.BLangValueType{TypeKind: ast.TypeKindNil}
		nilReturnType.SetPosition(diagnostics.NewBuiltinLocation())
		data.ReturnTypeDescriptor = nilReturnType
		return true
	}
	if !n.expectNode(retTypeDescNode) {
		return false
	}
	returnsKeyword := cst.GetReturnTypeDescriptorReturnsKeyword(n.unit, retTypeDescNode)
	if !n.expectToken(returnsKeyword) {
		return false
	}
	data.Flags |= model.FlagExplicitReturnTypeDescriptor
	annotations, ok := n.transformAnnotations(cst.GetReturnTypeDescriptorAnnotations(n.unit, retTypeDescNode))
	if !ok {
		return false
	}
	n.anonTypeNameSuffixes = append(n.anonTypeNameSuffixes, "return")
	data.ReturnTypeDescriptor = n.transformType(cst.GetReturnTypeDescriptorType(n.unit, retTypeDescNode))
	n.anonTypeNameSuffixes = n.anonTypeNameSuffixes[:len(n.anonTypeNameSuffixes)-1]
	data.ReturnAnnotationAttachments = append(data.ReturnAnnotationAttachments, annotations...)
	return true
}

func (n *nodeBuilder) transformFunctionDefinition(funcDefNode cst.Node) (*ast.BLangFunction, bool) {
	if !n.expectNode(funcDefNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetFunctionDefinitionMetadata(n.unit, funcDefNode))
	if !ok {
		return nil, false
	}
	bLFunction, ok := n.createFunctionNode(funcDefNode, false)
	if !ok {
		return nil, false
	}
	bLFunction.SetPosition(n.getPositionWithoutMetadata(funcDefNode))
	applyMetadata(metadata, bLFunction)
	return bLFunction, true
}

// createFunctionNode builds a function from its definition; the names of attached remote methods are mangled
// with model.RemoteMethodName.
func (n *nodeBuilder) createFunctionNode(funcDefNode cst.Node, attached bool) (*ast.BLangFunction, bool) {
	flags, ok := n.functionQualifierFlags(cst.GetFunctionDefinitionQualifierList(n.unit, funcDefNode))
	if !ok || !n.expectToken(cst.GetFunctionDefinitionFunctionKeyword(n.unit, funcDefNode)) {
		return nil, false
	}
	nameToken := cst.GetFunctionDefinitionFunctionName(n.unit, funcDefNode)
	var mapName func(string) string
	if attached && flags&model.FlagRemote != 0 {
		mapName = remoteMethodName
	}
	name := n.transformIdentifierWith(nameToken, mapName, underscoreKeywordMessage)
	if relativeResourcePath := cst.GetFunctionDefinitionRelativeResourcePath(n.unit, funcDefNode); n.unit.Len(relativeResourcePath) > 0 {
		n.unimplemented("transformFunctionDefinition: resource functions not yet supported", funcDefNode)
		return nil, false
	}
	data := ast.InvokableData{Name: name, Flags: flags}
	n.anonTypeNameSuffixes = append(n.anonTypeNameSuffixes, n.identifierTokenValue(nameToken))
	defer func() {
		n.anonTypeNameSuffixes = n.anonTypeNameSuffixes[:len(n.anonTypeNameSuffixes)-1]
	}()
	if !n.populateFuncSignature(&data, cst.GetFunctionDefinitionFunctionSignature(n.unit, funcDefNode)) {
		return nil, false
	}
	if !n.populateFunctionBody(&data, cst.GetFunctionDefinitionFunctionBody(n.unit, funcDefNode)) {
		return nil, false
	}
	return ast.NewBLangFunction(data), true
}

func (n *nodeBuilder) populateFunctionBody(data *ast.InvokableData, funcBody cst.Node) bool {
	if !funcBody.IsPresent() {
		data.Flags |= model.FlagInterface
		return true
	}
	body, ok := n.transformFunctionBody(funcBody)
	if !ok {
		return false
	}
	data.Body = body
	if funcBody.Kind() == cst.EXTERNAL_FUNCTION_BODY {
		data.Flags |= model.FlagNative
	}
	return true
}

func (n *nodeBuilder) transformFunctionBody(funcBody cst.Node) (ast.FunctionBodyNode, bool) {
	switch cst.TypeOf(funcBody.Kind()) {
	case cst.TypeFunctionBodyBlockNode:
		return n.transformFunctionBodyBlock(funcBody)
	case cst.TypeExternalFunctionBodyNode:
		return n.transformExternalFunctionBody(funcBody)
	case cst.TypeExpressionFunctionBodyNode:
		return n.transformExpressionFunctionBody(funcBody)
	default:
		n.internalError(fmt.Sprintf("transformFunctionBody: unsupported node kind %s", funcBody.Kind()), funcBody)
		return nil, false
	}
}

func (n *nodeBuilder) transformParameter(param cst.Node) (*ast.BLangVariable, bool) {
	paramNode, parts, ok := n.paramPartsOf(param)
	if !ok {
		n.internalError(fmt.Sprintf("transformParameter: unsupported node kind %s", param.Kind()), param)
		return nil, false
	}
	return n.createParameter(paramNode, parts)
}

func (n *nodeBuilder) transformImportDeclaration(importDeclarationNode cst.Node) (*ast.BLangImportPackage, bool) {
	if !n.expectNode(importDeclarationNode) || !n.expectToken(cst.GetImportDeclarationImportKeyword(n.unit, importDeclarationNode)) {
		return nil, false
	}
	orgNameNode := cst.GetImportDeclarationOrgName(n.unit, importDeclarationNode)
	var orgNameToken cst.Node
	if orgNameNode.IsPresent() {
		orgNameToken = cst.GetImportOrgNameOrgName(n.unit, orgNameNode)
		if !n.expectNode(orgNameNode) || !n.expectToken(orgNameToken) || !n.expectToken(cst.GetImportOrgNameSlashToken(n.unit, orgNameNode)) {
			return nil, false
		}
	}

	position := n.getPosition(importDeclarationNode)

	var pkgNameComps []ast.BLangIdentifier
	moduleNames := cst.GetImportDeclarationModuleName(n.unit, importDeclarationNode)
	for name, separator := range n.unit.Separated(moduleNames) {
		if !n.expectToken(name) {
			return nil, false
		}
		nameText := n.unit.Text(name)
		pkgNameComps = append(pkgNameComps, createIdentifier(n.getPosition(name), &nameText, &nameText))
		if !n.expectOptionalToken(separator) {
			return nil, false
		}
	}

	importDcl := &ast.BLangImportPackage{}
	importDcl.SetPosition(position)
	importDcl.PkgNameComps = pkgNameComps

	var orgNamePos diagnostics.Location
	if orgNameNode.IsPresent() {
		orgNamePos = n.getPosition(orgNameNode)
	}
	var orgNameStr *string
	if orgNameToken.IsPresent() {
		text := n.unit.Text(orgNameToken)
		orgNameStr = &text
	}
	orgIdentifier := createIdentifier(orgNamePos, orgNameStr, orgNameStr)
	importDcl.OrgName = &orgIdentifier

	emptyVersion := createIdentifier(diagnostics.NewBuiltinLocation(), nil, nil)
	importDcl.Version = &emptyVersion

	prefixNode := cst.GetImportDeclarationPrefix(n.unit, importDeclarationNode)
	if !prefixNode.IsPresent() {
		if len(pkgNameComps) == 0 {
			n.internalError("import declaration has no module name", importDeclarationNode)
			return nil, false
		}
		lastPkgComp := &pkgNameComps[len(pkgNameComps)-1]
		importDcl.Alias = lastPkgComp
	} else {
		prefix := cst.GetImportPrefixPrefix(n.unit, prefixNode)
		if !n.expectNode(prefixNode) || !n.expectToken(cst.GetImportPrefixAsKeyword(n.unit, prefixNode)) || !n.expectToken(prefix) {
			return nil, false
		}
		if prefix.Kind() == cst.UNDERSCORE_KEYWORD {
			aliasIdent := n.createIgnoreIdentifier(prefix)
			importDcl.Alias = &aliasIdent
		} else {
			prefixText := n.unit.Text(prefix)
			aliasIdent := createIdentifier(n.getPosition(prefix), &prefixText, &prefixText)
			importDcl.Alias = &aliasIdent
		}
	}

	if !n.expectToken(cst.GetImportDeclarationSemicolon(n.unit, importDeclarationNode)) {
		return nil, false
	}
	return importDcl, true
}

func publicFlag(visibilityQualifier cst.Node) model.Flag {
	if visibilityQualifier.IsPresent() && visibilityQualifier.Kind() == cst.PUBLIC_KEYWORD {
		return model.FlagPublic
	}
	return 0
}

func (n *nodeBuilder) transformListenerDeclaration(listenerDeclarationNode cst.Node) (*ast.BLangVariableDef, bool) {
	if !n.expectNode(listenerDeclarationNode) {
		return nil, false
	}
	metadataNode := cst.GetListenerDeclarationMetadata(n.unit, listenerDeclarationNode)
	metadata, ok := n.transformMetadata(metadataNode)
	if !ok {
		return nil, false
	}
	if len(metadata.annotations) > 0 {
		annotations := cst.GetMetadataAnnotations(n.unit, metadataNode)
		n.unimplemented("transformListenerDeclaration: annotations not yet supported", n.unit.At(annotations, 0))
		return nil, false
	}
	visQual := cst.GetListenerDeclarationVisibilityQualifier(n.unit, listenerDeclarationNode)
	if !n.expectOptionalSignificantToken(visQual) || !n.expectToken(cst.GetListenerDeclarationListenerKeyword(n.unit, listenerDeclarationNode)) {
		return nil, false
	}

	pos := n.getPositionWithoutMetadata(listenerDeclarationNode)
	typeDesc := cst.GetListenerDeclarationTypeDescriptor(n.unit, listenerDeclarationNode)
	isDeclaredWithVar := !typeDesc.IsPresent()
	var typeNode ast.BType
	if !isDeclaredWithVar {
		typeNode = n.transformType(typeDesc)
	}
	identifier := n.transformIdentifier(cst.GetListenerDeclarationVariableName(n.unit, listenerDeclarationNode))
	if !n.expectToken(cst.GetListenerDeclarationEqualsToken(n.unit, listenerDeclarationNode)) {
		return nil, false
	}
	initializer := cst.GetListenerDeclarationInitializer(n.unit, listenerDeclarationNode)
	if !initializer.IsPresent() {
		n.internalError("listener declaration has no initializer", listenerDeclarationNode)
		return nil, false
	}
	expr := n.transformExpr(initializer)
	if !n.expectToken(cst.GetListenerDeclarationSemicolonToken(n.unit, listenerDeclarationNode)) {
		return nil, false
	}
	flags := model.FlagFinal | model.FlagListener | publicFlag(visQual)
	bLSimpleVar := ast.NewBLangVariable(pos, identifier, typeNode, expr, isDeclaredWithVar, flags)
	bLSimpleVar.SetPosition(pos)
	bLSimpleVar.MarkdownDocumentationAttachment = metadata.documentation
	return newModuleVariableDef(bLSimpleVar), true
}

func isAllowedDistinctTypeDescriptor(kind cst.SyntaxKind) bool {
	switch kind {
	case cst.OBJECT_TYPE_DESC, cst.ERROR_TYPE_DESC, cst.SIMPLE_NAME_REFERENCE, cst.QUALIFIED_NAME_REFERENCE, cst.IDENTIFIER_TOKEN:
		return true
	default:
		return false
	}
}

func (n *nodeBuilder) transformTypeDefinition(typeDefinitionNode cst.Node) (*ast.BLangTypeDefinition, bool) {
	if !n.expectNode(typeDefinitionNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetTypeDefinitionMetadata(n.unit, typeDefinitionNode))
	if !ok {
		return nil, false
	}
	visibility := cst.GetTypeDefinitionVisibilityQualifier(n.unit, typeDefinitionNode)
	if !n.expectOptionalSignificantToken(visibility) || !n.expectToken(cst.GetTypeDefinitionTypeKeyword(n.unit, typeDefinitionNode)) {
		return nil, false
	}
	identifierNode := n.transformIdentifier(cst.GetTypeDefinitionTypeName(n.unit, typeDefinitionNode))
	flags := publicFlag(visibility)
	typeDescriptorNode := cst.GetTypeDefinitionTypeDescriptor(n.unit, typeDefinitionNode)
	var distinctTypeDescriptorNode cst.Node
	if cst.TypeOf(typeDescriptorNode.Kind()) == cst.TypeDistinctTypeDescriptorNode {
		distinctTypeDescriptorNode = typeDescriptorNode
		flags |= model.FlagDistinct
	}
	typeDef := ast.NewBLangTypeDefinitionWithData(n.getPositionWithoutMetadata(typeDefinitionNode), identifierNode, ast.TypeData{}, metadata.documentation, flags)
	n.anonTypeNameSuffixes = append(n.anonTypeNameSuffixes, typeDef.Name.GetValue())
	typeData, ok := n.transformTypeDefinitionDescriptor(typeDescriptorNode, distinctTypeDescriptorNode)
	n.anonTypeNameSuffixes = n.anonTypeNameSuffixes[:len(n.anonTypeNameSuffixes)-1]
	if !ok || !n.expectToken(cst.GetTypeDefinitionSemicolonToken(n.unit, typeDefinitionNode)) {
		return nil, false
	}
	typeDef.SetTypeData(typeData)
	typeDef.SetPosition(n.getPositionWithoutMetadata(typeDefinitionNode))
	addAnnotationAttachments(metadata.annotations, typeDef)
	return typeDef, true
}

func (n *nodeBuilder) transformTypeDefinitionDescriptor(typeDescriptorNode cst.Node, distinctTypeDescriptorNode cst.Node) (ast.TypeData, bool) {
	if !distinctTypeDescriptorNode.IsPresent() {
		return ast.TypeData{TypeDescriptor: n.transformType(typeDescriptorNode)}, true
	}
	if !n.expectNode(distinctTypeDescriptorNode) || !n.expectToken(cst.GetDistinctTypeDescriptorDistinctKeyword(n.unit, distinctTypeDescriptorNode)) {
		return ast.TypeData{}, false
	}
	innerTypeDescriptorNode := cst.GetDistinctTypeDescriptorTypeDescriptor(n.unit, distinctTypeDescriptorNode)
	if !innerTypeDescriptorNode.IsPresent() || !isAllowedDistinctTypeDescriptor(innerTypeDescriptorNode.Kind()) {
		if innerTypeDescriptorNode.IsPresent() {
			n.transformType(innerTypeDescriptorNode)
		}
		n.cx.SyntaxError("only object and error types can be distinct", n.getPosition(distinctTypeDescriptorNode))
		neverType := &ast.BLangValueType{TypeKind: ast.TypeKindNever}
		neverType.SetPosition(n.getPosition(distinctTypeDescriptorNode))
		return ast.TypeData{TypeDescriptor: neverType}, true
	}
	return ast.TypeData{TypeDescriptor: n.transformTypeUnder(innerTypeDescriptorNode, distinctTypeDescriptorNode.Kind())}, true
}

func (n *nodeBuilder) transformServiceDeclaration(serviceDeclarationNode cst.Node) (*ast.BLangService, bool) {
	if !n.expectNode(serviceDeclarationNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetServiceDeclarationMetadata(n.unit, serviceDeclarationNode))
	if !ok {
		return nil, false
	}
	flags, ok := n.serviceQualifierFlags(serviceDeclarationNode)
	if !ok || !n.expectToken(cst.GetServiceDeclarationServiceKeyword(n.unit, serviceDeclarationNode)) {
		return nil, false
	}
	service := ast.NewBLangServiceWithFlags(flags)
	service.SetPosition(n.getPositionWithoutMetadata(serviceDeclarationNode))
	applyMetadata(metadata, &service)

	if typeDesc := cst.GetServiceDeclarationTypeDescriptor(n.unit, serviceDeclarationNode); typeDesc.IsPresent() {
		service.SetTypeData(ast.TypeData{TypeDescriptor: n.transformType(typeDesc)})
	}

	if !n.populateServiceAttachPoint(&service, serviceDeclarationNode) ||
		!n.expectToken(cst.GetServiceDeclarationOnKeyword(n.unit, serviceDeclarationNode)) ||
		!n.populateServiceAttachedExprs(&service, serviceDeclarationNode) ||
		!n.expectToken(cst.GetServiceDeclarationOpenBraceToken(n.unit, serviceDeclarationNode)) {
		return nil, false
	}

	members := n.collectClassDefnMembers(cst.GetServiceDeclarationMembers(n.unit, serviceDeclarationNode), false)
	if !n.expectToken(cst.GetServiceDeclarationCloseBraceToken(n.unit, serviceDeclarationNode)) ||
		!n.expectOptionalToken(cst.GetServiceDeclarationSemicolonToken(n.unit, serviceDeclarationNode)) {
		return nil, false
	}
	service.Fields = members.Fields
	service.Methods = members.Methods
	service.InitFunction = members.InitFunction
	service.ResourceMethods = members.ResourceMethods
	service.BadTopLevelNodes = members.BadTopLevelNodes
	if len(members.UnresolvedInclusions) > 0 {
		// Parser should catch these
		n.cx.InternalError("unexpected inclusions in service decl", members.UnresolvedInclusions[0].GetPosition())
		return nil, false
	}

	return &service, true
}

// serviceQualifierFlags reads the user-controllable qualifiers from the
// service declaration. The `service` flag is already set by NewBLangServiceWithFlags.
func (n *nodeBuilder) serviceQualifierFlags(node cst.Node) (model.Flag, bool) {
	var flags model.Flag
	quals := cst.GetServiceDeclarationQualifiers(n.unit, node)
	for qual := range n.unit.Elements(quals) {
		if !n.expectSignificantToken(qual) {
			return 0, false
		}
		if qual.Kind() == cst.ISOLATED_KEYWORD {
			flags |= model.FlagIsolated
		}
	}
	return flags, true
}

func (n *nodeBuilder) populateServiceAttachPoint(service *ast.BLangService, node cst.Node) bool {
	paths := cst.GetServiceDeclarationAbsoluteResourcePath(n.unit, node)
	if n.unit.Len(paths) > 0 {
		service.AbsoluteResourcePath = []ast.BLangIdentifier{}
	}
	for seg := range n.unit.Elements(paths) {
		if seg.Kind() == cst.STRING_LITERAL {
			literal, ok := n.createSimpleLiteral(seg)
			if !ok {
				return false
			}
			service.AttachPointLiteral = literal
			continue
		}
		tok := seg
		if !seg.IsToken() {
			n.cx.InternalError("unexpected node in service attach point", n.getPosition(seg))
			return false
		}
		if !n.expectSignificantToken(tok) {
			return false
		}
		switch tok.Kind() {
		case cst.IDENTIFIER_TOKEN:
			// A path segment is a string, so `'_` is the segment `_`.
			ident, ok := n.createUnquotedBLangIdentifier(tok)
			if !ok {
				return false
			}
			service.AbsoluteResourcePath = append(service.AbsoluteResourcePath, ident)
		case cst.SLASH_TOKEN:
			// Slash tokens between segments are ignored.
		default:
			n.cx.InternalError(fmt.Sprintf("unexpected token in service attach point: %v", tok.Kind()), n.getPosition(tok))
			return false
		}
	}
	return true
}

func (n *nodeBuilder) populateServiceAttachedExprs(service *ast.BLangService, node cst.Node) bool {
	exprs := cst.GetServiceDeclarationExpressions(n.unit, node)
	if n.unit.Len(exprs) > 0 {
		service.AttachedExprsPosition = n.getPositionRange(n.unit.At(exprs, 0), n.unit.At(exprs, n.unit.Len(exprs)-1))
	}
	for expr, separator := range n.unit.Separated(exprs) {
		service.AttachedExprs = append(service.AttachedExprs, n.transformExpr(expr))
		if !n.expectOptionalToken(separator) {
			return false
		}
	}
	return true
}

type classDefnMembers struct {
	Fields               []*ast.BLangVariable
	Methods              map[string]*ast.BLangFunction
	InitFunction         *ast.BLangFunction
	ResourceMethods      []*ast.BLangResourceMethod
	UnresolvedInclusions []*ast.BLangUserDefinedType
	BadTopLevelNodes     []*ast.BLangBadTopLevelNode
}

func newClassDefnMembers() classDefnMembers {
	return classDefnMembers{Methods: map[string]*ast.BLangFunction{}}
}

// collectClassDefnMembers is the member recovery point: a member that fails to build is replaced by a bad member.
func (n *nodeBuilder) collectClassDefnMembers(memberNodes cst.Node, isReadonly bool) classDefnMembers {
	members := newClassDefnMembers()
	for member := range n.unit.Elements(memberNodes) {
		if !n.addCollectedMember(&members, member, isReadonly) {
			members.BadTopLevelNodes = append(members.BadTopLevelNodes, n.badTopLevel(member))
		}
	}
	return members
}

func (n *nodeBuilder) addCollectedMember(members *classDefnMembers, member cst.Node, isReadonly bool) bool {
	switch cst.TypeOf(member.Kind()) {
	case cst.TypeObjectFieldNode:
		field, ok := n.transformClassField(member, isReadonly)
		if !ok {
			return false
		}
		members.Fields = append(members.Fields, field)
		return true
	case cst.TypeFunctionDefinition:
		if member.Kind() == cst.RESOURCE_ACCESSOR_DEFINITION {
			return n.addCollectedResourceMethod(members, member)
		}
		return n.addCollectedMethod(members, member)
	case cst.TypeTypeReferenceNode:
		inclusion, ok := n.transformTypeReference(member)
		if !ok {
			return false
		}
		members.UnresolvedInclusions = append(members.UnresolvedInclusions, inclusion)
		return true
	default:
		n.rejectNode(member, "collectClassDefnMembers: unsupported member kind")
		return false
	}
}

func (n *nodeBuilder) transformTypeReference(typeReferenceNode cst.Node) (*ast.BLangUserDefinedType, bool) {
	if !n.expectNode(typeReferenceNode) || !n.expectToken(cst.GetTypeReferenceAsteriskToken(n.unit, typeReferenceNode)) {
		return nil, false
	}
	typeRef, ok := n.transformTypeReferenceName(cst.GetTypeReferenceTypeName(n.unit, typeReferenceNode))
	if !ok || !n.expectToken(cst.GetTypeReferenceSemicolonToken(n.unit, typeReferenceNode)) {
		return nil, false
	}
	return typeRef, true
}

func (n *nodeBuilder) addCollectedResourceMethod(members *classDefnMembers, funcDef cst.Node) bool {
	rm, ok := n.createResourceMethodNode(funcDef)
	if !ok {
		return false
	}
	members.ResourceMethods = append(members.ResourceMethods, rm)
	return true
}

func (n *nodeBuilder) addCollectedMethod(members *classDefnMembers, funcDef cst.Node) bool {
	if !n.expectNode(funcDef) {
		return false
	}
	metadata, ok := n.transformMetadata(cst.GetFunctionDefinitionMetadata(n.unit, funcDef))
	if !ok {
		return false
	}
	bLFunction, ok := n.createFunctionNode(funcDef, true)
	if !ok {
		return false
	}
	bLFunction.SetPosition(n.getPositionWithoutMetadata(funcDef))
	bLFunction.SetAttached()
	applyMetadata(metadata, bLFunction)

	funcName := bLFunction.Name.GetValue()
	if model.Name(funcName) == model.USER_DEFINED_INIT_SUFFIX {
		if members.InitFunction != nil {
			n.cx.SyntaxError("redeclared symbol 'init'", bLFunction.GetPosition())
			return true
		}
		members.InitFunction = bLFunction
		return true
	}
	if _, exists := members.Methods[funcName]; exists {
		n.cx.SyntaxError("redeclared symbol '"+model.StripRemotePrefix(funcName)+"'", bLFunction.GetPosition())
		return true
	}
	members.Methods[funcName] = bLFunction
	return true
}

func (n *nodeBuilder) transformConstantDeclaration(constantDeclarationNode cst.Node) (*ast.BLangVariableDef, bool) {
	if !n.expectNode(constantDeclarationNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetConstantDeclarationMetadata(n.unit, constantDeclarationNode))
	if !ok {
		return nil, false
	}
	visibility := cst.GetConstantDeclarationVisibilityQualifier(n.unit, constantDeclarationNode)
	if !n.expectOptionalSignificantToken(visibility) || !n.expectToken(cst.GetConstantDeclarationConstKeyword(n.unit, constantDeclarationNode)) {
		return nil, false
	}
	var typeNode ast.BType
	if typeDescriptor := cst.GetConstantDeclarationTypeDescriptor(n.unit, constantDeclarationNode); typeDescriptor.IsPresent() {
		typeNode = n.transformType(typeDescriptor)
	}
	nameIdentifier := n.transformIdentifier(cst.GetConstantDeclarationVariableName(n.unit, constantDeclarationNode))
	if !n.expectToken(cst.GetConstantDeclarationEqualsToken(n.unit, constantDeclarationNode)) {
		return nil, false
	}
	initializer := n.transformExpr(cst.GetConstantDeclarationInitializer(n.unit, constantDeclarationNode))
	if !n.expectToken(cst.GetConstantDeclarationSemicolonToken(n.unit, constantDeclarationNode)) {
		return nil, false
	}
	constantNode := ast.NewBLangVariable(
		n.getPositionWithoutMetadata(constantDeclarationNode),
		nameIdentifier,
		typeNode,
		initializer,
		false,
		publicFlag(visibility)|model.FlagConstant,
	)
	constantNode.SetPosition(n.getPositionWithoutMetadata(constantDeclarationNode))
	applyMetadata(metadata, constantNode)
	return newModuleVariableDef(constantNode), true
}

type paramParts struct {
	annotations cst.Node
	asterisk    cst.Node
	typeName    cst.Node
	ellipsis    cst.Node
	paramName   cst.Node
	equals      cst.Node
	defaultExpr cst.Node
	flags       model.Flag
	kind        cst.SyntaxKind
}

// expectParamTokenBefore checks the `*` of an included record parameter. The parser leaves the slot empty when
// it could not parse one, and then reports the error inside the parameter's type.
func (n *nodeBuilder) expectParamTokenBefore(parts paramParts) bool {
	return parts.kind != cst.INCLUDED_RECORD_PARAM || n.expectOptionalSignificantToken(parts.asterisk)
}

// expectParamTokenAfter checks the token that follows the type of a rest parameter.
func (n *nodeBuilder) expectParamTokenAfter(parts paramParts) bool {
	return parts.kind != cst.REST_PARAM || n.expectToken(parts.ellipsis)
}

// transformParamDefault checks the `=` of a defaultable parameter and transforms its default expression.
func (n *nodeBuilder) transformParamDefault(paramNode cst.Node, parts paramParts) (ast.BLangExpression, bool) {
	if parts.kind != cst.DEFAULTABLE_PARAM {
		return nil, true
	}
	if !n.expectToken(parts.equals) {
		return nil, false
	}
	if !parts.defaultExpr.IsPresent() {
		n.internalError("defaultable parameter has no default expression", paramNode)
		return nil, false
	}
	return n.transformExpr(parts.defaultExpr), true
}

func (n *nodeBuilder) createParameter(paramNode cst.Node, parts paramParts) (*ast.BLangVariable, bool) {
	if !n.expectNode(paramNode) {
		return nil, false
	}
	attachments, ok := n.transformAnnotations(parts.annotations)
	if !ok || !n.expectParamTokenBefore(parts) {
		return nil, false
	}
	paramName := parts.paramName
	if paramName.IsPresent() {
		n.anonTypeNameSuffixes = append(n.anonTypeNameSuffixes, n.unit.Text(paramName))
		defer func() {
			n.anonTypeNameSuffixes = n.anonTypeNameSuffixes[:len(n.anonTypeNameSuffixes)-1]
		}()
	}
	declaredWithVar := isDeclaredWithVar(parts.typeName)
	var typeNode ast.BType
	if !declaredWithVar {
		typeNode = n.transformType(parts.typeName)
	} else if !n.transformVarTypeKeyword(parts.typeName) {
		return nil, false
	}
	if !n.expectParamTokenAfter(parts) {
		return nil, false
	}
	identifier := n.transformIdentifier(paramName)
	defaultExpr, ok := n.transformParamDefault(paramNode, parts)
	if !ok {
		return nil, false
	}
	var expr ast.BLangActionOrExpression
	if defaultExpr != nil {
		expr = defaultExpr
	}
	var namePos diagnostics.Location
	if paramName.IsPresent() {
		namePos = n.getPosition(paramName)
	}
	simpleVar := ast.NewBLangVariable(namePos, identifier, typeNode, expr, declaredWithVar, parts.flags)
	addAnnotationAttachments(attachments, simpleVar)
	simpleVar.SetPosition(n.getPosition(paramNode))
	if paramName.IsPresent() {
		simpleVar.Name.SetPosition(n.getPosition(paramName))
	} else if diagnostics.IsLocationEmpty(simpleVar.Name.GetPosition()) {
		// Param doesn't have a name and also is not a missing node
		// Therefore, assigning the built-in location
		simpleVar.Name.SetPosition(diagnostics.NewBuiltinLocation())
	}
	return simpleVar, true
}

func (n *nodeBuilder) transformModuleVariableDeclaration(moduleVariableDeclarationNode cst.Node) (*ast.BLangVariableDef, bool) {
	if !n.expectNode(moduleVariableDeclarationNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetModuleVariableDeclarationMetadata(n.unit, moduleVariableDeclarationNode))
	if !ok {
		return nil, false
	}
	pos := n.getPositionWithoutMetadata(moduleVariableDeclarationNode)
	flags, ok := n.moduleVariableFlags(moduleVariableDeclarationNode)
	if !ok {
		return nil, false
	}
	typedBindingPattern := cst.GetModuleVariableDeclarationTypedBindingPattern(n.unit, moduleVariableDeclarationNode)
	if !n.expectNode(typedBindingPattern) {
		return nil, false
	}
	typeDesc := cst.GetTypedBindingPatternTypeDescriptor(n.unit, typedBindingPattern)
	isDeclaredWithVar := typeDesc.IsPresent() && isDeclaredWithVar(typeDesc)
	var typeNode ast.BType
	if typeDesc.IsPresent() && !isDeclaredWithVar {
		typeNode = n.transformType(typeDesc)
	} else if !n.transformVarTypeKeyword(typeDesc) {
		return nil, false
	}
	if flags.Has(model.FlagConfigurable) && !n.checkConfigurableTypedBindingPattern(typedBindingPattern, isDeclaredWithVar) {
		return nil, false
	}
	bindingPattern := cst.GetTypedBindingPatternBindingPattern(n.unit, typedBindingPattern)
	if flags.Has(model.FlagIsolated) && cst.TypeOf(bindingPattern.Kind()) != cst.TypeCaptureBindingPatternNode {
		if n.expectNode(bindingPattern) {
			n.cx.SyntaxError("isolated variable must be declared with a variable name", n.getPosition(bindingPattern))
		}
		return nil, false
	}
	// The variables of a binding pattern take the declaration's qualifiers
	name, pattern, ok := n.transformDeclaredBindingPattern(bindingPattern, pos, flags)
	if !ok || !n.expectOptionalToken(cst.GetModuleVariableDeclarationEqualsToken(n.unit, moduleVariableDeclarationNode)) {
		return nil, false
	}
	if pattern != nil {
		// The root holds the initializer's value: nothing may assign it, and no other module may refer to it
		flags = flags&^model.FlagPublic | model.FlagFinal
	}
	var expr ast.BLangActionOrExpression
	if initializer := cst.GetModuleVariableDeclarationInitializer(n.unit, moduleVariableDeclarationNode); initializer.IsPresent() {
		initExpr := n.transformExpr(initializer)
		if flags.Has(model.FlagConfigurable) {
			initExpr = configurableInitializer(initExpr)
		}
		expr = initExpr
	}
	if !n.expectToken(cst.GetModuleVariableDeclarationSemicolonToken(n.unit, moduleVariableDeclarationNode)) {
		return nil, false
	}
	simpleVar := ast.NewBLangVariable(pos, name, typeNode, expr, isDeclaredWithVar, flags)
	simpleVar.SetPosition(pos)
	def := newModuleVariableDef(simpleVar)
	def.Pattern = pattern

	if simpleVar.IsDeclaredWithVar && simpleVar.TypeNode() == nil && simpleVar.Expr == nil {
		n.cx.SyntaxError("var-declared module variable must have an initializer expression for type inference", pos)
		return def, true
	}
	applyMetadata(metadata, simpleVar)
	return def, true
}

// newModuleVariableDef wraps a module variable or constant in the definition the module holds it as.
func newModuleVariableDef(variable *ast.BLangVariable) *ast.BLangVariableDef {
	def := &ast.BLangVariableDef{Var: variable}
	def.SetPosition(variable.GetPosition())
	return def
}

// configurableInitializer returns the initializer of a configurable variable: `?` as it is,
// and a default value wrapped so that it can carry the closure desugar evaluates it in.
func configurableInitializer(expr ast.BLangExpression) ast.BLangExpression {
	if _, required := expr.(*ast.BLangRequiredDefaultValueExpr); required {
		return expr
	}
	wrapper := &ast.BLangConfigurableDefaultExpr{Expr: expr}
	wrapper.SetPosition(expr.GetPosition())
	return wrapper
}

// checkConfigurableTypedBindingPattern reports a configurable variable declared with `var` or
// with a binding pattern other than a variable name.
func (n *nodeBuilder) checkConfigurableTypedBindingPattern(typedBindingPattern cst.Node, isDeclaredWithVar bool) bool {
	if isDeclaredWithVar {
		n.cx.SyntaxError("configurable variable must have an explicit type descriptor", n.getPosition(cst.GetTypedBindingPatternTypeDescriptor(n.unit, typedBindingPattern)))
		return false
	}
	bindingPattern := cst.GetTypedBindingPatternBindingPattern(n.unit, typedBindingPattern)
	if cst.TypeOf(bindingPattern.Kind()) != cst.TypeCaptureBindingPatternNode {
		if !n.expectNode(bindingPattern) {
			return false
		}
		n.cx.SyntaxError("configurable variable must be declared with a variable name", n.getPosition(bindingPattern))
		return false
	}
	return true
}

func (n *nodeBuilder) moduleVariableFlags(node cst.Node) (model.Flag, bool) {
	visibility := cst.GetModuleVariableDeclarationVisibilityQualifier(n.unit, node)
	if !n.expectOptionalSignificantToken(visibility) {
		return 0, false
	}
	flags := publicFlag(visibility)
	qualifiers := cst.GetModuleVariableDeclarationQualifiers(n.unit, node)
	for qualifier := range n.unit.Elements(qualifiers) {
		if !n.expectSignificantToken(qualifier) {
			return 0, false
		}
		switch qualifier.Kind() {
		case cst.FINAL_KEYWORD:
			flags |= model.FlagFinal
		case cst.ISOLATED_KEYWORD:
			flags |= model.FlagIsolated
		case cst.CONFIGURABLE_KEYWORD:
			flags |= model.FlagConfigurable | model.FlagFinal
		default:
			n.internalError("unexpected module variable qualifier", qualifier)
			return 0, false
		}
	}
	return flags, true
}

func (n *nodeBuilder) transformAnnotationDeclaration(annotationDeclarationNode cst.Node) (*ast.BLangAnnotation, bool) {
	if !n.expectNode(annotationDeclarationNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetAnnotationDeclarationMetadata(n.unit, annotationDeclarationNode))
	if !ok {
		return nil, false
	}
	visibility := cst.GetAnnotationDeclarationVisibilityQualifier(n.unit, annotationDeclarationNode)
	constKeyword := cst.GetAnnotationDeclarationConstKeyword(n.unit, annotationDeclarationNode)
	if !n.expectOptionalSignificantToken(visibility) || !n.expectOptionalSignificantToken(constKeyword) ||
		!n.expectToken(cst.GetAnnotationDeclarationAnnotationKeyword(n.unit, annotationDeclarationNode)) {
		return nil, false
	}
	flags := publicFlag(visibility)
	if constKeyword.IsPresent() {
		flags |= model.FlagConstant
	}
	var typeDescriptor ast.TypeDescriptor
	if typeDesc := cst.GetAnnotationDeclarationTypeDescriptor(n.unit, annotationDeclarationNode); typeDesc.IsPresent() {
		typeDescriptor = n.transformType(typeDesc)
	}
	name := n.transformIdentifier(cst.GetAnnotationDeclarationAnnotationTag(n.unit, annotationDeclarationNode))
	if !n.expectOptionalToken(cst.GetAnnotationDeclarationOnKeyword(n.unit, annotationDeclarationNode)) {
		return nil, false
	}
	annotation := ast.NewBLangAnnotation(
		n.getPositionWithoutMetadata(annotationDeclarationNode),
		name,
		typeDescriptor,
		flags,
	)
	attachPoints := cst.GetAnnotationDeclarationAttachPoints(n.unit, annotationDeclarationNode)
	for attachPoint, separator := range n.unit.Separated(attachPoints) {
		attachPointNode := attachPoint
		if cst.TypeOf(attachPoint.Kind()) != cst.TypeAnnotationAttachPointNode {
			n.internalError(fmt.Sprintf("unexpected annotation attach point node %s", attachPoint.Kind()), attachPoint)
			return nil, false
		}
		point, ok := n.createAnnotationAttachPoint(attachPointNode)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		annotation.AddAttachPoint(point)
	}
	if !n.expectToken(cst.GetAnnotationDeclarationSemicolonToken(n.unit, annotationDeclarationNode)) {
		return nil, false
	}
	applyMetadata(metadata, annotation)
	return annotation, true
}

func (n *nodeBuilder) createAnnotationAttachPoint(annotationAttachPointNode cst.Node) (ast.AttachPoint, bool) {
	sourceKeyword := cst.GetAnnotationAttachPointSourceKeyword(n.unit, annotationAttachPointNode)
	if !n.expectNode(annotationAttachPointNode) || !n.expectOptionalSignificantToken(sourceKeyword) {
		return ast.AttachPoint{}, false
	}
	parts := []string{}
	identifiers := cst.GetAnnotationAttachPointIdentifiers(n.unit, annotationAttachPointNode)
	for identifier := range n.unit.Elements(identifiers) {
		if !n.expectToken(identifier) {
			return ast.AttachPoint{}, false
		}
		parts = append(parts, n.unit.Text(identifier))
	}
	point, ok := annotationAttachPointFromParts(parts)
	if !ok {
		n.cx.SyntaxError("unknown annotation attach point '"+strings.Join(parts, " ")+"'", n.getPosition(annotationAttachPointNode))
	}
	return ast.AttachPoint{
		Point:  point,
		Source: sourceKeyword.IsPresent(),
	}, true
}

// annotationAttachPointFromParts maps the space-separated source spelling of an
// annotation attach point to its Point. This is the inverse of Point.String(),
// but keyed on the spelled-out source form (e.g. "object function"), which
// differs from the canonical key (e.g. "objectfunction").
func annotationAttachPointFromParts(parts []string) (ast.Point, bool) {
	switch strings.Join(parts, " ") {
	case "type":
		return ast.PointType, true
	case "object":
		return ast.PointObject, true
	case "function":
		return ast.PointFunction, true
	case "object function":
		return ast.PointObjectMethod, true
	case "service remote function":
		return ast.PointServiceRemote, true
	case "parameter":
		return ast.PointParameter, true
	case "return":
		return ast.PointReturn, true
	case "service":
		return ast.PointService, true
	case "field":
		return ast.PointField, true
	case "object field":
		return ast.PointObjectField, true
	case "record field":
		return ast.PointRecordField, true
	case "listener":
		return ast.PointListener, true
	case "annotation":
		return ast.PointAnnotation, true
	case "external":
		return ast.PointExternal, true
	case "var":
		return ast.PointVar, true
	case "const":
		return ast.PointConst, true
	case "worker":
		return ast.PointWorker, true
	case "class":
		return ast.PointClass, true
	default:
		return 0, false
	}
}

// xmlNamespaceDeclarationParts returns the slots of a module or a local XML namespace declaration.
func (n *nodeBuilder) xmlNamespaceDeclarationParts(node cst.Node) (xmlnsKeyword, namespaceURI, asKeyword, namespacePrefix, semicolon cst.Node) {
	if cst.TypeOf(node.Kind()) == cst.TypeModuleXMLNamespaceDeclarationNode {
		return cst.GetModuleXMLNamespaceDeclarationXmlnsKeyword(n.unit, node),
			cst.GetModuleXMLNamespaceDeclarationNamespaceuri(n.unit, node),
			cst.GetModuleXMLNamespaceDeclarationAsKeyword(n.unit, node),
			cst.GetModuleXMLNamespaceDeclarationNamespacePrefix(n.unit, node),
			cst.GetModuleXMLNamespaceDeclarationSemicolonToken(n.unit, node)
	}
	return cst.GetXMLNamespaceDeclarationXmlnsKeyword(n.unit, node),
		cst.GetXMLNamespaceDeclarationNamespaceuri(n.unit, node),
		cst.GetXMLNamespaceDeclarationAsKeyword(n.unit, node),
		cst.GetXMLNamespaceDeclarationNamespacePrefix(n.unit, node),
		cst.GetXMLNamespaceDeclarationSemicolonToken(n.unit, node)
}

func (n *nodeBuilder) transformXMLNamespaceDeclarationNode(node cst.Node) (*ast.BLangXMLNS, bool) {
	xmlnsKeyword, uriNode, asKeyword, prefixTok, semicolon := n.xmlNamespaceDeclarationParts(node)
	if !n.expectNode(node) || !n.expectToken(xmlnsKeyword) {
		return nil, false
	}
	if !uriNode.IsPresent() {
		n.internalError("xml namespace declaration has no namespace uri", node)
		return nil, false
	}
	namespaceURI := n.transformExpr(uriNode)
	if !n.expectOptionalToken(asKeyword) {
		return nil, false
	}
	var prefix *ast.BLangIdentifier
	if prefixTok.IsPresent() {
		// The prefix is an XML name, so `'_` declares the prefix `_`.
		identifier, ok := n.createUnquotedBLangIdentifier(prefixTok)
		if !ok {
			return nil, false
		}
		prefix = &identifier
	}
	if !n.expectToken(semicolon) {
		return nil, false
	}
	return ast.NewBLangXMLNS(n.getPosition(node), namespaceURI, prefix), true
}

func (n *nodeBuilder) transformEnumDeclaration(enumDeclarationNode cst.Node) (*ast.BLangTypeDefinition, bool) {
	if !n.expectNode(enumDeclarationNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetEnumDeclarationMetadata(n.unit, enumDeclarationNode))
	if !ok {
		return nil, false
	}
	qualifier := cst.GetEnumDeclarationQualifier(n.unit, enumDeclarationNode)
	if !n.expectOptionalSignificantToken(qualifier) || !n.expectToken(cst.GetEnumDeclarationEnumKeywordToken(n.unit, enumDeclarationNode)) {
		return nil, false
	}
	publicQualifier := qualifier.IsPresent() && qualifier.Kind() == cst.PUBLIC_KEYWORD
	identifier := n.transformIdentifier(cst.GetEnumDeclarationIdentifier(n.unit, enumDeclarationNode))
	if !n.expectToken(cst.GetEnumDeclarationOpenBraceToken(n.unit, enumDeclarationNode)) {
		return nil, false
	}

	memberNodes := cst.GetEnumDeclarationEnumMemberList(n.unit, enumDeclarationNode)
	memberTypeNodes := make([]ast.TypeDescriptor, 0)
	var constants []*ast.BLangVariable
	for memberNode, separator := range n.unit.Separated(memberNodes) {
		enumMember := memberNode
		if cst.TypeOf(memberNode.Kind()) != cst.TypeEnumMemberNode {
			n.internalError(fmt.Sprintf("unexpected enum member node %s", memberNode.Kind()), memberNode)
			return nil, false
		}
		constantNode, memberType, ok := n.transformEnumMember(enumMember, publicQualifier)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		constants = append(constants, constantNode)
		memberTypeNodes = append(memberTypeNodes, memberType)
	}
	if !n.expectToken(cst.GetEnumDeclarationCloseBraceToken(n.unit, enumDeclarationNode)) || !n.expectOptionalToken(cst.GetEnumDeclarationSemicolonToken(n.unit, enumDeclarationNode)) {
		return nil, false
	}
	if n.currentCompUnit == nil {
		n.cx.InternalError("enum constants can only be added at module level", n.getPosition(enumDeclarationNode))
		return nil, false
	}
	for _, constantNode := range constants {
		n.currentCompUnit.AddTopLevelNode(newModuleVariableDef(constantNode))
	}

	flags := model.FlagEnum
	if publicQualifier {
		flags |= model.FlagPublic
	}
	typeDef := ast.NewBLangTypeDefinitionWithData(n.getPositionWithoutMetadata(enumDeclarationNode), identifier, ast.TypeData{}, metadata.documentation, flags)
	typeDef.SetPosition(n.getPositionWithoutMetadata(enumDeclarationNode))

	if len(memberTypeNodes) > 0 {
		current := memberTypeNodes[0]
		for i := 1; i < len(memberTypeNodes); i++ {
			current = ast.NewBLangUnionTypeNode(
				typeDef.GetPosition(),
				ast.TypeData{TypeDescriptor: current},
				ast.TypeData{TypeDescriptor: memberTypeNodes[i]},
			)
		}
		typeDef.SetTypeData(ast.TypeData{TypeDescriptor: current})
	} else {
		neverType := &ast.BLangValueType{TypeKind: ast.TypeKindNever}
		neverType.SetPosition(diagnostics.NewBuiltinLocation())
		typeDef.SetTypeData(ast.TypeData{TypeDescriptor: neverType})
		n.cx.SyntaxError("missing enum member", typeDef.Name.GetPosition())
	}

	addAnnotationAttachments(metadata.annotations, typeDef)
	return typeDef, true
}

// transformEnumMember transforms an enum member into its constant and the singleton type it contributes to the
// enum's union type.
func (n *nodeBuilder) transformEnumMember(enumMemberNode cst.Node, publicQualifier bool) (*ast.BLangVariable, ast.TypeDescriptor, bool) {
	if !n.expectNode(enumMemberNode) {
		return nil, nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetEnumMemberMetadata(n.unit, enumMemberNode))
	if !ok {
		return nil, nil, false
	}
	identifierToken := cst.GetEnumMemberIdentifier(n.unit, enumMemberNode)
	if !identifierToken.IsPresent() {
		n.internalError("missing enum member identifier", enumMemberNode)
		return nil, nil, false
	}
	identifier := n.transformIdentifier(identifierToken)
	if !n.expectOptionalToken(cst.GetEnumMemberEqualToken(n.unit, enumMemberNode)) {
		return nil, nil, false
	}
	var expr ast.BLangExpression
	if exprNode := cst.GetEnumMemberConstExprNode(n.unit, enumMemberNode); exprNode.IsPresent() {
		expr = n.transformExpr(exprNode)
	} else {
		literal, ok := n.createSimpleLiteralFromText(identifierToken, n.unit.Text(identifierToken), identifierToken.Kind())
		if !ok {
			return nil, nil, false
		}
		expr = literal
	}
	emptyStr := ""
	memberType := createUserDefinedType(
		n.getPosition(identifierToken),
		createIdentifier(diagnostics.NewBuiltinLocation(), &emptyStr, &emptyStr),
		ast.NewBLangIdentifier(n.getPosition(identifierToken), identifier.GetValue(), n.unit.Text(identifierToken)),
	)
	stringType := &ast.BLangValueType{TypeKind: ast.TypeKindString}
	stringType.SetPosition(diagnostics.NewBuiltinLocation())
	var flags model.Flag
	if publicQualifier {
		flags |= model.FlagPublic
	}
	constantNode := ast.NewBLangVariable(n.getPositionWithoutMetadata(enumMemberNode), identifier, stringType, expr, false, flags|model.FlagConstant|model.FlagEnumMember)
	constantNode.SetPosition(n.getPositionWithoutMetadata(enumMemberNode))
	constantNode.MarkdownDocumentationAttachment = metadata.documentation
	return constantNode, memberType, true
}

func (n *nodeBuilder) transformClassDefinition(classDefinitionNode cst.Node) (*ast.BLangClassDefinition, bool) {
	if !n.expectNode(classDefinitionNode) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetClassDefinitionMetadata(n.unit, classDefinitionNode))
	if !ok {
		return nil, false
	}
	visibility := cst.GetClassDefinitionVisibilityQualifier(n.unit, classDefinitionNode)
	if !n.expectOptionalSignificantToken(visibility) {
		return nil, false
	}
	flags, ok := n.classQualifierFlags(cst.GetClassDefinitionClassTypeQualifiers(n.unit, classDefinitionNode))
	if !ok || !n.expectToken(cst.GetClassDefinitionClassKeyword(n.unit, classDefinitionNode)) {
		return nil, false
	}
	blangClass := ast.NewBLangClassDefinitionWithFlags(flags | publicFlag(visibility))
	blangClass.SetPosition(n.getPositionWithoutMetadata(classDefinitionNode))
	applyMetadata(metadata, &blangClass)
	blangClass.Name = n.transformIdentifier(cst.GetClassDefinitionClassName(n.unit, classDefinitionNode))
	if !n.expectToken(cst.GetClassDefinitionOpenBrace(n.unit, classDefinitionNode)) {
		return nil, false
	}

	members := n.collectClassDefnMembers(cst.GetClassDefinitionMembers(n.unit, classDefinitionNode), flags.Has(model.FlagReadonly))
	if !n.expectToken(cst.GetClassDefinitionCloseBrace(n.unit, classDefinitionNode)) || !n.expectOptionalToken(cst.GetClassDefinitionSemicolonToken(n.unit, classDefinitionNode)) {
		return nil, false
	}
	blangClass.Fields = members.Fields
	blangClass.Methods = members.Methods
	blangClass.InitFunction = members.InitFunction
	blangClass.ResourceMethods = members.ResourceMethods
	blangClass.BadTopLevelNodes = members.BadTopLevelNodes
	for _, inclusion := range members.UnresolvedInclusions {
		blangClass.AddUnresolvedInclusion(inclusion)
	}

	return &blangClass, true
}

func (n *nodeBuilder) classQualifierFlags(qualifiers cst.Node) (model.Flag, bool) {
	var flags model.Flag
	for qualifier := range n.unit.Elements(qualifiers) {
		if !n.expectSignificantToken(qualifier) {
			return 0, false
		}
		switch qualifier.Kind() {
		case cst.DISTINCT_KEYWORD:
			flags |= model.FlagDistinct
		case cst.CLIENT_KEYWORD:
			flags |= model.FlagClient
		case cst.READONLY_KEYWORD:
			flags |= model.FlagReadonly
		case cst.SERVICE_KEYWORD:
			flags |= model.FlagService
		case cst.ISOLATED_KEYWORD:
			flags |= model.FlagIsolated
		default:
			n.internalError("unexpected class qualifier", qualifier)
			return 0, false
		}
	}
	return flags, true
}

func (n *nodeBuilder) transformClassField(objectField cst.Node, isReadonly bool) (*ast.BLangVariable, bool) {
	if !n.expectNode(objectField) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetObjectFieldMetadata(n.unit, objectField))
	if !ok {
		return nil, false
	}
	vis := cst.GetObjectFieldVisibilityQualifier(n.unit, objectField)
	if !n.expectOptionalSignificantToken(vis) {
		return nil, false
	}
	var flags model.Flag
	if isReadonly {
		flags |= model.FlagFinal
	}
	if vis.IsPresent() && vis.Kind() == cst.PUBLIC_KEYWORD {
		flags |= model.FlagPublic
	} else if vis.IsPresent() && vis.Kind() == cst.PRIVATE_KEYWORD {
		flags |= model.FlagPrivate
	}
	qualifiers := cst.GetObjectFieldQualifierList(n.unit, objectField)
	for qualifier := range n.unit.Elements(qualifiers) {
		if !n.expectSignificantToken(qualifier) {
			return nil, false
		}
		if qualifier.Kind() == cst.FINAL_KEYWORD {
			flags |= model.FlagFinal
		}
	}
	typeNode := n.transformType(cst.GetObjectFieldTypeName(n.unit, objectField))
	identifier := n.transformIdentifier(cst.GetObjectFieldFieldName(n.unit, objectField))
	if !n.expectOptionalToken(cst.GetObjectFieldEqualsToken(n.unit, objectField)) {
		return nil, false
	}
	var expr ast.BLangActionOrExpression
	if expression := cst.GetObjectFieldExpression(n.unit, objectField); expression.IsPresent() {
		expr = n.transformExpr(expression)
	}
	if !n.expectToken(cst.GetObjectFieldSemicolonToken(n.unit, objectField)) {
		return nil, false
	}
	variable := ast.NewBLangVariable(n.getPosition(objectField), identifier, typeNode, expr, false, flags)
	variable.SetPosition(n.getPosition(objectField))
	applyMetadata(metadata, variable)
	return variable, true
}

func (n *nodeBuilder) transformResourcePathParameter(resourcePathParameterNode cst.Node) (*ast.BLangResourcePathSegment, bool) {
	if !n.expectNode(resourcePathParameterNode) || !n.expectToken(cst.GetResourcePathParameterOpenBracketToken(n.unit, resourcePathParameterNode)) {
		return nil, false
	}
	seg := &ast.BLangResourcePathSegment{}
	switch resourcePathParameterNode.Kind() {
	case cst.RESOURCE_PATH_SEGMENT_PARAM:
		seg.Kind = ast.ResourcePathSegmentParam
	case cst.RESOURCE_PATH_REST_PARAM:
		seg.Kind = ast.ResourcePathSegmentParamRest
	default:
		n.cx.InternalError(fmt.Sprintf("unexpected resource path parameter node kind: %v", resourcePathParameterNode.Kind()), n.getPosition(resourcePathParameterNode))
		return nil, false
	}
	seg.SetPosition(n.getPosition(resourcePathParameterNode))
	if _, ok := n.transformAnnotations(cst.GetResourcePathParameterAnnotations(n.unit, resourcePathParameterNode)); !ok {
		return nil, false
	}
	td := cst.GetResourcePathParameterTypeDescriptor(n.unit, resourcePathParameterNode)
	if !td.IsPresent() {
		n.internalError("resource path parameter has no type descriptor", resourcePathParameterNode)
		return nil, false
	}
	seg.ParamType = n.transformType(td)
	if !n.expectOptionalSignificantToken(cst.GetResourcePathParameterEllipsisToken(n.unit, resourcePathParameterNode)) {
		return nil, false
	}
	if nameTok := cst.GetResourcePathParameterParamName(n.unit, resourcePathParameterNode); nameTok.IsPresent() {
		name, ok := n.createBLangIdentifier(nameTok)
		if !ok {
			return nil, false
		}
		seg.Name = name.Value
	}
	if !n.expectToken(cst.GetResourcePathParameterCloseBracketToken(n.unit, resourcePathParameterNode)) {
		return nil, false
	}
	return seg, true
}

func (n *nodeBuilder) createResourceMethodNode(funcDef cst.Node) (*ast.BLangResourceMethod, bool) {
	if !n.expectNode(funcDef) {
		return nil, false
	}
	metadata, ok := n.transformMetadata(cst.GetFunctionDefinitionMetadata(n.unit, funcDef))
	if !ok {
		return nil, false
	}
	flags, ok := n.functionQualifierFlags(cst.GetFunctionDefinitionQualifierList(n.unit, funcDef))
	if !ok || !n.expectToken(cst.GetFunctionDefinitionFunctionKeyword(n.unit, funcDef)) {
		return nil, false
	}
	name := n.transformIdentifierWith(cst.GetFunctionDefinitionFunctionName(n.unit, funcDef), unescapeIdentifier, underscoreKeywordMessage)
	segments, ok := n.createResourcePathSegments(cst.GetFunctionDefinitionRelativeResourcePath(n.unit, funcDef))
	if !ok {
		return nil, false
	}
	data := ast.InvokableData{
		Position: n.getPositionWithoutMetadata(funcDef),
		Name:     name,
		Flags:    flags | model.FlagAttached | model.FlagResource,
	}
	n.anonTypeNameSuffixes = append(n.anonTypeNameSuffixes, name.GetValue())
	ok = n.populateFuncSignature(&data, cst.GetFunctionDefinitionFunctionSignature(n.unit, funcDef))
	n.anonTypeNameSuffixes = n.anonTypeNameSuffixes[:len(n.anonTypeNameSuffixes)-1]
	if !ok || !n.populateFunctionBody(&data, cst.GetFunctionDefinitionFunctionBody(n.unit, funcDef)) {
		return nil, false
	}
	rm := ast.NewBLangResourceMethod(data, segments)
	applyMetadata(metadata, rm)
	return rm, true
}

func (n *nodeBuilder) createResourcePathSegments(pathNodes cst.Node) ([]ast.BLangResourcePathSegment, bool) {
	var segments []ast.BLangResourcePathSegment
	for node := range n.unit.Elements(pathNodes) {
		switch cst.TypeOf(node.Kind()) {
		case cst.TypeResourcePathParameterNode:
			param, ok := n.transformResourcePathParameter(node)
			if !ok {
				return nil, false
			}
			segments = append(segments, *param)
		case cst.TypeToken:
			if !n.expectSignificantToken(node) {
				return nil, false
			}
			switch node.Kind() {
			case cst.SLASH_TOKEN, cst.DOT_TOKEN:
			case cst.IDENTIFIER_TOKEN:
				seg := ast.BLangResourcePathSegment{Kind: ast.ResourcePathSegmentName, Name: resourceNameValue(n.unit.Text(node))}
				seg.SetPosition(n.getPosition(node))
				segments = append(segments, seg)
			default:
				n.cx.InternalError(fmt.Sprintf("unexpected resource path node kind: %v", node.Kind()), n.getPosition(node))
				return nil, false
			}
		default:
			n.cx.InternalError(fmt.Sprintf("unexpected resource path node kind: %v", node.Kind()), n.getPosition(node))
			return nil, false
		}
	}
	return segments, true
}

func (n *nodeBuilder) getBLangVariableNode(bindingPattern cst.Node, varPos diagnostics.Location) (*ast.BLangVariable, bool) {
	switch cst.TypeOf(bindingPattern.Kind()) {
	case cst.TypeWildcardBindingPatternNode:
		if !n.expectNode(bindingPattern) || !n.expectToken(cst.GetWildcardBindingPatternUnderscoreToken(n.unit, bindingPattern)) {
			return nil, false
		}
		ignore := n.createIgnoreIdentifier(bindingPattern)
		simpleVar := ast.NewBLangVariable(varPos, &ignore, nil, nil, false, 0)
		simpleVar.SetPosition(varPos)
		return simpleVar, true
	case cst.TypeCaptureBindingPatternNode:
		if !n.expectNode(bindingPattern) {
			return nil, false
		}
		simpleVar := ast.NewBLangVariable(varPos, n.transformIdentifier(cst.GetCaptureBindingPatternVariableName(n.unit, bindingPattern)), nil, nil, false, 0)
		simpleVar.SetPosition(varPos)
		return simpleVar, true
	case cst.TypeMappingBindingPatternNode, cst.TypeListBindingPatternNode, cst.TypeErrorBindingPatternNode, cst.TypeRestBindingPatternNode:
		if !n.expectNode(bindingPattern) {
			return nil, false
		}
		n.unimplemented("binding pattern is not implemented", bindingPattern)
		return nil, false
	default:
		n.internalError("syntax kind is not a valid binding pattern", bindingPattern)
		return nil, false
	}
}

func (n *nodeBuilder) transformAssignmentStatement(assignmentStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(assignmentStatementNode) {
		return nil, false
	}
	varRef := cst.GetAssignmentStatementVarRef(n.unit, assignmentStatementNode)
	var pattern ast.BindingPatternNode
	var lhsExpr ast.LExpr
	if kind := varRef.Kind(); kind == cst.LIST_BINDING_PATTERN || kind == cst.MAPPING_BINDING_PATTERN || kind == cst.ERROR_BINDING_PATTERN {
		var ok bool
		if pattern, ok = n.transformBindingPattern(varRef, patternMode{assign: true}); !ok {
			return nil, false
		}
	} else {
		lhsExpr = n.transformExpr(varRef).(ast.LExpr)
	}
	expectEquals := n.expectToken
	if pattern != nil {
		// The parser takes `error();` as a destructuring assignment with no `=` and no right-hand side
		expectEquals = n.expectSignificantToken
	}
	if !expectEquals(cst.GetAssignmentStatementEqualsToken(n.unit, assignmentStatementNode)) {
		return nil, false
	}
	rhsExpr := n.transformActionOrExpr(cst.GetAssignmentStatementExpression(n.unit, assignmentStatementNode))
	if !n.expectToken(cst.GetAssignmentStatementSemicolonToken(n.unit, assignmentStatementNode)) {
		return nil, false
	}
	pos := n.getPosition(assignmentStatementNode)
	if pattern != nil {
		destructuring := &ast.BLangDestructuringAssignment{Pattern: pattern, Expr: rhsExpr}
		destructuring.SetPosition(pos)
		return destructuring, true
	}
	return ast.NewBLangAssignment(pos, lhsExpr, rhsExpr), true
}

func (n *nodeBuilder) transformCompoundAssignmentStatement(compoundAssignmentStmtNode cst.Node) (*ast.BLangCompoundAssignment, bool) {
	if !n.expectNode(compoundAssignmentStmtNode) {
		return nil, false
	}
	lhsExpr := n.transformExpr(cst.GetCompoundAssignmentStatementLhsExpression(n.unit, compoundAssignmentStmtNode)).(ast.LExpr)
	binaryOperator := cst.GetCompoundAssignmentStatementBinaryOperator(n.unit, compoundAssignmentStmtNode)
	if !n.expectSignificantToken(binaryOperator) || !n.expectToken(cst.GetCompoundAssignmentStatementEqualsToken(n.unit, compoundAssignmentStmtNode)) {
		return nil, false
	}
	rhsExpr := n.transformActionOrExpr(cst.GetCompoundAssignmentStatementRhsExpression(n.unit, compoundAssignmentStmtNode))
	if !n.expectToken(cst.GetCompoundAssignmentStatementSemicolonToken(n.unit, compoundAssignmentStmtNode)) {
		return nil, false
	}
	return ast.NewBLangCompoundAssignment(
		n.getPosition(compoundAssignmentStmtNode),
		lhsExpr,
		rhsExpr,
		model.OperatorKindValueFrom(n.unit.Text(binaryOperator)),
	), true
}

func (n *nodeBuilder) transformVariableDeclaration(variableDeclarationNode cst.Node) (*ast.BLangVariableDef, bool) {
	if !n.expectNode(variableDeclarationNode) {
		return nil, false
	}
	attachments, ok := n.transformAnnotations(cst.GetVariableDeclarationAnnotations(n.unit, variableDeclarationNode))
	if !ok {
		return nil, false
	}
	finalKeyword := cst.GetVariableDeclarationFinalKeyword(n.unit, variableDeclarationNode)
	if !n.expectOptionalSignificantToken(finalKeyword) {
		return nil, false
	}
	varNode, ok := n.createBLangVarDef(
		n.getPosition(variableDeclarationNode),
		cst.GetVariableDeclarationTypedBindingPattern(n.unit, variableDeclarationNode),
		cst.GetVariableDeclarationEqualsToken(n.unit, variableDeclarationNode),
		cst.GetVariableDeclarationInitializer(n.unit, variableDeclarationNode),
		false,
		finalKeyword,
	)
	if !ok || !n.expectToken(cst.GetVariableDeclarationSemicolonToken(n.unit, variableDeclarationNode)) {
		return nil, false
	}
	addAnnotationAttachments(attachments, varNode.Var)
	return varNode, true
}

// transformVarDefInitializer checks the `=` of a variable definition and transforms its initializer; both are
// required when initializerRequired is set.
func (n *nodeBuilder) transformVarDefInitializer(equalsToken cst.Node, initializer cst.Node, initializerRequired bool) (ast.BLangActionOrExpression, bool) {
	if initializerRequired {
		if !n.expectToken(equalsToken) {
			return nil, false
		}
		if !initializer.IsPresent() {
			n.internalError("variable definition has no initializer", cst.Node{})
			return nil, false
		}
	} else if !n.expectOptionalToken(equalsToken) {
		return nil, false
	}
	if !initializer.IsPresent() {
		return nil, true
	}
	return n.transformActionOrExpr(initializer), true
}

func (n *nodeBuilder) createBLangVarDef(location diagnostics.Location, typedBindingPattern cst.Node, equalsToken cst.Node, initializer cst.Node, initializerRequired bool, finalKeyword cst.Node) (*ast.BLangVariableDef, bool) {
	if !n.expectNode(typedBindingPattern) {
		return nil, false
	}
	typeDesc := cst.GetTypedBindingPatternTypeDescriptor(n.unit, typedBindingPattern)
	declaredWithVar := isDeclaredWithVar(typeDesc)
	var typeNode ast.BType
	if !declaredWithVar {
		typeNode = n.transformType(typeDesc)
	} else if !n.transformVarTypeKeyword(typeDesc) {
		return nil, false
	}
	var flags model.Flag
	if finalKeyword.IsPresent() {
		flags |= model.FlagFinal
	}
	name, pattern, ok := n.transformDeclaredBindingPattern(cst.GetTypedBindingPatternBindingPattern(n.unit, typedBindingPattern), location, flags)
	if !ok {
		return nil, false
	}
	expr, ok := n.transformVarDefInitializer(equalsToken, initializer, initializerRequired)
	if !ok {
		return nil, false
	}
	variable := ast.NewBLangVariable(location, name, typeNode, expr, declaredWithVar, flags)
	variable.SetPosition(location)
	bLVarDef := &ast.BLangVariableDef{Var: variable, Pattern: pattern}
	bLVarDef.SetPosition(location)
	return bLVarDef, true
}

// transformDeclaredBindingPattern returns the name of the variable a declaration defines and the pattern it binds:
// for a capture or wildcard binding pattern, the declared name and no pattern; for any other binding pattern, a new
// `$bp$N` root and the pattern, whose variables get flags.
func (n *nodeBuilder) transformDeclaredBindingPattern(bindingPattern cst.Node, location diagnostics.Location, flags model.Flag) (ast.IdentifierNode, ast.BindingPatternNode, bool) {
	if kind := cst.TypeOf(bindingPattern.Kind()); kind == cst.TypeCaptureBindingPatternNode || kind == cst.TypeWildcardBindingPatternNode {
		variable, ok := n.getBLangVariableNode(bindingPattern, location)
		if !ok {
			return nil, nil, false
		}
		return variable.Name, nil, true
	}
	pattern, ok := n.transformBindingPattern(bindingPattern, patternMode{flags: flags})
	if !ok {
		return nil, nil, false
	}
	rootName := n.cx.GetNextBindingPatternRootName(n.PackageID)
	rootIdent := ast.NewBLangIdentifier(n.getPosition(bindingPattern), rootName, rootName)
	return &rootIdent, pattern, true
}

// patternMode says what the captures and rests of a binding pattern bind.
type patternMode struct {
	// assign is set for a destructuring assignment, whose captures and rests refer to existing variables;
	// otherwise each declares a new variable.
	assign bool
	// flags are the flags of each variable a declaration's pattern declares.
	flags model.Flag
}

// transformBindingPattern builds the binding pattern of a declaration or a destructuring assignment, as mode says.
func (n *nodeBuilder) transformBindingPattern(bindingPattern cst.Node, mode patternMode) (ast.BindingPatternNode, bool) {
	if !n.expectNode(bindingPattern) {
		return nil, false
	}
	pos := n.getPosition(bindingPattern)
	switch cst.TypeOf(bindingPattern.Kind()) {
	case cst.TypeWildcardBindingPatternNode:
		return n.transformWildcardBindingPattern(bindingPattern)
	case cst.TypeCaptureBindingPatternNode:
		nameToken := cst.GetCaptureBindingPatternVariableName(n.unit, bindingPattern)
		capture := &ast.BLangCaptureBindingPattern{}
		capture.SetPosition(pos)
		if !mode.assign {
			capture.Var = ast.NewBLangVariable(pos, n.transformIdentifier(nameToken), nil, nil, false, mode.flags)
			return capture, true
		}
		ref, ok := n.createVarRef(nameToken)
		capture.Ref = ref
		return capture, ok
	case cst.TypeListBindingPatternNode:
		if !n.expectToken(cst.GetListBindingPatternOpenBracket(n.unit, bindingPattern)) {
			return nil, false
		}
		list := &ast.BLangListBindingPattern{}
		list.SetPosition(pos)
		members := cst.GetListBindingPatternBindingPatterns(n.unit, bindingPattern)
		var ok bool
		list.Members, list.Rest, ok = transformPatternMembers(n, members, mode, n.transformBindingPattern)
		if !ok || !n.expectToken(cst.GetListBindingPatternCloseBracket(n.unit, bindingPattern)) {
			return nil, false
		}
		return list, true
	case cst.TypeMappingBindingPatternNode:
		return n.transformMappingBindingPattern(bindingPattern, mode)
	case cst.TypeErrorBindingPatternNode:
		return n.transformErrorBindingPattern(bindingPattern, mode)
	case cst.TypeRestBindingPatternNode:
		n.unimplemented("binding pattern is not implemented", bindingPattern)
		return nil, false
	default:
		n.internalError("syntax kind is not a valid binding pattern", bindingPattern)
		return nil, false
	}
}

// transformErrorBindingPattern builds the error binding pattern of a declaration or a destructuring assignment, as
// mode says.
func (n *nodeBuilder) transformErrorBindingPattern(bindingPattern cst.Node, mode patternMode) (*ast.BLangErrorBindingPattern, bool) {
	if bindingPattern.HasDiagnostics() {
		// The parser hangs an argument out of place on the token before it; report it where it is
		n.reportDiagnosticSites(bindingPattern)
		return nil, false
	}
	if !n.expectToken(cst.GetErrorBindingPatternErrorKeyword(n.unit, bindingPattern)) {
		return nil, false
	}
	pos := n.getPosition(bindingPattern)
	errorPattern := &ast.BLangErrorBindingPattern{}
	errorPattern.SetPosition(pos)
	if typeRef := cst.GetErrorBindingPatternTypeReference(n.unit, bindingPattern); typeRef.IsPresent() {
		var ok bool
		if errorPattern.TypeRef, ok = n.transformTypeReferenceName(typeRef); !ok {
			return nil, false
		}
	}
	if !n.expectToken(cst.GetErrorBindingPatternOpenParenthesis(n.unit, bindingPattern)) {
		return nil, false
	}
	args := cst.GetErrorBindingPatternArgListBindingPatterns(n.unit, bindingPattern)
	positional := 0
	for arg, separator := range n.unit.Separated(args) {
		if !n.expectOptionalToken(separator) {
			return nil, false
		}
		if errorPattern.Rest != nil {
			n.rejectNode(arg, "binding pattern after a rest binding pattern")
			return nil, false
		}
		kind := cst.TypeOf(arg.Kind())
		if kind == cst.TypeNamedArgBindingPatternNode {
			field, ok := n.transformNamedArgBindingPattern(arg, mode)
			if !ok {
				return nil, false
			}
			errorPattern.Fields = append(errorPattern.Fields, field)
			continue
		}
		if kind == cst.TypeRestBindingPatternNode {
			var ok bool
			errorPattern.Rest, ok = n.transformRestBindingPattern(arg, mode)
			if !ok {
				return nil, false
			}
			continue
		}
		simple := kind == cst.TypeCaptureBindingPatternNode || kind == cst.TypeWildcardBindingPatternNode
		// The parser converts an error constructor nested in a destructuring pattern without checking its
		// arguments, as in `[error(m, c, x)] = l;` or `[error(error(m))] = l;`
		if len(errorPattern.Fields) > 0 || positional > 1 || !simple && (positional == 0 || kind != cst.TypeErrorBindingPatternNode) {
			if n.expectNode(arg) {
				n.cx.SyntaxError("binding pattern not allowed", n.getPosition(arg))
			}
			return nil, false
		}
		argPattern, ok := n.transformBindingPattern(arg, mode)
		if !ok {
			return nil, false
		}
		if positional == 0 {
			errorPattern.Message = argPattern
		} else {
			errorPattern.Cause = argPattern
		}
		positional++
	}
	if !n.expectToken(cst.GetErrorBindingPatternCloseParenthesis(n.unit, bindingPattern)) {
		return nil, false
	}
	if errorPattern.Message == nil {
		// `error(f = p)` matches any message
		wildcard := &ast.BLangWildCardBindingPattern{}
		wildcard.SetPosition(pos)
		errorPattern.Message = wildcard
	}
	return errorPattern, true
}

// transformNamedArgBindingPattern builds a detail field of an error binding pattern: `name = pattern`.
func (n *nodeBuilder) transformNamedArgBindingPattern(arg cst.Node, mode patternMode) (*ast.BLangNamedArgBindingPattern, bool) {
	if !n.expectNode(arg) || !n.expectToken(cst.GetNamedArgBindingPatternEqualsToken(n.unit, arg)) {
		return nil, false
	}
	name, ok := n.createBLangIdentifier(cst.GetNamedArgBindingPatternArgName(n.unit, arg))
	if !ok {
		return nil, false
	}
	field := &ast.BLangNamedArgBindingPattern{ArgName: &name}
	field.SetPosition(n.getPosition(arg))
	field.BindingPattern, ok = n.transformBindingPattern(cst.GetNamedArgBindingPatternBindingPattern(n.unit, arg), mode)
	return field, ok
}

// transformMappingBindingPattern builds the mapping binding pattern of a declaration or a destructuring assignment,
// as mode says.
func (n *nodeBuilder) transformMappingBindingPattern(bindingPattern cst.Node, mode patternMode) (*ast.BLangMappingBindingPattern, bool) {
	if !n.expectToken(cst.GetMappingBindingPatternOpenBrace(n.unit, bindingPattern)) {
		return nil, false
	}
	mapping := &ast.BLangMappingBindingPattern{}
	mapping.SetPosition(n.getPosition(bindingPattern))
	fields := cst.GetMappingBindingPatternFieldBindingPatterns(n.unit, bindingPattern)
	var ok bool
	mapping.Fields, mapping.Rest, ok = transformPatternMembers(n, fields, mode, n.transformFieldBindingPattern)
	if !ok || !n.expectToken(cst.GetMappingBindingPatternCloseBrace(n.unit, bindingPattern)) {
		return nil, false
	}
	return mapping, true
}

// transformFieldBindingPattern builds a field of a mapping binding pattern: `name: pattern`, or `name`, which binds
// the field to the variable of the same name.
func (n *nodeBuilder) transformFieldBindingPattern(field cst.Node, mode patternMode) (*ast.BLangFieldBindingPattern, bool) {
	if !n.expectNode(field) {
		return nil, false
	}
	nameRef := cst.GetFieldBindingPatternFullVariableName(n.unit, field)
	if cst.TypeOf(nameRef.Kind()) != cst.TypeSimpleNameReferenceNode {
		n.rejectNode(nameRef, "field binding pattern name is not a name")
		return nil, false
	}
	nameToken := cst.GetSimpleNameReferenceName(n.unit, nameRef)
	if nameToken.Kind() != cst.IDENTIFIER_TOKEN {
		// The parser takes `{"a": x}` in a destructuring assignment as a binding pattern
		if n.expectToken(nameToken) {
			n.cx.SyntaxError("field binding pattern name must be an identifier", n.getPosition(nameToken))
		}
		return nil, false
	}
	fieldName, ok := n.createBLangIdentifier(nameToken)
	if !ok {
		return nil, false
	}
	fieldPattern := &ast.BLangFieldBindingPattern{FieldName: fieldName}
	fieldPattern.SetPosition(n.getPosition(field))
	if valuePattern := cst.GetFieldBindingPatternFullBindingPattern(n.unit, field); valuePattern.IsPresent() {
		if !n.expectToken(cst.GetFieldBindingPatternFullColon(n.unit, field)) {
			return nil, false
		}
		fieldPattern.Pattern, ok = n.transformBindingPattern(valuePattern, mode)
		return fieldPattern, ok
	}
	// The varname form `{x}` means `{x: x}`
	capture := &ast.BLangCaptureBindingPattern{}
	pos := n.getPosition(nameRef)
	capture.SetPosition(pos)
	if mode.assign {
		capture.Ref, ok = n.createVarRef(nameRef)
	} else {
		name := fieldName
		capture.Var = ast.NewBLangVariable(pos, &name, nil, nil, false, mode.flags)
	}
	fieldPattern.Pattern = capture
	return fieldPattern, ok
}

// transformRestBindingPattern builds the rest binding pattern of a declaration or a destructuring assignment, as
// mode says.
func (n *nodeBuilder) transformRestBindingPattern(restBindingPattern cst.Node, mode patternMode) (*ast.BLangRestBindingPattern, bool) {
	if !n.expectNode(restBindingPattern) || !n.expectToken(cst.GetRestBindingPatternEllipsisToken(n.unit, restBindingPattern)) {
		return nil, false
	}
	nameRef := cst.GetRestBindingPatternVariableName(n.unit, restBindingPattern)
	if cst.TypeOf(nameRef.Kind()) != cst.TypeSimpleNameReferenceNode {
		n.rejectNode(nameRef, "rest binding pattern variable is not a name")
		return nil, false
	}
	rest := &ast.BLangRestBindingPattern{}
	rest.SetPosition(n.getPosition(restBindingPattern))
	if mode.assign {
		ref, ok := n.createVarRef(nameRef)
		rest.Ref = ref
		return rest, ok
	}
	if !n.expectNode(nameRef) {
		return nil, false
	}
	name := n.transformIdentifier(cst.GetSimpleNameReferenceName(n.unit, nameRef))
	rest.Var = ast.NewBLangVariable(n.getPosition(nameRef), name, nil, nil, false, mode.flags)
	return rest, true
}

// transformPatternMembers builds the members of a list or mapping binding pattern with transform, and the rest
// binding pattern that may end them.
func transformPatternMembers[T any](n *nodeBuilder, members cst.Node, mode patternMode,
	transform func(cst.Node, patternMode) (T, bool),
) ([]T, *ast.BLangRestBindingPattern, bool) {
	var patterns []T
	var rest *ast.BLangRestBindingPattern
	for member, separator := range n.unit.Separated(members) {
		if rest != nil {
			// The parser accepts `[...r, a] = l;` and `{...r, a} = m;`, which the grammar does not allow
			if n.expectNode(member) {
				n.cx.SyntaxError("rest binding pattern must be the last binding pattern", n.getPosition(member))
			}
			return nil, nil, false
		}
		var ok bool
		if cst.TypeOf(member.Kind()) == cst.TypeRestBindingPatternNode {
			rest, ok = n.transformRestBindingPattern(member, mode)
		} else {
			var pattern T
			pattern, ok = transform(member, mode)
			patterns = append(patterns, pattern)
		}
		if !ok || !n.expectOptionalToken(separator) {
			return nil, nil, false
		}
	}
	if count := n.unit.Len(members); count%2 == 0 && count > 0 {
		// The parser accepts a trailing comma in a destructuring assignment, as in `[a, b,] = l;`, which the
		// grammar does not allow
		n.cx.SyntaxError("missing identifier", n.getPosition(n.unit.At(members, count-1)))
		return nil, nil, false
	}
	return patterns, rest, true
}

func (n *nodeBuilder) transformBlockStatement(blockStatementNode cst.Node) (*ast.BLangBlockStmt, bool) {
	if !n.expectNode(blockStatementNode) || !n.expectToken(cst.GetBlockStatementOpenBraceToken(n.unit, blockStatementNode)) {
		return nil, false
	}
	bLBlockStmt := ast.BLangBlockStmt{}
	bLBlockStmt.Stmts = n.generateBLangStatements(cst.GetBlockStatementStatements(n.unit, blockStatementNode), blockStatementNode)
	if !n.expectToken(cst.GetBlockStatementCloseBraceToken(n.unit, blockStatementNode)) {
		return nil, false
	}
	bLBlockStmt.SetPosition(n.getPosition(blockStatementNode))
	return &bLBlockStmt, true
}

func (n *nodeBuilder) generateBLangStatements(statementNodes cst.Node, endNode cst.Node) []ast.StatementNode {
	statements := []ast.StatementNode{}
	return *n.generateAndAddBLangStatements(statementNodes, &statements, 0, endNode)
}

func (n *nodeBuilder) generateAndAddBLangStatements(statementNodes cst.Node, statements *[]ast.StatementNode, startPosition int, endNode cst.Node) *[]ast.StatementNode {
	lastStmtIndex := n.unit.Len(statementNodes) - 1
	for j := startPosition; j < n.unit.Len(statementNodes); j++ {
		currentStatement := n.unit.At(statementNodes, j)
		// TODO: Remove this check once statements are non null guaranteed
		if !currentStatement.IsPresent() {
			continue
		}
		// If there is an `if` statement without an `else`, all the statements following that `if` statement
		// are added to a new block statement.
		if cst.TypeOf(currentStatement.Kind()) == cst.TypeIfElseStatementNode && !cst.GetIfElseStatementElseBody(n.unit, currentStatement).IsPresent() {
			*statements = append(*statements, n.transformStatement(currentStatement))
			if j == lastStmtIndex {
				// Add an empty block statement if there are no statements following the `if` statement.
				emptyBlock := &ast.BLangBlockStmt{}
				emptyBlock.SetPosition(n.getPositionRange(currentStatement, endNode))
				*statements = append(*statements, emptyBlock)
				break
			}
			bLBlockStmt := &ast.BLangBlockStmt{}
			nextStmtIndex := j + 1
			n.generateAndAddBLangStatements(statementNodes, &bLBlockStmt.Stmts, nextStmtIndex, endNode)
			if nextStmtIndex <= lastStmtIndex {
				bLBlockStmt.SetPosition(n.getPositionRange(n.unit.At(statementNodes, nextStmtIndex), endNode))
			}
			*statements = append(*statements, bLBlockStmt)
			break
		} else {
			*statements = append(*statements, n.transformStatement(currentStatement))
		}
	}
	return statements
}

func (n *nodeBuilder) transformBreakStatement(breakStatementNode cst.Node) (*ast.BLangBreak, bool) {
	if !n.expectNode(breakStatementNode) || !n.expectToken(cst.GetBreakStatementBreakToken(n.unit, breakStatementNode)) ||
		!n.expectToken(cst.GetBreakStatementSemicolonToken(n.unit, breakStatementNode)) {
		return nil, false
	}
	bLBreak := &ast.BLangBreak{}
	bLBreak.SetPosition(n.getPosition(breakStatementNode))
	return bLBreak, true
}

func (n *nodeBuilder) transformFailStatement(failStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(failStatementNode) {
		return nil, false
	}
	n.unimplemented("transformFailStatement unimplemented", failStatementNode)
	return nil, false
}

func (n *nodeBuilder) transformExpressionStatement(expressionStatement cst.Node) (*ast.BLangExpressionStmt, bool) {
	if !n.expectNode(expressionStatement) {
		return nil, false
	}
	bLExpressionStmt := ast.BLangExpressionStmt{}
	bLExpressionStmt.Expr = n.transformActionOrExpr(cst.GetExpressionStatementExpression(n.unit, expressionStatement))
	if !n.expectToken(cst.GetExpressionStatementSemicolonToken(n.unit, expressionStatement)) {
		return nil, false
	}
	bLExpressionStmt.SetPosition(n.getPosition(expressionStatement))
	return &bLExpressionStmt, true
}

func (n *nodeBuilder) transformContinueStatement(continueStatementNode cst.Node) (*ast.BLangContinue, bool) {
	if !n.expectNode(continueStatementNode) || !n.expectToken(cst.GetContinueStatementContinueToken(n.unit, continueStatementNode)) ||
		!n.expectToken(cst.GetContinueStatementSemicolonToken(n.unit, continueStatementNode)) {
		return nil, false
	}
	blContinue := &ast.BLangContinue{}
	blContinue.SetPosition(n.getPosition(continueStatementNode))
	return blContinue, true
}

func (n *nodeBuilder) transformExternalFunctionBody(externalFunctionBodyNode cst.Node) (*ast.BLangExternFunctionBody, bool) {
	if !n.expectNode(externalFunctionBodyNode) || !n.expectToken(cst.GetExternalFunctionBodyEqualsToken(n.unit, externalFunctionBodyNode)) {
		return nil, false
	}
	if _, ok := n.transformAnnotations(cst.GetExternalFunctionBodyAnnotations(n.unit, externalFunctionBodyNode)); !ok {
		return nil, false
	}
	if !n.expectToken(cst.GetExternalFunctionBodyExternalKeyword(n.unit, externalFunctionBodyNode)) || !n.expectToken(cst.GetExternalFunctionBodySemicolonToken(n.unit, externalFunctionBodyNode)) {
		return nil, false
	}
	body := &ast.BLangExternFunctionBody{}
	body.SetPosition(n.getPosition(externalFunctionBodyNode))
	return body, true
}

func (n *nodeBuilder) transformIfElseStatement(ifElseStatementNode cst.Node) (*ast.BLangIf, bool) {
	if !n.expectNode(ifElseStatementNode) || !n.expectToken(cst.GetIfElseStatementIfKeyword(n.unit, ifElseStatementNode)) {
		return nil, false
	}
	condition := n.transformExpr(cst.GetIfElseStatementCondition(n.unit, ifElseStatementNode))
	body, ok := n.transformBlockStatement(cst.GetIfElseStatementIfBody(n.unit, ifElseStatementNode))
	if !ok {
		return nil, false
	}
	var elseStmt ast.StatementNode
	if elseBody := cst.GetIfElseStatementElseBody(n.unit, ifElseStatementNode); elseBody.IsPresent() {
		elseStmt, ok = n.transformElseBlock(elseBody)
		if !ok {
			return nil, false
		}
	}
	return ast.NewBLangIf(n.getPosition(ifElseStatementNode), condition, body, elseStmt), true
}

func (n *nodeBuilder) transformElseBlock(elseBody cst.Node) (ast.StatementNode, bool) {
	elseBlockNode := elseBody
	if cst.TypeOf(elseBody.Kind()) != cst.TypeElseBlockNode {
		n.internalError(fmt.Sprintf("unexpected else block node %s", elseBody.Kind()), elseBody)
		return nil, false
	}
	if !n.expectNode(elseBlockNode) || !n.expectToken(cst.GetElseBlockElseKeyword(n.unit, elseBlockNode)) {
		return nil, false
	}
	switch body := cst.GetElseBlockElseBody(n.unit, elseBlockNode); cst.TypeOf(body.Kind()) {
	case cst.TypeIfElseStatementNode:
		return n.transformIfElseStatement(body)
	case cst.TypeBlockStatementNode:
		return n.transformBlockStatement(body)
	default:
		n.internalError(fmt.Sprintf("unexpected else body node %s", body.Kind()), body)
		return nil, false
	}
}

func (n *nodeBuilder) transformWhileStatement(whileStatementNode cst.Node) (*ast.BLangWhile, bool) {
	if !n.expectNode(whileStatementNode) || !n.expectToken(cst.GetWhileStatementWhileKeyword(n.unit, whileStatementNode)) {
		return nil, false
	}
	condition := n.transformExpr(cst.GetWhileStatementCondition(n.unit, whileStatementNode))
	body, ok := n.transformBlockStatement(cst.GetWhileStatementWhileBody(n.unit, whileStatementNode))
	if !ok {
		return nil, false
	}
	if onFailNode := cst.GetWhileStatementOnFailClause(n.unit, whileStatementNode); onFailNode.IsPresent() {
		n.transformOnFailClause(onFailNode)
		return nil, false
	}
	return ast.NewBLangWhile(n.getPosition(whileStatementNode), condition, body, nil), true
}

func (n *nodeBuilder) transformPanicStatement(panicStatementNode cst.Node) (*ast.BLangPanic, bool) {
	if !n.expectNode(panicStatementNode) || !n.expectToken(cst.GetPanicStatementPanicKeyword(n.unit, panicStatementNode)) {
		return nil, false
	}
	bLPanic := &ast.BLangPanic{}
	bLPanic.SetPosition(n.getPosition(panicStatementNode))
	bLPanic.Expr = n.transformExpr(cst.GetPanicStatementExpression(n.unit, panicStatementNode))
	if !n.expectToken(cst.GetPanicStatementSemicolonToken(n.unit, panicStatementNode)) {
		return nil, false
	}
	return bLPanic, true
}

func (n *nodeBuilder) transformReturnStatement(returnStatementNode cst.Node) (*ast.BLangReturn, bool) {
	if !n.expectNode(returnStatementNode) || !n.expectToken(cst.GetReturnStatementReturnKeyword(n.unit, returnStatementNode)) {
		return nil, false
	}
	pos := n.getPosition(returnStatementNode)
	var expr ast.BLangActionOrExpression
	if cst.GetReturnStatementExpression(n.unit, returnStatementNode).IsPresent() {
		expr = n.transformActionOrExpr(cst.GetReturnStatementExpression(n.unit, returnStatementNode))
	} else {
		expr = ast.NewBLangLiteral(pos, ast.LiteralKindNil, nil, "", false)
	}
	if !n.expectToken(cst.GetReturnStatementSemicolonToken(n.unit, returnStatementNode)) {
		return nil, false
	}
	return ast.NewBLangReturn(pos, expr), true
}

func (n *nodeBuilder) transformLocalTypeDefinitionStatement(localTypeDefinitionStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(localTypeDefinitionStatementNode) {
		return nil, false
	}
	n.unimplemented("transformLocalTypeDefinitionStatement unimplemented", localTypeDefinitionStatementNode)
	return nil, false
}

func (n *nodeBuilder) transformLockStatement(lockStatementNode cst.Node) (*ast.BLangLock, bool) {
	if !n.expectNode(lockStatementNode) || !n.expectToken(cst.GetLockStatementLockKeyword(n.unit, lockStatementNode)) {
		return nil, false
	}
	bLBlockStmt, ok := n.transformBlockStatement(cst.GetLockStatementBlockStatement(n.unit, lockStatementNode))
	if !ok {
		return nil, false
	}
	if onFailClause := cst.GetLockStatementOnFailClause(n.unit, lockStatementNode); onFailClause.IsPresent() {
		if !n.expectNode(onFailClause) {
			return nil, false
		}
		n.cx.Unimplemented("on-fail clause on lock is not yet supported", n.getPosition(onFailClause))
		return nil, false
	}
	bLLock := &ast.BLangLock{}
	bLLock.SetPosition(n.getPosition(lockStatementNode))
	bLLock.Body = *bLBlockStmt
	return bLLock, true
}

func (n *nodeBuilder) transformForkStatement(forkStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(forkStatementNode) {
		return nil, false
	}
	n.unimplemented("fork statements are not supported", forkStatementNode)
	return nil, false
}

func (n *nodeBuilder) transformForEachStatement(forEachStatementNode cst.Node) (*ast.BLangForeach, bool) {
	if !n.expectNode(forEachStatementNode) || !n.expectToken(cst.GetForEachStatementForEachKeyword(n.unit, forEachStatementNode)) {
		return nil, false
	}
	typedBindingPattern := cst.GetForEachStatementTypedBindingPattern(n.unit, forEachStatementNode)
	varDef, ok := n.createBLangVarDef(n.getPosition(typedBindingPattern), typedBindingPattern, cst.Node{}, cst.Node{}, false, cst.Node{})
	if !ok || !n.expectToken(cst.GetForEachStatementInKeyword(n.unit, forEachStatementNode)) {
		return nil, false
	}
	collection := n.transformActionOrExpr(cst.GetForEachStatementActionOrExpressionNode(n.unit, forEachStatementNode))
	body, ok := n.transformBlockStatement(cst.GetForEachStatementBlockStatement(n.unit, forEachStatementNode))
	if !ok {
		return nil, false
	}
	if onFailNode := cst.GetForEachStatementOnFailClause(n.unit, forEachStatementNode); onFailNode.IsPresent() {
		n.transformOnFailClause(onFailNode)
		return nil, false
	}
	return ast.NewBLangForeach(n.getPosition(forEachStatementNode), varDef, collection, body, nil), true
}

// transformOnFailClause reports the on-fail clause, which is not implemented yet; callers fail after it.
func (n *nodeBuilder) transformOnFailClause(onFailClauseNode cst.Node) {
	if !n.expectNode(onFailClauseNode) {
		return
	}
	n.unimplemented("transformOnFailClause unimplemented", onFailClauseNode)
}

func (n *nodeBuilder) transformDoStatement(doStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(doStatementNode) {
		return nil, false
	}
	n.unimplemented("transformDoStatement unimplemented", doStatementNode)
	return nil, false
}

func (n *nodeBuilder) transformTransactionStatement(transactionStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(transactionStatementNode) {
		return nil, false
	}
	n.unimplemented("transformTransactionStatement unimplemented", transactionStatementNode)
	return nil, false
}

func (n *nodeBuilder) transformRollbackStatement(rollbackStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(rollbackStatementNode) {
		return nil, false
	}
	n.unimplemented("transformRollbackStatement unimplemented", rollbackStatementNode)
	return nil, false
}

func (n *nodeBuilder) transformRetryStatement(retryStatementNode cst.Node) (ast.StatementNode, bool) {
	if !n.expectNode(retryStatementNode) {
		return nil, false
	}
	n.unimplemented("transformRetryStatement unimplemented", retryStatementNode)
	return nil, false
}

func (n *nodeBuilder) transformMatchStatement(matchStatementNode cst.Node) (*ast.BLangMatchStatement, bool) {
	if !n.expectNode(matchStatementNode) || !n.expectToken(cst.GetMatchStatementMatchKeyword(n.unit, matchStatementNode)) {
		return nil, false
	}
	matchStatement := &ast.BLangMatchStatement{}
	matchStatement.Expr = n.transformActionOrExpr(cst.GetMatchStatementCondition(n.unit, matchStatementNode))
	if !n.expectToken(cst.GetMatchStatementOpenBrace(n.unit, matchStatementNode)) {
		return nil, false
	}
	matchClauses := cst.GetMatchStatementMatchClauses(n.unit, matchStatementNode)
	for matchClauseNode := range n.unit.Elements(matchClauses) {
		matchClause, ok := n.transformMatchClause(matchClauseNode)
		if !ok {
			return nil, false
		}
		matchStatement.MatchClauses = append(matchStatement.MatchClauses, *matchClause)
	}
	if !n.expectToken(cst.GetMatchStatementCloseBrace(n.unit, matchStatementNode)) {
		return nil, false
	}
	if onFailNode := cst.GetMatchStatementOnFailClause(n.unit, matchStatementNode); onFailNode.IsPresent() {
		n.transformOnFailClause(onFailNode)
		return nil, false
	}
	matchStatement.SetPosition(n.getPosition(matchStatementNode))
	return matchStatement, true
}

func (n *nodeBuilder) transformMatchClause(matchClauseNode cst.Node) (*ast.BLangMatchClause, bool) {
	if !n.expectNode(matchClauseNode) {
		return nil, false
	}
	bLangMatchClause := &ast.BLangMatchClause{}
	bLangMatchClause.SetPosition(n.getPosition(matchClauseNode))

	matchPatterns := cst.GetMatchClauseMatchPatterns(n.unit, matchClauseNode)
	for matchPattern, separator := range n.unit.Separated(matchPatterns) {
		bLangMatchPattern, ok := n.transformMatchPattern(matchPattern)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		bLangMatchClause.Patterns = append(bLangMatchClause.Patterns, bLangMatchPattern)
	}

	if matchGuardNode := cst.GetMatchClauseMatchGuard(n.unit, matchClauseNode); matchGuardNode.IsPresent() {
		if !n.expectNode(matchGuardNode) || !n.expectToken(cst.GetMatchGuardIfKeyword(n.unit, matchGuardNode)) {
			return nil, false
		}
		bLangMatchClause.Guard = n.transformExpr(cst.GetMatchGuardExpression(n.unit, matchGuardNode))
	}

	if !n.expectToken(cst.GetMatchClauseRightDoubleArrow(n.unit, matchClauseNode)) {
		return nil, false
	}
	body, ok := n.transformBlockStatement(cst.GetMatchClauseBlockStatement(n.unit, matchClauseNode))
	if !ok {
		return nil, false
	}
	bLangMatchClause.Body = *body
	return bLangMatchClause, true
}

func (n *nodeBuilder) transformMatchPattern(matchPattern cst.Node) (ast.BLangMatchPattern, bool) {
	matchPatternPos := n.getPosition(matchPattern)
	switch matchPattern.Kind() {
	case cst.SIMPLE_NAME_REFERENCE:
		nameRef := matchPattern
		if name := cst.GetSimpleNameReferenceName(n.unit, nameRef); name.IsPresent() && n.unit.Text(name) == "_" {
			if !n.expectNode(nameRef) || !n.expectToken(name) {
				return nil, false
			}
			return n.createWildCardMatchPattern(matchPatternPos), true
		}
		return n.createConstMatchPattern(matchPattern, matchPatternPos), true

	case cst.IDENTIFIER_TOKEN:
		idToken := matchPattern
		if n.unit.Text(idToken) == "_" {
			if !n.expectToken(idToken) {
				return nil, false
			}
			return n.createWildCardMatchPattern(matchPatternPos), true
		}
		return n.createConstMatchPattern(matchPattern, matchPatternPos), true

	case cst.NUMERIC_LITERAL,
		cst.STRING_LITERAL,
		cst.QUALIFIED_NAME_REFERENCE,
		cst.NULL_LITERAL,
		cst.NIL_LITERAL,
		cst.BOOLEAN_LITERAL,
		cst.UNARY_EXPRESSION:
		return n.createConstMatchPattern(matchPattern, matchPatternPos), true

	case cst.LIST_MATCH_PATTERN, cst.MAPPING_MATCH_PATTERN, cst.ERROR_MATCH_PATTERN, cst.TYPED_BINDING_PATTERN:
		n.unimplemented(fmt.Sprintf("match pattern kind %v is not implemented", matchPattern.Kind()), matchPattern)
		return nil, false

	default:
		n.rejectNode(matchPattern, fmt.Sprintf("unexpected match pattern kind: %v", matchPattern.Kind()))
		return nil, false
	}
}

func (n *nodeBuilder) createWildCardMatchPattern(pos diagnostics.Location) *ast.BLangWildCardMatchPattern {
	bLangWildCard := &ast.BLangWildCardMatchPattern{}
	bLangWildCard.SetPosition(pos)
	return bLangWildCard
}

func (n *nodeBuilder) createConstMatchPattern(matchPattern cst.Node, pos diagnostics.Location) *ast.BLangConstPattern {
	bLangConstPattern := &ast.BLangConstPattern{}
	bLangConstPattern.Expr = n.transformExpr(matchPattern)
	bLangConstPattern.SetPosition(pos)
	return bLangConstPattern
}

func (n *nodeBuilder) transformFunctionBodyBlock(functionBodyBlockNode cst.Node) (*ast.BLangBlockFunctionBody, bool) {
	if !n.expectNode(functionBodyBlockNode) || !n.expectToken(cst.GetFunctionBodyBlockOpenBraceToken(n.unit, functionBodyBlockNode)) {
		return nil, false
	}
	bLFuncBody := &ast.BLangBlockFunctionBody{}
	if namedWorkerDeclarator := cst.GetFunctionBodyBlockNamedWorkerDeclarator(n.unit, functionBodyBlockNode); namedWorkerDeclarator.IsPresent() {
		if !n.expectNode(namedWorkerDeclarator) {
			return nil, false
		}
		workers, ok := n.generateNamedWorkerDeclarations(namedWorkerDeclarator)
		if !ok {
			return nil, false
		}
		// The init statements are not nested after an `if` without `else`: their
		// variables stay in scope in the workers and the default worker.
		initStmts := cst.GetNamedWorkerDeclaratorWorkerInitStatements(n.unit, namedWorkerDeclarator)
		bLFuncBody.InitStmts = make([]ast.StatementNode, 0, n.unit.Len(initStmts))
		for i := range n.unit.Len(initStmts) {
			if stmt := n.unit.At(initStmts, i); stmt.IsPresent() {
				bLFuncBody.InitStmts = append(bLFuncBody.InitStmts, n.transformStatement(stmt))
			}
		}
		bLFuncBody.Workers = workers
	}
	statements := []ast.StatementNode{}
	n.generateAndAddBLangStatements(cst.GetFunctionBodyBlockStatements(n.unit, functionBodyBlockNode), &statements, 0, functionBodyBlockNode)
	if !n.expectToken(cst.GetFunctionBodyBlockCloseBraceToken(n.unit, functionBodyBlockNode)) || !n.expectOptionalToken(cst.GetFunctionBodyBlockSemicolonToken(n.unit, functionBodyBlockNode)) {
		return nil, false
	}
	bLFuncBody.Stmts = statements
	bLFuncBody.SetPosition(n.getPosition(functionBodyBlockNode))
	return bLFuncBody, true
}

func (n *nodeBuilder) generateNamedWorkerDeclarations(
	namedWorkerDeclarator cst.Node,
) ([]*ast.BLangNamedWorkerDeclaration, bool) {
	declarations := cst.GetNamedWorkerDeclaratorNamedWorkerDeclarations(n.unit, namedWorkerDeclarator)
	workers := make([]*ast.BLangNamedWorkerDeclaration, 0, n.unit.Len(declarations))
	for declaration := range n.unit.Elements(declarations) {
		worker, ok := n.transformNamedWorkerDeclaration(declaration)
		if !ok {
			return nil, false
		}
		workers = append(workers, worker)
	}
	return workers, true
}

func (n *nodeBuilder) transformNamedWorkerDeclaration(
	namedWorkerDeclarationNode cst.Node,
) (*ast.BLangNamedWorkerDeclaration, bool) {
	if !n.expectNode(namedWorkerDeclarationNode) || !n.expectNode(cst.GetNamedWorkerDeclarationWorkerBody(n.unit, namedWorkerDeclarationNode)) {
		return nil, false
	}
	if transactional := cst.GetNamedWorkerDeclarationTransactionalKeyword(n.unit, namedWorkerDeclarationNode); transactional.IsPresent() && !transactional.IsMissing() {
		n.unimplemented("transactional workers are not supported", namedWorkerDeclarationNode)
		return nil, false
	}
	if onFail := cst.GetNamedWorkerDeclarationOnFailClause(n.unit, namedWorkerDeclarationNode); onFail.IsPresent() {
		n.unimplemented("worker on fail clauses are not supported", onFail)
		return nil, false
	}
	annotations, ok := n.transformAnnotations(cst.GetNamedWorkerDeclarationAnnotations(n.unit, namedWorkerDeclarationNode))
	if !ok {
		return nil, false
	}
	returnType, ok := n.createWorkerReturnTypeDescriptor(namedWorkerDeclarationNode)
	if !ok {
		return nil, false
	}
	nameToken := cst.GetNamedWorkerDeclarationWorkerName(n.unit, namedWorkerDeclarationNode)
	body, ok := n.createWorkerBody(cst.GetNamedWorkerDeclarationWorkerBody(n.unit, namedWorkerDeclarationNode))
	if !ok {
		return nil, false
	}
	worker := &ast.BLangNamedWorkerDeclaration{
		Name:       n.transformIdentifier(nameToken).GetValue(),
		ReturnType: returnType,
		Body:       body,
	}
	addAnnotationAttachments(annotations, worker)
	worker.SetPosition(n.getPositionWithoutMetadata(namedWorkerDeclarationNode))
	return worker, true
}

// createWorkerReturnTypeDescriptor builds the worker's return descriptor,
// synthesising a nil descriptor when the source omits `returns`.
func (n *nodeBuilder) createWorkerReturnTypeDescriptor(
	namedWorkerDeclarationNode cst.Node,
) (*ast.BLangReturnTypeDescriptor, bool) {
	retTypeDescNode := cst.GetNamedWorkerDeclarationReturnTypeDesc(n.unit, namedWorkerDeclarationNode)
	if !retTypeDescNode.IsPresent() {
		nilReturnType := &ast.BLangValueType{TypeKind: ast.TypeKindNil}
		nilReturnType.SetPosition(diagnostics.NewBuiltinLocation())
		descriptor := &ast.BLangReturnTypeDescriptor{TypeDescriptor: nilReturnType}
		descriptor.SetPosition(diagnostics.NewBuiltinLocation())
		return descriptor, true
	}
	if !n.expectNode(retTypeDescNode) || !n.expectToken(cst.GetReturnTypeDescriptorReturnsKeyword(n.unit, retTypeDescNode)) {
		return nil, false
	}
	annotations, ok := n.transformAnnotations(cst.GetReturnTypeDescriptorAnnotations(n.unit, retTypeDescNode))
	if !ok {
		return nil, false
	}
	n.anonTypeNameSuffixes = append(n.anonTypeNameSuffixes, "return")
	typeDescriptor := n.transformType(cst.GetReturnTypeDescriptorType(n.unit, retTypeDescNode))
	n.anonTypeNameSuffixes = n.anonTypeNameSuffixes[:len(n.anonTypeNameSuffixes)-1]

	descriptor := &ast.BLangReturnTypeDescriptor{TypeDescriptor: typeDescriptor}
	addAnnotationAttachments(annotations, descriptor)
	descriptor.SetPosition(typeDescriptor.GetPosition())
	return descriptor, true
}

// createWorkerBody wraps a worker's block statement in a block function body.
// The grammar makes the body mandatory, and a worker body cannot itself declare
// workers, so only Stmts is populated.
func (n *nodeBuilder) createWorkerBody(workerBody cst.Node) (*ast.BLangBlockFunctionBody, bool) {
	if !n.expectToken(cst.GetBlockStatementOpenBraceToken(n.unit, workerBody)) {
		return nil, false
	}
	body := &ast.BLangBlockFunctionBody{
		Stmts: n.generateBLangStatements(cst.GetBlockStatementStatements(n.unit, workerBody), workerBody),
	}
	if !n.expectToken(cst.GetBlockStatementCloseBraceToken(n.unit, workerBody)) {
		return nil, false
	}
	body.SetPosition(n.getPosition(workerBody))
	return body, true
}

// createSpecificFieldNameLiteral builds a string-literal expression for a
// non-computed mapping-constructor key. The field name is a static identifier
// or string literal, not a runtime expression, so it must not be represented
// as a var-ref.
func (n *nodeBuilder) createSpecificFieldNameLiteral(fieldName cst.Node) (*ast.BLangLiteral, bool) {
	var nameToken cst.Node
	switch cst.TypeOf(fieldName.Kind()) {
	case cst.TypeBasicLiteralNode:
		return n.createSimpleLiteral(fieldName)
	case cst.TypeSimpleNameReferenceNode:
		if !n.expectNode(fieldName) {
			return nil, false
		}
		nameToken = cst.GetSimpleNameReferenceName(n.unit, fieldName)
	case cst.TypeToken:
		nameToken = fieldName
	default:
		n.internalError(fmt.Sprintf("unexpected mapping field name node %s", fieldName.Kind()), fieldName)
		return nil, false
	}
	identifier, ok := n.createUnquotedBLangIdentifier(nameToken)
	if !ok {
		return nil, false
	}
	return ast.NewBLangLiteral(n.getPosition(fieldName), ast.LiteralKindString, identifier.Value, identifier.Value, false), true
}

// shorthandFieldName returns the field name of a `{x}` shorthand field from tokens already checked by the
// transformation of its value.
func (n *nodeBuilder) shorthandFieldName(fieldName cst.Node) (string, bool) {
	switch cst.TypeOf(fieldName.Kind()) {
	case cst.TypeSimpleNameReferenceNode:
		return n.identifierTokenValue(cst.GetSimpleNameReferenceName(n.unit, fieldName)), true
	case cst.TypeToken:
		return n.identifierTokenValue(fieldName), true
	default:
		n.internalError(fmt.Sprintf("unexpected mapping field name node %s", fieldName.Kind()), fieldName)
		return "", false
	}
}

func (n *nodeBuilder) transformBracedExpression(bracedExpression cst.Node) (*ast.BLangGroupExpr, bool) {
	expr, ok := n.transformBracedInnerExpression(bracedExpression)
	if !ok {
		return nil, false
	}
	group := ast.BLangGroupExpr{}
	group.Expression = expr
	group.SetPosition(n.getPosition(bracedExpression))
	return &group, true
}

// transformBracedAction transforms a parenthesized action into the action it encloses.
func (n *nodeBuilder) transformBracedAction(bracedAction cst.Node) (ast.BLangActionOrExpression, bool) {
	return transformBraced(n, bracedAction, n.transformActionOrExpr)
}

// transformBracedInnerExpression checks the parentheses of a braced expression and transforms the expression
// they enclose, without wrapping it in a group expression.
func (n *nodeBuilder) transformBracedInnerExpression(bracedExpression cst.Node) (ast.BLangExpression, bool) {
	return transformBraced(n, bracedExpression, n.transformExpr)
}

func transformBraced[T any](n *nodeBuilder, braced cst.Node, transformInner func(cst.Node) T) (T, bool) {
	var zero T
	if !n.expectNode(braced) || !n.expectToken(cst.GetBracedExpressionOpenParen(n.unit, braced)) {
		return zero, false
	}
	inner := transformInner(cst.GetBracedExpressionExpression(n.unit, braced))
	if !n.expectToken(cst.GetBracedExpressionCloseParen(n.unit, braced)) {
		return zero, false
	}
	return inner, true
}

// transformAccessContainer transforms the container of a field access, dropping all enclosing parentheses.
func (n *nodeBuilder) transformAccessContainer(containerExpr cst.Node) (ast.BLangExpression, bool) {
	bracedExpr := containerExpr
	if cst.TypeOf(containerExpr.Kind()) != cst.TypeBracedExpressionNode {
		return n.transformExpr(containerExpr), true
	}
	if !n.expectNode(bracedExpr) || !n.expectToken(cst.GetBracedExpressionOpenParen(n.unit, bracedExpr)) {
		return nil, false
	}
	inner, ok := n.transformAccessContainer(cst.GetBracedExpressionExpression(n.unit, bracedExpr))
	if !ok || !n.expectToken(cst.GetBracedExpressionCloseParen(n.unit, bracedExpr)) {
		return nil, false
	}
	return inner, true
}

func (n *nodeBuilder) transformBinaryExpression(binaryExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(binaryExpression) {
		return nil, false
	}
	lhsExpr := n.transformExpr(cst.GetBinaryExpressionLhsExpr(n.unit, binaryExpression))
	operator := cst.GetBinaryExpressionOperator(n.unit, binaryExpression)
	if !operator.IsPresent() {
		n.cx.InternalError("binary expression is missing an operator token", n.getPosition(binaryExpression))
		return nil, false
	}
	if !n.expectSignificantToken(operator) {
		return nil, false
	}
	rhsExpr := n.transformExpr(cst.GetBinaryExpressionRhsExpr(n.unit, binaryExpression))
	if operator.Kind() == cst.ELVIS_TOKEN {
		return ast.NewBLangNilConditionalExpr(n.getPosition(binaryExpression), lhsExpr, rhsExpr), true
	}

	bLBinaryExpr := ast.BLangBinaryExpr{}
	bLBinaryExpr.SetPosition(n.getPosition(binaryExpression))
	bLBinaryExpr.LhsExpr = lhsExpr
	bLBinaryExpr.RhsExpr = rhsExpr
	bLBinaryExpr.OpKind = model.OperatorKindValueFrom(n.unit.Text(operator))
	return &bLBinaryExpr, true
}

func (n *nodeBuilder) transformCheckExpression(checkExpression cst.Node) (ast.BLangExpression, bool) {
	checkKeyword := cst.GetCheckExpressionCheckKeyword(n.unit, checkExpression)
	if !n.expectNode(checkExpression) || !n.expectSignificantToken(checkKeyword) {
		return nil, false
	}
	pos := n.getPosition(checkExpression)
	// we are deviating from the spec here (https://ballerina.io/spec/lang/master/#section_6.33) check is only suppose
	// to work with expression but jBallerina also allow remote method calls (which is an action)
	expr := n.transformActionOrExpr(cst.GetCheckExpressionExpression(n.unit, checkExpression))
	if checkKeyword.Kind() == cst.CHECK_KEYWORD {
		checkedExpr := &ast.BLangCheckedExpr{}
		checkedExpr.SetPosition(pos)
		checkedExpr.Expr = expr
		return checkedExpr, true
	}
	checkPanickedExpr := &ast.BLangCheckPanickedExpr{}
	checkPanickedExpr.SetPosition(pos)
	checkPanickedExpr.Expr = expr
	return checkPanickedExpr, true
}

// transformFieldName transforms the field name of a field access, which must be a simple name reference.
func (n *nodeBuilder) transformFieldName(fieldName cst.Node) (ast.IdentifierNode, bool) {
	simpleNameRef := fieldName
	if cst.TypeOf(fieldName.Kind()) != cst.TypeSimpleNameReferenceNode {
		n.internalError(fmt.Sprintf("unexpected field name node %s", fieldName.Kind()), fieldName)
		return nil, false
	}
	if !n.expectNode(simpleNameRef) {
		return nil, false
	}
	return n.transformIdentifier(cst.GetSimpleNameReferenceName(n.unit, simpleNameRef)), true
}

func (n *nodeBuilder) createFieldAccessName(fieldName cst.Node) (ast.IdentifierNode, ast.IdentifierNode, bool) {
	if cst.TypeOf(fieldName.Kind()) == cst.TypeQualifiedNameReferenceNode {
		return n.createBLangNameReference(fieldName)
	}
	field, ok := n.transformFieldName(fieldName)
	return nil, field, ok
}

func (n *nodeBuilder) transformFieldAccessExpression(fieldAccessExpression cst.Node) (*ast.BLangFieldBaseAccess, bool) {
	return n.transformFieldBaseAccess(fieldAccessExpression,
		cst.GetFieldAccessExpressionExpression(n.unit, fieldAccessExpression),
		cst.GetFieldAccessExpressionDotToken(n.unit, fieldAccessExpression),
		cst.GetFieldAccessExpressionFieldName(n.unit, fieldAccessExpression), false)
}

// transformFieldBaseAccess builds a field access or an optional field access from its parts.
func (n *nodeBuilder) transformFieldBaseAccess(node, container, accessToken, fieldName cst.Node, optional bool) (*ast.BLangFieldBaseAccess, bool) {
	if !n.expectNode(node) {
		return nil, false
	}
	expr, ok := n.transformAccessContainer(container)
	if !ok || !n.expectToken(accessToken) {
		return nil, false
	}
	pkgAlias, field, ok := n.createFieldAccessName(fieldName)
	if !ok {
		return nil, false
	}
	return ast.NewBLangFieldBaseAccess(n.getPosition(node), expr, pkgAlias, field, optional), true
}

func (n *nodeBuilder) transformFunctionCallExpression(functionCallExpression cst.Node) (*ast.BLangInvocation, bool) {
	if !n.expectNode(functionCallExpression) {
		return nil, false
	}
	return n.createBLangInvocation(
		cst.GetFunctionCallExpressionFunctionName(n.unit, functionCallExpression),
		cst.GetFunctionCallExpressionOpenParenToken(n.unit, functionCallExpression),
		cst.GetFunctionCallExpressionArguments(n.unit, functionCallExpression),
		cst.GetFunctionCallExpressionCloseParenToken(n.unit, functionCallExpression),
		n.getPosition(functionCallExpression))
}

func (n *nodeBuilder) transformMethodCallExpression(methodCallExpression cst.Node) (*ast.BLangInvocation, bool) {
	if !n.expectNode(methodCallExpression) {
		return nil, false
	}
	expr := n.transformExpr(cst.GetMethodCallExpressionExpression(n.unit, methodCallExpression))
	if !n.expectToken(cst.GetMethodCallExpressionDotToken(n.unit, methodCallExpression)) {
		return nil, false
	}
	bLInvocation, ok := n.createBLangInvocation(
		cst.GetMethodCallExpressionMethodName(n.unit, methodCallExpression),
		cst.GetMethodCallExpressionOpenParenToken(n.unit, methodCallExpression),
		cst.GetMethodCallExpressionArguments(n.unit, methodCallExpression),
		cst.GetMethodCallExpressionCloseParenToken(n.unit, methodCallExpression),
		n.getPosition(methodCallExpression))
	if !ok {
		return nil, false
	}
	bLInvocation.Expr = expr
	return bLInvocation, true
}

// buildDelimitedSeparatedList checks node, its delimiters and its separators, adds each element with addElement
// and sets the position of target to that of node.
func (n *nodeBuilder) buildDelimitedSeparatedList(target ast.BLangNode, node cst.Node, openToken cst.Node, elements cst.Node, closeToken cst.Node, addElement func(cst.Node) bool) bool {
	if !n.expectNode(node) || !n.expectToken(openToken) {
		return false
	}
	for element, separator := range n.unit.Separated(elements) {
		if !addElement(element) || !n.expectOptionalToken(separator) {
			return false
		}
	}
	if !n.expectToken(closeToken) {
		return false
	}
	target.SetPosition(n.getPosition(node))
	return true
}

func (n *nodeBuilder) transformMappingConstructorExpression(mappingConstructorExpression cst.Node) (*ast.BLangMappingConstructorExpr, bool) {
	mappingConstructor := &ast.BLangMappingConstructorExpr{
		Fields: make([]ast.MappingField, 0),
	}
	addField := func(field cst.Node) bool { return n.addMappingField(mappingConstructor, field) }
	if !n.buildDelimitedSeparatedList(mappingConstructor, mappingConstructorExpression, cst.GetMappingConstructorExpressionOpenBrace(n.unit, mappingConstructorExpression),
		cst.GetMappingConstructorExpressionFields(n.unit, mappingConstructorExpression), cst.GetMappingConstructorExpressionCloseBrace(n.unit, mappingConstructorExpression), addField) {
		return nil, false
	}
	return mappingConstructor, true
}

func (n *nodeBuilder) addMappingField(mappingConstructor *ast.BLangMappingConstructorExpr, field cst.Node) bool {
	switch cst.TypeOf(field.Kind()) {
	case cst.TypeSpreadFieldNode:
		if !n.expectNode(field) || !n.expectToken(cst.GetSpreadFieldEllipsis(n.unit, field)) {
			return false
		}
		spreadField := &ast.BLangMappingSpreadField{Expr: n.transformExpr(cst.GetSpreadFieldValueExpr(n.unit, field))}
		spreadField.SetPosition(n.getPosition(field))
		mappingConstructor.Fields = append(mappingConstructor.Fields, spreadField)
		return true
	case cst.TypeComputedNameFieldNode:
		keyValueField, ok := n.transformComputedNameField(field)
		if !ok {
			return false
		}
		mappingConstructor.Fields = append(mappingConstructor.Fields, keyValueField)
		return true
	case cst.TypeSpecificFieldNode:
		return n.addSpecificField(mappingConstructor, field)
	default:
		n.internalError(fmt.Sprintf("unexpected mapping field kind: %v", field.Kind()), field)
		return false
	}
}

func (n *nodeBuilder) transformComputedNameField(computedNameField cst.Node) (*ast.BLangMappingKeyValueField, bool) {
	if !n.expectNode(computedNameField) || !n.expectToken(cst.GetComputedNameFieldOpenBracket(n.unit, computedNameField)) {
		return nil, false
	}
	keyExpr := n.transformExpr(cst.GetComputedNameFieldFieldNameExpr(n.unit, computedNameField))
	if !n.expectToken(cst.GetComputedNameFieldCloseBracket(n.unit, computedNameField)) || !n.expectToken(cst.GetComputedNameFieldColonToken(n.unit, computedNameField)) {
		return nil, false
	}
	key := &ast.BLangMappingKey{
		Expr: keyExpr,
		Kind: ast.MappingKeyComputed,
	}
	key.SetPosition(n.getPosition(cst.GetComputedNameFieldFieldNameExpr(n.unit, computedNameField)))
	keyValueField := &ast.BLangMappingKeyValueField{
		Key:       key,
		ValueExpr: n.transformExpr(cst.GetComputedNameFieldValueExpr(n.unit, computedNameField)),
	}
	keyValueField.SetPosition(n.getPosition(computedNameField))
	return keyValueField, true
}

func (n *nodeBuilder) addSpecificField(mappingConstructor *ast.BLangMappingConstructorExpr, specificField cst.Node) bool {
	readonlyKeyword := cst.GetSpecificFieldReadonlyKeyword(n.unit, specificField)
	if !n.expectNode(specificField) || !n.expectOptionalSignificantToken(readonlyKeyword) {
		return false
	}
	fieldName := cst.GetSpecificFieldFieldName(n.unit, specificField)
	var keyLiteral *ast.BLangLiteral
	var value ast.BLangExpression
	if valueExpr := cst.GetSpecificFieldValueExpr(n.unit, specificField); !valueExpr.IsPresent() {
		value = n.transformExpr(fieldName)
		name, ok := n.shorthandFieldName(fieldName)
		if !ok || !n.expectOptionalToken(cst.GetSpecificFieldColon(n.unit, specificField)) {
			return false
		}
		keyLiteral = ast.NewBLangLiteral(n.getPosition(fieldName), ast.LiteralKindString, name, name, false)
	} else {
		var ok bool
		keyLiteral, ok = n.createSpecificFieldNameLiteral(fieldName)
		if !ok || !n.expectOptionalToken(cst.GetSpecificFieldColon(n.unit, specificField)) {
			return false
		}
		value = n.transformExpr(valueExpr)
	}
	keyKind := ast.MappingKeyIdentifier
	if cst.TypeOf(fieldName.Kind()) == cst.TypeBasicLiteralNode {
		keyKind = ast.MappingKeyStringLiteral
	}
	key := &ast.BLangMappingKey{
		Expr: keyLiteral,
		Kind: keyKind,
	}
	key.SetPosition(n.getPosition(fieldName))
	keyValueField := &ast.BLangMappingKeyValueField{
		Key:       key,
		ValueExpr: value,
	}
	keyValueField.SetPosition(n.getPosition(specificField))
	mappingConstructor.Fields = append(mappingConstructor.Fields, keyValueField)
	if readonlyKeyword.IsPresent() {
		keyName, ok := keyLiteral.GetValue().(string)
		if !ok {
			n.internalError("mapping constructor field name is not a string", fieldName)
			return false
		}
		mappingConstructor.ReadonlyFields = append(mappingConstructor.ReadonlyFields, keyName)
	}
	return true
}

func (n *nodeBuilder) transformIndexedExpression(indexedExpression cst.Node) (*ast.BLangIndexBasedAccess, bool) {
	if !n.expectNode(indexedExpression) {
		return nil, false
	}
	indexBasedAccess := &ast.BLangIndexBasedAccess{}
	indexBasedAccess.SetPosition(n.getPosition(indexedExpression))
	indexBasedAccess.Expr = n.transformExpr(cst.GetIndexedExpressionContainerExpression(n.unit, indexedExpression))
	if !n.expectToken(cst.GetIndexedExpressionOpenBracket(n.unit, indexedExpression)) {
		return nil, false
	}
	keys := cst.GetIndexedExpressionKeyExpression(n.unit, indexedExpression)
	var exprs []ast.BLangExpression
	for key, separator := range n.unit.Separated(keys) {
		exprs = append(exprs, n.transformExpr(key))
		if !n.expectOptionalToken(separator) {
			return nil, false
		}
	}
	if !n.expectToken(cst.GetIndexedExpressionCloseBracket(n.unit, indexedExpression)) {
		return nil, false
	}
	switch len(exprs) {
	case 0:
		n.internalError("missing key expression in member access expression", indexedExpression)
		return nil, false
	case 1:
		indexBasedAccess.IndexExpr = exprs[0]
	default:
		listConstructorExpr := &ast.BLangListConstructorExpr{}
		listConstructorExpr.SetPosition(n.getPositionRange(n.unit.At(keys, 0), n.unit.At(keys, n.unit.Len(keys)-1)))
		listConstructorExpr.Exprs = exprs
		indexBasedAccess.IndexExpr = listConstructorExpr
	}
	return indexBasedAccess, true
}

func (n *nodeBuilder) transformTypeofExpression(typeofExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(typeofExpression) {
		return nil, false
	}
	n.unimplemented("transformTypeofExpression unimplemented", typeofExpression)
	return nil, false
}

func (n *nodeBuilder) transformUnaryExpression(unaryExpression cst.Node) (ast.BLangExpression, bool) {
	unaryOperator := cst.GetUnaryExpressionUnaryOperator(n.unit, unaryExpression)
	if !n.expectNode(unaryExpression) || !n.expectSignificantToken(unaryOperator) {
		return nil, false
	}
	pos := n.getPosition(unaryExpression)
	operator := model.OperatorKindValueFrom(n.unit.Text(unaryOperator))
	operand := cst.GetUnaryExpressionExpression(n.unit, unaryExpression)
	if operand.Kind() == cst.NUMERIC_LITERAL {
		lit, ok := n.createSimpleLiteral(operand)
		if !ok {
			return nil, false
		}
		if operator == model.OperatorKind_SUB && foldNegativeIntLiteral(lit) {
			lit.SetPosition(pos)
			return lit, true
		}
		return ast.NewBLangUnaryExpr(pos, operator, lit), true
	}
	return ast.NewBLangUnaryExpr(pos, operator, n.transformExpr(operand)), true
}

// foldNegativeIntLiteral folds `-N` into a single int literal when `N` is an
// integer literal whose positive value overflows int64 but the negated value
// fits (e.g. `-9223372036854775808`). Without this fold, `N` is parsed as a
// float (losing precision) and later coerced back to int, corrupting the
// value used at runtime (e.g. for `<decimal>-9223372036854775808`).
func foldNegativeIntLiteral(lit *ast.BLangLiteral) bool {
	if lit.GetLiteralKind() != ast.LiteralKindInt {
		return false
	}
	if _, isFloat := lit.GetValue().(float64); !isFloat {
		return false
	}
	raw := lit.OriginalValue
	base := 10
	if strings.HasPrefix(raw, "0x") || strings.HasPrefix(raw, "0X") {
		raw = raw[2:]
		base = 16
	}
	parsed, err := strconv.ParseInt("-"+raw, base, 64)
	if err != nil {
		return false
	}
	lit.SetValue(parsed)
	lit.OriginalValue = "-" + lit.OriginalValue
	return true
}

func (n *nodeBuilder) transformInferredTypedescDefault(inferredTypedescDefaultNode cst.Node) (*ast.BLangInferredTypedescDefault, bool) {
	if !n.expectNode(inferredTypedescDefaultNode) || !n.expectToken(cst.GetInferredTypedescDefaultLtToken(n.unit, inferredTypedescDefaultNode)) ||
		!n.expectToken(cst.GetInferredTypedescDefaultGtToken(n.unit, inferredTypedescDefaultNode)) {
		return nil, false
	}
	node := &ast.BLangInferredTypedescDefault{}
	node.SetPosition(n.getPosition(inferredTypedescDefaultNode))
	return node, true
}

func (n *nodeBuilder) transformObjectConstructorExpression(objectConstructorExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(objectConstructorExpression) {
		return nil, false
	}
	n.unimplemented("transformObjectConstructorExpression unimplemented", objectConstructorExpression)
	return nil, false
}

func (n *nodeBuilder) transformTypeTestExpression(typeTestExpression cst.Node) (*ast.BLangTypeTestExpr, bool) {
	if !n.expectNode(typeTestExpression) {
		return nil, false
	}
	expr := n.transformExpr(cst.GetTypeTestExpressionExpression(n.unit, typeTestExpression))
	isKeyword := cst.GetTypeTestExpressionIsKeyword(n.unit, typeTestExpression)
	if !n.expectSignificantToken(isKeyword) {
		return nil, false
	}
	return ast.NewBLangTypeTestExpr(
		n.getPosition(typeTestExpression),
		expr,
		ast.TypeData{TypeDescriptor: n.transformType(cst.GetTypeTestExpressionTypeDescriptor(n.unit, typeTestExpression))},
		isKeyword.Kind() == cst.NOT_IS_KEYWORD,
	), true
}

func (n *nodeBuilder) transformRemoteMethodCallAction(remoteMethodCallActionNode cst.Node) (*ast.BLangRemoteMethodCallAction, bool) {
	if !n.expectNode(remoteMethodCallActionNode) {
		return nil, false
	}
	expr := n.transformExpr(cst.GetRemoteMethodCallActionExpression(n.unit, remoteMethodCallActionNode))
	if !n.expectToken(cst.GetRemoteMethodCallActionRightArrowToken(n.unit, remoteMethodCallActionNode)) {
		return nil, false
	}
	inv, ok := n.createBLangInvocation(cst.GetRemoteMethodCallActionMethodName(n.unit, remoteMethodCallActionNode),
		cst.GetRemoteMethodCallActionOpenParenToken(n.unit, remoteMethodCallActionNode),
		cst.GetRemoteMethodCallActionArguments(n.unit, remoteMethodCallActionNode),
		cst.GetRemoteMethodCallActionCloseParenToken(n.unit, remoteMethodCallActionNode),
		n.getPosition(remoteMethodCallActionNode))
	if !ok {
		return nil, false
	}
	return ast.NewBLangRemoteMethodCallAction(inv, expr, n.getPosition(remoteMethodCallActionNode)), true
}

func (n *nodeBuilder) transformTrapExpression(trapExpression cst.Node) (*ast.BLangTrapExpr, bool) {
	if !n.expectNode(trapExpression) || !n.expectToken(cst.GetTrapExpressionTrapKeyword(n.unit, trapExpression)) {
		return nil, false
	}
	trapExpr := &ast.BLangTrapExpr{}
	trapExpr.SetPosition(n.getPosition(trapExpression))
	trapExpr.Expr = n.transformActionOrExpr(cst.GetTrapExpressionExpression(n.unit, trapExpression))
	return trapExpr, true
}

func (n *nodeBuilder) transformListConstructorExpression(listConstructorExpression cst.Node) (*ast.BLangListConstructorExpr, bool) {
	if !n.expectNode(listConstructorExpression) || !n.expectToken(cst.GetListConstructorExpressionOpenBracket(n.unit, listConstructorExpression)) {
		return nil, false
	}
	var exprs []ast.BLangExpression
	var spreadMembers []bool
	expressions := cst.GetListConstructorExpressionExpressions(n.unit, listConstructorExpression)
	for listMember, separator := range n.unit.Separated(expressions) {
		expr, isSpread, ok := n.transformListMember(listMember)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		exprs = append(exprs, expr)
		spreadMembers = append(spreadMembers, isSpread)
	}
	if !n.expectToken(cst.GetListConstructorExpressionCloseBracket(n.unit, listConstructorExpression)) {
		return nil, false
	}
	return ast.NewBLangListConstructorExpr(n.getPosition(listConstructorExpression), exprs, spreadMembers), true
}

func (n *nodeBuilder) transformListMember(listMember cst.Node) (ast.BLangExpression, bool, bool) {
	spreadMember := listMember
	if cst.TypeOf(listMember.Kind()) != cst.TypeSpreadMemberNode {
		return n.transformExpr(listMember), false, true
	}
	if !n.expectNode(spreadMember) || !n.expectToken(cst.GetSpreadMemberEllipsis(n.unit, spreadMember)) {
		return nil, false, false
	}
	return n.transformExpr(cst.GetSpreadMemberExpression(n.unit, spreadMember)), true, true
}

func (n *nodeBuilder) transformTypeCastExpression(typeCastExpression cst.Node) (*ast.BLangTypeConversionExpr, bool) {
	if !n.expectNode(typeCastExpression) || !n.expectToken(cst.GetTypeCastExpressionLtToken(n.unit, typeCastExpression)) {
		return nil, false
	}
	typeConversionNode := &ast.BLangTypeConversionExpr{}
	typeConversionNode.SetPosition(n.getPosition(typeCastExpression))
	typeCastParamNode := cst.GetTypeCastExpressionTypeCastParam(n.unit, typeCastExpression)
	if !n.expectNode(typeCastParamNode) {
		return nil, false
	}
	annotations := cst.GetTypeCastParamAnnotations(n.unit, typeCastParamNode)
	if n.unit.Len(annotations) > 0 {
		n.unimplemented("type cast annotations are not yet implemented", n.unit.At(annotations, 0))
		return nil, false
	}
	if !cst.GetTypeCastParamType(n.unit, typeCastParamNode).IsPresent() {
		n.internalError("type cast param node type is not present", typeCastExpression)
		return nil, false
	}
	typeConversionNode.TypeDescriptor = n.transformType(cst.GetTypeCastParamType(n.unit, typeCastParamNode))
	if !n.expectToken(cst.GetTypeCastExpressionGtToken(n.unit, typeCastExpression)) {
		return nil, false
	}
	typeConversionNode.Expression = n.transformActionOrExpr(cst.GetTypeCastExpressionExpression(n.unit, typeCastExpression))
	return typeConversionNode, true
}

func (n *nodeBuilder) transformTableConstructorExpression(tableConstructorExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(tableConstructorExpression) || !n.expectToken(cst.GetTableConstructorExpressionTableKeyword(n.unit, tableConstructorExpression)) {
		return nil, false
	}
	tableConstructor := &ast.BLangTableConstructorExpr{}
	if keySpecifier := cst.GetTableConstructorExpressionKeySpecifier(n.unit, tableConstructorExpression); keySpecifier.IsPresent() {
		fields, ok := n.transformKeySpecifier(keySpecifier)
		if !ok {
			return nil, false
		}
		tableConstructor.HasKeySpecifier = true
		tableConstructor.KeySpecifier = fields
	}
	addRow := func(row cst.Node) bool {
		if cst.TypeOf(row.Kind()) != cst.TypeMappingConstructorExpressionNode {
			n.rejectNode(row, fmt.Sprintf("unexpected table row kind: %v", row.Kind()))
			return false
		}
		mappingConstructor, ok := n.transformMappingConstructorExpression(row)
		if !ok {
			return false
		}
		tableConstructor.Rows = append(tableConstructor.Rows, mappingConstructor)
		return true
	}
	if !n.buildDelimitedSeparatedList(tableConstructor, tableConstructorExpression,
		cst.GetTableConstructorExpressionOpenBracket(n.unit, tableConstructorExpression),
		cst.GetTableConstructorExpressionRows(n.unit, tableConstructorExpression),
		cst.GetTableConstructorExpressionCloseBracket(n.unit, tableConstructorExpression), addRow) {
		return nil, false
	}
	return tableConstructor, true
}

// transformKeySpecifier returns the field names of a `key(a, b)` key specifier, in order.
func (n *nodeBuilder) transformKeySpecifier(keySpecifier cst.Node) ([]string, bool) {
	if !n.expectNode(keySpecifier) || !n.expectToken(cst.GetKeySpecifierKeyKeyword(n.unit, keySpecifier)) ||
		!n.expectToken(cst.GetKeySpecifierOpenParenToken(n.unit, keySpecifier)) {
		return nil, false
	}
	fields := []string{}
	for fieldName, separator := range n.unit.Separated(cst.GetKeySpecifierFieldNames(n.unit, keySpecifier)) {
		identifier, ok := n.createBLangIdentifier(fieldName)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		fields = append(fields, identifier.Value)
	}
	if !n.expectToken(cst.GetKeySpecifierCloseParenToken(n.unit, keySpecifier)) {
		return nil, false
	}
	return fields, true
}

func (n *nodeBuilder) transformLetExpression(letExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(letExpression) {
		return nil, false
	}
	n.unimplemented("transformLetExpression unimplemented", letExpression)
	return nil, false
}

func (n *nodeBuilder) transformLetVariableDeclaration(letVariableDeclarationNode cst.Node) (*ast.BLangVariableDef, bool) {
	if !n.expectNode(letVariableDeclarationNode) {
		return nil, false
	}
	annotations := cst.GetLetVariableDeclarationAnnotations(n.unit, letVariableDeclarationNode)
	if n.unit.Len(annotations) > 0 {
		n.unimplemented("let variable annotations are not yet supported", n.unit.At(annotations, 0))
		return nil, false
	}
	return n.createBLangVarDef(
		n.getPosition(letVariableDeclarationNode),
		cst.GetLetVariableDeclarationTypedBindingPattern(n.unit, letVariableDeclarationNode),
		cst.GetLetVariableDeclarationEqualsToken(n.unit, letVariableDeclarationNode),
		cst.GetLetVariableDeclarationExpression(n.unit, letVariableDeclarationNode),
		true,
		cst.Node{},
	)
}

func (n *nodeBuilder) transformTemplateExpression(templateExpression cst.Node) (ast.BLangExpression, bool) {
	typeToken := cst.GetTemplateExpressionType(n.unit, templateExpression)
	if !n.expectNode(templateExpression) || !n.expectOptionalSignificantToken(typeToken) {
		return nil, false
	}
	pos := n.getPosition(templateExpression)
	if !typeToken.IsPresent() {
		n.cx.Unimplemented("raw templates not supported", pos)
		return nil, false
	}
	var expr ast.BLangExpression
	var ok bool
	switch n.unit.Text(typeToken) {
	case "string":
		if !n.expectToken(cst.GetTemplateExpressionStartBacktick(n.unit, templateExpression)) {
			return nil, false
		}
		expr, ok = n.buildStringTemplateExpr(templateExpression, pos)
	case "xml":
		if !n.expectToken(cst.GetTemplateExpressionStartBacktick(n.unit, templateExpression)) {
			return nil, false
		}
		expr, ok = n.buildXMLTemplateExpr(templateExpression, pos)
	default:
		n.cx.Unimplemented("unsupported template expression kind", pos)
		return nil, false
	}
	if !ok || !n.expectToken(cst.GetTemplateExpressionEndBacktick(n.unit, templateExpression)) {
		return nil, false
	}
	return expr, true
}

// transformInterpolation checks the delimiters of an interpolation and transforms its expression.
func (n *nodeBuilder) transformInterpolation(interpolationNode cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(interpolationNode) || !n.expectToken(cst.GetInterpolationInterpolationStartToken(n.unit, interpolationNode)) {
		return nil, false
	}
	expr := n.transformExpr(cst.GetInterpolationExpression(n.unit, interpolationNode))
	if !n.expectToken(cst.GetInterpolationInterpolationEndToken(n.unit, interpolationNode)) {
		return nil, false
	}
	return expr, true
}

func (n *nodeBuilder) buildXMLTemplateExpr(templateExpression cst.Node, pos diagnostics.Location) (ast.BLangExpression, bool) {
	if !n.xmlTemplateHasInterpolation(cst.GetTemplateExpressionContent(n.unit, templateExpression)) {
		// If we don't have interpolations we build a literal as an optimization
		return n.buildXMLSequenceLiteral(templateExpression, pos)
	}

	tpl := &ast.BLangXMLTemplateExpr{}
	tpl.SetPosition(pos)
	tpl.Kind = ast.TemplateExprKindXML
	for tok, diag := range n.flattenXMLTemplateContent(cst.GetTemplateExpressionContent(n.unit, templateExpression), ast.XMLTemplateInsertionKindContent) {
		if diag != nil {
			if !n.reportXMLTemplateDiagnostic(diag) {
				return nil, false
			}
			continue
		}
		switch tok.Kind {
		case xmlTemplateTokenKindText:
			tpl.Strings = append(tpl.Strings, tok.Text)
			tpl.NamespaceInsertions = append(tpl.NamespaceInsertions, tok.NamespaceInsertions)
		case xmlTemplateTokenKindInsertion:
			tpl.Insertions = append(tpl.Insertions, tok.Insertion)
			tpl.InsertionKinds = append(tpl.InsertionKinds, tok.InsertionKind)
		}
	}
	return tpl, true
}

func (n *nodeBuilder) buildXMLSequenceLiteral(templateExpression cst.Node, pos diagnostics.Location) (ast.BLangExpression, bool) {
	var children []ast.BLangExpression
	content := cst.GetTemplateExpressionContent(n.unit, templateExpression)
	for child := range n.unit.Elements(content) {
		expr, ok := n.transformXMLItem(child)
		if !ok {
			return nil, false
		}
		children = append(children, expr)
	}
	if len(children) == 1 {
		return children[0], true
	}
	seq := &ast.BLangXMLSequenceLiteral{}
	seq.SetPosition(pos)
	seq.Children = children
	return seq, true
}

func (n *nodeBuilder) transformXMLItem(node cst.Node) (ast.BLangExpression, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeXMLElementNode:
		return n.transformXMLElement(node)
	case cst.TypeXMLEmptyElementNode:
		return n.transformXMLEmptyElement(node)
	case cst.TypeXMLTextNode:
		return n.transformXMLText(node)
	case cst.TypeXMLComment:
		return n.transformXMLComment(node)
	case cst.TypeXMLProcessingInstruction:
		return n.transformXMLProcessingInstruction(node)
	case cst.TypeXMLCDATANode:
		if !n.expectNode(node) {
			return nil, false
		}
		n.cx.Unimplemented("xml CDATA not yet supported", n.getPosition(node))
		return nil, false
	case cst.TypeInterpolationNode:
		if !n.expectNode(node) {
			return nil, false
		}
		n.cx.Unimplemented("xml interpolation not yet supported", n.getPosition(node))
		return nil, false
	case cst.TypeToken:
		return n.transformXMLToken(node)
	default:
		n.internalError(fmt.Sprintf("unexpected xml item node %s", node.Kind()), node)
		return nil, false
	}
}

func (n *nodeBuilder) transformXMLToken(token cst.Node) (ast.BLangExpression, bool) {
	kind := token.Kind()
	if kind == cst.XML_TEXT_CONTENT || kind == cst.TEMPLATE_STRING || kind == cst.CLOSE_BRACE_TOKEN ||
		kind == cst.PROMPT_CONTENT || isTokenInRegExp(kind) {
		return n.createSimpleLiteral(token)
	}
	n.internalError("transformToken: syntax kind is not supported: "+kind.StrValue(), token)
	return nil, false
}

func (n *nodeBuilder) xmlTemplateHasInterpolation(content cst.Node) bool {
	for child := range n.unit.Elements(content) {
		if n.xmlNodeHasInterpolation(child) {
			return true
		}
	}
	return false
}

func (n *nodeBuilder) xmlNodeHasInterpolation(node cst.Node) bool {
	return n.firstXMLInterpolation(node).IsPresent()
}

func (n *nodeBuilder) firstXMLInterpolation(node cst.Node) cst.Node {
	switch x := node; cst.TypeOf(x.Kind()) {
	case cst.TypeInterpolationNode:
		return x
	case cst.TypeXMLElementNode:
		content := cst.GetXMLElementContent(n.unit, x)
		for child := range n.unit.Elements(content) {
			if ins := n.firstXMLInterpolation(child); ins.IsPresent() {
				return ins
			}
		}
		if start := cst.GetXMLElementStartTag(n.unit, x); start.IsPresent() {
			attrs := cst.GetXMLStartTagAttributes(n.unit, start)
			for attr := range n.unit.Elements(attrs) {
				if value := cst.GetXMLAttributeValue(n.unit, attr); value.IsPresent() {
					if ins := n.firstXMLInterpolation(value); ins.IsPresent() {
						return ins
					}
				}
			}
		}
	case cst.TypeXMLEmptyElementNode:
		attrs := cst.GetXMLEmptyElementAttributes(n.unit, x)
		for attr := range n.unit.Elements(attrs) {
			if value := cst.GetXMLAttributeValue(n.unit, attr); value.IsPresent() {
				if ins := n.firstXMLInterpolation(value); ins.IsPresent() {
					return ins
				}
			}
		}
	case cst.TypeXMLAttributeValue:
		value := cst.GetXMLAttributeValueValue(n.unit, x)
		for child := range n.unit.Elements(value) {
			if ins := n.firstXMLInterpolation(child); ins.IsPresent() {
				return ins
			}
		}
	case cst.TypeXMLComment:
		content := cst.GetXMLCommentContent(n.unit, x)
		for child := range n.unit.Elements(content) {
			if cst.TypeOf(child.Kind()) == cst.TypeInterpolationNode {
				return child
			}
		}
	case cst.TypeXMLProcessingInstruction:
		data := cst.GetXMLProcessingInstructionData(n.unit, x)
		for child := range n.unit.Elements(data) {
			if cst.TypeOf(child.Kind()) == cst.TypeInterpolationNode {
				return child
			}
		}
	case cst.TypeXMLCDATANode:
		content := cst.GetXMLCDATAContent(n.unit, x)
		for child := range n.unit.Elements(content) {
			if cst.TypeOf(child.Kind()) == cst.TypeInterpolationNode {
				return child
			}
		}
	default:
	}
	return cst.Node{}
}

type xmlTemplateTokenKind uint8

const (
	xmlTemplateTokenKindText xmlTemplateTokenKind = iota
	xmlTemplateTokenKindInsertion
)

type xmlTemplateToken struct {
	Kind                xmlTemplateTokenKind
	Text                string
	NamespaceInsertions []ast.XMLTemplateNamespaceInsertion
	Insertion           ast.BLangExpression
	InsertionKind       ast.XMLTemplateInsertionKind
}

func newXMLTemplateTextToken(value string, insertions ...ast.XMLTemplateNamespaceInsertion) xmlTemplateToken {
	return xmlTemplateToken{Kind: xmlTemplateTokenKindText, Text: value, NamespaceInsertions: insertions}
}

func newXMLTemplateInsertionToken(expr ast.BLangExpression, kind ast.XMLTemplateInsertionKind) xmlTemplateToken {
	return xmlTemplateToken{Kind: xmlTemplateTokenKindInsertion, Insertion: expr, InsertionKind: kind}
}

type xmlTemplateTextAccumulator struct {
	text                strings.Builder
	namespaceInsertions []ast.XMLTemplateNamespaceInsertion
}

func appendXMLTemplateText(current *xmlTemplateTextAccumulator, tok xmlTemplateToken) *xmlTemplateTextAccumulator {
	if current == nil {
		current = &xmlTemplateTextAccumulator{}
	}
	baseOffset := current.text.Len()
	current.text.WriteString(tok.Text)
	for _, insn := range tok.NamespaceInsertions {
		insn.Offset += baseOffset
		current.namespaceInsertions = append(current.namespaceInsertions, insn)
	}
	return current
}

func isTemplateAccumEmtpy(t *xmlTemplateTextAccumulator) bool {
	return t == nil || t.text.Len() == 0
}

func xmlTemplateAccumToken(t *xmlTemplateTextAccumulator) xmlTemplateToken {
	if t == nil {
		return newXMLTemplateTextToken("")
	}
	return newXMLTemplateTextToken(t.text.String(), t.namespaceInsertions...)
}

type xmlTemplateDiagnostic struct {
	Message  string
	Position diagnostics.Location
	// Reported marks a failure that has already been reported, such as a syntax error.
	Reported bool
}

var xmlTemplateFailure = &xmlTemplateDiagnostic{Reported: true}

func (n *nodeBuilder) flattenXMLTemplateContent(content cst.Node, kind ast.XMLTemplateInsertionKind) iter.Seq2[xmlTemplateToken, *xmlTemplateDiagnostic] {
	return func(yield func(xmlTemplateToken, *xmlTemplateDiagnostic) bool) {
		var current *xmlTemplateTextAccumulator
		rawYield := func(tok xmlTemplateToken, diag *xmlTemplateDiagnostic) bool {
			if diag != nil {
				if !isTemplateAccumEmtpy(current) && !yield(xmlTemplateAccumToken(current), nil) {
					return false
				}
				current = nil
				return yield(tok, diag)
			}
			switch tok.Kind {
			case xmlTemplateTokenKindText:
				current = appendXMLTemplateText(current, tok)
				return true
			case xmlTemplateTokenKindInsertion:
				if !yield(xmlTemplateAccumToken(current), nil) {
					return false
				}
				current = nil
				return yield(tok, nil)
			default:
				return true
			}
		}
		for child := range n.unit.Elements(content) {
			if !n.flattenXMLTemplateNodeWithNamespace(child, kind, nil, rawYield) {
				return
			}
		}
		yield(xmlTemplateAccumToken(current), nil)
	}
}

type xmlTemplateYield = func(xmlTemplateToken, *xmlTemplateDiagnostic) bool

func (n *nodeBuilder) yieldXMLTemplateText(token cst.Node, yield xmlTemplateYield) bool {
	if !n.expectSignificantToken(token) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	// The runtime XML parser expands the references; this only reports the ones that are not well-formed.
	_ = n.decodeXMLReferences(token)
	return yield(newXMLTemplateTextToken(n.unit.Text(token)), nil)
}

// expectVerbatimNodes checks nodes that are copied verbatim (or rejected) rather than transformed: tokens,
// interpolations and the own diagnostics of other nodes.
func (n *nodeBuilder) expectVerbatimNodes(nodes ...cst.Node) bool {
	for _, node := range nodes {
		switch cst.TypeOf(node.Kind()) {
		case cst.TypeNone:
		case cst.TypeToken:
			if !n.expectToken(node) {
				return false
			}
		case cst.TypeInterpolationNode:
			if _, ok := n.transformInterpolation(node); !ok {
				return false
			}
		default:
			if !n.expectNode(node) {
				return false
			}
		}
	}
	return true
}

func (n *nodeBuilder) nodeListItems(list cst.Node) []cst.Node {
	var items []cst.Node
	for item := range n.unit.Elements(list) {
		items = append(items, item)
	}
	return items
}

func (n *nodeBuilder) flattenXMLTemplateNodeWithNamespace(
	node cst.Node,
	kind ast.XMLTemplateInsertionKind,
	namespaceInsertion *ast.XMLTemplateNamespaceInsertion,
	yield xmlTemplateYield,
) bool {
	switch x := node; cst.TypeOf(x.Kind()) {
	case cst.TypeToken:
		return n.yieldXMLTemplateText(x, yield)
	case cst.TypeInterpolationNode:
		expr, ok := n.transformInterpolation(x)
		if !ok {
			return yield(xmlTemplateToken{}, xmlTemplateFailure)
		}
		return yield(newXMLTemplateInsertionToken(expr, kind), nil)
	case cst.TypeXMLTextNode:
		if !n.expectNode(x) {
			return yield(xmlTemplateToken{}, xmlTemplateFailure)
		}
		return n.yieldXMLTemplateText(cst.GetXMLTextContent(n.unit, x), yield)
	case cst.TypeXMLElementNode:
		return n.flattenXMLTemplateElement(x, namespaceInsertion, yield)
	case cst.TypeXMLEmptyElementNode:
		return n.flattenXMLTemplateEmptyElement(x, namespaceInsertion, yield)
	case cst.TypeXMLComment:
		return n.flattenXMLTemplateVerbatim(x, cst.GetXMLCommentCommentStart(n.unit, x), cst.GetXMLCommentContent(n.unit, x),
			cst.GetXMLCommentCommentEnd(n.unit, x), "interpolation is not allowed in xml comment", yield)
	case cst.TypeXMLProcessingInstruction:
		return n.flattenXMLTemplatePI(x, yield)
	case cst.TypeXMLCDATANode:
		return n.flattenXMLTemplateVerbatim(x, cst.GetXMLCDATACdataStart(n.unit, x), cst.GetXMLCDATAContent(n.unit, x),
			cst.GetXMLCDATACdataEnd(n.unit, x), "interpolation is not allowed in xml CDATA section", yield)
	default:
		if !n.expectVerbatimNodes(node) {
			return yield(xmlTemplateToken{}, xmlTemplateFailure)
		}
		return yield(newXMLTemplateTextToken(n.unit.SourceText(node)), nil)
	}
}

// flattenXMLTemplateVerbatim yields an XML comment or CDATA section, which takes no interpolation, as its source
// text.
func (n *nodeBuilder) flattenXMLTemplateVerbatim(node, start, content, end cst.Node, interpolationMessage string, yield xmlTemplateYield) bool {
	if !n.expectNode(node) || !n.expectVerbatimNodes(start) || !n.expectVerbatimNodes(n.nodeListItems(content)...) ||
		!n.expectVerbatimNodes(end) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	if ins := n.firstXMLInterpolation(node); ins.IsPresent() {
		return yield(xmlTemplateToken{}, &xmlTemplateDiagnostic{
			Message:  interpolationMessage,
			Position: n.getPosition(ins),
		})
	}
	return yield(newXMLTemplateTextToken(n.unit.SourceText(node)), nil)
}

func (n *nodeBuilder) flattenXMLTemplateElement(
	x cst.Node,
	parentNamespaceInsertion *ast.XMLTemplateNamespaceInsertion,
	yield xmlTemplateYield,
) bool {
	if !n.expectNode(x) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	start := cst.GetXMLElementStartTag(n.unit, x)
	if !start.IsPresent() {
		n.internalError("xml element has no start tag", x)
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	if !n.expectNode(start) || !n.expectToken(cst.GetXMLStartTagLtToken(n.unit, start)) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	name, ok := n.xmlNameToString(cst.GetXMLStartTagName(n.unit, start))
	if !ok {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	namespaceInsertion := parentNamespaceInsertion
	if namespaceInsertion == nil {
		insn := n.collectXMLTemplateNamespaceInsertion(x)
		namespaceInsertion = &insn
	}
	startText := "<" + name
	if parentNamespaceInsertion == nil {
		namespaceInsertion.Offset = len(startText)
		if !yield(newXMLTemplateTextToken(startText, *namespaceInsertion), nil) {
			return false
		}
	} else if !yield(newXMLTemplateTextToken(startText), nil) {
		return false
	}
	if !n.flattenXMLTemplateAttributes(cst.GetXMLStartTagAttributes(n.unit, start), yield) {
		return false
	}
	if !n.expectToken(cst.GetXMLStartTagGtToken(n.unit, start)) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	if !yield(newXMLTemplateTextToken(">"), nil) {
		return false
	}
	content := cst.GetXMLElementContent(n.unit, x)
	for child := range n.unit.Elements(content) {
		if !n.flattenXMLTemplateNodeWithNamespace(child, ast.XMLTemplateInsertionKindContent, namespaceInsertion, yield) {
			return false
		}
	}
	if !n.expectXMLEndTag(x) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	return yield(newXMLTemplateTextToken("</"+name+">"), nil)
}

func (n *nodeBuilder) expectXMLEndTag(element cst.Node) bool {
	endTag := cst.GetXMLElementEndTag(n.unit, element)
	if !endTag.IsPresent() {
		n.internalError("xml element has no end tag", element)
		return false
	}
	if !n.expectNode(endTag) || !n.expectToken(cst.GetXMLEndTagLtToken(n.unit, endTag)) || !n.expectToken(cst.GetXMLEndTagSlashToken(n.unit, endTag)) {
		return false
	}
	if _, _, ok := n.xmlName(cst.GetXMLEndTagName(n.unit, endTag)); !ok {
		return false
	}
	return n.expectToken(cst.GetXMLEndTagGtToken(n.unit, endTag))
}

func (n *nodeBuilder) flattenXMLTemplateEmptyElement(
	x cst.Node,
	parentNamespaceInsertion *ast.XMLTemplateNamespaceInsertion,
	yield xmlTemplateYield,
) bool {
	if !n.expectNode(x) || !n.expectToken(cst.GetXMLEmptyElementLtToken(n.unit, x)) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	name, ok := n.xmlNameToString(cst.GetXMLEmptyElementName(n.unit, x))
	if !ok {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	namespaceInsertion := parentNamespaceInsertion
	if namespaceInsertion == nil {
		insn := n.collectXMLTemplateNamespaceInsertion(x)
		namespaceInsertion = &insn
	}
	startText := "<" + name
	if parentNamespaceInsertion == nil {
		namespaceInsertion.Offset = len(startText)
		if !yield(newXMLTemplateTextToken(startText, *namespaceInsertion), nil) {
			return false
		}
	} else if !yield(newXMLTemplateTextToken(startText), nil) {
		return false
	}
	if !n.flattenXMLTemplateAttributes(cst.GetXMLEmptyElementAttributes(n.unit, x), yield) {
		return false
	}
	if !n.expectToken(cst.GetXMLEmptyElementSlashToken(n.unit, x)) || !n.expectToken(cst.GetXMLEmptyElementGtToken(n.unit, x)) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	return yield(newXMLTemplateTextToken("/>"), nil)
}

func (n *nodeBuilder) flattenXMLTemplatePI(x cst.Node, yield xmlTemplateYield) bool {
	if !n.expectNode(x) || !n.expectToken(cst.GetXMLProcessingInstructionPiStart(n.unit, x)) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	target, ok := n.xmlNameToString(cst.GetXMLProcessingInstructionTarget(n.unit, x))
	if !ok {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	data, ok := n.xmlProcessingInstructionData(x)
	if !ok || !n.expectToken(cst.GetXMLProcessingInstructionPiEnd(n.unit, x)) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	if ins := n.firstXMLInterpolation(x); ins.IsPresent() {
		return yield(xmlTemplateToken{}, &xmlTemplateDiagnostic{
			Message:  "interpolation is not allowed in xml processing instruction",
			Position: n.getPosition(ins),
		})
	}
	if !yield(newXMLTemplateTextToken("<?"), nil) {
		return false
	}
	if !yield(newXMLTemplateTextToken(target), nil) {
		return false
	}
	if data := strings.TrimSpace(data); data != "" {
		if !yield(newXMLTemplateTextToken(" "), nil) {
			return false
		}
		if !yield(newXMLTemplateTextToken(data), nil) {
			return false
		}
	}
	return yield(newXMLTemplateTextToken("?>"), nil)
}

func (n *nodeBuilder) xmlProcessingInstructionData(x cst.Node) (string, bool) {
	var dataText strings.Builder
	data := cst.GetXMLProcessingInstructionData(n.unit, x)
	for child := range n.unit.Elements(data) {
		tok := child
		if !child.IsToken() {
			if !n.expectVerbatimNodes(child) {
				return "", false
			}
			continue
		}
		if !n.expectSignificantToken(tok) {
			return "", false
		}
		dataText.WriteString(n.unit.Text(tok))
	}
	return dataText.String(), true
}

func (n *nodeBuilder) flattenXMLTemplateAttributes(attrs cst.Node, yield xmlTemplateYield) bool {
	for attr := range n.unit.Elements(attrs) {
		if !n.expectNode(attr) {
			return yield(xmlTemplateToken{}, xmlTemplateFailure)
		}
		name, ok := n.xmlNameToString(cst.GetXMLAttributeAttributeName(n.unit, attr))
		if !ok || !n.expectToken(cst.GetXMLAttributeEqualToken(n.unit, attr)) {
			return yield(xmlTemplateToken{}, xmlTemplateFailure)
		}
		if !yield(newXMLTemplateTextToken(" "+name+"="), nil) {
			return false
		}
		value := cst.GetXMLAttributeValue(n.unit, attr)
		if !value.IsPresent() {
			n.internalError("xml attribute has no value", attr)
			return yield(xmlTemplateToken{}, xmlTemplateFailure)
		}
		if !n.flattenXMLTemplateAttributeValue(name, value, yield) {
			return false
		}
	}
	return true
}

func (n *nodeBuilder) flattenXMLTemplateAttributeValue(
	name string,
	value cst.Node,
	yield xmlTemplateYield,
) bool {
	startQuoteToken := cst.GetXMLAttributeValueStartQuote(n.unit, value)
	if !n.expectNode(value) || !n.expectToken(startQuoteToken) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	startQuote := "\""
	if startQuoteToken.IsPresent() && n.unit.Text(startQuoteToken) != "" {
		startQuote = n.unit.Text(startQuoteToken)
	}
	endQuote := startQuote
	if q := cst.GetXMLAttributeValueEndQuote(n.unit, value); q.IsPresent() && n.unit.Text(q) != "" {
		endQuote = n.unit.Text(q)
	}
	if !yield(newXMLTemplateTextToken(startQuote), nil) {
		return false
	}
	isXMLNS := isXMLTemplateXMLNSName(name)
	items := cst.GetXMLAttributeValueValue(n.unit, value)
	for child := range n.unit.Elements(items) {
		if cst.TypeOf(child.Kind()) == cst.TypeInterpolationNode {
			if isXMLNS {
				if _, ok := n.transformInterpolation(child); !ok {
					return yield(xmlTemplateToken{}, xmlTemplateFailure)
				}
				if !yield(xmlTemplateToken{}, &xmlTemplateDiagnostic{
					Message:  "interpolation is not allowed in xml xmlns attribute value",
					Position: n.getPosition(child),
				}) {
					return false
				}
				continue
			}
			if !n.flattenXMLTemplateNodeWithNamespace(child, ast.XMLTemplateInsertionKindAttribute, nil, yield) {
				return false
			}
			continue
		}
		if child.IsToken() {
			if !n.yieldXMLTemplateText(child, yield) {
				return false
			}
			continue
		}
		if !n.expectVerbatimNodes(child) {
			return yield(xmlTemplateToken{}, xmlTemplateFailure)
		}
	}
	if !n.expectToken(cst.GetXMLAttributeValueEndQuote(n.unit, value)) {
		return yield(xmlTemplateToken{}, xmlTemplateFailure)
	}
	return yield(newXMLTemplateTextToken(endQuote), nil)
}

// reportXMLTemplateDiagnostic reports a diagnostic raised while flattening an xml template and returns whether
// building the template can continue.
func (n *nodeBuilder) reportXMLTemplateDiagnostic(diag *xmlTemplateDiagnostic) bool {
	if diag.Reported {
		return false
	}
	n.cx.SemanticError(diag.Message, diag.Position)
	return true
}

func (n *nodeBuilder) collectXMLTemplateNamespaceInsertion(node cst.Node) ast.XMLTemplateNamespaceInsertion {
	insn := ast.XMLTemplateNamespaceInsertion{
		UsedPrefixes: map[string]struct{}{},
	}
	n.collectXMLTemplateNamespaceRefs(node, nil, &insn)
	return insn
}

func (n *nodeBuilder) collectXMLTemplateNamespaceRefs(node cst.Node, scopes []map[string]struct{}, insn *ast.XMLTemplateNamespaceInsertion) {
	switch x := node; cst.TypeOf(x.Kind()) {
	case cst.TypeXMLElementNode:
		start := cst.GetXMLElementStartTag(n.unit, x)
		if !start.IsPresent() {
			return
		}
		childScopes := appendXMLTemplateNamespaceScope(scopes, n.collectInlineXMLTemplatePrefixes(cst.GetXMLStartTagAttributes(n.unit, start)))
		recordXMLTemplateNameRef(n.xmlNameText(cst.GetXMLStartTagName(n.unit, start)), true, childScopes, insn)
		n.collectXMLTemplateAttributeNamespaceRefs(cst.GetXMLStartTagAttributes(n.unit, start), childScopes, insn)
		content := cst.GetXMLElementContent(n.unit, x)
		for child := range n.unit.Elements(content) {
			n.collectXMLTemplateNamespaceRefs(child, childScopes, insn)
		}
	case cst.TypeXMLEmptyElementNode:
		childScopes := appendXMLTemplateNamespaceScope(scopes, n.collectInlineXMLTemplatePrefixes(cst.GetXMLEmptyElementAttributes(n.unit, x)))
		recordXMLTemplateNameRef(n.xmlNameText(cst.GetXMLEmptyElementName(n.unit, x)), true, childScopes, insn)
		n.collectXMLTemplateAttributeNamespaceRefs(cst.GetXMLEmptyElementAttributes(n.unit, x), childScopes, insn)
	default:
	}
}

func (n *nodeBuilder) collectXMLTemplateAttributeNamespaceRefs(
	attrs cst.Node,
	scopes []map[string]struct{},
	insn *ast.XMLTemplateNamespaceInsertion,
) {
	for attr := range n.unit.Elements(attrs) {
		name := n.xmlNameText(cst.GetXMLAttributeAttributeName(n.unit, attr))
		if isXMLTemplateXMLNSName(name) {
			continue
		}
		recordXMLTemplateNameRef(name, false, scopes, insn)
	}
}

func recordXMLTemplateNameRef(name string, isElement bool, scopes []map[string]struct{}, insn *ast.XMLTemplateNamespaceInsertion) {
	prefix, _ := splitXMLTemplateName(name)
	if prefix == "xmlns" {
		return
	}
	if prefix != "" {
		if isXMLTemplatePrefixInScope(prefix, scopes) {
			return
		}
		insn.UsedPrefixes[prefix] = struct{}{}
		return
	}
	if isElement && !isXMLTemplatePrefixInScope("", scopes) {
		insn.NeedsDefaultNS = true
	}
}

func (n *nodeBuilder) collectInlineXMLTemplatePrefixes(attrs cst.Node) map[string]struct{} {
	prefixes := map[string]struct{}{}
	for attr := range n.unit.Elements(attrs) {
		name := n.xmlNameText(cst.GetXMLAttributeAttributeName(n.unit, attr))
		if !isXMLTemplateXMLNSName(name) {
			continue
		}
		_, local := splitXMLTemplateName(name)
		if name == "xmlns" {
			prefixes[""] = struct{}{}
		} else {
			prefixes[local] = struct{}{}
		}
	}
	return prefixes
}

func appendXMLTemplateNamespaceScope(scopes []map[string]struct{}, scope map[string]struct{}) []map[string]struct{} {
	if len(scope) == 0 {
		return scopes
	}
	out := make([]map[string]struct{}, 0, len(scopes)+1)
	out = append(out, scopes...)
	out = append(out, scope)
	return out
}

func isXMLTemplatePrefixInScope(prefix string, scopes []map[string]struct{}) bool {
	for _, scope := range slices.Backward(scopes) {
		if _, ok := scope[prefix]; ok {
			return true
		}
	}
	return false
}

func splitXMLTemplateName(name string) (string, string) {
	if before, after, ok := strings.Cut(name, ":"); ok {
		return before, after
	}
	return "", name
}

func isXMLTemplateXMLNSName(name string) bool {
	prefix, local := splitXMLTemplateName(name)
	return name == "xmlns" || prefix == "xmlns" && local != ""
}

func (n *nodeBuilder) buildStringTemplateExpr(node cst.Node, pos diagnostics.Location) (ast.BLangExpression, bool) {
	// We maintain fallowing 2 invariants
	// 1. First and last elements are always strings
	// 2. Between any two expressions there is a string
	// For this we will add empty strings. This is meant to reducing the number of branchings needed in runtime
	var strs []string
	var insertions []ast.BLangExpression
	content := cst.GetTemplateExpressionContent(n.unit, node)
	lastStr := false
	for child := range n.unit.Elements(content) {
		switch c := child; cst.TypeOf(c.Kind()) {
		case cst.TypeToken:
			if !n.expectSignificantToken(c) {
				return nil, false
			}
			if c.Kind() != cst.TEMPLATE_STRING {
				n.cx.InternalError(fmt.Sprintf("unexpected token kind in string template: %v", c.Kind()), n.getPosition(c))
				return nil, false
			}
			strs = append(strs, n.unit.Text(c))
			lastStr = true
		case cst.TypeInterpolationNode:
			if !lastStr {
				strs = append(strs, "")
			}
			expr, ok := n.transformInterpolation(c)
			if !ok {
				return nil, false
			}
			insertions = append(insertions, expr)
			lastStr = false
		default:
			n.cx.InternalError(fmt.Sprintf("unexpected node in string template: %s", c.Kind()), n.getPosition(child))
			return nil, false
		}
	}
	if !lastStr {
		strs = append(strs, "")
	}
	tpl := &ast.BLangTemplateExpr{Kind: ast.TemplateExprKindString, Strings: strs, Insertions: insertions}
	tpl.SetPosition(pos)
	return tpl, true
}

// xmlNameText reads an xml name without checking it; it is used by analyses that run ahead of the checked
// transformation.
func (n *nodeBuilder) xmlNameText(name cst.Node) string {
	switch cst.TypeOf(name.Kind()) {
	case cst.TypeXMLSimpleNameNode:
		if tok := cst.GetXMLSimpleNameName(n.unit, name); tok.IsPresent() {
			return n.unit.Text(tok)
		}
	case cst.TypeXMLQualifiedNameNode:
		prefixNode, localNode := cst.GetXMLQualifiedNamePrefix(n.unit, name), cst.GetXMLQualifiedNameName(n.unit, name)
		if !prefixNode.IsPresent() || !localNode.IsPresent() || !cst.GetXMLSimpleNameName(n.unit, prefixNode).IsPresent() || !cst.GetXMLSimpleNameName(n.unit, localNode).IsPresent() {
			return ""
		}
		return n.unit.Text(cst.GetXMLSimpleNameName(n.unit, prefixNode)) + ":" + n.unit.Text(cst.GetXMLSimpleNameName(n.unit, localNode))
	default:
	}
	return ""
}

func (n *nodeBuilder) xmlNameToString(name cst.Node) (string, bool) {
	prefix, localName, ok := n.xmlName(name)
	if !ok {
		return "", false
	}
	if prefix == "" {
		return localName, true
	}
	return prefix + ":" + localName, true
}

func (n *nodeBuilder) xmlName(name cst.Node) (string, string, bool) {
	pos := n.getPosition(name)
	switch cst.TypeOf(name.Kind()) {
	case cst.TypeXMLSimpleNameNode:
		localName, ok := n.xmlSimpleName(name)
		return "", localName, ok
	case cst.TypeXMLQualifiedNameNode:
		prefixNode := cst.GetXMLQualifiedNamePrefix(n.unit, name)
		localNode := cst.GetXMLQualifiedNameName(n.unit, name)
		if !prefixNode.IsPresent() || !localNode.IsPresent() {
			n.cx.InternalError("xml qualified name missing prefix or local part", pos)
			return "", "", false
		}
		if !n.expectNode(name) {
			return "", "", false
		}
		prefix, ok := n.xmlSimpleName(prefixNode)
		if !ok || !n.expectToken(cst.GetXMLQualifiedNameColon(n.unit, name)) {
			return "", "", false
		}
		localName, ok := n.xmlSimpleName(localNode)
		if !ok {
			return "", "", false
		}
		return prefix, localName, true
	default:
	}
	n.cx.InternalError(fmt.Sprintf("unexpected xml name kind: %s", name.Kind()), pos)
	return "", "", false
}

func (n *nodeBuilder) xmlSimpleName(name cst.Node) (string, bool) {
	tok := cst.GetXMLSimpleNameName(n.unit, name)
	if !tok.IsPresent() {
		n.cx.InternalError("xml simple name missing identifier token", n.getPosition(name))
		return "", false
	}
	if !n.expectNode(name) || !n.expectToken(tok) {
		return "", false
	}
	return n.unit.Text(tok), true
}

func (n *nodeBuilder) xmlAttributes(attrs cst.Node) ([]ast.BLangXMLAttribute, bool) {
	out := make([]ast.BLangXMLAttribute, 0, n.unit.Len(attrs))
	for attrNode := range n.unit.Elements(attrs) {
		attr, ok := n.transformXMLAttribute(attrNode)
		if !ok {
			return nil, false
		}
		out = append(out, *attr)
	}
	return out, true
}

func (n *nodeBuilder) transformXMLElement(xMLElementNode cst.Node) (*ast.BLangXMLElementLiteral, bool) {
	if !n.expectNode(xMLElementNode) {
		return nil, false
	}
	elem := &ast.BLangXMLElementLiteral{}
	elem.SetPosition(n.getPosition(xMLElementNode))
	start := cst.GetXMLElementStartTag(n.unit, xMLElementNode)
	if !start.IsPresent() {
		n.internalError("xml element has no start tag", xMLElementNode)
		return nil, false
	}
	if !n.expectNode(start) || !n.expectToken(cst.GetXMLStartTagLtToken(n.unit, start)) {
		return nil, false
	}
	var ok bool
	elem.Prefix, elem.LocalName, ok = n.xmlName(cst.GetXMLStartTagName(n.unit, start))
	if !ok {
		return nil, false
	}
	elem.Attrs, ok = n.xmlAttributes(cst.GetXMLStartTagAttributes(n.unit, start))
	if !ok || !n.expectToken(cst.GetXMLStartTagGtToken(n.unit, start)) {
		return nil, false
	}
	var children []ast.BLangExpression
	content := cst.GetXMLElementContent(n.unit, xMLElementNode)
	for child := range n.unit.Elements(content) {
		expr, ok := n.transformXMLItem(child)
		if !ok {
			return nil, false
		}
		children = append(children, expr)
	}
	if !n.expectXMLEndTag(xMLElementNode) {
		return nil, false
	}
	switch len(children) {
	case 0:
	case 1:
		elem.Content = children[0]
	default:
		seq := &ast.BLangXMLSequenceLiteral{}
		seq.SetPosition(elem.GetPosition())
		seq.Children = children
		elem.Content = seq
	}
	return elem, true
}

func (n *nodeBuilder) transformXMLEmptyElement(xMLEmptyElementNode cst.Node) (*ast.BLangXMLElementLiteral, bool) {
	if !n.expectNode(xMLEmptyElementNode) || !n.expectToken(cst.GetXMLEmptyElementLtToken(n.unit, xMLEmptyElementNode)) {
		return nil, false
	}
	elem := &ast.BLangXMLElementLiteral{}
	elem.SetPosition(n.getPosition(xMLEmptyElementNode))
	var ok bool
	elem.Prefix, elem.LocalName, ok = n.xmlName(cst.GetXMLEmptyElementName(n.unit, xMLEmptyElementNode))
	if !ok {
		return nil, false
	}
	elem.Attrs, ok = n.xmlAttributes(cst.GetXMLEmptyElementAttributes(n.unit, xMLEmptyElementNode))
	if !ok || !n.expectToken(cst.GetXMLEmptyElementSlashToken(n.unit, xMLEmptyElementNode)) || !n.expectToken(cst.GetXMLEmptyElementGtToken(n.unit, xMLEmptyElementNode)) {
		return nil, false
	}
	return elem, true
}

func (n *nodeBuilder) transformXMLText(xMLTextNode cst.Node) (*ast.BLangXMLTextLiteral, bool) {
	if !n.expectNode(xMLTextNode) {
		return nil, false
	}
	text := &ast.BLangXMLTextLiteral{}
	text.SetPosition(n.getPosition(xMLTextNode))
	content := cst.GetXMLTextContent(n.unit, xMLTextNode)
	if !n.expectSignificantToken(content) {
		return nil, false
	}
	text.Body = n.decodeXMLReferences(content)
	return text, true
}

func (n *nodeBuilder) transformXMLAttribute(xMLAttributeNode cst.Node) (*ast.BLangXMLAttribute, bool) {
	if !n.expectNode(xMLAttributeNode) {
		return nil, false
	}
	attr := &ast.BLangXMLAttribute{}
	attr.SetPosition(n.getPosition(xMLAttributeNode))
	name, ok := n.xmlNameToString(cst.GetXMLAttributeAttributeName(n.unit, xMLAttributeNode))
	if !ok || !n.expectToken(cst.GetXMLAttributeEqualToken(n.unit, xMLAttributeNode)) {
		return nil, false
	}
	attr.Name = name
	valueNode := cst.GetXMLAttributeValue(n.unit, xMLAttributeNode)
	if !valueNode.IsPresent() {
		n.internalError("xml attribute has no value", xMLAttributeNode)
		return nil, false
	}
	value, ok := n.transformXMLAttributeValue(valueNode)
	if !ok {
		return nil, false
	}
	attr.Value = value
	return attr, true
}

func (n *nodeBuilder) transformXMLAttributeValue(xMLAttributeValue cst.Node) (*ast.BLangLiteral, bool) {
	if !n.expectNode(xMLAttributeValue) || !n.expectToken(cst.GetXMLAttributeValueStartQuote(n.unit, xMLAttributeValue)) {
		return nil, false
	}
	var b strings.Builder
	items := cst.GetXMLAttributeValueValue(n.unit, xMLAttributeValue)
	for child := range n.unit.Elements(items) {
		tok := child
		if !child.IsToken() {
			n.cx.Unimplemented("xml attribute value interpolation not yet supported", n.getPosition(child))
			return nil, false
		}
		if !n.expectSignificantToken(tok) {
			return nil, false
		}
		b.WriteString(n.decodeXMLReferences(tok))
	}
	if !n.expectToken(cst.GetXMLAttributeValueEndQuote(n.unit, xMLAttributeValue)) {
		return nil, false
	}
	text := b.String()
	return ast.NewBLangLiteral(n.getPosition(xMLAttributeValue), ast.LiteralKindString, text, text, false), true
}

func (n *nodeBuilder) transformXMLComment(xMLComment cst.Node) (*ast.BLangXMLCommentLiteral, bool) {
	if !n.expectNode(xMLComment) || !n.expectToken(cst.GetXMLCommentCommentStart(n.unit, xMLComment)) {
		return nil, false
	}
	c := &ast.BLangXMLCommentLiteral{}
	c.SetPosition(n.getPosition(xMLComment))
	var b strings.Builder
	content := cst.GetXMLCommentContent(n.unit, xMLComment)
	for child := range n.unit.Elements(content) {
		tok := child
		if !child.IsToken() {
			n.cx.Unimplemented("xml interpolation in comment not yet supported", n.getPosition(child))
			return nil, false
		}
		if !n.expectToken(tok) {
			return nil, false
		}
		b.WriteString(n.unit.Text(tok))
	}
	if !n.expectToken(cst.GetXMLCommentCommentEnd(n.unit, xMLComment)) {
		return nil, false
	}
	c.Body = b.String()
	return c, true
}

func (n *nodeBuilder) transformXMLProcessingInstruction(xMLProcessingInstruction cst.Node) (*ast.BLangXMLPILiteral, bool) {
	if !n.expectNode(xMLProcessingInstruction) || !n.expectToken(cst.GetXMLProcessingInstructionPiStart(n.unit, xMLProcessingInstruction)) {
		return nil, false
	}
	pi := &ast.BLangXMLPILiteral{}
	pi.SetPosition(n.getPosition(xMLProcessingInstruction))
	target, ok := n.xmlNameToString(cst.GetXMLProcessingInstructionTarget(n.unit, xMLProcessingInstruction))
	if !ok {
		return nil, false
	}
	pi.Target = target
	var b strings.Builder
	data := cst.GetXMLProcessingInstructionData(n.unit, xMLProcessingInstruction)
	for child := range n.unit.Elements(data) {
		tok := child
		if !child.IsToken() {
			n.cx.Unimplemented("xml interpolation in processing instruction not yet supported", n.getPosition(child))
			return nil, false
		}
		if !n.expectToken(tok) {
			return nil, false
		}
		b.WriteString(n.unit.Text(tok))
	}
	if !n.expectToken(cst.GetXMLProcessingInstructionPiEnd(n.unit, xMLProcessingInstruction)) {
		return nil, false
	}
	pi.Data = b.String()
	return pi, true
}

func (n *nodeBuilder) transformPositionalArgument(positionalArgumentNode cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(positionalArgumentNode) {
		return nil, false
	}
	return n.transformExpr(cst.GetPositionalArgumentExpression(n.unit, positionalArgumentNode)), true
}

func (n *nodeBuilder) transformNamedArgument(namedArgumentNode cst.Node) (*ast.BLangNamedArgsExpression, bool) {
	argumentName := cst.GetNamedArgumentArgumentName(n.unit, namedArgumentNode)
	if !n.expectNode(namedArgumentNode) || !n.expectNode(argumentName) {
		return nil, false
	}
	name := n.transformIdentifier(cst.GetSimpleNameReferenceName(n.unit, argumentName))
	if !n.expectToken(cst.GetNamedArgumentEqualsToken(n.unit, namedArgumentNode)) {
		return nil, false
	}
	return ast.NewBLangNamedArgsExpression(
		n.getPosition(namedArgumentNode),
		name,
		n.transformExpr(cst.GetNamedArgumentExpression(n.unit, namedArgumentNode)),
	), true
}

func (n *nodeBuilder) transformWildcardBindingPattern(wildcardBindingPatternNode cst.Node) (*ast.BLangWildCardBindingPattern, bool) {
	if !n.expectNode(wildcardBindingPatternNode) || !n.expectToken(cst.GetWildcardBindingPatternUnderscoreToken(n.unit, wildcardBindingPatternNode)) {
		return nil, false
	}
	bLWildCardBindingPattern := &ast.BLangWildCardBindingPattern{}
	bLWildCardBindingPattern.SetPosition(n.getPosition(wildcardBindingPatternNode))
	return bLWildCardBindingPattern, true
}

func (n *nodeBuilder) transformBasicLiteral(basicLiteralNode cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(basicLiteralNode) {
		return nil, false
	}
	n.unimplemented("transformBasicLiteral unimplemented", basicLiteralNode)
	return nil, false
}

func (n *nodeBuilder) transformRestArgument(restArgumentNode cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(restArgumentNode) {
		return nil, false
	}
	n.unimplemented("transformRestArgument unimplemented", restArgumentNode)
	return nil, false
}

func (n *nodeBuilder) transformExplicitAnonymousFunctionExpression(anonFuncExprNode cst.Node) (*ast.BLangLambdaFunction, bool) {
	if !n.expectNode(anonFuncExprNode) {
		return nil, false
	}
	if _, ok := n.transformAnnotations(cst.GetExplicitAnonymousFunctionExpressionAnnotations(n.unit, anonFuncExprNode)); !ok {
		return nil, false
	}
	qualifierFlags, ok := n.functionQualifierFlags(cst.GetExplicitAnonymousFunctionExpressionQualifierList(n.unit, anonFuncExprNode))
	if !ok || !n.expectToken(cst.GetExplicitAnonymousFunctionExpressionFunctionKeyword(n.unit, anonFuncExprNode)) {
		return nil, false
	}
	name := n.cx.GetNextAnonymousFunctionKey(n.PackageID)
	ident := createIdentifier(diagnostics.NewBuiltinLocation(), &name, &name)
	data := ast.InvokableData{
		Position: n.getPosition(anonFuncExprNode),
		Name:     &ident,
		Flags:    model.FlagLambda | model.FlagAnonymous | qualifierFlags,
	}
	if !n.populateFuncSignature(&data, cst.GetExplicitAnonymousFunctionExpressionFunctionSignature(n.unit, anonFuncExprNode)) {
		return nil, false
	}
	body, ok := n.transformFunctionBody(cst.GetExplicitAnonymousFunctionExpressionFunctionBody(n.unit, anonFuncExprNode))
	if !ok {
		return nil, false
	}
	data.Body = body
	bLFunction := ast.NewBLangFunction(data)
	lambdaFunc := &ast.BLangLambdaFunction{Function: bLFunction}
	lambdaFunc.SetPosition(bLFunction.GetPosition())
	return lambdaFunc, true
}

func (n *nodeBuilder) transformExpressionFunctionBody(expressionFunctionBodyNode cst.Node) (*ast.BLangExprFunctionBody, bool) {
	if !n.expectNode(expressionFunctionBodyNode) || !n.expectToken(cst.GetExpressionFunctionBodyRightDoubleArrow(n.unit, expressionFunctionBodyNode)) {
		return nil, false
	}
	exprBody := &ast.BLangExprFunctionBody{}
	exprBody.Expr = n.transformExpr(cst.GetExpressionFunctionBodyExpression(n.unit, expressionFunctionBodyNode))
	if !n.expectOptionalToken(cst.GetExpressionFunctionBodySemicolon(n.unit, expressionFunctionBodyNode)) {
		return nil, false
	}
	exprBody.SetPosition(n.getPosition(expressionFunctionBodyNode))
	return exprBody, true
}

func (n *nodeBuilder) transformExplicitNewExpression(explicitNewExpression cst.Node) (*ast.BLangNewExpression, bool) {
	if !n.expectNode(explicitNewExpression) || !n.expectToken(cst.GetExplicitNewExpressionNewKeyword(n.unit, explicitNewExpression)) {
		return nil, false
	}
	typeInit := &ast.BLangNewExpression{}
	typeInit.SetPosition(n.getPosition(explicitNewExpression))
	typeInit.TypeDescriptor = n.transformType(cst.GetExplicitNewExpressionTypeDescriptor(n.unit, explicitNewExpression))
	argList := cst.GetExplicitNewExpressionParenthesizedArgList(n.unit, explicitNewExpression)
	if !argList.IsPresent() {
		n.internalError("explicit new expression has no argument list", explicitNewExpression)
		return nil, false
	}
	args, ok := n.transformParenthesizedArgList(argList)
	if !ok {
		return nil, false
	}
	typeInit.ArgsExprs = args
	return typeInit, true
}

func (n *nodeBuilder) transformImplicitNewExpression(implicitNewExpression cst.Node) (*ast.BLangNewExpression, bool) {
	if !n.expectNode(implicitNewExpression) || !n.expectToken(cst.GetImplicitNewExpressionNewKeyword(n.unit, implicitNewExpression)) {
		return nil, false
	}
	typeInit := &ast.BLangNewExpression{}
	typeInit.SetPosition(n.getPosition(implicitNewExpression))
	if argList := cst.GetImplicitNewExpressionParenthesizedArgList(n.unit, implicitNewExpression); argList.IsPresent() {
		args, ok := n.transformParenthesizedArgList(argList)
		if !ok {
			return nil, false
		}
		typeInit.ArgsExprs = args
	}
	return typeInit, true
}

func (n *nodeBuilder) expectKeySpecifier(keySpecifier cst.Node) bool {
	if !keySpecifier.IsPresent() {
		return true
	}
	if !n.expectNode(keySpecifier) || !n.expectToken(cst.GetKeySpecifierKeyKeyword(n.unit, keySpecifier)) || !n.expectToken(cst.GetKeySpecifierOpenParenToken(n.unit, keySpecifier)) {
		return false
	}
	fieldNames := cst.GetKeySpecifierFieldNames(n.unit, keySpecifier)
	for fieldName, separator := range n.unit.Separated(fieldNames) {
		if !n.expectToken(fieldName) || !n.expectOptionalToken(separator) {
			return false
		}
	}
	return n.expectToken(cst.GetKeySpecifierCloseParenToken(n.unit, keySpecifier))
}

func (n *nodeBuilder) transformFromClause(fromClauseNode cst.Node) (*ast.BLangFromClause, bool) {
	if !n.expectNode(fromClauseNode) || !n.expectToken(cst.GetFromClauseFromKeyword(n.unit, fromClauseNode)) {
		return nil, false
	}
	bindingPatternNode := cst.GetFromClauseTypedBindingPattern(n.unit, fromClauseNode)
	varDef, ok := n.createBLangVarDef(n.getPosition(bindingPatternNode), bindingPatternNode, cst.Node{}, cst.Node{}, false, cst.Node{})
	if !ok || !n.expectToken(cst.GetFromClauseInKeyword(n.unit, fromClauseNode)) {
		return nil, false
	}
	return ast.NewBLangFromClause(
		n.getPosition(fromClauseNode),
		n.transformExpr(cst.GetFromClauseExpression(n.unit, fromClauseNode)),
		varDef,
		isDeclaredWithVar(cst.GetTypedBindingPatternTypeDescriptor(n.unit, bindingPatternNode)),
	), true
}

func (n *nodeBuilder) transformWhereClause(whereClauseNode cst.Node) (*ast.BLangWhereClause, bool) {
	if !n.expectNode(whereClauseNode) || !n.expectToken(cst.GetWhereClauseWhereKeyword(n.unit, whereClauseNode)) {
		return nil, false
	}
	whereClause := &ast.BLangWhereClause{}
	whereClause.SetPosition(n.getPosition(whereClauseNode))
	whereClause.Expression = n.transformExpr(cst.GetWhereClauseExpression(n.unit, whereClauseNode))
	return whereClause, true
}

func (n *nodeBuilder) transformLetClause(letClauseNode cst.Node) (*ast.BLangLetClause, bool) {
	if !n.expectNode(letClauseNode) || !n.expectToken(cst.GetLetClauseLetKeyword(n.unit, letClauseNode)) {
		return nil, false
	}
	letClause := &ast.BLangLetClause{}
	letClause.SetPosition(n.getPosition(letClauseNode))
	letVarDeclarations := cst.GetLetClauseLetVarDeclarations(n.unit, letClauseNode)
	letClause.LetVarDeclarations = make([]ast.BLangVariableDef, 0, n.unit.Len(letVarDeclarations))
	for letVar, separator := range n.unit.Separated(letVarDeclarations) {
		varDef, ok := n.transformLetVariableDeclaration(letVar)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		letClause.LetVarDeclarations = append(letClause.LetVarDeclarations, *varDef)
	}
	return letClause, true
}

func (n *nodeBuilder) transformJoinClause(joinClauseNode cst.Node) (*ast.BLangJoinClause, bool) {
	outerKeyword := cst.GetJoinClauseOuterKeyword(n.unit, joinClauseNode)
	if !n.expectNode(joinClauseNode) || !n.expectOptionalSignificantToken(outerKeyword) || !n.expectToken(cst.GetJoinClauseJoinKeyword(n.unit, joinClauseNode)) {
		return nil, false
	}
	bindingPatternNode := cst.GetJoinClauseTypedBindingPattern(n.unit, joinClauseNode)
	varDef, ok := n.createBLangVarDef(n.getPosition(bindingPatternNode), bindingPatternNode, cst.Node{}, cst.Node{}, false, cst.Node{})
	if !ok || !n.expectToken(cst.GetJoinClauseInKeyword(n.unit, joinClauseNode)) {
		return nil, false
	}
	expr := n.transformExpr(cst.GetJoinClauseExpression(n.unit, joinClauseNode))
	onClauseNode := cst.GetJoinClauseJoinOnCondition(n.unit, joinClauseNode)
	if !onClauseNode.IsPresent() {
		n.internalError("join clause has no on condition", joinClauseNode)
		return nil, false
	}
	onClause, ok := n.transformOnClause(onClauseNode)
	if !ok {
		return nil, false
	}
	return ast.NewBLangJoinClause(
		n.getPosition(joinClauseNode),
		expr,
		varDef,
		isDeclaredWithVar(cst.GetTypedBindingPatternTypeDescriptor(n.unit, bindingPatternNode)),
		outerKeyword.IsPresent(),
		onClause,
	), true
}

func (n *nodeBuilder) transformOnClause(onClauseNode cst.Node) (*ast.BLangOnClause, bool) {
	if !n.expectNode(onClauseNode) || !n.expectToken(cst.GetOnClauseOnKeyword(n.unit, onClauseNode)) {
		return nil, false
	}
	onExpr := n.transformExpr(cst.GetOnClauseOnExpression(n.unit, onClauseNode))
	if !n.expectToken(cst.GetOnClauseEqualsKeyword(n.unit, onClauseNode)) {
		return nil, false
	}
	return ast.NewBLangOnClause(n.getPosition(onClauseNode), onExpr, n.transformExpr(cst.GetOnClauseEqualsExpression(n.unit, onClauseNode))), true
}

func (n *nodeBuilder) transformLimitClause(limitClauseNode cst.Node) (*ast.BLangLimitClause, bool) {
	if !n.expectNode(limitClauseNode) || !n.expectToken(cst.GetLimitClauseLimitKeyword(n.unit, limitClauseNode)) {
		return nil, false
	}
	return ast.NewBLangLimitClause(n.getPosition(limitClauseNode), n.transformExpr(cst.GetLimitClauseExpression(n.unit, limitClauseNode))), true
}

func (n *nodeBuilder) transformOnConflictClause(onConflictClauseNode cst.Node) (*ast.BLangOnConflictClause, bool) {
	if !n.expectNode(onConflictClauseNode) || !n.expectToken(cst.GetOnConflictClauseOnKeyword(n.unit, onConflictClauseNode)) ||
		!n.expectToken(cst.GetOnConflictClauseConflictKeyword(n.unit, onConflictClauseNode)) {
		return nil, false
	}
	return ast.NewBLangOnConflictClause(n.getPosition(onConflictClauseNode), n.transformExpr(cst.GetOnConflictClauseExpression(n.unit, onConflictClauseNode))), true
}

func (n *nodeBuilder) transformSelectClause(selectClauseNode cst.Node) (*ast.BLangSelectClause, bool) {
	if !n.expectNode(selectClauseNode) || !n.expectToken(cst.GetSelectClauseSelectKeyword(n.unit, selectClauseNode)) {
		return nil, false
	}
	return ast.NewBLangSelectClause(n.getPosition(selectClauseNode), n.transformActionOrExpr(cst.GetSelectClauseExpression(n.unit, selectClauseNode))), true
}

func (n *nodeBuilder) transformCollectClause(collectClauseNode cst.Node) (*ast.BLangCollectClause, bool) {
	if !n.expectNode(collectClauseNode) || !n.expectToken(cst.GetCollectClauseCollectKeyword(n.unit, collectClauseNode)) {
		return nil, false
	}
	return ast.NewBLangCollectClause(
		n.getPosition(collectClauseNode),
		n.transformExpr(cst.GetCollectClauseExpression(n.unit, collectClauseNode)),
		&balCommon.UnorderedSet[string]{},
	), true
}

func (n *nodeBuilder) transformQueryExpression(queryExpression cst.Node) (*ast.BLangQueryExpr, bool) {
	if !n.expectNode(queryExpression) {
		return nil, false
	}
	queryExpr := &ast.BLangQueryExpr{}
	queryExpr.SetPosition(n.getPosition(queryExpression))

	if constructType := cst.GetQueryExpressionQueryConstructType(n.unit, queryExpression); constructType.IsPresent() {
		keyword := cst.GetQueryConstructTypeKeyword(n.unit, constructType)
		if !n.expectNode(constructType) || !n.expectSignificantToken(keyword) || !n.expectKeySpecifier(cst.GetQueryConstructTypeKeySpecifier(n.unit, constructType)) {
			return nil, false
		}
		switch n.unit.Text(keyword) {
		case ast.TypeKindMap.String():
			queryExpr.QueryConstructType = ast.TypeKindMap
		default:
			n.cx.Unimplemented("only map query construct type is supported for now", n.getPosition(constructType))
			return nil, false
		}
	}

	queryPipeline := cst.GetQueryExpressionQueryPipeline(n.unit, queryExpression)
	if !queryPipeline.IsPresent() || !cst.GetQueryPipelineFromClause(n.unit, queryPipeline).IsPresent() {
		n.internalError("query expression has no from clause", queryExpression)
		return nil, false
	}
	if !n.expectNode(queryPipeline) {
		return nil, false
	}
	fromClause, ok := n.transformFromClause(cst.GetQueryPipelineFromClause(n.unit, queryPipeline))
	if !ok {
		return nil, false
	}
	queryExpr.AddQueryClause(fromClause)

	intermediateClauses := cst.GetQueryPipelineIntermediateClauses(n.unit, queryPipeline)
	for clause := range n.unit.Elements(intermediateClauses) {
		transformed, ok := n.transformIntermediateClause(clause)
		if !ok {
			return nil, false
		}
		queryExpr.AddQueryClause(transformed)
	}

	resultClause := cst.GetQueryExpressionResultClause(n.unit, queryExpression)
	if !resultClause.IsPresent() {
		n.internalError("query expression has no result clause", queryExpression)
		return nil, false
	}
	transformedResult, ok := n.transformResultClause(resultClause)
	if !ok {
		return nil, false
	}
	queryExpr.AddQueryClause(transformedResult)

	if onConflictClauseNode := cst.GetQueryExpressionOnConflictClause(n.unit, queryExpression); onConflictClauseNode.IsPresent() {
		onConflictClause, ok := n.transformOnConflictClause(onConflictClauseNode)
		if !ok {
			return nil, false
		}
		queryExpr.AddQueryClause(onConflictClause)
	}

	return queryExpr, true
}

func (n *nodeBuilder) transformIntermediateClause(clause cst.Node) (ast.BLangNode, bool) {
	switch cst.TypeOf(clause.Kind()) {
	case cst.TypeFromClauseNode:
		return n.transformFromClause(clause)
	case cst.TypeJoinClauseNode:
		return n.transformJoinClause(clause)
	case cst.TypeLetClauseNode:
		return n.transformLetClause(clause)
	case cst.TypeWhereClauseNode:
		return n.transformWhereClause(clause)
	case cst.TypeGroupByClauseNode:
		return n.transformGroupByClause(clause)
	case cst.TypeLimitClauseNode:
		return n.transformLimitClause(clause)
	case cst.TypeOrderByClauseNode:
		return n.transformOrderByClause(clause)
	default:
		n.cx.Unimplemented("only from + join + let + where + group by + order by + limit + select/collect query clauses are supported for now", n.getPosition(clause))
		return nil, false
	}
}

func (n *nodeBuilder) transformResultClause(clause cst.Node) (ast.BLangNode, bool) {
	switch cst.TypeOf(clause.Kind()) {
	case cst.TypeSelectClauseNode:
		return n.transformSelectClause(clause)
	case cst.TypeCollectClauseNode:
		return n.transformCollectClause(clause)
	default:
		n.cx.Unimplemented("only select/collect result clauses are supported for now", n.getPosition(clause))
		return nil, false
	}
}

func (n *nodeBuilder) transformQueryAction(queryActionNode cst.Node) (ast.BLangActionOrExpression, bool) {
	if !n.expectNode(queryActionNode) {
		return nil, false
	}
	n.unimplemented("transformQueryAction unimplemented", queryActionNode)
	return nil, false
}

func (n *nodeBuilder) transformOrderByClause(orderByClauseNode cst.Node) (*ast.BLangOrderByClause, bool) {
	if !n.expectNode(orderByClauseNode) || !n.expectToken(cst.GetOrderByClauseOrderKeyword(n.unit, orderByClauseNode)) ||
		!n.expectToken(cst.GetOrderByClauseByKeyword(n.unit, orderByClauseNode)) {
		return nil, false
	}
	orderByClause := &ast.BLangOrderByClause{}
	orderByClause.SetPosition(n.getPosition(orderByClauseNode))
	orderKeys := cst.GetOrderByClauseOrderKey(n.unit, orderByClauseNode)
	orderByClause.OrderByKeyList = make([]ast.BLangOrderKey, 0, n.unit.Len(orderKeys))
	for orderKey, separator := range n.unit.Separated(orderKeys) {
		keyNode, ok := n.transformOrderKey(orderKey)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		orderByClause.OrderByKeyList = append(orderByClause.OrderByKeyList, *keyNode)
	}
	return orderByClause, true
}

func (n *nodeBuilder) transformOrderKey(orderKeyNode cst.Node) (*ast.BLangOrderKey, bool) {
	if !n.expectNode(orderKeyNode) {
		return nil, false
	}
	orderKey := &ast.BLangOrderKey{}
	orderKey.SetPosition(n.getPosition(orderKeyNode))
	orderKey.Expression = n.transformExpr(cst.GetOrderKeyExpression(n.unit, orderKeyNode))
	dir := cst.GetOrderKeyOrderDirection(n.unit, orderKeyNode)
	if !n.expectOptionalSignificantToken(dir) {
		return nil, false
	}
	orderKey.IsDescending = dir.IsPresent() && dir.Kind() == cst.DESCENDING_KEYWORD
	return orderKey, true
}

func (n *nodeBuilder) transformGroupByClause(groupByClauseNode cst.Node) (*ast.BLangGroupByClause, bool) {
	if !n.expectNode(groupByClauseNode) || !n.expectToken(cst.GetGroupByClauseGroupKeyword(n.unit, groupByClauseNode)) ||
		!n.expectToken(cst.GetGroupByClauseByKeyword(n.unit, groupByClauseNode)) {
		return nil, false
	}
	groupByClause := &ast.BLangGroupByClause{}
	groupByClause.SetPosition(n.getPosition(groupByClauseNode))
	groupingKeys := cst.GetGroupByClauseGroupingKey(n.unit, groupByClauseNode)
	for node, separator := range n.unit.Separated(groupingKeys) {
		groupingKey, ok := n.transformGroupingKey(node)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		groupByClause.AddGroupingKey(groupingKey)
	}
	return groupByClause, true
}

func (n *nodeBuilder) transformGroupingKey(node cst.Node) (*ast.BLangGroupingKey, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeGroupingKeyVarDeclarationNode:
		return n.transformGroupingKeyVarDeclaration(node)
	case cst.TypeSimpleNameReferenceNode, cst.TypeToken:
		varRef, ok := n.createVarRef(node)
		if !ok {
			return nil, false
		}
		return ast.NewBLangGroupingKeyWithVariableRef(n.getPosition(node), varRef), true
	default:
		n.internalError("expected grouping key variable reference to be a simple variable reference", node)
		return nil, false
	}
}

func (n *nodeBuilder) transformGroupingKeyVarDeclaration(groupingKeyVarDeclarationNode cst.Node) (*ast.BLangGroupingKey, bool) {
	if !n.expectNode(groupingKeyVarDeclarationNode) {
		return nil, false
	}
	pos := n.getPosition(groupingKeyVarDeclarationNode)
	typeDesc := cst.GetGroupingKeyVarDeclarationTypeDescriptor(n.unit, groupingKeyVarDeclarationNode)
	declaredWithVar := isDeclaredWithVar(typeDesc)
	var typeNode ast.BType
	if !declaredWithVar {
		typeNode = n.transformType(typeDesc)
	} else if !n.transformVarTypeKeyword(typeDesc) {
		return nil, false
	}
	simpleVar, ok := n.getBLangVariableNode(cst.GetGroupingKeyVarDeclarationSimpleBindingPattern(n.unit, groupingKeyVarDeclarationNode), pos)
	if !ok || !n.expectToken(cst.GetGroupingKeyVarDeclarationEqualsToken(n.unit, groupingKeyVarDeclarationNode)) {
		return nil, false
	}
	expr := n.transformExpr(cst.GetGroupingKeyVarDeclarationExpression(n.unit, groupingKeyVarDeclarationNode))
	simpleVar = ast.NewBLangVariable(pos, simpleVar.Name, typeNode, expr, declaredWithVar, 0)
	simpleVar.SetPosition(pos)
	varDef := &ast.BLangVariableDef{Var: simpleVar}
	varDef.SetPosition(pos)
	return ast.NewBLangGroupingKeyWithVariableDef(pos, varDef), true
}

func (n *nodeBuilder) transformImplicitAnonymousFunctionExpression(node cst.Node) (*ast.BLangLambdaFunction, bool) {
	if !n.expectNode(node) {
		return nil, false
	}
	name := n.cx.GetNextAnonymousFunctionKey(n.PackageID)
	ident := createIdentifier(diagnostics.NewBuiltinLocation(), &name, &name)
	fn := ast.NewBLangFunction(ast.InvokableData{
		Position: n.getPosition(node),
		Name:     &ident,
		Flags:    model.FlagLambda | model.FlagAnonymous,
	})

	params, ok := n.implicitAnonymousFunctionParams(cst.GetImplicitAnonymousFunctionExpressionParams(n.unit, node))
	if !ok {
		return nil, false
	}
	fn.RequiredParams = make([]ast.BLangVariable, len(params))
	for i, param := range params {
		fn.RequiredParams[i].Name = param.name
		fn.RequiredParams[i].SetPosition(n.getPosition(param.node))
		fn.RequiredParams[i].SetRequiredParam()
	}
	if !n.expectToken(cst.GetImplicitAnonymousFunctionExpressionRightDoubleArrow(n.unit, node)) {
		return nil, false
	}
	body := &ast.BLangExprFunctionBody{
		Expr: n.transformExpr(cst.GetImplicitAnonymousFunctionExpressionExpression(n.unit, node)),
	}
	body.SetPosition(n.getPosition(cst.GetImplicitAnonymousFunctionExpressionExpression(n.unit, node)))
	fn.Body = body

	lambda := &ast.BLangLambdaFunction{Function: fn}
	lambda.SetInferredParams()
	lambda.SetPosition(fn.GetPosition())
	return lambda, true
}

type inferredParam struct {
	node cst.Node
	name ast.IdentifierNode
}

func (n *nodeBuilder) implicitAnonymousFunctionParams(params cst.Node) ([]inferredParam, bool) {
	switch cst.TypeOf(params.Kind()) {
	case cst.TypeSimpleNameReferenceNode:
		param, ok := n.transformInferredParam(params)
		if !ok {
			return nil, false
		}
		return []inferredParam{param}, true
	case cst.TypeImplicitAnonymousFunctionParameters:
		if !n.expectNode(params) || !n.expectToken(cst.GetImplicitAnonymousFunctionParametersOpenParenToken(n.unit, params)) {
			return nil, false
		}
		var result []inferredParam
		parameters := cst.GetImplicitAnonymousFunctionParametersParameters(n.unit, params)
		for paramNode, separator := range n.unit.Separated(parameters) {
			param, ok := n.transformInferredParam(paramNode)
			if !ok || !n.expectOptionalToken(separator) {
				return nil, false
			}
			result = append(result, param)
		}
		if !n.expectToken(cst.GetImplicitAnonymousFunctionParametersCloseParenToken(n.unit, params)) {
			return nil, false
		}
		return result, true
	default:
		if !n.expectVerbatimNodes(params) {
			return nil, false
		}
		n.cx.SyntaxError("invalid parameter list in inferred anonymous function expression", n.getPosition(params))
		return nil, true
	}
}

func (n *nodeBuilder) transformInferredParam(paramNode cst.Node) (inferredParam, bool) {
	if !n.expectNode(paramNode) {
		return inferredParam{}, false
	}
	return inferredParam{node: paramNode, name: n.transformIdentifier(cst.GetSimpleNameReferenceName(n.unit, paramNode))}, true
}

func (n *nodeBuilder) transformStartAction(startActionNode cst.Node) (*ast.BLangStartAction, bool) {
	if !n.expectNode(startActionNode) {
		return nil, false
	}
	annotations := cst.GetStartActionAnnotations(n.unit, startActionNode)
	if n.unit.Len(annotations) > 0 {
		n.cx.Unimplemented("annotations on start actions are not yet supported", n.getPosition(n.unit.At(annotations, 0)))
		return nil, false
	}
	if !n.expectToken(cst.GetStartActionStartKeyword(n.unit, startActionNode)) {
		return nil, false
	}
	call, ok := n.transformStartCall(cst.GetStartActionExpression(n.unit, startActionNode))
	if !ok {
		return nil, false
	}
	action := &ast.BLangStartAction{Call: call}
	action.SetPosition(n.getPosition(startActionNode))
	return action, true
}

func (n *nodeBuilder) transformStartCall(call cst.Node) (ast.Invocable, bool) {
	switch cst.TypeOf(call.Kind()) {
	case cst.TypeFunctionCallExpressionNode:
		return n.transformFunctionCallExpression(call)
	case cst.TypeMethodCallExpressionNode:
		return n.transformMethodCallExpression(call)
	case cst.TypeRemoteMethodCallActionNode:
		return n.transformRemoteMethodCallAction(call)
	case cst.TypeClientResourceAccessActionNode:
		return n.transformClientResourceAccessAction(call)
	default:
		n.cx.InternalError("start action operand is not invocable", n.getPosition(call))
		return nil, false
	}
}

func (n *nodeBuilder) transformFlushAction(flushActionNode cst.Node) (ast.BLangActionOrExpression, bool) {
	if !n.expectNode(flushActionNode) {
		return nil, false
	}
	n.unimplemented("worker flush is not supported", flushActionNode)
	return nil, false
}

func (n *nodeBuilder) transformAsyncSendAction(asyncSendActionNode cst.Node) (ast.BLangActionOrExpression, bool) {
	if !n.expectNode(asyncSendActionNode) {
		return nil, false
	}
	n.unimplemented("worker message passing is not supported", asyncSendActionNode)
	return nil, false
}

func (n *nodeBuilder) transformSyncSendAction(syncSendActionNode cst.Node) (ast.BLangActionOrExpression, bool) {
	if !n.expectNode(syncSendActionNode) {
		return nil, false
	}
	n.unimplemented("worker message passing is not supported", syncSendActionNode)
	return nil, false
}

func (n *nodeBuilder) transformReceiveAction(receiveActionNode cst.Node) (ast.BLangActionOrExpression, bool) {
	if !n.expectNode(receiveActionNode) {
		return nil, false
	}
	n.unimplemented("worker message passing is not supported", receiveActionNode)
	return nil, false
}

func (n *nodeBuilder) transformCommitAction(commitActionNode cst.Node) (ast.BLangActionOrExpression, bool) {
	if !n.expectNode(commitActionNode) {
		return nil, false
	}
	n.unimplemented("transformCommitAction unimplemented", commitActionNode)
	return nil, false
}

func (n *nodeBuilder) transformWaitAction(waitActionNode cst.Node) (ast.BLangAction, bool) {
	if !n.expectNode(waitActionNode) || !n.expectToken(cst.GetWaitActionWaitKeyword(n.unit, waitActionNode)) {
		return nil, false
	}
	switch futureExpr := cst.GetWaitActionWaitFutureExpr(n.unit, waitActionNode); cst.TypeOf(futureExpr.Kind()) {
	case cst.TypeList:
		futureExprs := make([]ast.BLangExpression, 0)
		for child := range n.unit.Elements(futureExpr) {
			if child.IsToken() {
				if !n.expectToken(child) {
					return nil, false
				}
				continue
			}
			futureExprs = append(futureExprs, n.transformExpr(child))
		}
		action := &ast.BLangAlternateWaitAction{FutureExprs: futureExprs}
		action.SetPosition(n.getPosition(waitActionNode))
		return action, true
	case cst.TypeWaitFieldsListNode:
		return n.transformWaitFieldsList(waitActionNode, futureExpr)
	default:
		action := &ast.BLangSingleWaitAction{FutureExpr: n.transformExpr(futureExpr)}
		action.SetPosition(n.getPosition(waitActionNode))
		return action, true
	}
}

func (n *nodeBuilder) transformWaitFieldsList(waitActionNode cst.Node, waitFieldsListNode cst.Node) (*ast.BLangMultipleWaitAction, bool) {
	if !n.expectNode(waitFieldsListNode) || !n.expectToken(cst.GetWaitFieldsListOpenBrace(n.unit, waitFieldsListNode)) {
		return nil, false
	}
	fields := cst.GetWaitFieldsListWaitFields(n.unit, waitFieldsListNode)
	futureExprs := make([]ast.BLangExpression, 0, (n.unit.Len(fields)+1)/2)
	fieldNames := make([]string, 0, (n.unit.Len(fields)+1)/2)
	for field, separator := range n.unit.Separated(fields) {
		fieldName, expr, ok := n.transformWaitField(field)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		futureExprs = append(futureExprs, expr)
		fieldNames = append(fieldNames, fieldName)
	}
	if !n.expectToken(cst.GetWaitFieldsListCloseBrace(n.unit, waitFieldsListNode)) {
		return nil, false
	}
	action := &ast.BLangMultipleWaitAction{FutureExprs: futureExprs, FieldNames: fieldNames}
	action.SetPosition(n.getPosition(waitActionNode))
	return action, true
}

func (n *nodeBuilder) transformWaitField(field cst.Node) (string, ast.BLangExpression, bool) {
	switch cst.TypeOf(field.Kind()) {
	case cst.TypeSimpleNameReferenceNode:
		return n.identifierTokenValue(cst.GetSimpleNameReferenceName(n.unit, field)), n.transformExpr(field), true
	case cst.TypeWaitFieldNode:
		nameRef := cst.GetWaitFieldFieldName(n.unit, field)
		if !n.expectNode(field) || !n.expectNode(nameRef) {
			return "", nil, false
		}
		identifier, ok := n.createUnquotedBLangIdentifier(cst.GetSimpleNameReferenceName(n.unit, nameRef))
		if !ok || !n.expectToken(cst.GetWaitFieldColon(n.unit, field)) {
			return "", nil, false
		}
		return identifier.Value, n.transformExpr(cst.GetWaitFieldWaitFutureExpr(n.unit, field)), true
	default:
		n.cx.InternalError("unexpected multiple wait field", n.getPosition(field))
		return "", nil, false
	}
}

func (n *nodeBuilder) transformAnnotAccessExpression(annotAccessExpression cst.Node) (*ast.BLangAnnotAccessExpr, bool) {
	if !n.expectNode(annotAccessExpression) {
		return nil, false
	}
	expr := &ast.BLangAnnotAccessExpr{}
	expr.Expr = n.transformExpr(cst.GetAnnotAccessExpressionExpression(n.unit, annotAccessExpression))
	if !n.expectToken(cst.GetAnnotAccessExpressionAnnotChainingToken(n.unit, annotAccessExpression)) {
		return nil, false
	}
	pkgAlias, name, ok := n.createBLangNameReference(cst.GetAnnotAccessExpressionAnnotTagReference(n.unit, annotAccessExpression))
	if !ok {
		return nil, false
	}
	expr.PkgAlias = pkgAlias
	expr.AnnotationName = name
	expr.SetPosition(n.getPosition(annotAccessExpression))
	return expr, true
}

func (n *nodeBuilder) transformOptionalFieldAccessExpression(optionalFieldAccessExpression cst.Node) (*ast.BLangFieldBaseAccess, bool) {
	return n.transformFieldBaseAccess(optionalFieldAccessExpression,
		cst.GetOptionalFieldAccessExpressionExpression(n.unit, optionalFieldAccessExpression),
		cst.GetOptionalFieldAccessExpressionOptionalChainingToken(n.unit, optionalFieldAccessExpression),
		cst.GetOptionalFieldAccessExpressionFieldName(n.unit, optionalFieldAccessExpression), true)
}

func (n *nodeBuilder) transformConditionalExpression(conditionalExpression cst.Node) (*ast.BLangTernaryExpr, bool) {
	if !n.expectNode(conditionalExpression) {
		return nil, false
	}
	lhsExpr := n.transformExpr(cst.GetConditionalExpressionLhsExpression(n.unit, conditionalExpression))
	if !n.expectToken(cst.GetConditionalExpressionQuestionMarkToken(n.unit, conditionalExpression)) {
		return nil, false
	}
	middleExpr := n.transformExpr(cst.GetConditionalExpressionMiddleExpression(n.unit, conditionalExpression))
	if !n.expectToken(cst.GetConditionalExpressionColonToken(n.unit, conditionalExpression)) {
		return nil, false
	}
	return ast.NewBLangTernaryExpr(
		n.getPosition(conditionalExpression),
		lhsExpr,
		middleExpr,
		n.transformExpr(cst.GetConditionalExpressionEndExpression(n.unit, conditionalExpression)),
	), true
}

func (n *nodeBuilder) transformTransactionalExpression(transactionalExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(transactionalExpression) {
		return nil, false
	}
	n.unimplemented("transformTransactionalExpression unimplemented", transactionalExpression)
	return nil, false
}

func (n *nodeBuilder) transformByteArrayLiteral(byteArrayLiteralNode cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(byteArrayLiteralNode) {
		return nil, false
	}
	// Invalid content is moved into the start backtick's minutiae, so expectNode does not see its diagnostic.
	if byteArrayLiteralNode.HasDiagnostics() {
		n.reportDiagnosticSites(byteArrayLiteralNode)
		return nil, false
	}
	content := strings.Map(func(r rune) rune {
		switch r {
		case '\t', '\n', '\r', ' ':
			return -1
		}
		return r
	}, n.unit.Text(cst.GetByteArrayLiteralContent(n.unit, byteArrayLiteralNode)))
	var bytes []byte
	var err error
	if cst.GetByteArrayLiteralType(n.unit, byteArrayLiteralNode).Kind() == cst.BASE16_KEYWORD {
		bytes, err = hex.DecodeString(content)
	} else {
		bytes, err = base64.StdEncoding.DecodeString(content)
	}
	if err != nil {
		n.internalError(fmt.Sprintf("invalid byte array literal content: %v", err), byteArrayLiteralNode)
		return nil, false
	}
	return ast.NewBLangLiteral(n.getPosition(byteArrayLiteralNode), ast.LiteralKindByteArray, bytes,
		n.unit.SourceText(byteArrayLiteralNode), false), true
}

func (n *nodeBuilder) transformRequiredExpression(requiredExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(requiredExpression) || !n.expectToken(cst.GetRequiredExpressionQuestionMarkToken(n.unit, requiredExpression)) {
		return nil, false
	}
	node := &ast.BLangRequiredDefaultValueExpr{}
	node.SetPosition(n.getPosition(requiredExpression))
	return node, true
}

func (n *nodeBuilder) transformNaturalExpression(naturalExpression cst.Node) (ast.BLangExpression, bool) {
	if !n.expectNode(naturalExpression) {
		return nil, false
	}
	n.unimplemented("transformNaturalExpression unimplemented", naturalExpression)
	return nil, false
}

func (n *nodeBuilder) transformXMLFilterExpression(node cst.Node) (*ast.BLangXMLFilterExpression, bool) {
	if !n.expectNode(node) {
		return nil, false
	}
	expression := n.transformExpr(cst.GetXMLFilterExpressionExpression(n.unit, node))
	patterns, ok := n.createXMLNamePatterns(cst.GetXMLFilterExpressionXmlPatternChain(n.unit, node))
	if !ok {
		return nil, false
	}
	expr := &ast.BLangXMLFilterExpression{
		Expression:  expression,
		NamePattern: patterns,
	}
	expr.SetPosition(n.getPosition(node))
	return expr, true
}

func (n *nodeBuilder) createXMLNamePatterns(chain cst.Node) ([]ast.BLangAtomicNamePattern, bool) {
	if !n.expectNode(chain) || !n.expectToken(cst.GetXMLNamePatternChainingStartToken(n.unit, chain)) {
		return nil, false
	}
	patterns := make([]ast.BLangAtomicNamePattern, 0)
	patternNodes := cst.GetXMLNamePatternChainingXmlNamePattern(n.unit, chain)
	for node, separator := range n.unit.Separated(patternNodes) {
		pattern, ok := n.createXMLAtomicNamePattern(node)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		patterns = append(patterns, pattern)
	}
	if !n.expectToken(cst.GetXMLNamePatternChainingGtToken(n.unit, chain)) {
		return nil, false
	}
	return patterns, true
}

// createUnquotedBLangIdentifier is createBLangIdentifier for a name used as a string (a key, path segment or
// XML name), so `'_` gives `_`.
func (n *nodeBuilder) createUnquotedBLangIdentifier(token cst.Node) (ast.BLangIdentifier, bool) {
	identifier, ok := n.createBLangIdentifier(token)
	if ok {
		identifier.Value = n.identifierTokenValue(token)
	}
	return identifier, ok
}

// transformXMLIdentifier transforms an XML name, which is the identifier's unquoted value: `'_` names `_`.
func (n *nodeBuilder) transformXMLIdentifier(token cst.Node) ast.IdentifierNode {
	identifier, ok := n.createUnquotedBLangIdentifier(token)
	if !ok {
		return n.recoverIdentifier(token)
	}
	identifier.Value = unescapeIdentifier(identifier.Value)
	return &identifier
}

func (n *nodeBuilder) createXMLAtomicNamePattern(node cst.Node) (ast.BLangAtomicNamePattern, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeToken:
		if !n.expectSignificantToken(node) {
			return ast.BLangAtomicNamePattern{}, false
		}
		if node.Kind() != cst.ASTERISK_TOKEN {
			n.internalError("unexpected XML name pattern token", node)
			return ast.BLangAtomicNamePattern{}, false
		}
		return ast.BLangAtomicNamePattern{Kind: ast.NamePatternKindWildCard}, true
	case cst.TypeSimpleNameReferenceNode:
		if !n.expectNode(node) {
			return ast.BLangAtomicNamePattern{}, false
		}
		return ast.BLangAtomicNamePattern{
			Kind:       ast.NamePatternKindIdentifier,
			Identifier: n.transformXMLIdentifier(cst.GetSimpleNameReferenceName(n.unit, node)),
		}, true
	case cst.TypeXMLAtomicNamePatternNode:
		if !n.expectNode(node) {
			return ast.BLangAtomicNamePattern{}, false
		}
		namespacePrefix := n.transformXMLIdentifier(cst.GetXMLAtomicNamePatternPrefix(n.unit, node))
		if !n.expectToken(cst.GetXMLAtomicNamePatternColon(n.unit, node)) {
			return ast.BLangAtomicNamePattern{}, false
		}
		kind := ast.NamePatternKindQualifiedIdentifier
		var identifier ast.IdentifierNode
		if name := cst.GetXMLAtomicNamePatternName(n.unit, node); name.Kind() == cst.ASTERISK_TOKEN {
			if !n.expectToken(name) {
				return ast.BLangAtomicNamePattern{}, false
			}
			kind = ast.NamePatternKindPrefix
		} else {
			identifier = n.transformXMLIdentifier(name)
		}
		return ast.BLangAtomicNamePattern{
			Kind:            kind,
			Identifier:      identifier,
			NamespacePrefix: namespacePrefix,
		}, true
	default:
		n.internalError(fmt.Sprintf("unexpected XML name pattern node %s", node.Kind()), node)
		return ast.BLangAtomicNamePattern{}, false
	}
}

func (n *nodeBuilder) transformXMLStepExpression(node cst.Node) (*ast.BLangXMLStepExpression, bool) {
	if !n.expectNode(node) {
		return nil, false
	}
	expr := &ast.BLangXMLStepExpression{
		Expression: n.transformExpr(cst.GetXMLStepExpressionExpression(n.unit, node)),
		Extensions: make([]ast.XMLStepExtend, 0),
	}
	expr.SetPosition(n.getPosition(node))

	switch start := cst.GetXMLStepExpressionXmlStepStart(n.unit, node); cst.TypeOf(start.Kind()) {
	case cst.TypeToken:
		if !n.expectSignificantToken(start) {
			return nil, false
		}
		if start.Kind() != cst.SLASH_ASTERISK_TOKEN {
			n.internalError("unexpected XML step start token", start)
			return nil, false
		}
		expr.Start = &ast.BLangXMLStepStart{Kind: ast.XMLStepStartKindAllChildren}
		expr.Start.SetPosition(n.getPosition(start))
	case cst.TypeXMLNamePatternChainingNode:
		kind := ast.XMLStepStartKindElementChildren
		if cst.GetXMLNamePatternChainingStartToken(n.unit, start).Kind() == cst.DOUBLE_SLASH_DOUBLE_ASTERISK_LT_TOKEN {
			kind = ast.XMLStepStartKindElementDescendants
		}
		patterns, ok := n.createXMLNamePatterns(start)
		if !ok {
			return nil, false
		}
		expr.Start = &ast.BLangXMLStepStart{
			Kind:        kind,
			NamePattern: patterns,
		}
		expr.Start.SetPosition(n.getPosition(start))
	default:
		n.internalError(fmt.Sprintf("unexpected XML step start node %s", start.Kind()), cst.GetXMLStepExpressionXmlStepStart(n.unit, node))
		return nil, false
	}

	extensions := cst.GetXMLStepExpressionXmlStepExtend(n.unit, node)
	for extension := range n.unit.Elements(extensions) {
		transformed, ok := n.transformXMLStepExtend(extension)
		if !ok {
			return nil, false
		}
		expr.Extensions = append(expr.Extensions, transformed)
	}
	return expr, true
}

func (n *nodeBuilder) transformXMLStepExtend(extension cst.Node) (ast.XMLStepExtend, bool) {
	switch cst.TypeOf(extension.Kind()) {
	case cst.TypeXMLNamePatternChainingNode:
		patterns, ok := n.createXMLNamePatterns(extension)
		if !ok {
			return nil, false
		}
		filter := &ast.BLangXMLStepFilterExtend{NamePattern: patterns}
		filter.SetPosition(n.getPosition(extension))
		return filter, true
	case cst.TypeXMLStepIndexedExtendNode:
		return n.transformXMLStepIndexedExtend(extension)
	case cst.TypeXMLStepMethodCallExtendNode:
		return n.transformXMLStepMethodCallExtend(extension)
	default:
		n.internalError(fmt.Sprintf("unexpected XML step extension node %s", extension.Kind()), extension)
		return nil, false
	}
}

func (n *nodeBuilder) transformXMLStepIndexedExtend(node cst.Node) (*ast.BLangXMLStepIndexExtend, bool) {
	if !n.expectNode(node) || !n.expectToken(cst.GetXMLStepIndexedExtendOpenBracket(n.unit, node)) {
		return nil, false
	}
	extension := &ast.BLangXMLStepIndexExtend{Expression: n.transformExpr(cst.GetXMLStepIndexedExtendExpression(n.unit, node))}
	if !n.expectToken(cst.GetXMLStepIndexedExtendCloseBracket(n.unit, node)) {
		return nil, false
	}
	extension.SetPosition(n.getPosition(node))
	return extension, true
}

func (n *nodeBuilder) transformXMLStepMethodCallExtend(node cst.Node) (*ast.BLangXMLStepMethodCallExtend, bool) {
	if !n.expectNode(node) || !n.expectToken(cst.GetXMLStepMethodCallExtendDotToken(n.unit, node)) {
		return nil, false
	}
	pkgAlias, name, ok := n.createBLangNameReference(cst.GetXMLStepMethodCallExtendMethodName(n.unit, node))
	if !ok {
		return nil, false
	}
	args, ok := n.transformParenthesizedArgList(cst.GetXMLStepMethodCallExtendParenthesizedArgList(n.unit, node))
	if !ok {
		return nil, false
	}
	invocation := &ast.BLangInvocation{}
	invocation.PkgAlias = pkgAlias
	invocation.Name = name
	invocation.ArgExprs = args
	invocation.SetPosition(n.getPosition(node))
	extension := &ast.BLangXMLStepMethodCallExtend{Invocation: invocation}
	extension.SetPosition(n.getPosition(node))
	return extension, true
}

func (n *nodeBuilder) transformErrorConstructorExpression(errorConstructorExpression cst.Node) (*ast.BLangErrorConstructorExpr, bool) {
	if !n.expectNode(errorConstructorExpression) || !n.expectToken(cst.GetErrorConstructorExpressionErrorKeyword(n.unit, errorConstructorExpression)) {
		return nil, false
	}
	result := &ast.BLangErrorConstructorExpr{}
	result.SetPosition(n.getPosition(errorConstructorExpression))

	if typeRefNode := cst.GetErrorConstructorExpressionTypeReference(n.unit, errorConstructorExpression); typeRefNode.IsPresent() {
		userDefinedType, ok := n.transformTypeReferenceName(typeRefNode)
		if !ok {
			return nil, false
		}
		result.ErrorTypeRef = userDefinedType
	}
	if !n.expectToken(cst.GetErrorConstructorExpressionOpenParenToken(n.unit, errorConstructorExpression)) {
		return nil, false
	}

	positionalArgs := make([]ast.BLangExpression, 0)
	namedArgs := make([]ast.BLangNamedArgsExpression, 0)
	arguments := cst.GetErrorConstructorExpressionArguments(n.unit, errorConstructorExpression)
	for arg, separator := range n.unit.Separated(arguments) {
		switch cst.TypeOf(arg.Kind()) {
		case cst.TypePositionalArgumentNode:
			expr, ok := n.transformPositionalArgument(arg)
			if !ok {
				return nil, false
			}
			positionalArgs = append(positionalArgs, expr)
		case cst.TypeNamedArgumentNode:
			namedArg, ok := n.transformNamedArgument(arg)
			if !ok {
				return nil, false
			}
			if namedArg.Name.GetValue() == "'_" {
				nameToken := cst.GetSimpleNameReferenceName(n.unit, cst.GetNamedArgumentArgumentName(n.unit, arg))
				name := ast.NewBLangIdentifier(n.getPosition(nameToken), n.identifierTokenValue(nameToken), n.unit.Text(nameToken))
				namedArg.Name = &name
			}
			namedArgs = append(namedArgs, *namedArg)
		case cst.TypeRestArgumentNode:
			n.cx.InternalError("rest arguments not supported in error constructor", n.getPosition(arg))
			return nil, false
		default:
			n.cx.InternalError(fmt.Sprintf("unexpected argument kind: %v", arg.Kind()), n.getPosition(arg))
			return nil, false
		}
		if !n.expectOptionalToken(separator) {
			return nil, false
		}
	}
	if !n.expectToken(cst.GetErrorConstructorExpressionCloseParenToken(n.unit, errorConstructorExpression)) {
		return nil, false
	}

	result.PositionalArgs = positionalArgs
	result.NamedArgs = namedArgs
	return result, true
}

func (n *nodeBuilder) transformClientResourceAccessAction(node cst.Node) (*ast.BLangClientResourceAccessAction, bool) {
	if !n.expectNode(node) {
		return nil, false
	}
	action := &ast.BLangClientResourceAccessAction{}
	action.SetPosition(n.getPosition(node))
	action.Expr = n.transformExpr(cst.GetClientResourceAccessActionExpression(n.unit, node))
	if !n.expectToken(cst.GetClientResourceAccessActionRightArrowToken(n.unit, node)) || !n.expectToken(cst.GetClientResourceAccessActionSlashToken(n.unit, node)) {
		return nil, false
	}
	path, ok := n.createResourceAccessSegments(cst.GetClientResourceAccessActionResourceAccessPath(n.unit, node))
	if !ok || !n.expectOptionalToken(cst.GetClientResourceAccessActionDotToken(n.unit, node)) {
		return nil, false
	}
	action.Path = path
	action.MethodName = "get"
	if methodName := cst.GetClientResourceAccessActionMethodName(n.unit, node); methodName.IsPresent() {
		nameTok := cst.GetSimpleNameReferenceName(n.unit, methodName)
		if !n.expectNode(methodName) || !n.expectToken(nameTok) {
			return nil, false
		}
		action.MethodName = resourceNameValue(n.unit.Text(nameTok))
	}
	nameID := &ast.BLangIdentifier{Value: action.MethodName}
	nameID.SetPosition(action.GetPosition())
	action.Name = nameID
	if argList := cst.GetClientResourceAccessActionArguments(n.unit, node); argList.IsPresent() {
		args, ok := n.transformParenthesizedArgList(argList)
		if !ok {
			return nil, false
		}
		action.ArgExprs = args
	}
	return action, true
}

func (n *nodeBuilder) createResourceAccessSegments(pathNodes cst.Node) ([]ast.BLangResourceAccessSegment, bool) {
	var segments []ast.BLangResourceAccessSegment
	for node, separator := range n.unit.Separated(pathNodes) {
		segment, ok := n.createResourceAccessSegment(node)
		if !ok || !n.expectOptionalToken(separator) {
			return nil, false
		}
		segments = append(segments, segment)
	}
	return segments, true
}

func (n *nodeBuilder) createResourceAccessSegment(node cst.Node) (ast.BLangResourceAccessSegment, bool) {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeComputedResourceAccessSegmentNode:
		segment, ok := n.transformComputedResourceAccessSegment(node)
		if !ok {
			return ast.BLangResourceAccessSegment{}, false
		}
		return *segment, true
	case cst.TypeResourceAccessRestSegmentNode:
		if !n.expectNode(node) {
			return ast.BLangResourceAccessSegment{}, false
		}
		n.cx.Unimplemented("resource access rest segments are not yet supported", n.getPosition(node))
		return ast.BLangResourceAccessSegment{}, false
	case cst.TypeToken:
		if !n.expectSignificantToken(node) {
			return ast.BLangResourceAccessSegment{}, false
		}
		if node.Kind() != cst.IDENTIFIER_TOKEN {
			n.cx.InternalError(fmt.Sprintf("unexpected resource access segment kind: %v", node.Kind()), n.getPosition(node))
			return ast.BLangResourceAccessSegment{}, false
		}
		seg := ast.BLangResourceAccessSegment{Kind: ast.ResourceAccessSegmentName, Name: resourceNameValue(n.unit.Text(node))}
		seg.SetPosition(n.getPosition(node))
		return seg, true
	default:
		n.cx.InternalError(fmt.Sprintf("unexpected resource access segment kind: %v", node.Kind()), n.getPosition(node))
		return ast.BLangResourceAccessSegment{}, false
	}
}

func (n *nodeBuilder) transformComputedResourceAccessSegment(node cst.Node) (*ast.BLangResourceAccessSegment, bool) {
	if !n.expectNode(node) || !n.expectToken(cst.GetComputedResourceAccessSegmentOpenBracketToken(n.unit, node)) {
		return nil, false
	}
	seg := &ast.BLangResourceAccessSegment{Kind: ast.ResourceAccessSegmentComputed}
	seg.SetPosition(n.getPosition(node))
	seg.Expr = n.transformExpr(cst.GetComputedResourceAccessSegmentExpression(n.unit, node))
	if !n.expectToken(cst.GetComputedResourceAccessSegmentCloseBracketToken(n.unit, node)) {
		return nil, false
	}
	return seg, true
}

func (n *nodeBuilder) objectTypeQualifiers(objectType *ast.BLangObjectType, qualifiers cst.Node) bool {
	for q := range n.unit.Elements(qualifiers) {
		if !n.expectSignificantToken(q) {
			return false
		}
		switch q.Kind() {
		case cst.CLIENT_KEYWORD:
			objectType.NetworkQuals = ast.ObjectNetworkQualsClient
		case cst.SERVICE_KEYWORD:
			objectType.NetworkQuals = ast.ObjectNetworkQualsService
		case cst.ISOLATED_KEYWORD:
			objectType.Isolated = true
		case cst.READONLY_KEYWORD:
			// https://github.com/ballerina-nutcracker/ballerina/issues/537",
			n.cx.Unimplemented("readonly object type descriptors are not implemented", n.getPosition(q))
			return false
		default:
			n.internalError("unexpected object type qualifier", q)
			return false
		}
	}
	return true
}

func (n *nodeBuilder) transformObjectTypeDescriptor(objectTypeDescriptorNode cst.Node) (*ast.BLangObjectType, bool) {
	if !n.expectNode(objectTypeDescriptorNode) {
		return nil, false
	}
	objectType := ast.NewBLangObjectType(n.getPosition(objectTypeDescriptorNode))
	if !n.objectTypeQualifiers(objectType, cst.GetObjectTypeDescriptorObjectTypeQualifiers(n.unit, objectTypeDescriptorNode)) ||
		!n.expectToken(cst.GetObjectTypeDescriptorObjectKeyword(n.unit, objectTypeDescriptorNode)) || !n.expectToken(cst.GetObjectTypeDescriptorOpenBrace(n.unit, objectTypeDescriptorNode)) {
		return nil, false
	}

	members := cst.GetObjectTypeDescriptorMembers(n.unit, objectTypeDescriptorNode)
	resourceIndex := 0
	for member := range n.unit.Elements(members) {
		var ok bool
		switch cst.TypeOf(member.Kind()) {
		case cst.TypeObjectFieldNode:
			ok = n.addObjectTypeField(objectType, member)
		case cst.TypeMethodDeclarationNode:
			ok = n.addObjectTypeMethod(objectType, member, resourceIndex)
			if member.Kind() == cst.RESOURCE_ACCESSOR_DECLARATION {
				resourceIndex++
			}
		case cst.TypeTypeReferenceNode:
			var inclusion *ast.BLangUserDefinedType
			inclusion, ok = n.transformTypeReference(member)
			if ok {
				objectType.AddUnresolvedInclusion(inclusion)
			}
		default:
			n.rejectNode(member, "unexpected member kind in object type descriptor")
		}
		if !ok {
			objectType.BadMembers = append(objectType.BadMembers, n.badTopLevel(member))
		}
	}

	if !n.expectToken(cst.GetObjectTypeDescriptorCloseBrace(n.unit, objectTypeDescriptorNode)) {
		return nil, false
	}
	return objectType, true
}

func (n *nodeBuilder) addObjectTypeField(objectType *ast.BLangObjectType, objectField cst.Node) bool {
	if !n.expectNode(objectField) {
		return false
	}
	metadata, ok := n.transformMetadata(cst.GetObjectFieldMetadata(n.unit, objectField))
	if !ok {
		return false
	}
	vis := cst.GetObjectFieldVisibilityQualifier(n.unit, objectField)
	if !n.expectOptionalSignificantToken(vis) || !n.expectSignificantTokens(cst.GetObjectFieldQualifierList(n.unit, objectField)) {
		return false
	}
	fieldType := n.transformType(cst.GetObjectFieldTypeName(n.unit, objectField))
	fieldNameToken := cst.GetObjectFieldFieldName(n.unit, objectField)
	fieldIdentifier, ok := n.createBLangIdentifier(fieldNameToken)
	if !ok || !n.expectOptionalToken(cst.GetObjectFieldEqualsToken(n.unit, objectField)) {
		return false
	}
	if expression := cst.GetObjectFieldExpression(n.unit, objectField); expression.IsPresent() {
		n.transformExpr(expression)
	}
	if !n.expectToken(cst.GetObjectFieldSemicolonToken(n.unit, objectField)) {
		return false
	}
	fieldName := fieldIdentifier.Value
	bField := ast.NewBObjectField(
		n.getPosition(objectField),
		fieldName,
		fieldType,
		vis.IsPresent() && vis.Kind() == cst.PUBLIC_KEYWORD,
	)
	applyMetadata(metadata, bField)
	if objectType.AddMember(bField) {
		n.cx.SyntaxError("redeclared symbol '"+fieldName+"'", bField.GetPosition())
	}
	return true
}

type methodQualifiers struct {
	kind          ast.ObjectMemberKind
	isPublic      bool
	functionFlags model.Flag
}

func (n *nodeBuilder) objectMethodQualifiers(qualifiers cst.Node) (methodQualifiers, bool) {
	result := methodQualifiers{kind: ast.ObjectMemberKindMethod}
	for q := range n.unit.Elements(qualifiers) {
		if !n.expectSignificantToken(q) {
			return result, false
		}
		switch q.Kind() {
		case cst.PUBLIC_KEYWORD:
			result.isPublic = true
		case cst.REMOTE_KEYWORD:
			result.kind = ast.ObjectMemberKindRemoteMethod
		case cst.RESOURCE_KEYWORD:
			result.kind = ast.ObjectMemberKindResourceMethod
		case cst.ISOLATED_KEYWORD:
			result.functionFlags |= model.FlagIsolated
		case cst.TRANSACTIONAL_KEYWORD:
			result.functionFlags |= model.FlagTransactional
		case cst.PRIVATE_KEYWORD:
			// Private methods do not require a flag.
		default:
			n.internalError("unexpected object method qualifier", q)
			return result, false
		}
	}
	return result, true
}

func (n *nodeBuilder) addObjectTypeMethod(objectType *ast.BLangObjectType, methodDecl cst.Node, resourceIndex int) bool {
	if !n.expectNode(methodDecl) {
		return false
	}
	if _, ok := n.transformMetadata(cst.GetMethodDeclarationMetadata(n.unit, methodDecl)); !ok {
		return false
	}
	qualifiers, ok := n.objectMethodQualifiers(cst.GetMethodDeclarationQualifierList(n.unit, methodDecl))
	if !ok || !n.expectToken(cst.GetMethodDeclarationFunctionKeyword(n.unit, methodDecl)) {
		return false
	}
	if methodDecl.Kind() != cst.METHOD_DECLARATION && methodDecl.Kind() != cst.RESOURCE_ACCESSOR_DECLARATION {
		n.internalError("unexpected member kind in object type descriptor", methodDecl)
		return false
	}
	methodNameToken := cst.GetMethodDeclarationMethodName(n.unit, methodDecl)
	methodIdentifier, ok := n.createBLangIdentifier(methodNameToken)
	if !ok {
		return false
	}
	resourcePath, ok := n.createResourcePathSegments(cst.GetMethodDeclarationRelativeResourcePath(n.unit, methodDecl))
	if !ok {
		return false
	}
	methodName := methodIdentifier.Value
	accessor := ""
	switch qualifiers.kind {
	case ast.ObjectMemberKindRemoteMethod:
		methodName = model.RemoteMethodName(methodName)
	case ast.ObjectMemberKindResourceMethod:
		accessor = unescapeIdentifier(methodName)
		methodName = model.ResourceMethodName(accessor, resourceIndex)
	case ast.ObjectMemberKindField, ast.ObjectMemberKindMethod:
		// Ordinary methods keep their source name.
	}

	functionFlags := qualifiers.functionFlags
	funcSig := cst.GetMethodDeclarationMethodSignature(n.unit, methodDecl)
	if !funcSig.IsPresent() {
		n.internalError("method declaration has no signature", methodDecl)
		return false
	}
	signature, ok := n.transformFunctionTypeSignature(funcSig)
	if !ok {
		return false
	}
	if signature.explicitReturnType {
		functionFlags |= model.FlagExplicitReturnTypeDescriptor
	}
	if !n.expectToken(cst.GetMethodDeclarationSemicolon(n.unit, methodDecl)) {
		return false
	}
	bMethod := ast.NewBMethodDecl(n.getPosition(methodDecl), methodName, qualifiers.kind, qualifiers.isPublic, functionFlags)
	bMethod.Accessor = accessor
	bMethod.ResourcePath = resourcePath
	bMethod.ParamListPos = signature.paramListPos
	bMethod.RequiredParams = signature.requiredParams
	bMethod.RestParam = signature.restParam
	bMethod.ReturnTypeDescriptor = signature.returnType

	if objectType.AddMember(bMethod) {
		n.cx.SyntaxError("redeclared symbol '"+model.StripRemotePrefix(bMethod.Name())+"'", bMethod.GetPosition())
	}
	return true
}

type functionTypeSignature struct {
	requiredParams     []*ast.BLangFunctionTypeParam
	restParam          *ast.BLangFunctionTypeParam
	returnType         ast.BType
	paramListPos       diagnostics.Location
	explicitReturnType bool
}

func newFunctionTypeSignature() functionTypeSignature {
	return functionTypeSignature{paramListPos: diagnostics.NewBuiltinLocation()}
}

func (n *nodeBuilder) transformFunctionTypeSignature(funcSignature cst.Node) (functionTypeSignature, bool) {
	signature := newFunctionTypeSignature()
	openParen := cst.GetFunctionSignatureOpenParenToken(n.unit, funcSignature)
	closeParen := cst.GetFunctionSignatureCloseParenToken(n.unit, funcSignature)
	if !n.expectNode(funcSignature) || !n.expectToken(openParen) {
		return signature, false
	}
	parameters := cst.GetFunctionSignatureParameters(n.unit, funcSignature)
	for param, separator := range n.unit.Separated(parameters) {
		ftParam, ok := n.createFunctionTypeParam(param)
		if !ok || !n.expectOptionalToken(separator) {
			return signature, false
		}
		if cst.TypeOf(param.Kind()) == cst.TypeRestParameterNode {
			signature.restParam = ftParam
		} else {
			signature.requiredParams = append(signature.requiredParams, ftParam)
		}
	}
	if !n.expectToken(closeParen) {
		return signature, false
	}
	signature.paramListPos = n.getPositionRange(openParen, closeParen)
	retNode := cst.GetFunctionSignatureReturnTypeDesc(n.unit, funcSignature)
	if !retNode.IsPresent() {
		returnType := &ast.BLangValueType{TypeKind: ast.TypeKindNil}
		returnType.SetPosition(diagnostics.NewBuiltinLocation())
		signature.returnType = returnType
		return signature, true
	}
	returnsKeyword := cst.GetReturnTypeDescriptorReturnsKeyword(n.unit, retNode)
	if !n.expectNode(retNode) || !n.expectToken(returnsKeyword) {
		return signature, false
	}
	signature.explicitReturnType = true
	if _, ok := n.transformAnnotations(cst.GetReturnTypeDescriptorAnnotations(n.unit, retNode)); !ok {
		return signature, false
	}
	signature.returnType = n.transformType(cst.GetReturnTypeDescriptorType(n.unit, retNode))
	return signature, true
}

func (n *nodeBuilder) transformRecordTypeDescriptor(recordTypeDescriptorNode cst.Node) (*ast.BLangRecordType, bool) {
	bodyStartDelimiter := cst.GetRecordTypeDescriptorBodyStartDelimiter(n.unit, recordTypeDescriptorNode)
	if !n.expectNode(recordTypeDescriptorNode) || !n.expectToken(cst.GetRecordTypeDescriptorRecordKeyword(n.unit, recordTypeDescriptorNode)) ||
		!n.expectSignificantToken(bodyStartDelimiter) {
		return nil, false
	}
	recordType := &ast.BLangRecordType{}
	fields := cst.GetRecordTypeDescriptorFields(n.unit, recordTypeDescriptorNode)
	for field := range n.unit.Elements(fields) {
		switch cst.TypeOf(field.Kind()) {
		case cst.TypeRecordFieldNode:
			bField, ok := n.transformRecordField(field)
			if !ok {
				return nil, false
			}
			recordType.AddField(string(bField.Name), bField)
		case cst.TypeRecordFieldWithDefaultValueNode:
			bField, ok := n.transformRecordFieldWithDefaultValue(field)
			if !ok {
				return nil, false
			}
			recordType.AddField(string(bField.Name), bField)
		case cst.TypeTypeReferenceNode:
			inclusion, ok := n.transformRecordTypeInclusion(field)
			if !ok {
				return nil, false
			}
			recordType.TypeInclusions = append(recordType.TypeInclusions, inclusion)
		default:
			n.internalError("unexpected field kind in record type descriptor", field)
			return nil, false
		}
	}
	if restDesc := cst.GetRecordTypeDescriptorRecordRestDescriptor(n.unit, recordTypeDescriptorNode); restDesc.IsPresent() {
		restType, ok := n.transformRecordRestDescriptor(restDesc)
		if !ok {
			return nil, false
		}
		recordType.RestType = restType
	}
	if !n.expectToken(cst.GetRecordTypeDescriptorBodyEndDelimiter(n.unit, recordTypeDescriptorNode)) {
		return nil, false
	}
	recordType.IsOpen = bodyStartDelimiter.Kind() == cst.OPEN_BRACE_TOKEN
	recordType.SetPosition(n.getPosition(recordTypeDescriptorNode))
	return recordType, true
}

func (n *nodeBuilder) transformRecordTypeInclusion(typeReference cst.Node) (ast.BType, bool) {
	if !n.expectNode(typeReference) || !n.expectToken(cst.GetTypeReferenceAsteriskToken(n.unit, typeReference)) {
		return nil, false
	}
	inclusion := n.transformType(cst.GetTypeReferenceTypeName(n.unit, typeReference))
	if !n.expectToken(cst.GetTypeReferenceSemicolonToken(n.unit, typeReference)) {
		return nil, false
	}
	return inclusion, true
}

func (n *nodeBuilder) transformRecordRestDescriptor(restDesc cst.Node) (ast.BType, bool) {
	if !n.expectNode(restDesc) {
		return nil, false
	}
	restType := n.transformType(cst.GetRecordRestDescriptorTypeName(n.unit, restDesc))
	if !n.expectToken(cst.GetRecordRestDescriptorEllipsisToken(n.unit, restDesc)) || !n.expectToken(cst.GetRecordRestDescriptorSemicolonToken(n.unit, restDesc)) {
		return nil, false
	}
	return restType, true
}

func (n *nodeBuilder) transformRecordField(recordField cst.Node) (ast.BField, bool) {
	if !n.expectNode(recordField) {
		return ast.BField{}, false
	}
	metadata, ok := n.transformMetadata(cst.GetRecordFieldMetadata(n.unit, recordField))
	if !ok {
		return ast.BField{}, false
	}
	readonlyKeyword := cst.GetRecordFieldReadonlyKeyword(n.unit, recordField)
	if !n.expectOptionalSignificantToken(readonlyKeyword) {
		return ast.BField{}, false
	}
	fieldType := n.transformType(cst.GetRecordFieldTypeName(n.unit, recordField))
	fieldNameToken := cst.GetRecordFieldFieldName(n.unit, recordField)
	questionMarkToken := cst.GetRecordFieldQuestionMarkToken(n.unit, recordField)
	if !n.expectToken(fieldNameToken) || !n.expectOptionalSignificantToken(questionMarkToken) || !n.expectToken(cst.GetRecordFieldSemicolonToken(n.unit, recordField)) {
		return ast.BField{}, false
	}
	fieldName, _ := normalizedIdentifierValue(n.unit.Text(fieldNameToken))
	var flags model.Flag
	if readonlyKeyword.IsPresent() {
		flags |= model.FlagReadonly
	}
	if questionMarkToken.IsPresent() {
		flags |= model.FlagOptional
	}
	bField := ast.NewBField(n.getPosition(recordField), model.Name(fieldName), fieldType, nil, flags)
	applyMetadata(metadata, &bField)
	return bField, true
}

func (n *nodeBuilder) transformRecordFieldWithDefaultValue(recordFieldDV cst.Node) (ast.BField, bool) {
	if !n.expectNode(recordFieldDV) {
		return ast.BField{}, false
	}
	metadata, ok := n.transformMetadata(cst.GetRecordFieldWithDefaultValueMetadata(n.unit, recordFieldDV))
	if !ok {
		return ast.BField{}, false
	}
	readonlyKeyword := cst.GetRecordFieldWithDefaultValueReadonlyKeyword(n.unit, recordFieldDV)
	if !n.expectOptionalSignificantToken(readonlyKeyword) {
		return ast.BField{}, false
	}
	fieldType := n.transformType(cst.GetRecordFieldWithDefaultValueTypeName(n.unit, recordFieldDV))
	fieldNameToken := cst.GetRecordFieldWithDefaultValueFieldName(n.unit, recordFieldDV)
	if !n.expectToken(fieldNameToken) || !n.expectToken(cst.GetRecordFieldWithDefaultValueEqualsToken(n.unit, recordFieldDV)) {
		return ast.BField{}, false
	}
	defaultExpr := n.transformExpr(cst.GetRecordFieldWithDefaultValueExpression(n.unit, recordFieldDV))
	if !n.expectToken(cst.GetRecordFieldWithDefaultValueSemicolonToken(n.unit, recordFieldDV)) {
		return ast.BField{}, false
	}
	fieldName, _ := normalizedIdentifierValue(n.unit.Text(fieldNameToken))
	var flags model.Flag
	if readonlyKeyword.IsPresent() {
		flags |= model.FlagReadonly
	}
	bField := ast.NewBField(n.getPosition(recordFieldDV), model.Name(fieldName), fieldType, defaultExpr, flags)
	applyMetadata(metadata, &bField)
	return bField, true
}

func (n *nodeBuilder) transformOptionalTypeDescriptor(optionalTypeDescriptorNode cst.Node) (*ast.BLangUnionTypeNode, bool) {
	if !n.expectNode(optionalTypeDescriptorNode) {
		return nil, false
	}
	typeDescriptor := n.transformType(cst.GetOptionalTypeDescriptorTypeDescriptor(n.unit, optionalTypeDescriptorNode))
	questionMarkToken := cst.GetOptionalTypeDescriptorQuestionMarkToken(n.unit, optionalTypeDescriptorNode)
	if !n.expectToken(questionMarkToken) {
		return nil, false
	}
	nilType := &ast.BLangValueType{TypeKind: ast.TypeKindNil}
	nilType.SetPosition(n.getPosition(questionMarkToken))
	return ast.NewBLangUnionTypeNode(
		n.getPosition(optionalTypeDescriptorNode),
		ast.TypeData{TypeDescriptor: typeDescriptor},
		ast.TypeData{TypeDescriptor: nilType},
	), true
}

func (n *nodeBuilder) transformMapTypeDescriptor(mapTypeDescriptorNode cst.Node) (*ast.BLangConstrainedType, bool) {
	if !n.expectNode(mapTypeDescriptorNode) || !n.expectToken(cst.GetMapTypeDescriptorMapKeywordToken(n.unit, mapTypeDescriptorNode)) {
		return nil, false
	}
	refType := &ast.BLangBuiltInRefTypeNode{
		TypeKind: ast.TypeKindMap,
	}
	refType.SetPosition(n.getPosition(mapTypeDescriptorNode))

	mapTypeParamsNode := cst.GetMapTypeDescriptorMapTypeParamsNode(n.unit, mapTypeDescriptorNode)
	if !mapTypeParamsNode.IsPresent() || !cst.GetTypeParameterTypeNode(n.unit, mapTypeParamsNode).IsPresent() {
		n.internalError("map type requires type parameter", mapTypeDescriptorNode)
		return nil, false
	}
	constraint, ok := n.transformTypeParameter(mapTypeParamsNode)
	if !ok {
		return nil, false
	}
	constrainedType := &ast.BLangConstrainedType{
		BaseType:   ast.TypeData{TypeDescriptor: refType},
		Constraint: ast.TypeData{TypeDescriptor: constraint},
	}
	constrainedType.SetPosition(refType.GetPosition())
	return constrainedType, true
}

// transformTypeParameter checks the angle brackets of a type parameter and transforms the type they enclose.
func (n *nodeBuilder) transformTypeParameter(typeParameterNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(typeParameterNode) || !n.expectToken(cst.GetTypeParameterLtToken(n.unit, typeParameterNode)) {
		return nil, false
	}
	typeNode := cst.GetTypeParameterTypeNode(n.unit, typeParameterNode)
	if !typeNode.IsPresent() {
		n.internalError("createTypeNode: typeNode is nil", typeParameterNode)
		return nil, false
	}
	constraint := n.transformType(typeNode)
	if !n.expectToken(cst.GetTypeParameterGtToken(n.unit, typeParameterNode)) {
		return nil, false
	}
	return constraint, true
}

func (n *nodeBuilder) transformUnionTypeDescriptor(unionTypeDescriptorNode cst.Node) (*ast.BLangUnionTypeNode, bool) {
	lhs, rhs, ok := n.transformTypeOperands(unionTypeDescriptorNode,
		cst.GetUnionTypeDescriptorLeftTypeDesc(n.unit, unionTypeDescriptorNode),
		cst.GetUnionTypeDescriptorPipeToken(n.unit, unionTypeDescriptorNode),
		cst.GetUnionTypeDescriptorRightTypeDesc(n.unit, unionTypeDescriptorNode))
	if !ok {
		return nil, false
	}
	return ast.NewBLangUnionTypeNode(n.getPosition(unionTypeDescriptorNode), lhs, rhs), true
}

func (n *nodeBuilder) transformIntersectionTypeDescriptor(intersectionTypeDescriptorNode cst.Node) (*ast.BLangIntersectionTypeNode, bool) {
	lhs, rhs, ok := n.transformTypeOperands(intersectionTypeDescriptorNode,
		cst.GetIntersectionTypeDescriptorLeftTypeDesc(n.unit, intersectionTypeDescriptorNode),
		cst.GetIntersectionTypeDescriptorBitwiseAndToken(n.unit, intersectionTypeDescriptorNode),
		cst.GetIntersectionTypeDescriptorRightTypeDesc(n.unit, intersectionTypeDescriptorNode))
	if !ok {
		return nil, false
	}
	return ast.NewBLangIntersectionTypeNode(n.getPosition(intersectionTypeDescriptorNode), lhs, rhs), true
}

// transformTypeOperands transforms the operands of a union or intersection type descriptor.
func (n *nodeBuilder) transformTypeOperands(node, left, operator, right cst.Node) (ast.TypeData, ast.TypeData, bool) {
	if !n.expectNode(node) {
		return ast.TypeData{}, ast.TypeData{}, false
	}
	lhs := n.transformType(left)
	if !n.expectToken(operator) {
		return ast.TypeData{}, ast.TypeData{}, false
	}
	return ast.TypeData{TypeDescriptor: lhs}, ast.TypeData{TypeDescriptor: n.transformType(right)}, true
}

func (n *nodeBuilder) transformStreamTypeDescriptor(streamTypeDescriptorNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(streamTypeDescriptorNode) || !n.expectToken(cst.GetStreamTypeDescriptorStreamKeywordToken(n.unit, streamTypeDescriptorNode)) {
		return nil, false
	}
	position := n.getPosition(streamTypeDescriptorNode)
	paramsNode := cst.GetStreamTypeDescriptorStreamTypeParamsNode(n.unit, streamTypeDescriptorNode)
	if !paramsNode.IsPresent() {
		refType := &ast.BLangBuiltInRefTypeNode{
			TypeKind: ast.TypeKindStream,
		}
		refType.SetPosition(position)
		return refType, true
	}
	params := paramsNode
	if cst.TypeOf(paramsNode.Kind()) != cst.TypeStreamTypeParamsNode {
		n.cx.InternalError("unexpected stream type params node", position)
		return nil, false
	}
	if !n.expectNode(params) || !n.expectToken(cst.GetStreamTypeParamsLtToken(n.unit, params)) {
		return nil, false
	}
	valueDesc := cst.GetStreamTypeParamsLeftTypeDescNode(n.unit, params)
	if !valueDesc.IsPresent() {
		n.cx.InternalError("stream<...> requires a value type parameter", position)
		return nil, false
	}
	valueType := ast.TypeData{TypeDescriptor: n.transformType(valueDesc)}
	if !n.expectOptionalToken(cst.GetStreamTypeParamsCommaToken(n.unit, params)) {
		return nil, false
	}
	var completionType ast.TypeData
	if completionDesc := cst.GetStreamTypeParamsRightTypeDescNode(n.unit, params); completionDesc.IsPresent() {
		completionType.TypeDescriptor = n.transformType(completionDesc)
	}
	if !n.expectToken(cst.GetStreamTypeParamsGtToken(n.unit, params)) {
		return nil, false
	}
	streamType := ast.NewBLangStreamType(valueType, completionType)
	streamType.SetPosition(position)
	return streamType, true
}

func (n *nodeBuilder) transformTableTypeDescriptor(tableTypeDescriptorNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(tableTypeDescriptorNode) || !n.expectToken(cst.GetTableTypeDescriptorTableKeywordToken(n.unit, tableTypeDescriptorNode)) {
		return nil, false
	}
	row, ok := n.transformTypeParameter(cst.GetTableTypeDescriptorRowTypeParameterNode(n.unit, tableTypeDescriptorNode))
	if !ok {
		return nil, false
	}
	tableType := &ast.BLangTableType{Row: ast.TypeData{TypeDescriptor: row}}
	if keyConstraint := cst.GetTableTypeDescriptorKeyConstraintNode(n.unit, tableTypeDescriptorNode); keyConstraint.IsPresent() {
		switch cst.TypeOf(keyConstraint.Kind()) {
		case cst.TypeKeySpecifierNode:
			fields, ok := n.transformKeySpecifier(keyConstraint)
			if !ok {
				return nil, false
			}
			tableType.SetKeySpecifier()
			tableType.KeySpecifier = fields
		case cst.TypeKeyTypeConstraintNode:
			if !n.expectNode(keyConstraint) || !n.expectToken(cst.GetKeyTypeConstraintKeyKeywordToken(n.unit, keyConstraint)) {
				return nil, false
			}
			key, ok := n.transformTypeParameter(cst.GetKeyTypeConstraintTypeParameterNode(n.unit, keyConstraint))
			if !ok {
				return nil, false
			}
			tableType.SetKeyConstraint()
			tableType.KeyConstraint = ast.TypeData{TypeDescriptor: key}
		default:
			n.rejectNode(keyConstraint, fmt.Sprintf("unexpected table key constraint kind: %v", keyConstraint.Kind()))
			return nil, false
		}
	}
	tableType.SetPosition(n.getPosition(tableTypeDescriptorNode))
	return tableType, true
}

func (n *nodeBuilder) transformFunctionTypeDescriptor(functionTypeDescriptorNode cst.Node) (*ast.BLangFunctionType, bool) {
	if !n.expectNode(functionTypeDescriptorNode) {
		return nil, false
	}
	var flags model.Flag
	qualifierList := cst.GetFunctionTypeDescriptorQualifierList(n.unit, functionTypeDescriptorNode)
	for token := range n.unit.Elements(qualifierList) {
		if !n.expectSignificantToken(token) {
			return nil, false
		}
		switch token.Kind() {
		case cst.ISOLATED_KEYWORD:
			flags |= model.FlagIsolated
		case cst.TRANSACTIONAL_KEYWORD:
			flags |= model.FlagTransactional
		default:
			n.internalError("unexpected function type qualifier", token)
			return nil, false
		}
	}
	if !n.expectToken(cst.GetFunctionTypeDescriptorFunctionKeyword(n.unit, functionTypeDescriptorNode)) {
		return nil, false
	}

	signature := newFunctionTypeSignature()
	if funcSignature := cst.GetFunctionTypeDescriptorFunctionSignature(n.unit, functionTypeDescriptorNode); funcSignature.IsPresent() {
		var ok bool
		signature, ok = n.transformFunctionTypeSignature(funcSignature)
		if !ok {
			return nil, false
		}
		if signature.explicitReturnType {
			flags |= model.FlagExplicitReturnTypeDescriptor
		}
	} else {
		flags |= model.FlagAnyFunction
	}
	return ast.NewBLangFunctionType(
		n.getPosition(functionTypeDescriptorNode),
		signature.requiredParams,
		signature.restParam,
		signature.returnType,
		signature.paramListPos,
		flags,
	), true
}

func (n *nodeBuilder) paramPartsOf(param cst.Node) (cst.Node, paramParts, bool) {
	switch cst.TypeOf(param.Kind()) {
	case cst.TypeRequiredParameterNode:
		return param, paramParts{
			annotations: cst.GetRequiredParameterAnnotations(n.unit, param),
			typeName:    cst.GetRequiredParameterTypeName(n.unit, param),
			paramName:   cst.GetRequiredParameterParamName(n.unit, param),
			flags:       model.FlagRequiredParam,
			kind:        cst.REQUIRED_PARAM,
		}, true
	case cst.TypeDefaultableParameterNode:
		return param, paramParts{
			annotations: cst.GetDefaultableParameterAnnotations(n.unit, param),
			typeName:    cst.GetDefaultableParameterTypeName(n.unit, param),
			paramName:   cst.GetDefaultableParameterParamName(n.unit, param),
			equals:      cst.GetDefaultableParameterEqualsToken(n.unit, param),
			defaultExpr: cst.GetDefaultableParameterExpression(n.unit, param),
			flags:       model.FlagDefaultableParam,
			kind:        cst.DEFAULTABLE_PARAM,
		}, true
	case cst.TypeIncludedRecordParameterNode:
		return param, paramParts{
			annotations: cst.GetIncludedRecordParameterAnnotations(n.unit, param),
			asterisk:    cst.GetIncludedRecordParameterAsteriskToken(n.unit, param),
			typeName:    cst.GetIncludedRecordParameterTypeName(n.unit, param),
			paramName:   cst.GetIncludedRecordParameterParamName(n.unit, param),
			flags:       model.FlagRequiredParam | model.FlagIncluded,
			kind:        cst.INCLUDED_RECORD_PARAM,
		}, true
	case cst.TypeRestParameterNode:
		return param, paramParts{
			annotations: cst.GetRestParameterAnnotations(n.unit, param),
			typeName:    cst.GetRestParameterTypeName(n.unit, param),
			ellipsis:    cst.GetRestParameterEllipsisToken(n.unit, param),
			paramName:   cst.GetRestParameterParamName(n.unit, param),
			flags:       model.FlagRestParam,
			kind:        cst.REST_PARAM,
		}, true
	default:
		return cst.Node{}, paramParts{}, false
	}
}

func (n *nodeBuilder) createFunctionTypeParam(param cst.Node) (*ast.BLangFunctionTypeParam, bool) {
	paramNode, parts, ok := n.paramPartsOf(param)
	if !ok {
		n.internalError("createFunctionTypeParam: unsupported parameter type", param)
		return nil, false
	}
	if !n.expectNode(paramNode) {
		return nil, false
	}
	if n.unit.Len(parts.annotations) > 0 {
		n.unimplemented("function type param annotations not yet supported", n.unit.At(parts.annotations, 0))
		return nil, false
	}
	if !n.expectParamTokenBefore(parts) {
		return nil, false
	}
	ftParam := ast.BLangFunctionTypeParam{}
	ftParam.SetPosition(n.getPosition(param))
	ftParam.TypeDesc = n.transformType(parts.typeName)
	if !n.expectParamTokenAfter(parts) {
		return nil, false
	}
	if parts.paramName.IsPresent() {
		ftParam.Name = n.transformIdentifier(parts.paramName)
	}
	defaultExpr, ok := n.transformParamDefault(paramNode, parts)
	if !ok {
		return nil, false
	}
	if defaultExpr != nil {
		ftParam.InitExpr = defaultExpr
	}
	if parts.flags&model.FlagIncluded != 0 {
		ftParam.SetIncludedRecordParam()
	}
	return &ftParam, true
}

func (n *nodeBuilder) transformTupleTypeDescriptor(tupleTypeDescriptorNode cst.Node) (*ast.BLangTupleTypeNode, bool) {
	tupleTypeNode := &ast.BLangTupleTypeNode{Members: make([]ast.BLangMemberTypeDesc, 0)}
	openBracket := cst.GetTupleTypeDescriptorOpenBracketToken(n.unit, tupleTypeDescriptorNode)
	members := cst.GetTupleTypeDescriptorMemberTypeDesc(n.unit, tupleTypeDescriptorNode)
	closeBracket := cst.GetTupleTypeDescriptorCloseBracketToken(n.unit, tupleTypeDescriptorNode)
	ok := n.buildDelimitedSeparatedList(tupleTypeNode, tupleTypeDescriptorNode, openBracket, members, closeBracket,
		func(member cst.Node) bool { return n.addTupleMember(tupleTypeNode, member) })
	if !ok {
		return nil, false
	}
	return tupleTypeNode, true
}

func (n *nodeBuilder) addTupleMember(tupleTypeNode *ast.BLangTupleTypeNode, node cst.Node) bool {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeRestDescriptorNode:
		if !n.expectNode(node) {
			return false
		}
		tupleTypeNode.Rest = n.transformType(cst.GetRestDescriptorTypeDescriptor(n.unit, node))
		return n.expectToken(cst.GetRestDescriptorEllipsisToken(n.unit, node))
	case cst.TypeMemberTypeDescriptorNode:
		if !n.expectNode(node) {
			return false
		}
		if _, ok := n.transformAnnotations(cst.GetMemberTypeDescriptorAnnotations(n.unit, node)); !ok {
			return false
		}
		member := ast.BLangMemberTypeDesc{
			TypeDesc: n.transformType(cst.GetMemberTypeDescriptorTypeDescriptor(n.unit, node)),
		}
		member.SetPosition(n.getPosition(node))
		tupleTypeNode.Members = append(tupleTypeNode.Members, member)
		return true
	default:
		n.internalError(fmt.Sprintf("unexpected tuple member node %s", node.Kind()), node)
		return false
	}
}

func (n *nodeBuilder) transformParenthesisedTypeDescriptor(parenthesisedTypeDescriptorNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(parenthesisedTypeDescriptorNode) || !n.expectToken(cst.GetParenthesisedTypeDescriptorOpenParenToken(n.unit, parenthesisedTypeDescriptorNode)) {
		return nil, false
	}
	typeNode := n.transformType(cst.GetParenthesisedTypeDescriptorTypedesc(n.unit, parenthesisedTypeDescriptorNode))
	if !n.expectToken(cst.GetParenthesisedTypeDescriptorCloseParenToken(n.unit, parenthesisedTypeDescriptorNode)) {
		return nil, false
	}
	return typeNode, true
}

func (n *nodeBuilder) transformSingletonTypeDescriptor(singletonTypeDescriptorNode cst.Node) (*ast.BLangFiniteTypeNode, bool) {
	if !n.expectNode(singletonTypeDescriptorNode) {
		return nil, false
	}
	bLFiniteTypeNode := &ast.BLangFiniteTypeNode{}
	bLFiniteTypeNode.SetPosition(n.getPosition(singletonTypeDescriptorNode))
	bLFiniteTypeNode.ValueSpace = append(bLFiniteTypeNode.ValueSpace, n.transformExpr(cst.GetSingletonTypeDescriptorSimpleContExprNode(n.unit, singletonTypeDescriptorNode)))
	return bLFiniteTypeNode, true
}

func (n *nodeBuilder) transformArrayTypeDescriptor(arrayTypeDescriptorNode cst.Node) (*ast.BLangArrayType, bool) {
	if !n.expectNode(arrayTypeDescriptorNode) {
		return nil, false
	}
	elemType := n.transformType(cst.GetArrayTypeDescriptorMemberTypeDesc(n.unit, arrayTypeDescriptorNode))
	var sizes []ast.BLangExpression
	dimensionNodes := cst.GetArrayTypeDescriptorDimensions(n.unit, arrayTypeDescriptorNode)
	for dimensionNode := range n.unit.Elements(dimensionNodes) {
		if !n.expectNode(dimensionNode) || !n.expectToken(cst.GetArrayDimensionOpenBracket(n.unit, dimensionNode)) {
			return nil, false
		}
		if arrayLength := cst.GetArrayDimensionArrayLength(n.unit, dimensionNode); !arrayLength.IsPresent() {
			sizes = append(sizes, nil)
		} else {
			sizes = append(sizes, n.transformExpr(arrayLength))
		}
		if !n.expectToken(cst.GetArrayDimensionCloseBracket(n.unit, dimensionNode)) {
			return nil, false
		}
	}

	arrayTypeNode := &ast.BLangArrayType{}
	arrayTypeNode.SetPosition(n.getPosition(arrayTypeDescriptorNode))
	arrayTypeNode.Elemtype = ast.TypeData{TypeDescriptor: elemType}
	arrayTypeNode.Dimensions = len(sizes)
	arrayTypeNode.Sizes = sizes
	return arrayTypeNode, true
}

func (n *nodeBuilder) transformTypeReferenceTypeDesc(typeReferenceTypeDescNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(typeReferenceTypeDescNode) {
		return nil, false
	}
	n.unimplemented("transformTypeReferenceTypeDesc unimplemented", typeReferenceTypeDescNode)
	return nil, false
}

func (n *nodeBuilder) transformDistinctTypeDescriptor(distinctTypeDescriptorNode cst.Node) (ast.BType, bool) {
	if !n.expectNode(distinctTypeDescriptorNode) {
		return nil, false
	}
	n.cx.Unimplemented("anonymous distinct types not supported", n.getPosition(distinctTypeDescriptorNode))
	return nil, false
}

func (n *nodeBuilder) transformParameterizedTypeDescriptor(parameterizedTypeDescriptorNode cst.Node, parentKind cst.SyntaxKind) (ast.BType, bool) {
	if !n.expectNode(parameterizedTypeDescriptorNode) || !n.expectToken(cst.GetParameterizedTypeDescriptorKeywordToken(n.unit, parameterizedTypeDescriptorNode)) {
		return nil, false
	}
	switch parameterizedTypeDescriptorNode.Kind() {
	case cst.ERROR_TYPE_DESC:
		return n.transformErrorTypeDescriptor(parameterizedTypeDescriptorNode, parentKind)
	case cst.TYPEDESC_TYPE_DESC:
		return n.transformTypedescTypeDescriptor(parameterizedTypeDescriptorNode)
	case cst.FUTURE_TYPE_DESC:
		return n.transformFutureTypeDescriptor(parameterizedTypeDescriptorNode)
	case cst.XML_TYPE_DESC:
		return n.transformXMLTypeDescriptor(parameterizedTypeDescriptorNode)
	default:
		n.internalError("transformParameterizedTypeDescriptor supported only for error, typedesc, future and xml type descriptors", parameterizedTypeDescriptorNode)
		return nil, false
	}
}

func (n *nodeBuilder) transformFutureTypeDescriptor(node cst.Node) (ast.BType, bool) {
	pos := n.getPosition(node)
	base := &ast.BLangBuiltInRefTypeNode{TypeKind: ast.TypeKindFuture}
	base.SetPosition(pos)
	typeParamNode := cst.GetParameterizedTypeDescriptorTypeParamNode(n.unit, node)
	if !typeParamNode.IsPresent() {
		return base, true
	}
	constraint, ok := n.transformTypeParameter(typeParamNode)
	if !ok {
		return nil, false
	}
	constrainedType := &ast.BLangConstrainedType{
		BaseType:   ast.TypeData{TypeDescriptor: base},
		Constraint: ast.TypeData{TypeDescriptor: constraint},
	}
	constrainedType.SetPosition(pos)
	return constrainedType, true
}

func (n *nodeBuilder) transformTypedescTypeDescriptor(node cst.Node) (ast.BType, bool) {
	typeParamNode := cst.GetParameterizedTypeDescriptorTypeParamNode(n.unit, node)
	if !typeParamNode.IsPresent() {
		valueType := &ast.BLangValueType{}
		valueType.SetPosition(n.getPosition(node))
		valueType.TypeKind = ast.TypeKindTypeDesc
		return valueType, true
	}
	constraint, ok := n.transformTypeParameter(typeParamNode)
	if !ok {
		return nil, false
	}
	constrainedType := &ast.BLangConstrainedType{}
	constrainedType.SetPosition(n.getPosition(node))
	base := &ast.BLangValueType{}
	base.SetPosition(n.getPosition(node))
	base.TypeKind = ast.TypeKindTypeDesc
	constrainedType.BaseType = ast.TypeData{TypeDescriptor: base}
	constrainedType.Constraint = ast.TypeData{TypeDescriptor: constraint}
	return constrainedType, true
}

func (n *nodeBuilder) transformXMLTypeDescriptor(parameterizedTypeDescriptorNode cst.Node) (ast.BType, bool) {
	pos := n.getPosition(parameterizedTypeDescriptorNode)
	typeParamNode := cst.GetParameterizedTypeDescriptorTypeParamNode(n.unit, parameterizedTypeDescriptorNode)
	if !typeParamNode.IsPresent() {
		valueType := &ast.BLangValueType{}
		valueType.SetPosition(pos)
		valueType.TypeKind = ast.TypeKindXML
		return valueType, true
	}
	constraint, ok := n.transformTypeParameter(typeParamNode)
	if !ok {
		return nil, false
	}
	refType := &ast.BLangBuiltInRefTypeNode{
		TypeKind: ast.TypeKindXML,
	}
	refType.SetPosition(pos)
	constrainedType := &ast.BLangConstrainedType{
		BaseType:   ast.TypeData{TypeDescriptor: refType},
		Constraint: ast.TypeData{TypeDescriptor: constraint},
	}
	constrainedType.SetPosition(pos)
	return constrainedType, true
}

func (n *nodeBuilder) transformErrorTypeDescriptor(errorTypeDescriptorNode cst.Node, parentKind cst.SyntaxKind) (ast.BType, bool) {
	var detailType ast.TypeData
	if typeParamNode := cst.GetParameterizedTypeDescriptorTypeParamNode(n.unit, errorTypeDescriptorNode); typeParamNode.IsPresent() {
		constraint, ok := n.transformTypeParameter(typeParamNode)
		if !ok {
			return nil, false
		}
		detailType.TypeDescriptor = constraint
	}
	return ast.NewBLangErrorTypeNode(
		n.getPosition(errorTypeDescriptorNode),
		detailType,
		parentKind == cst.DISTINCT_TYPE_DESC,
	), true
}

func (n *nodeBuilder) transformAnnotation(annotationNode cst.Node) (*ast.BLangAnnotationAttachment, bool) {
	if !n.expectNode(annotationNode) || !n.expectToken(cst.GetAnnotationAtToken(n.unit, annotationNode)) {
		return nil, false
	}
	annotation := &ast.BLangAnnotationAttachment{}
	annotation.SetPosition(n.getPosition(annotationNode))
	pkgAlias, name, ok := n.createBLangNameReference(cst.GetAnnotationAnnotReference(n.unit, annotationNode))
	if !ok {
		return nil, false
	}
	annotation.PkgAlias = pkgAlias
	annotation.AnnotationName = name
	if value := cst.GetAnnotationAnnotValue(n.unit, annotationNode); value.IsPresent() {
		annotation.Expr = n.transformExpr(value)
		annotation.HasValue = true
	} else {
		annotation.Expr = n.createTrueLiteral(annotation.GetPosition())
	}
	return annotation, true
}

func (n *nodeBuilder) addReferencesAndReturnDocumentationText(references *[]ast.BLangMarkdownReferenceDocumentation, docElements cst.Node) (string, bool) {
	var docText strings.Builder
	for element := range n.unit.Elements(docElements) {
		switch cst.TypeOf(element.Kind()) {
		case cst.TypeBallerinaNameReferenceNode:
			bLangRefDoc, text, ok := n.transformBallerinaNameReference(element)
			if !ok {
				return "", false
			}
			docText.WriteString(text)
			*references = append(*references, *bLangRefDoc)
		case cst.TypeInlineCodeReferenceNode:
			text, ok := n.inlineCodeReferenceText(element)
			if !ok {
				return "", false
			}
			docText.WriteString(text)
		case cst.TypeToken:
			if !n.expectSignificantToken(element) {
				return "", false
			}
			if element.Kind() == cst.DOCUMENTATION_DESCRIPTION {
				docText.WriteString(n.unit.Text(element))
			}
		default:
			if !n.expectNode(element) {
				return "", false
			}
		}
	}
	return n.trimLeftAtMostOne(docText.String()), true
}

func (n *nodeBuilder) transformBallerinaNameReference(balNameRefNode cst.Node) (*ast.BLangMarkdownReferenceDocumentation, string, bool) {
	referenceType := cst.GetBallerinaNameReferenceReferenceType(n.unit, balNameRefNode)
	startBacktick := cst.GetBallerinaNameReferenceStartBacktick(n.unit, balNameRefNode)
	backtickContent := cst.GetBallerinaNameReferenceNameReference(n.unit, balNameRefNode)
	endBacktick := cst.GetBallerinaNameReferenceEndBacktick(n.unit, balNameRefNode)
	if !n.expectNode(balNameRefNode) || !n.expectOptionalToken(referenceType) || !n.expectToken(startBacktick) {
		return nil, "", false
	}

	bLangRefDoc := &ast.BLangMarkdownReferenceDocumentation{}
	bLangRefDoc.SetPosition(n.getPosition(balNameRefNode))
	var docText strings.Builder

	if !backtickContent.IsPresent() {
		n.internalError("documentation reference has no name reference", balNameRefNode)
		return nil, "", false
	}
	bLangRefDoc.Type = ast.DocumentationReferenceType("BACKTICK_CONTENT")
	if referenceType.IsPresent() {
		refTypeText := n.unit.Text(referenceType)
		bLangRefDoc.Type = n.stringToRefType(refTypeText)
		docText.WriteString(refTypeText)
	}
	if !n.transformDocumentationBacktickContent(backtickContent, bLangRefDoc) {
		return nil, "", false
	}
	contentString := n.unit.SourceText(backtickContent)
	bLangRefDoc.ReferenceName = contentString
	if !n.expectToken(endBacktick) {
		return nil, "", false
	}

	docText.WriteString(n.unit.Text(startBacktick))
	docText.WriteString(contentString)
	docText.WriteString(n.unit.Text(endBacktick))
	return bLangRefDoc, docText.String(), true
}

func (n *nodeBuilder) inlineCodeReferenceText(inlineCodeRefNode cst.Node) (string, bool) {
	startBacktick := cst.GetInlineCodeReferenceStartBacktick(n.unit, inlineCodeRefNode)
	codeRef := cst.GetInlineCodeReferenceCodeReference(n.unit, inlineCodeRefNode)
	endBacktick := cst.GetInlineCodeReferenceEndBacktick(n.unit, inlineCodeRefNode)
	if !n.expectNode(inlineCodeRefNode) || !n.expectToken(startBacktick) || !n.expectToken(codeRef) || !n.expectToken(endBacktick) {
		return "", false
	}
	var docText strings.Builder
	docText.WriteString(n.unit.Text(startBacktick))
	docText.WriteString(n.unit.Text(codeRef))
	docText.WriteString(n.unit.Text(endBacktick))
	return docText.String(), true
}

// documentationNameReference checks a name reference inside a documentation backtick and returns its qualifier
// and identifier text.
func (n *nodeBuilder) documentationNameReference(nameRef cst.Node) (string, string, bool) {
	switch cst.TypeOf(nameRef.Kind()) {
	case cst.TypeQualifiedNameReferenceNode:
		modulePrefix := cst.GetQualifiedNameReferenceModulePrefix(n.unit, nameRef)
		identifier := cst.GetQualifiedNameReferenceIdentifier(n.unit, nameRef)
		if !n.expectNode(nameRef) || !n.expectToken(modulePrefix) || !n.expectColon(cst.GetQualifiedNameReferenceColon(n.unit, nameRef)) || !n.expectToken(identifier) {
			return "", "", false
		}
		return n.unit.Text(modulePrefix), n.unit.Text(identifier), true
	case cst.TypeSimpleNameReferenceNode:
		name := cst.GetSimpleNameReferenceName(n.unit, nameRef)
		if !n.expectNode(nameRef) || !n.expectToken(name) {
			return "", "", false
		}
		return "", n.unit.Text(name), true
	case cst.TypeToken:
		return "", "", n.expectToken(nameRef)
	case cst.TypeNone:
		return "", "", true
	default:
		return "", "", n.expectNode(nameRef)
	}
}

// expectDocumentationArguments checks the arguments of a call written inside a documentation reference; the
// arguments are not part of the documentation AST.
func (n *nodeBuilder) expectDocumentationArguments(arguments cst.Node) bool {
	_, ok := n.transformArguments(arguments)
	return ok
}

func (n *nodeBuilder) transformDocumentationBacktickContent(backtickContent cst.Node, bLangRefDoc *ast.BLangMarkdownReferenceDocumentation) bool {
	switch backtickContent.Kind() {
	case cst.CODE_CONTENT:
		// reaching here means ballerina name reference is syntactically invalid.
		// therefore, set hasParserWarnings to true. so that,
		// doc analyzer will avoid further checks on this.
		if backtickContent.IsToken() && !n.expectSignificantToken(backtickContent) {
			return false
		}
		bLangRefDoc.HasParserWarnings = true
	case cst.QUALIFIED_NAME_REFERENCE, cst.SIMPLE_NAME_REFERENCE:
		qualifier, identifier, ok := n.documentationNameReference(backtickContent)
		if !ok {
			return false
		}
		bLangRefDoc.Qualifier = qualifier
		bLangRefDoc.Identifier = identifier
	case cst.FUNCTION_CALL:
		funcCallExpr := backtickContent
		if !n.expectNode(funcCallExpr) {
			return false
		}
		qualifier, identifier, ok := n.documentationNameReference(cst.GetFunctionCallExpressionFunctionName(n.unit, funcCallExpr))
		if !ok || !n.expectToken(cst.GetFunctionCallExpressionOpenParenToken(n.unit, funcCallExpr)) || !n.expectDocumentationArguments(cst.GetFunctionCallExpressionArguments(n.unit, funcCallExpr)) ||
			!n.expectToken(cst.GetFunctionCallExpressionCloseParenToken(n.unit, funcCallExpr)) {
			return false
		}
		bLangRefDoc.Qualifier = qualifier
		bLangRefDoc.Identifier = identifier
	case cst.METHOD_CALL:
		methodCallExprNode := backtickContent
		if !n.expectNode(methodCallExprNode) {
			return false
		}
		typeQualifier, typeName, ok := n.documentationNameReference(cst.GetMethodCallExpressionExpression(n.unit, methodCallExprNode))
		if !ok || !n.expectToken(cst.GetMethodCallExpressionDotToken(n.unit, methodCallExprNode)) {
			return false
		}
		_, methodName, ok := n.documentationNameReference(cst.GetMethodCallExpressionMethodName(n.unit, methodCallExprNode))
		if !ok || !n.expectToken(cst.GetMethodCallExpressionOpenParenToken(n.unit, methodCallExprNode)) || !n.expectDocumentationArguments(cst.GetMethodCallExpressionArguments(n.unit, methodCallExprNode)) ||
			!n.expectToken(cst.GetMethodCallExpressionCloseParenToken(n.unit, methodCallExprNode)) {
			return false
		}
		bLangRefDoc.Identifier = methodName
		bLangRefDoc.TypeName = typeName
		bLangRefDoc.Qualifier = typeQualifier
	default:
		if backtickContent.IsToken() {
			return n.expectSignificantToken(backtickContent)
		}
		if backtickContent.IsPresent() && !backtickContent.IsToken() {
			return n.expectNode(backtickContent)
		}
	}

	// Process identifier and qualifier - unescape and remove single quote prefix if present
	if bLangRefDoc.Identifier != "" {
		bLangRefDoc.Identifier = unescapeUnicodeCodepoints(bLangRefDoc.Identifier)
		if n.stringStartsWithSingleQuote(bLangRefDoc.Identifier) {
			bLangRefDoc.Identifier = bLangRefDoc.Identifier[1:]
		}
	}
	if bLangRefDoc.Qualifier != "" {
		bLangRefDoc.Qualifier = unescapeUnicodeCodepoints(bLangRefDoc.Qualifier)
		if n.stringStartsWithSingleQuote(bLangRefDoc.Qualifier) {
			bLangRefDoc.Qualifier = bLangRefDoc.Qualifier[1:]
		}
	}
	return true
}

func (n *nodeBuilder) transformCodeBlock(documentationLines *[]ast.BLangMarkdownDocumentationLine, codeBlockNode cst.Node) bool {
	startLineHashToken := cst.GetMarkdownCodeBlockStartLineHashToken(n.unit, codeBlockNode)
	startBacktick := cst.GetMarkdownCodeBlockStartBacktick(n.unit, codeBlockNode)
	langAttribute := cst.GetMarkdownCodeBlockLangAttribute(n.unit, codeBlockNode)
	if !n.expectNode(codeBlockNode) || !n.expectToken(startLineHashToken) || !n.expectSignificantToken(startBacktick) ||
		!n.expectOptionalSignificantToken(langAttribute) {
		return false
	}

	var docText strings.Builder
	docText.WriteString(n.unit.Text(startBacktick))
	if langAttribute.IsPresent() {
		docText.WriteString(n.unit.Text(langAttribute))
	}

	codeLines := cst.GetMarkdownCodeBlockCodeLines(n.unit, codeBlockNode)
	for codeLine := range n.unit.Elements(codeLines) {
		codeDescription := cst.GetMarkdownCodeLineCodeDescription(n.unit, codeLine)
		if !n.expectNode(codeLine) || !n.expectToken(cst.GetMarkdownCodeLineHashToken(n.unit, codeLine)) || !n.expectToken(codeDescription) {
			return false
		}
		docText.WriteString(n.unit.Text(codeDescription))
	}

	endBacktick := cst.GetMarkdownCodeBlockEndBacktick(n.unit, codeBlockNode)
	if !n.expectToken(cst.GetMarkdownCodeBlockEndLineHashToken(n.unit, codeBlockNode)) || !n.expectToken(endBacktick) {
		return false
	}
	docText.WriteString(n.unit.Text(endBacktick))

	bLangDocLine := ast.BLangMarkdownDocumentationLine{}
	bLangDocLine.Text = docText.String()
	bLangDocLine.SetPosition(n.getPosition(startLineHashToken))
	*documentationLines = append(*documentationLines, bLangDocLine)
	return true
}

func (n *nodeBuilder) stringToRefType(refTypeName string) ast.DocumentationReferenceType {
	switch refTypeName {
	case "type":
		return ast.DocumentationReferenceType("TYPE")
	case "service":
		return ast.DocumentationReferenceType("SERVICE")
	case "variable":
		return ast.DocumentationReferenceType("VARIABLE")
	case "var":
		return ast.DocumentationReferenceType("VAR")
	case "annotation":
		return ast.DocumentationReferenceType("ANNOTATION")
	case "module":
		return ast.DocumentationReferenceType("MODULE")
	case "function":
		return ast.DocumentationReferenceType("FUNCTION")
	case "parameter":
		return ast.DocumentationReferenceType("PARAMETER")
	case "const":
		return ast.DocumentationReferenceType("CONST")
	default:
		return ast.DocumentationReferenceType("BACKTICK_CONTENT")
	}
}

func (n *nodeBuilder) stringStartsWithSingleQuote(s string) bool {
	return len(s) > 0 && s[0] == '\''
}

func (n *nodeBuilder) trimLeftAtMostOne(text string) string {
	countToStrip := 0
	if len(text) > 0 && (text[0] == ' ' || text[0] == '\t' || text[0] == '\n' || text[0] == '\r') {
		countToStrip = 1
	}
	if countToStrip > 0 && len(text) > countToStrip {
		return text[countToStrip:]
	}
	return text
}

func (n *nodeBuilder) stringToTypeKind(typeText string, node cst.Node) (ast.TypeKind, bool) {
	switch typeText {
	case "int":
		return ast.TypeKindInt, true
	case "byte":
		return ast.TypeKindByte, true
	case "float":
		return ast.TypeKindFloat, true
	case "decimal":
		return ast.TypeKindDecimal, true
	case "boolean":
		return ast.TypeKindBoolean, true
	case "string":
		return ast.TypeKindString, true
	case "json":
		return ast.TypeKindJSON, true
	case "xml":
		return ast.TypeKindXML, true
	case "stream":
		return ast.TypeKindStream, true
	case "table":
		return ast.TypeKindTable, true
	case "any":
		return ast.TypeKindAny, true
	case "anydata":
		return ast.TypeKindAnyData, true
	case "map":
		return ast.TypeKindMap, true
	case "future":
		return ast.TypeKindFuture, true
	case "typedesc":
		return ast.TypeKindTypeDesc, true
	case "error":
		return ast.TypeKindError, true
	case "()", "null":
		return ast.TypeKindNil, true
	case "never":
		return ast.TypeKindNever, true
	case "channel":
		return ast.TypeKindChannel, true
	case "service":
		return ast.TypeKindService, true
	case "handle":
		return ast.TypeKindHandle, true
	case "readonly":
		return ast.TypeKindReadOnly, true
	case "function":
		return ast.TypeKindFunction, true
	default:
		n.internalError("stringToTypeKind: invalid type name: "+typeText, node)
		return ast.TypeKindNever, false
	}
}

func createUserDefinedType(pos diagnostics.Location, pkgAlias ast.BLangIdentifier, typeName ast.BLangIdentifier) *ast.BLangUserDefinedType {
	userDefinedType := ast.BLangUserDefinedType{}
	userDefinedType.SetPosition(pos)
	userDefinedType.PkgAlias = pkgAlias
	userDefinedType.TypeName = typeName
	return &userDefinedType
}

func (n *nodeBuilder) badTopLevel(node cst.Node) *ast.BLangBadTopLevelNode {
	return ast.NewBLangBadTopLevelNode(n.getPosition(node), n.badTopLevelKind(node), n.recoveredTokens(node))
}

func (n *nodeBuilder) badTopLevelKind(node cst.Node) ast.BadTopLevelNodeKind {
	switch node.Kind() {
	case cst.IMPORT_DECLARATION:
		return ast.BadTopLevelNodeImport
	case cst.FUNCTION_DEFINITION, cst.OBJECT_METHOD_DEFINITION, cst.RESOURCE_ACCESSOR_DEFINITION, cst.METHOD_DECLARATION,
		cst.RESOURCE_ACCESSOR_DECLARATION:
		return ast.BadTopLevelNodeFunction
	case cst.TYPE_DEFINITION:
		return ast.BadTopLevelNodeTypeDefinition
	case cst.ENUM_DECLARATION:
		return ast.BadTopLevelNodeEnum
	case cst.CONST_DECLARATION:
		return ast.BadTopLevelNodeConstant
	case cst.MODULE_VAR_DECL:
		return ast.BadTopLevelNodeVariable
	case cst.LISTENER_DECLARATION:
		return ast.BadTopLevelNodeListener
	case cst.CLASS_DEFINITION:
		return ast.BadTopLevelNodeClass
	case cst.SERVICE_DECLARATION:
		return ast.BadTopLevelNodeService
	case cst.ANNOTATION_DECLARATION:
		return ast.BadTopLevelNodeAnnotation
	case cst.MODULE_XML_NAMESPACE_DECLARATION:
		return ast.BadTopLevelNodeXMLNamespace
	case cst.OBJECT_FIELD:
		return ast.BadTopLevelNodeField
	case cst.TYPE_REFERENCE:
		return ast.BadTopLevelNodeTypeInclusion
	case cst.EOF_TOKEN:
		return ast.BadTopLevelNodeTrailingTokens
	default:
		n.internalError(fmt.Sprintf("badTopLevelKind: unclassified node kind %s", node.Kind()), node)
		return ast.BadTopLevelNodeMissing
	}
}

func (n *nodeBuilder) badStmt(node cst.Node) *ast.BLangBadStmt {
	return ast.NewBLangBadStmt(n.getPosition(node), n.badStmtKind(node), n.recoveredTokens(node))
}

func (n *nodeBuilder) badStmtKind(node cst.Node) ast.BadStmtKind {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeAssignmentStatementNode:
		return ast.BadStmtAssignment
	case cst.TypeCompoundAssignmentStatementNode:
		return ast.BadStmtCompoundAssignment
	case cst.TypeVariableDeclarationNode:
		return ast.BadStmtVariableDeclaration
	case cst.TypeBlockStatementNode:
		return ast.BadStmtBlock
	case cst.TypeBreakStatementNode:
		return ast.BadStmtBreak
	case cst.TypeFailStatementNode:
		return ast.BadStmtFail
	case cst.TypeExpressionStatementNode:
		return ast.BadStmtExpression
	case cst.TypeContinueStatementNode:
		return ast.BadStmtContinue
	case cst.TypeIfElseStatementNode:
		return ast.BadStmtIfElse
	case cst.TypeWhileStatementNode:
		return ast.BadStmtWhile
	case cst.TypePanicStatementNode:
		return ast.BadStmtPanic
	case cst.TypeReturnStatementNode:
		return ast.BadStmtReturn
	case cst.TypeLocalTypeDefinitionStatementNode:
		return ast.BadStmtLocalTypeDefinition
	case cst.TypeLockStatementNode:
		return ast.BadStmtLock
	case cst.TypeForkStatementNode:
		return ast.BadStmtFork
	case cst.TypeForEachStatementNode:
		return ast.BadStmtForEach
	case cst.TypeXMLNamespaceDeclarationNode:
		return ast.BadStmtXMLNamespace
	case cst.TypeTransactionStatementNode:
		return ast.BadStmtTransaction
	case cst.TypeRollbackStatementNode:
		return ast.BadStmtRollback
	case cst.TypeRetryStatementNode:
		return ast.BadStmtRetry
	case cst.TypeMatchStatementNode:
		return ast.BadStmtMatch
	case cst.TypeDoStatementNode:
		return ast.BadStmtDo
	default:
		n.internalError(fmt.Sprintf("badStmtKind: unclassified node kind %s", node.Kind()), node)
		return ast.BadStmtMissing
	}
}

func (n *nodeBuilder) badExprOrAction(node cst.Node) *ast.BLangBadExprOrAction {
	return ast.NewBLangBadExprOrAction(n.getPosition(node), n.badExprKind(node), n.recoveredTokens(node))
}

func (n *nodeBuilder) badExprKind(node cst.Node) ast.BadExprKind {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeRemoteMethodCallActionNode:
		return ast.BadExprRemoteMethodCallAction
	case cst.TypeClientResourceAccessActionNode:
		return ast.BadExprClientResourceAccessAction
	case cst.TypeStartActionNode:
		return ast.BadExprStartAction
	case cst.TypeWaitActionNode:
		return ast.BadExprWaitAction
	case cst.TypeQueryActionNode:
		return ast.BadExprQueryAction
	case cst.TypeAsyncSendActionNode:
		return ast.BadExprAsyncSendAction
	case cst.TypeSyncSendActionNode:
		return ast.BadExprSyncSendAction
	case cst.TypeReceiveActionNode:
		return ast.BadExprReceiveAction
	case cst.TypeCommitActionNode:
		return ast.BadExprCommitAction
	case cst.TypeFlushActionNode:
		return ast.BadExprFlushAction
	case cst.TypeBracedExpressionNode:
		if node.Kind() == cst.BRACED_ACTION {
			return ast.BadExprBracedAction
		}
	default:
	}
	kind := node.Kind()
	switch {
	case isSimpleLiteral(kind):
		return ast.BadExprSimpleLiteral
	case kind == cst.SIMPLE_NAME_REFERENCE || kind == cst.QUALIFIED_NAME_REFERENCE || kind == cst.IDENTIFIER_TOKEN:
		return ast.BadExprVarRef
	case isType(kind):
		return ast.BadExprTypedesc
	}
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeBracedExpressionNode:
		return ast.BadExprBraced
	case cst.TypeBinaryExpressionNode:
		return ast.BadExprBinary
	case cst.TypeCheckExpressionNode:
		return ast.BadExprCheck
	case cst.TypeFieldAccessExpressionNode:
		return ast.BadExprFieldAccess
	case cst.TypeFunctionCallExpressionNode:
		return ast.BadExprFunctionCall
	case cst.TypeMethodCallExpressionNode:
		return ast.BadExprMethodCall
	case cst.TypeMappingConstructorExpressionNode:
		return ast.BadExprMappingConstructor
	case cst.TypeIndexedExpressionNode:
		return ast.BadExprIndexed
	case cst.TypeTypeofExpressionNode:
		return ast.BadExprTypeof
	case cst.TypeUnaryExpressionNode:
		return ast.BadExprUnary
	case cst.TypeInferredTypedescDefaultNode:
		return ast.BadExprInferredTypedescDefault
	case cst.TypeObjectConstructorExpressionNode:
		return ast.BadExprObjectConstructor
	case cst.TypeTypeTestExpressionNode:
		return ast.BadExprTypeTest
	case cst.TypeTrapExpressionNode:
		return ast.BadExprTrap
	case cst.TypeListConstructorExpressionNode:
		return ast.BadExprListConstructor
	case cst.TypeTypeCastExpressionNode:
		return ast.BadExprTypeCast
	case cst.TypeTableConstructorExpressionNode:
		return ast.BadExprTableConstructor
	case cst.TypeLetExpressionNode:
		return ast.BadExprLet
	case cst.TypeTemplateExpressionNode:
		return ast.BadExprTemplate
	case cst.TypeExplicitAnonymousFunctionExpressionNode:
		return ast.BadExprExplicitAnonymousFunction
	case cst.TypeImplicitAnonymousFunctionExpressionNode:
		return ast.BadExprImplicitAnonymousFunction
	case cst.TypeExplicitNewExpressionNode:
		return ast.BadExprExplicitNew
	case cst.TypeImplicitNewExpressionNode:
		return ast.BadExprImplicitNew
	case cst.TypeQueryExpressionNode:
		return ast.BadExprQuery
	case cst.TypeAnnotAccessExpressionNode:
		return ast.BadExprAnnotAccess
	case cst.TypeOptionalFieldAccessExpressionNode:
		return ast.BadExprOptionalFieldAccess
	case cst.TypeConditionalExpressionNode:
		return ast.BadExprConditional
	case cst.TypeTransactionalExpressionNode:
		return ast.BadExprTransactional
	case cst.TypeByteArrayLiteralNode:
		return ast.BadExprByteArrayLiteral
	case cst.TypeXMLFilterExpressionNode:
		return ast.BadExprXMLFilter
	case cst.TypeXMLStepExpressionNode:
		return ast.BadExprXMLStep
	case cst.TypeRequiredExpressionNode:
		return ast.BadExprRequired
	case cst.TypeErrorConstructorExpressionNode:
		return ast.BadExprErrorConstructor
	case cst.TypeNaturalExpressionNode:
		return ast.BadExprNatural
	case cst.TypePositionalArgumentNode:
		return ast.BadExprPositionalArgument
	case cst.TypeNamedArgumentNode:
		return ast.BadExprNamedArgument
	case cst.TypeRestArgumentNode:
		return ast.BadExprRestArgument
	case cst.TypeWildcardBindingPatternNode:
		return ast.BadExprWildcardBindingPattern
	case cst.TypeBasicLiteralNode:
		return ast.BadExprBasicLiteral
	default:
		n.internalError(fmt.Sprintf("badExprKind: unclassified node kind %s", node.Kind()), node)
		return ast.BadExprMissing
	}
}

func (n *nodeBuilder) badTypeNode(node cst.Node) *ast.BLangBadTypeNode {
	return ast.NewBLangBadTypeNode(n.getPosition(node), n.badTypeKind(node), n.recoveredTokens(node))
}

func (n *nodeBuilder) badTypeKind(node cst.Node) ast.BadTypeKind {
	switch cst.TypeOf(node.Kind()) {
	case cst.TypeBuiltinSimpleNameReferenceNode:
		return ast.BadTypeBuiltin
	case cst.TypeNilTypeDescriptorNode:
		return ast.BadTypeNil
	case cst.TypeQualifiedNameReferenceNode:
		return ast.BadTypeQualifiedReference
	case cst.TypeSimpleNameReferenceNode:
		return ast.BadTypeSimpleReference
	case cst.TypeObjectTypeDescriptorNode:
		return ast.BadTypeObject
	case cst.TypeRecordTypeDescriptorNode:
		return ast.BadTypeRecord
	case cst.TypeOptionalTypeDescriptorNode:
		return ast.BadTypeOptional
	case cst.TypeMapTypeDescriptorNode:
		return ast.BadTypeMap
	case cst.TypeUnionTypeDescriptorNode:
		return ast.BadTypeUnion
	case cst.TypeStreamTypeDescriptorNode:
		return ast.BadTypeStream
	case cst.TypeTableTypeDescriptorNode:
		return ast.BadTypeTable
	case cst.TypeFunctionTypeDescriptorNode:
		return ast.BadTypeFunction
	case cst.TypeTupleTypeDescriptorNode:
		return ast.BadTypeTuple
	case cst.TypeParenthesisedTypeDescriptorNode:
		return ast.BadTypeParenthesised
	case cst.TypeIntersectionTypeDescriptorNode:
		return ast.BadTypeIntersection
	case cst.TypeSingletonTypeDescriptorNode:
		return ast.BadTypeSingleton
	case cst.TypeArrayTypeDescriptorNode:
		return ast.BadTypeArray
	case cst.TypeTypeReferenceTypeDescNode:
		return ast.BadTypeTypeReference
	case cst.TypeDistinctTypeDescriptorNode:
		return ast.BadTypeDistinct
	case cst.TypeParameterizedTypeDescriptorNode:
		return ast.BadTypeParameterized
	case cst.TypeToken:
		if node.Kind() == cst.IDENTIFIER_TOKEN {
			return ast.BadTypeSimpleReference
		}
		return ast.BadTypeBuiltin
	default:
		n.internalError(fmt.Sprintf("badTypeKind: unclassified node kind %s", node.Kind()), node)
		return ast.BadTypeMissing
	}
}

// recoveredTokens collects, in source order, the keyword and punctuation tokens present in the source span of node.
// Token positions never include minutiae, whichever range the builder uses for nodes.
func (n *nodeBuilder) recoveredTokens(node cst.Node) []ast.RecoveredToken {
	var tokens []ast.RecoveredToken
	var visit func(cst.Node)
	visit = func(node cst.Node) {
		switch cst.TypeOf(node.Kind()) {
		case cst.TypeNone:
		case cst.TypeToken:
			if node.IsMissing() || !isKeywordOrPunctuation(node.Kind()) {
				return
			}
			textRange := n.unit.TextRange(node)
			pos := diagnostics.NewLocation(n.de(), n.unit.FileName(), textRange.StartOffset, textRange.EndOffset)
			tokens = append(tokens, ast.NewRecoveredToken(pos, node.Kind().StrValue()))
		case cst.TypeList:
			for child := range n.unit.Elements(node) {
				visit(child)
			}
		default:
			for child := range n.unit.Slots(node) {
				visit(child)
			}
		}
	}
	visit(node)
	return tokens
}

func isKeywordOrPunctuation(kind cst.SyntaxKind) bool {
	return kind < cst.TYPE_DOC_REFERENCE_TOKEN
}

func (n *nodeBuilder) badIdentifier(token cst.Node) *ast.BLangBadIdentifier {
	value, isLiteral := normalizedIdentifierValue(n.unit.Text(token))
	return ast.NewBLangBadIdentifier(n.getPosition(token), value, n.unit.Text(token), isLiteral)
}
