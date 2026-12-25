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
	"cmp"
	"fmt"
	"maps"
	"reflect"
	"slices"
	"strconv"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/prettyprint"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
	"github.com/ballerina-nutcracker/ballerina/values"
)

// TODO: may be we should rewrite this on top of a visitor.

type PrettyPrinter struct {
	indentLevel            int
	beginningPrinted       bool
	addSpaceBeforeNode     bool
	buffer                 strings.Builder
	pendingNodeLocation    diagnostics.Location
	hasPendingNodeLocation bool
	DiagnosticEnv          *diagnostics.DiagnosticEnv
	// Fallback handles node types this printer doesn't know about (e.g.
	// desugar-only nodes).
	Fallback func(p *PrettyPrinter, node BLangNode)
}

func (p *PrettyPrinter) Print(node BLangNode) string {
	p.PrintInner(node)
	return p.buffer.String()
}

func (p *PrettyPrinter) PrintInner(node BLangNode) {
	previousLocation := p.pendingNodeLocation
	previousHasLocation := p.hasPendingNodeLocation
	p.pendingNodeLocation = node.GetPosition()
	p.hasPendingNodeLocation = true
	defer func() {
		p.pendingNodeLocation = previousLocation
		p.hasPendingNodeLocation = previousHasLocation
	}()

	switch t := node.(type) {
	case *BLangPackage:
		p.printPackage(t)
	case *BLangCompilationUnit:
		p.printCompilationUnit(t)
	case *BLangImportPackage:
		p.printImportPackage(t)
	case *BLangFunction:
		p.printFunction(t)
	case *BLangResourceMethod:
		p.printResourceMethod(t)
	case *BLangReturnTypeDescriptor:
		p.printReturnTypeDescriptor(t)
	case *BLangBlockFunctionBody:
		p.printBlockFunctionBody(t)
	case *BLangNamedWorkerDeclaration:
		p.printNamedWorkerDeclaration(t)
	case *BLangExprFunctionBody:
		p.printExprFunctionBody(t)
	case *BLangExternFunctionBody:
		p.printLeafNode("extern-function-body")
	case *BLangVariable:
		if t.IsConstant() {
			p.printConstant(t)
		} else {
			p.printVariable(t)
		}
	case *BLangIf:
		p.printIf(t)
	case *BLangBlockStmt:
		p.printBlockStmt(t)
	case *BLangExpressionStmt:
		p.printExpressionStmt(t)
	case *BLangReturn:
		p.printReturn(t)
	case *BLangVarRef:
		p.printVarRef(t)
	case *BLangLiteral:
		p.printLiteral(t)
	case *BLangNumericLiteral:
		p.printNumericLiteral(t)
	case *BLangBinaryExpr:
		p.printBinaryExpr(t)
	case *BLangTernaryExpr:
		p.printTernaryExpr(t)
	case *BLangNilConditionalExpr:
		p.printNilConditionalExpr(t)
	case *BLangInvocation:
		p.printInvocation(t)
	case *BLangRemoteMethodCallAction:
		p.printRemoteMethodCallAction(t)
	case *BLangClientResourceAccessAction:
		p.printClientResourceAccessAction(t)
	case *BLangStartAction:
		p.printStartAction(t)
	case *BLangSingleWaitAction:
		p.printSingleWaitAction(t)
	case *BLangAlternateWaitAction:
		p.printAlternateWaitAction(t)
	case *BLangMultipleWaitAction:
		p.printMultipleWaitAction(t)
	case *BLangNamedArgsExpression:
		p.printNamedArgsExpression(t)
	case *BLangDefaultArg:
		p.PrintString("<default>")
	case *BLangInferredTypedescDefault:
		p.printLeafNode("inferred-typedesc-default")
	case *BLangRequiredDefaultValueExpr:
		p.printLeafNode("required-default-value")
	case *BLangConfigurableDefaultExpr:
		p.printConfigurableDefaultExpr(t)
	case *BLangValueType:
		p.printValueType(t)
	case *BLangBuiltInRefTypeNode:
		p.printBuiltInRefTypeNode(t)
	case *BLangUnaryExpr:
		p.printUnaryExpr(t)
	case *BLangVariableDef:
		p.printVariableDef(t)
	case *BLangGroupExpr:
		p.printGroupExpr(t)
	case *BLangWhile:
		p.printWhile(t)
	case *BLangLock:
		p.printLock(t)
	case *BLangForeach:
		p.printForeach(t)
	case *BLangArrayType:
		p.printArrayType(t)
	case *BLangBreak:
		p.printBreak()
	case *BLangContinue:
		p.printContinue()
	case *BLangAssignment:
		p.printAssignment(t)
	case *BLangIndexBasedAccess:
		p.printIndexBasedAccess(t)
	case *BLangWildCardBindingPattern:
		p.printWildCardBindingPattern()
	case *BLangCaptureBindingPattern:
		p.printCaptureBindingPattern(t)
	case *BLangListBindingPattern:
		p.printListBindingPattern(t)
	case *BLangMappingBindingPattern:
		p.printMappingBindingPattern(t)
	case *BLangFieldBindingPattern:
		p.printFieldBindingPattern(t)
	case *BLangErrorBindingPattern:
		p.printErrorBindingPattern(t)
	case *BLangNamedArgBindingPattern:
		p.printNamedArgBindingPattern(t)
	case *BLangRestBindingPattern:
		p.printRestBindingPattern(t)
	case *BLangDestructuringAssignment:
		p.printDestructuringAssignment(t)
	case *BLangCompoundAssignment:
		p.printCompoundAssignment(t)
	case *BLangUnionTypeNode:
		p.printUnionTypeNode(t)
	case *BLangIntersectionTypeNode:
		p.printIntersectionTypeNode(t)
	case *BLangErrorTypeNode:
		p.printErrorTypeNode(t)
	case *BLangConstrainedType:
		p.printConstrainedType(t)
	case *BLangStreamType:
		p.printStreamType(t)
	case *BLangTableType:
		p.printTableType(t)
	case *BLangTypeDefinition:
		p.printTypeDefinition(t)
	case *BLangUserDefinedType:
		p.printUserDefinedType(t)
	case *BLangFiniteTypeNode:
		p.printFiniteTypeNode(t)
	case *BLangListConstructorExpr:
		p.printListConstructorExpr(t)
	case *BLangMappingConstructorExpr:
		p.printMappingConstructor(t)
	case *BLangTableConstructorExpr:
		p.printTableConstructor(t)
	case *BLangMappingKeyValueField:
		p.printMappingKeyValueField(t)
	case *BLangMappingSpreadField:
		p.printMappingSpreadField(t)
	case *BLangAnnotation:
		p.printAnnotation(t)
	case *BLangAnnotationAttachment:
		p.printAnnotationAttachment(t)
	case *BLangAnnotAccessExpr:
		p.printAnnotAccessExpr(t)
	case *BLangTypedescExpr:
		p.printTypedescExpr()
	case *BLangTypeConversionExpr:
		p.printTypeConversionExpr(t)
	case *BLangTypeTestExpr:
		p.printTypeTestExpr(t)
	case *BLangTupleTypeNode:
		p.printTupleTypeNode(t)
	case *BLangRecordType:
		p.printRecordType(t)
	case *BLangObjectType:
		p.printObjectType(t)
	case *BObjectField:
		p.printObjectField(t)
	case *BMethodDecl:
		p.printMethodDecl(t)
	case *BLangClassDefinition:
		p.printClassDefinition(t)
	case *BLangService:
		p.printService(t)
	case *BLangNewExpression:
		p.printNewExpression(t)
	case *BLangFieldBaseAccess:
		p.printFieldBaseAccess(t)
	case *BLangErrorConstructorExpr:
		p.printErrorConstructorExpr(t)
	case *BLangQueryExpr:
		p.printQueryExpr(t)
	case *BLangFromClause:
		p.printFromClause(t)
	case *BLangJoinClause:
		p.printJoinClause(t)
	case *BLangLetClause:
		p.printLetClause(t)
	case *BLangOnClause:
		p.printOnClause(t)
	case *BLangWhereClause:
		p.printWhereClause(t)
	case *BLangGroupByClause:
		p.printGroupByClause(t)
	case *BLangGroupingKey:
		p.printGroupingKey(t)
	case *BLangLimitClause:
		p.printLimitClause(t)
	case *BLangOrderByClause:
		p.printOrderByClause(t)
	case *BLangOrderKey:
		p.printOrderKey(t)
	case *BLangSelectClause:
		p.printSelectClause(t)
	case *BLangOnConflictClause:
		p.printOnConflictClause(t)
	case *BLangCollectClause:
		p.printCollectClause(t)
	case *BLangOnFailClause:
		p.printOnFailClause(t)
	case *BLangCheckedExpr:
		p.printCheckedExpr(t)
	case *BLangCheckPanickedExpr:
		p.printCheckPanickedExpr(t)
	case *BLangTrapExpr:
		p.printTrapExpr(t)
	case *BLangPanic:
		p.printPanic(t)
	case *BLangMatchStatement:
		p.printMatchStatement(t)
	case *BLangConstPattern:
		p.printConstPattern(t)
	case *BLangWildCardMatchPattern:
		p.printWildCardMatchPattern()
	case *BLangMatchClause:
		p.printMatchClause(t)
	case *BLangFunctionType:
		p.printFunctionType(t)
	case *BLangFunctionTypeParam:
		p.printFunctionTypeParam(t)
	case *BLangLambdaFunction:
		p.printLambdaFunction(t)
	case *BLangMarkdownDocumentation:
		p.printMarkdownDocumentation(t)
	case *BLangMarkdownDocumentationLine:
		p.printMarkdownDocumentationLine(t)
	case *BLangMarkdownParameterDocumentation:
		p.printMarkdownParameterDocumentation(t)
	case *BLangMarkdownReturnParameterDocumentation:
		p.printMarkdownReturnParameterDocumentation(t)
	case *BLangMarkDownDeprecationDocumentation:
		p.printMarkDownDeprecationDocumentation(t)
	case *BLangMarkDownDeprecatedParametersDocumentation:
		p.printMarkDownDeprecatedParametersDocumentation(t)
	case *BLangMarkdownReferenceDocumentation:
		p.printMarkdownReferenceDocumentation(t)
	case *BLangXMLSequenceLiteral:
		p.printXMLSequenceLiteral(t)
	case *BLangTemplateExpr:
		p.printTemplateExpr(t)
	case *BLangXMLTemplateExpr:
		p.printXMLTemplateExpr(t)
	case *BLangXMLElementLiteral:
		p.printXMLElementLiteral(t)
	case *BLangXMLAttribute:
		p.printXMLAttribute(t)
	case *BLangXMLPILiteral:
		p.printXMLPILiteral(t)
	case *BLangXMLCommentLiteral:
		p.printXMLCommentLiteral(t)
	case *BLangXMLTextLiteral:
		p.printXMLTextLiteral(t)
	case *BLangXMLFilterExpression:
		p.printXMLFilterExpression(t)
	case *BLangXMLStepExpression:
		p.printXMLStepExpression(t)
	case *BLangXMLStepStart:
		p.printXMLStepStart(t)
	case *BLangXMLStepFilterExtend:
		p.printXMLStepFilterExtend(t)
	case *BLangXMLStepIndexExtend:
		p.printXMLStepIndexExtend(t)
	case *BLangXMLStepMethodCallExtend:
		p.printXMLStepMethodCallExtend(t)
	case *BLangXMLNS:
		p.printXMLNS(t)
	case *BLangBadTopLevelNode:
		p.printRecoveredNode("bad-top-level", t.RecoveredKind().String(), t.RecoveredTokens())
	case *BLangBadStmt:
		p.printRecoveredNode("bad-stmt", t.RecoveredKind().String(), t.RecoveredTokens())
	case *BLangBadExprOrAction:
		p.printRecoveredNode("bad-expr-or-action", t.RecoveredKind().String(), t.RecoveredTokens())
	case *BLangBadTypeNode:
		p.printRecoveredNode("bad-type", t.RecoveredKind().String(), t.RecoveredTokens())
	case *BLangBadIdentifier:
		p.printLeafNode("bad-identifier")
	default:
		if p.Fallback != nil {
			p.Fallback(p, node)
			return
		}
		fmt.Println(p.buffer.String())
		panic("Unsupported node type: " + reflect.TypeOf(t).String())
	}
}

func (p *PrettyPrinter) printLeafNode(kind string) {
	p.StartNode()
	p.PrintString(kind)
	p.EndNode()
}

func (p *PrettyPrinter) printRecoveredNode(name, kind string, tokens []RecoveredToken) {
	p.StartNode()
	p.PrintString(name + " " + kind)
	if len(tokens) > 0 {
		p.PrintString("(tokens")
		for _, token := range tokens {
			p.PrintString(fmt.Sprintf("(%q %s)", token.Text(), p.sourceRange(token.GetPosition())))
		}
		p.printSticky(")")
	}
	p.EndNode()
}

func (p *PrettyPrinter) printXMLNS(node *BLangXMLNS) {
	p.StartNode()
	p.PrintString("xmlns")
	p.indentLevel++
	if uri := node.GetNamespaceURI(); uri != nil {
		p.PrintInner(uri.(BLangNode))
	}
	if prefix := node.GetPrefix(); prefix != nil {
		p.PrintString("as")
		p.printIdentifier(prefix)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printCompoundAssignment(t *BLangCompoundAssignment) {
	p.StartNode()
	p.PrintString("compound-assignment")
	p.printOperatorKind(t.OpKind)
	p.indentLevel++
	p.PrintInner(t.VarRef.(BLangNode))
	p.PrintInner(t.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printImportPackage(node *BLangImportPackage) {
	p.StartNode()
	p.PrintString("import-package")
	p.printIdentifier(node.OrgName)
	for i := range node.PkgNameComps {
		p.printIdentifier(&node.PkgNameComps[i])
	}
	if node.Alias != nil && node.Alias.Value != "" {
		p.PrintString("(as")
		p.printIdentifier(node.Alias)
		p.printSticky(")")
	}
	if node.Version != nil && node.Version.Value != "" {
		p.PrintString("(version")
		p.printIdentifier(node.Version)
		p.printSticky(")")
	}
	p.EndNode()
}

func (p *PrettyPrinter) printCompilationUnit(node *BLangCompilationUnit) {
	p.StartNode()
	p.PrintString("compilation-unit")
	if node.Name != "" {
		p.PrintString(node.Name)
	}
	p.printPackageID(node.packageID)
	p.printBLangNodeBase(&node.bLangNodeBase)
	p.indentLevel++
	for _, topLevelNode := range node.TopLevelNodes {
		p.PrintInner(topLevelNode.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printPackage(node *BLangPackage) {
	p.StartNode()
	p.PrintString("package")
	p.indentLevel++
	sortedImports := slices.SortedFunc(slices.Values(node.Imports), compareImportPrintOrder)
	for i := range sortedImports {
		p.PrintInner(sortedImports[i])
	}
	for i := range node.XmlnsList {
		p.PrintInner(node.XmlnsList[i])
	}
	for i := range node.Constants {
		p.PrintInner(node.Constants[i])
	}
	for i := range node.GlobalVars {
		p.PrintInner(node.GlobalVars[i])
	}
	for i := range node.Annotations {
		p.PrintInner(node.Annotations[i])
	}
	for i := range node.TypeDefinitions {
		p.PrintInner(node.TypeDefinitions[i])
	}
	for i := range node.ClassDefinitions {
		p.PrintInner(node.ClassDefinitions[i])
	}
	for i := range node.Services {
		p.PrintInner(node.Services[i])
	}
	if node.InitFunction != nil {
		p.PrintInner(node.InitFunction)
	}
	sortedFunctions := slices.SortedStableFunc(slices.Values(node.Functions), func(a, b *BLangFunction) int {
		return prettyprint.CompareFunctionPrintOrder(a.Name.GetValue(), b.Name.GetValue())
	})
	for _, function := range sortedFunctions {
		p.PrintInner(function)
	}
	for _, badNode := range node.BadTopLevelNodes {
		p.PrintInner(badNode)
	}
	p.indentLevel--
	p.EndNode()
}

func compareImportPrintOrder(a, b *BLangImportPackage) int {
	return cmp.Or(
		cmp.Compare(identifierValue(a.Alias), identifierValue(b.Alias)),
		cmp.Compare(identifierValue(a.OrgName), identifierValue(b.OrgName)),
		slices.CompareFunc(a.PkgNameComps, b.PkgNameComps, func(x, y BLangIdentifier) int {
			return cmp.Compare(x.Value, y.Value)
		}),
		cmp.Compare(identifierValue(a.Version), identifierValue(b.Version)),
	)
}

func identifierValue(identifier *BLangIdentifier) string {
	if identifier == nil {
		return ""
	}
	return identifier.Value
}

func sortedMethodNames(methods map[string]*BLangFunction) []string {
	return slices.SortedFunc(maps.Keys(methods), func(a, b string) int {
		return cmp.Or(prettyprint.CompareFunctionPrintOrder(a, b), cmp.Compare(a, b))
	})
}

func (p *PrettyPrinter) printBLangNodeBase(node *bLangNodeBase) {
	// no-op
}

func (p *PrettyPrinter) StartNode() {
	if !p.beginningPrinted {
		p.beginningPrinted = true
	} else {
		p.buffer.WriteString("\n")
	}
	for i := 0; i < p.indentLevel; i++ {
		p.buffer.WriteString("  ")
	}
	p.buffer.WriteString("(")
	p.addSpaceBeforeNode = false
}

func (p *PrettyPrinter) EndNode() {
	p.printSticky(")")
}

func (p *PrettyPrinter) printSticky(str string) {
	p.buffer.WriteString(str)
}

func (p *PrettyPrinter) PrintString(str string) {
	if p.addSpaceBeforeNode {
		p.buffer.WriteString(" ")
	}
	p.buffer.WriteString(str)
	if p.hasPendingNodeLocation {
		p.printPosition(p.pendingNodeLocation)
		p.hasPendingNodeLocation = false
	}
	p.addSpaceBeforeNode = true
}

// printPosition prints a location as a source range, as "unknown" for the zero location,
// or as the registered file name for a location that has no source.
func (p *PrettyPrinter) printPosition(location diagnostics.Location) {
	if diagnostics.LocationHasSource(location) {
		fmt.Fprintf(&p.buffer, " (position %s)", p.sourceRange(location))
		return
	}
	if diagnostics.IsLocationEmpty(location) {
		p.buffer.WriteString(" (position unknown)")
		return
	}
	fmt.Fprintf(&p.buffer, " (position %s)", p.DiagnosticEnv.FileName(location))
}

// printInlineNode prints the text of a node that its parent renders itself, followed by
// the node's position.
func (p *PrettyPrinter) printInlineNode(text string, node BLangNode) {
	p.PrintString(text)
	p.printPosition(node.GetPosition())
}

func (p *PrettyPrinter) printIdentifier(identifier IdentifierNode) {
	p.printInlineNode(printableIdentifierValue(identifier), identifier)
}

// printQualifiedIdentifier prints name, preceded by pkgAlias when the reference has one.
func (p *PrettyPrinter) printQualifiedIdentifier(pkgAlias, name IdentifierNode) {
	if pkgAlias != nil && printableIdentifierValue(pkgAlias) != "" {
		p.printIdentifier(pkgAlias)
	}
	p.printIdentifier(name)
}

func (p *PrettyPrinter) sourceRange(location diagnostics.Location) string {
	return fmt.Sprintf(
		"%d:%d %d:%d",
		p.DiagnosticEnv.StartLine(location)+1,
		p.DiagnosticEnv.StartColumn(location)+1,
		p.DiagnosticEnv.EndLine(location)+1,
		p.DiagnosticEnv.EndColumn(location)+1,
	)
}

func (p *PrettyPrinter) printPackageID(packageID *model.PackageID) {
	if packageID.IsUnnamed() {
		p.PrintString("(unnamed-package)")
	} else {
		p.StartNode()
		p.PrintString("package-id")
		p.PrintString(string(*packageID.OrgName))
		p.PrintString(string(*packageID.PkgName))
		p.PrintString(string(*packageID.Version))
		p.EndNode()
	}
}

// Helper methods
func (p *PrettyPrinter) printOperatorKind(opKind model.OperatorKind) {
	p.PrintString(string(opKind))
}

func (p *PrettyPrinter) printTypeKind(typeKind TypeKind) {
	p.PrintString(typeKind.String())
}

func (p *PrettyPrinter) printAnnotationAttachments(node AnnotatableNode) {
	attachments := node.GetAnnotationAttachments()
	for i := range attachments {
		p.PrintInner(&attachments[i])
	}
}

func (p *PrettyPrinter) printReturnTypeDescriptor(node *BLangReturnTypeDescriptor) {
	p.StartNode()
	p.PrintString("return-type-desc")
	p.indentLevel++
	p.printAnnotationAttachments(node)
	p.PrintInner(node.TypeDescriptor)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printTemplateExpr(node *BLangTemplateExpr) {
	p.StartNode()
	switch node.Kind {
	case TemplateExprKindString:
		p.PrintString("string-template-literal")
	case TemplateExprKindXML:
		p.PrintString("xml-template-literal")
	default:
		panic("unsupported template expr kind")
	}
	p.indentLevel++
	for i, s := range node.Strings {
		p.StartNode()
		p.PrintString("template-string")
		p.PrintString(fmt.Sprintf("%q", s))
		p.EndNode()
		if i < len(node.Insertions) {
			p.PrintInner(node.Insertions[i].(BLangNode))
		}
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLTemplateExpr(node *BLangXMLTemplateExpr) {
	p.StartNode()
	p.PrintString("xml-template-literal")
	p.indentLevel++
	for i, s := range node.Strings {
		p.StartNode()
		p.PrintString("template-string")
		p.PrintString(fmt.Sprintf("%q", s))
		p.EndNode()
		if i < len(node.Insertions) {
			p.StartNode()
			switch node.InsertionKinds[i] {
			case XMLTemplateInsertionKindAttribute:
				p.PrintString("xml-template-attribute-insertion")
			default:
				p.PrintString("xml-template-content-insertion")
			}
			p.indentLevel++
			p.PrintInner(node.Insertions[i].(BLangNode))
			p.indentLevel--
			p.EndNode()
		}
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLFilterExpression(node *BLangXMLFilterExpression) {
	p.StartNode()
	p.PrintString("xml-filter-expression")
	p.indentLevel++
	p.PrintInner(node.Expression)
	p.printXMLNamePatterns(node.NamePattern)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLStepExpression(node *BLangXMLStepExpression) {
	p.StartNode()
	p.PrintString("xml-step-expression")
	p.indentLevel++
	p.PrintInner(node.Expression)
	p.PrintInner(node.Start)
	for _, extension := range node.Extensions {
		p.PrintInner(extension)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLStepStart(node *BLangXMLStepStart) {
	p.StartNode()
	switch node.Kind {
	case XMLStepStartKindAllChildren:
		p.PrintString("xml-step-all-children")
	case XMLStepStartKindElementChildren:
		p.PrintString("xml-step-element-children")
	case XMLStepStartKindElementDescendants:
		p.PrintString("xml-step-element-descendants")
	default:
		panic("unsupported XML step start kind")
	}
	p.indentLevel++
	p.printXMLNamePatterns(node.NamePattern)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLStepFilterExtend(node *BLangXMLStepFilterExtend) {
	p.StartNode()
	p.PrintString("xml-step-filter-extend")
	p.indentLevel++
	p.printXMLNamePatterns(node.NamePattern)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLStepIndexExtend(node *BLangXMLStepIndexExtend) {
	p.StartNode()
	p.PrintString("xml-step-index-extend")
	p.indentLevel++
	p.PrintInner(node.Expression)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLStepMethodCallExtend(node *BLangXMLStepMethodCallExtend) {
	p.StartNode()
	p.PrintString("xml-step-method-call-extend")
	p.indentLevel++
	if node.Invocation != nil {
		p.printInlineNode("invocation", node.Invocation)
		p.printIdentifier(node.Invocation.Name)
		for _, arg := range node.Invocation.ArgExprs {
			p.PrintInner(arg)
		}
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLNamePatterns(patterns []BLangAtomicNamePattern) {
	for _, pattern := range patterns {
		p.StartNode()
		switch pattern.Kind {
		case NamePatternKindWildCard:
			p.PrintString("xml-name-pattern-wildcard")
		case NamePatternKindIdentifier:
			p.PrintString("xml-name-pattern-identifier")
			p.printIdentifier(pattern.Identifier)
		case NamePatternKindQualifiedIdentifier:
			p.PrintString("xml-name-pattern-qualified-identifier")
			if pattern.NamespacePrefix != nil {
				p.printIdentifier(pattern.NamespacePrefix)
			}
			p.printIdentifier(pattern.Identifier)
		case NamePatternKindPrefix:
			p.PrintString("xml-name-pattern-prefix-wildcard")
			p.printIdentifier(pattern.NamespacePrefix)
		default:
			panic("unsupported XML name pattern kind")
		}
		p.EndNode()
	}
}

func (p *PrettyPrinter) printXMLSequenceLiteral(node *BLangXMLSequenceLiteral) {
	p.StartNode()
	p.PrintString("xml-sequence-literal")
	p.indentLevel++
	for _, child := range node.Children {
		p.PrintInner(child.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLElementLiteral(node *BLangXMLElementLiteral) {
	p.StartNode()
	p.PrintString("xml-element-literal")
	if node.Prefix != "" {
		p.PrintString(node.Prefix + ":" + node.LocalName)
	} else {
		p.PrintString(node.LocalName)
	}
	p.indentLevel++
	for i := range node.Attrs {
		p.PrintInner(&node.Attrs[i])
	}
	if node.Content != nil {
		p.PrintInner(node.Content.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printXMLAttribute(node *BLangXMLAttribute) {
	p.StartNode()
	p.PrintString("xml-attribute")
	p.PrintString(node.Name)
	if node.Value != nil {
		p.indentLevel++
		p.PrintInner(node.Value.(BLangNode))
		p.indentLevel--
	}
	p.EndNode()
}

func (p *PrettyPrinter) printXMLPILiteral(node *BLangXMLPILiteral) {
	p.StartNode()
	p.PrintString("xml-pi-literal")
	p.PrintString(node.Target)
	p.PrintString(node.Data)
	p.EndNode()
}

func (p *PrettyPrinter) printXMLCommentLiteral(node *BLangXMLCommentLiteral) {
	p.StartNode()
	p.PrintString("xml-comment-literal")
	p.PrintString(node.Body)
	p.EndNode()
}

func (p *PrettyPrinter) printXMLTextLiteral(node *BLangXMLTextLiteral) {
	p.StartNode()
	p.PrintString("xml-text-literal")
	p.PrintString(node.Body)
	p.EndNode()
}

// Literal and basic expression printers
func (p *PrettyPrinter) printLiteral(node *BLangLiteral) {
	p.StartNode()
	p.PrintString("literal")
	p.PrintString(literalValueString(node.Value))
	p.EndNode()
}

func literalValueString(value any) string {
	switch value := value.(type) {
	case *values.Map, *values.List, *values.TypeDesc:
		return values.String(value, make(map[uintptr]bool))
	case []byte:
		members := make([]string, len(value))
		for i, b := range value {
			members[i] = strconv.Itoa(int(b))
		}
		return "[" + strings.Join(members, ",") + "]"
	default:
		return fmt.Sprintf("%v", value)
	}
}

func (p *PrettyPrinter) printNumericLiteral(node *BLangNumericLiteral) {
	p.StartNode()
	p.PrintString("numeric-literal")
	p.PrintString(fmt.Sprintf("%v", node.Value))
	p.EndNode()
}

func (p *PrettyPrinter) printVarRef(node *BLangVarRef) {
	p.StartNode()
	p.PrintString("simple-var-ref")
	p.printQualifiedIdentifier(node.PkgAlias, node.VariableName)
	p.EndNode()
}

func printableIdentifierValue(identifier IdentifierNode) string {
	if _, ok := identifier.(*BLangBadIdentifier); ok {
		return "(bad-identifier)"
	}
	return identifier.GetValue()
}

func (p *PrettyPrinter) printAnnotAccessExpr(node *BLangAnnotAccessExpr) {
	p.printAnnotationReference("annot-access-expr", node.PkgAlias, node.AnnotationName, node.Expr)
}

func (p *PrettyPrinter) printAnnotationReference(label string, pkgAlias, annotationName IdentifierNode, expr BLangExpression) {
	p.StartNode()
	p.PrintString(label)
	if annotationName != nil {
		p.printQualifiedIdentifier(pkgAlias, annotationName)
	}
	p.indentLevel++
	if expr != nil {
		p.PrintInner(expr.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printTypedescExpr() {
	p.StartNode()
	p.PrintString("typedesc-expr")
	p.EndNode()
}

// Binary and complex expression printers
func (p *PrettyPrinter) printBinaryExpr(node *BLangBinaryExpr) {
	p.StartNode()
	p.PrintString("binary-expr")
	p.printOperatorKind(node.OpKind)
	p.indentLevel++
	p.PrintInner(node.LhsExpr.(BLangNode))
	p.PrintInner(node.RhsExpr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printTernaryExpr(node *BLangTernaryExpr) {
	p.StartNode()
	p.PrintString("ternary-expr")
	p.indentLevel++
	p.PrintInner(node.Condition.(BLangNode))
	p.PrintInner(node.ThenExpr.(BLangNode))
	p.PrintInner(node.ElseExpr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printNilConditionalExpr(node *BLangNilConditionalExpr) {
	p.StartNode()
	p.PrintString("nil-conditional-expr")
	p.indentLevel++
	p.PrintInner(node.LhsExpr.(BLangNode))
	p.PrintInner(node.RhsExpr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printInvocation(node *BLangInvocation) {
	p.StartNode()
	p.PrintString("invocation")

	// Print function name with optional package alias
	p.printQualifiedIdentifier(node.PkgAlias, node.Name)

	// Print expression for method calls if present
	if node.Expr != nil {
		p.PrintString("expr:")
		p.indentLevel++
		p.PrintInner(node.Expr.(BLangNode))
		p.indentLevel--
	}

	// Print arguments if present
	p.PrintString("(")
	if len(node.ArgExprs) > 0 {
		p.indentLevel++
		for _, arg := range node.ArgExprs {
			p.PrintInner(arg.(BLangNode))
		}
		p.indentLevel--
	}
	p.printSticky(")")

	p.EndNode()
}

func (p *PrettyPrinter) printResourcePathParamSegment(kind string, seg *BLangResourcePathSegment) {
	p.StartNode()
	p.printInlineNode(kind, seg)
	p.PrintString(seg.Name)
	if seg.ParamType != nil {
		p.indentLevel++
		p.PrintInner(seg.ParamType.(BLangNode))
		p.indentLevel--
	}
	p.EndNode()
}

func (p *PrettyPrinter) printResourcePath(path []BLangResourcePathSegment) {
	for i := range path {
		seg := &path[i]
		switch seg.Kind {
		case ResourcePathSegmentName:
			p.printInlineNode("name:"+seg.Name, seg)
		case ResourcePathSegmentParam:
			p.printResourcePathParamSegment("param", seg)
		case ResourcePathSegmentParamRest:
			p.printResourcePathParamSegment("rest", seg)
		}
	}
}

func (p *PrettyPrinter) printResourceMethod(node *BLangResourceMethod) {
	p.StartNode()
	p.PrintString("resource-function")
	p.printIdentifier(node.Name)
	p.indentLevel++
	p.printResourcePath(node.ResourcePath)
	params := node.GetParameters()
	for i := range params {
		p.PrintInner(&params[i])
	}
	if node.RestParam != nil {
		p.PrintInner(node.RestParam)
	}
	if node.GetReturnTypeDescriptor() != nil {
		p.PrintInner(node.GetReturnTypeDescriptor())
	}
	if node.Body != nil {
		p.PrintInner(node.Body.(BLangNode))
	}
	p.printAnnotationAttachments(node)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printClientResourceAccessAction(node *BLangClientResourceAccessAction) {
	p.StartNode()
	p.PrintString("client-resource-access")
	p.PrintString(node.MethodName)
	p.indentLevel++
	if node.Expr != nil {
		p.PrintString("expr:")
		p.PrintInner(node.Expr)
	}
	for i := range node.Path {
		seg := &node.Path[i]
		switch seg.Kind {
		case ResourceAccessSegmentName:
			p.printInlineNode("name:"+seg.Name, seg)
		case ResourceAccessSegmentComputed:
			p.printInlineNode("computed:", seg)
			p.PrintInner(seg.Expr)
		}
	}
	for _, arg := range node.ArgExprs {
		p.PrintInner(arg)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printStartAction(node *BLangStartAction) {
	p.StartNode()
	p.PrintString("start-action")
	p.indentLevel++
	if node.IsIsolated {
		p.PrintString("isolated")
	}
	if node.Call != nil {
		p.PrintInner(node.Call)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printSingleWaitAction(node *BLangSingleWaitAction) {
	p.StartNode()
	p.PrintString("single-wait-action")
	p.indentLevel++
	p.PrintInner(node.FutureExpr)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printAlternateWaitAction(node *BLangAlternateWaitAction) {
	p.StartNode()
	p.PrintString("alternate-wait-action")
	p.indentLevel++
	for _, futureExpr := range node.FutureExprs {
		p.PrintInner(futureExpr)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMultipleWaitAction(node *BLangMultipleWaitAction) {
	p.StartNode()
	p.PrintString("multiple-wait-action")
	p.indentLevel++
	for i, futureExpr := range node.FutureExprs {
		p.PrintString(node.FieldNames[i])
		p.PrintInner(futureExpr)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printRemoteMethodCallAction(node *BLangRemoteMethodCallAction) {
	p.StartNode()
	p.PrintString("remote-method-call")
	p.printIdentifier(node.Name)

	if node.Expr != nil {
		p.PrintString("expr:")
		p.indentLevel++
		p.PrintInner(node.Expr.(BLangNode))
		p.indentLevel--
	}

	p.PrintString("(")
	if len(node.ArgExprs) > 0 {
		p.indentLevel++
		for _, arg := range node.ArgExprs {
			p.PrintInner(arg.(BLangNode))
		}
		p.indentLevel--
	}
	p.printSticky(")")

	p.EndNode()
}

func (p *PrettyPrinter) printNamedArgsExpression(node *BLangNamedArgsExpression) {
	p.StartNode()
	p.PrintString("named-arg")
	p.printIdentifier(node.Name)
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Statement printers
func (p *PrettyPrinter) printExpressionStmt(node *BLangExpressionStmt) {
	p.StartNode()
	p.PrintString("expression-stmt")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printReturn(node *BLangReturn) {
	p.StartNode()
	p.PrintString("return")
	if node.Expr != nil {
		p.indentLevel++
		p.PrintInner(node.Expr.(BLangNode))
		p.indentLevel--
	}
	p.EndNode()
}

func (p *PrettyPrinter) printPanic(node *BLangPanic) {
	p.StartNode()
	p.PrintString("panic")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printBlockStmt(node *BLangBlockStmt) {
	p.StartNode()
	p.PrintString("block-stmt")
	p.indentLevel++
	for _, stmt := range node.Stmts {
		p.PrintInner(stmt.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printIf(node *BLangIf) {
	p.StartNode()
	p.PrintString("if")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.PrintInner(&node.Body)
	p.PrintString("(")
	if node.ElseStmt != nil {
		p.PrintInner(node.ElseStmt.(BLangNode))
	}
	p.printSticky(")")
	p.indentLevel--
	p.EndNode()
}

// Type node printers
func (p *PrettyPrinter) printValueType(node *BLangValueType) {
	p.StartNode()
	p.PrintString("value-type")
	p.printTypeKind(node.TypeKind)
	p.EndNode()
}

func (p *PrettyPrinter) printBuiltInRefTypeNode(node *BLangBuiltInRefTypeNode) {
	p.StartNode()
	p.PrintString("builtin-ref-type")
	p.printTypeKind(node.TypeKind)
	p.EndNode()
}

// Variable and function body printers
func (p *PrettyPrinter) printVariable(node *BLangVariable) {
	p.StartNode()
	p.PrintString("variable")
	p.printIdentifier(node.Name)
	if node.TypeNode() != nil {
		p.PrintString("(type")
		p.indentLevel++
		p.PrintInner(node.TypeNode().(BLangNode))
		p.indentLevel--
		p.printSticky(")")
	}
	if node.Expr != nil {
		p.PrintString("(expr")
		p.indentLevel++
		p.PrintInner(node.Expr.(BLangNode))
		p.indentLevel--
		p.printSticky(")")
	}
	p.indentLevel++
	p.printAnnotationAttachments(node)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printBlockFunctionBody(node *BLangBlockFunctionBody) {
	p.StartNode()
	p.PrintString("block-function-body")
	p.indentLevel++
	for _, stmt := range node.InitStmts {
		p.PrintInner(stmt.(BLangNode))
	}
	for _, worker := range node.Workers {
		p.PrintInner(worker)
	}
	for _, stmt := range node.Stmts {
		p.PrintInner(stmt.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printNamedWorkerDeclaration(node *BLangNamedWorkerDeclaration) {
	p.StartNode()
	p.PrintString("named-worker")
	p.PrintString(node.Name)

	p.PrintString("(")
	p.indentLevel++
	p.PrintInner(node.ReturnType)
	p.indentLevel--
	p.printSticky(")")

	p.indentLevel++
	p.PrintInner(node.Body)
	p.printAnnotationAttachments(node)
	p.indentLevel--

	p.EndNode()
}

func (p *PrettyPrinter) printExprFunctionBody(node *BLangExprFunctionBody) {
	p.StartNode()
	p.PrintString("expr-function-body")
	if node.Expr != nil {
		p.indentLevel++
		p.PrintInner(node.Expr.(BLangNode))
		p.indentLevel--
	}
	p.EndNode()
}

// Function printer
func (p *PrettyPrinter) printFunction(node *BLangFunction) {
	p.StartNode()
	p.PrintString("function")

	// Print function name
	p.printIdentifier(node.Name)

	// Print markdown documentation if present
	if node.MarkdownDocumentationAttachment != nil {
		p.indentLevel++
		p.PrintInner(node.MarkdownDocumentationAttachment)
		p.indentLevel--
	}

	// Print parameters
	p.PrintString("(")
	p.indentLevel++
	params := node.GetParameters()
	for i := range params {
		p.PrintInner(&params[i])
	}
	if node.RestParam != nil {
		p.PrintInner(node.RestParam)
	}
	p.indentLevel--
	p.printSticky(")")

	// Print return type
	p.PrintString("(")
	if node.GetReturnTypeDescriptor() != nil {
		p.indentLevel++
		p.PrintInner(node.GetReturnTypeDescriptor())
		p.indentLevel--
	}
	p.printSticky(")")

	// Print function body if present
	if node.Body != nil {
		p.indentLevel++
		p.PrintInner(node.Body.(BLangNode))
		p.indentLevel--
	}
	p.indentLevel++
	p.printAnnotationAttachments(node)
	p.indentLevel--

	p.EndNode()
}

// Unary expression printer
func (p *PrettyPrinter) printUnaryExpr(node *BLangUnaryExpr) {
	p.StartNode()
	p.PrintString("unary-expr")
	p.printOperatorKind(node.Operator)
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Variable definition printer
func (p *PrettyPrinter) printVariableDef(node *BLangVariableDef) {
	p.StartNode()
	p.PrintString("var-def")
	p.indentLevel++
	p.PrintInner(node.Var)
	if node.Pattern != nil {
		p.PrintInner(node.Pattern.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printConfigurableDefaultExpr(node *BLangConfigurableDefaultExpr) {
	p.StartNode()
	p.PrintString("configurable-default")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Grouped expression printer
func (p *PrettyPrinter) printGroupExpr(node *BLangGroupExpr) {
	p.StartNode()
	p.PrintString("group-expr")
	p.indentLevel++
	p.PrintInner(node.Expression.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printTypeConversionExpr(node *BLangTypeConversionExpr) {
	p.StartNode()
	p.PrintString("type-conversion-expr")
	p.indentLevel++
	p.PrintInner(node.Expression.(BLangNode))
	if node.TypeDescriptor != nil {
		p.PrintInner(node.TypeDescriptor.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printTypeTestExpr(node *BLangTypeTestExpr) {
	p.StartNode()
	if node.isNegation {
		p.PrintString("type-test-expr !is")
	} else {
		p.PrintString("type-test-expr is")
	}
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	if node.TestedType.TypeDescriptor != nil {
		p.PrintInner(node.TestedType.TypeDescriptor.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printQueryExpr(node *BLangQueryExpr) {
	p.StartNode()
	p.PrintString("query-expr")
	p.indentLevel++
	for i := range node.QueryClauseList {
		p.PrintInner(node.QueryClauseList[i])
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printFromClause(node *BLangFromClause) {
	p.StartNode()
	p.PrintString("from-clause")
	p.indentLevel++
	if node.VariableDefinitionNode != nil {
		p.PrintInner(node.VariableDefinitionNode)
	}
	if node.Collection != nil {
		p.PrintInner(node.Collection)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printJoinClause(node *BLangJoinClause) {
	p.StartNode()
	if node.IsOuterJoinFlag {
		p.PrintString("join-clause outer")
	} else {
		p.PrintString("join-clause")
	}
	p.indentLevel++
	if node.VariableDefinitionNode != nil {
		p.PrintInner(node.VariableDefinitionNode)
	}
	if node.Collection != nil {
		p.PrintInner(node.Collection)
	}
	if node.OnClause.OnExpr != nil || node.OnClause.EqualsExpr != nil {
		p.PrintInner(&node.OnClause)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printLetClause(node *BLangLetClause) {
	p.StartNode()
	p.PrintString("let-clause")
	p.indentLevel++
	for i := range node.LetVarDeclarations {
		p.PrintInner(&node.LetVarDeclarations[i])
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printOnClause(node *BLangOnClause) {
	p.StartNode()
	p.PrintString("on-clause")
	p.indentLevel++
	if node.OnExpr != nil {
		p.PrintInner(node.OnExpr)
	}
	if node.EqualsExpr != nil {
		p.PrintInner(node.EqualsExpr)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printWhereClause(node *BLangWhereClause) {
	p.StartNode()
	p.PrintString("where-clause")
	p.indentLevel++
	if node.Expression != nil {
		p.PrintInner(node.Expression)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printGroupByClause(node *BLangGroupByClause) {
	p.StartNode()
	p.PrintString("group-by-clause")
	p.indentLevel++
	for _, groupingKey := range node.GetGroupingKeyList() {
		p.PrintInner(groupingKey)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printGroupingKey(node *BLangGroupingKey) {
	p.StartNode()
	p.PrintString("grouping-key")
	p.indentLevel++
	if groupingKey := node.GetGroupingKey(); groupingKey != nil {
		p.PrintInner(groupingKey.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printLimitClause(node *BLangLimitClause) {
	p.StartNode()
	p.PrintString("limit-clause")
	p.indentLevel++
	if node.Expression != nil {
		p.PrintInner(node.Expression)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printOrderByClause(node *BLangOrderByClause) {
	p.StartNode()
	p.PrintString("order-by-clause")
	p.indentLevel++
	for i := range node.OrderByKeyList {
		p.PrintInner(&node.OrderByKeyList[i])
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printOrderKey(node *BLangOrderKey) {
	p.StartNode()
	p.PrintString("order-key")
	if node.IsDescending {
		p.PrintString("descending")
	} else {
		p.PrintString("ascending")
	}
	p.indentLevel++
	if node.Expression != nil {
		p.PrintInner(node.Expression)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printSelectClause(node *BLangSelectClause) {
	p.StartNode()
	p.PrintString("select-clause")
	p.indentLevel++
	if node.Expression != nil {
		p.PrintInner(node.Expression)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printOnConflictClause(node *BLangOnConflictClause) {
	p.StartNode()
	p.PrintString("on-conflict-clause")
	p.indentLevel++
	if node.Expression != nil {
		p.PrintInner(node.Expression)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printCollectClause(node *BLangCollectClause) {
	p.StartNode()
	p.PrintString("collect-clause")
	p.indentLevel++
	if node.Expression != nil {
		p.PrintInner(node.Expression.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

// While loop printer
func (p *PrettyPrinter) printWhile(node *BLangWhile) {
	p.StartNode()
	p.PrintString("while")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.PrintInner(&node.Body)
	if diagnostics.LocationHasSource(node.OnFailClause.GetPosition()) {
		p.PrintInner(&node.OnFailClause)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printLock(node *BLangLock) {
	p.StartNode()
	p.PrintString("lock")
	p.indentLevel++
	p.PrintInner(&node.Body)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printForeach(node *BLangForeach) {
	p.StartNode()
	p.PrintString("foreach")
	p.indentLevel++
	if node.VariableDef != nil {
		p.PrintInner(node.VariableDef)
	}
	if node.Collection != nil {
		p.PrintInner(node.Collection.(BLangNode))
	}
	p.PrintInner(&node.Body)
	if node.OnFailClause != nil && diagnostics.LocationHasSource(node.OnFailClause.GetPosition()) {
		p.PrintInner(node.OnFailClause)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printOnFailClause(node *BLangOnFailClause) {
	p.StartNode()
	p.PrintString("on-fail")
	p.indentLevel++
	if node.VariableDefinitionNode != nil {
		p.PrintInner(node.VariableDefinitionNode)
	}
	if node.Body != nil {
		p.PrintInner(node.Body)
	}
	p.indentLevel--
	p.EndNode()
}

// Array type printer
func (p *PrettyPrinter) printArrayType(node *BLangArrayType) {
	p.StartNode()
	p.PrintString("array-type")
	p.indentLevel++
	p.PrintInner(node.Elemtype.TypeDescriptor.(BLangNode))
	if node.Dimensions > 0 {
		p.PrintString(fmt.Sprintf("dimensions: %d", node.Dimensions))
	}
	p.PrintString("(")
	if len(node.Sizes) > 0 {
		for _, size := range node.Sizes {
			p.printSticky("[")
			if size != nil {
				p.PrintInner(size.(BLangNode))
			}
			p.printSticky("]")
		}
	}
	p.printSticky(")")
	p.indentLevel--
	p.EndNode()
}

// Constant declaration printer
func (p *PrettyPrinter) printConstant(node *BLangVariable) {
	p.StartNode()
	p.PrintString("const")
	p.printIdentifier(node.Name)
	if node.Flags().Has(model.FlagEnumMember) {
		p.PrintString("enum-member")
	}

	// Print markdown documentation if present
	if node.MarkdownDocumentationAttachment != nil {
		p.indentLevel++
		p.PrintInner(node.MarkdownDocumentationAttachment)
		p.indentLevel--
		p.addSpaceBeforeNode = true
	}

	p.PrintString("(")
	if node.TypeNode() != nil {
		p.indentLevel++
		p.PrintInner(node.TypeNode().(BLangNode))
		p.indentLevel--
	}
	p.printSticky(")")
	p.PrintString("(")
	if node.Expr != nil {
		p.indentLevel++
		p.PrintInner(node.Expr.(BLangNode))
		p.indentLevel--
	}
	p.printSticky(")")
	p.indentLevel++
	p.printAnnotationAttachments(node)
	p.indentLevel--
	p.EndNode()
}

// Break statement printer
func (p *PrettyPrinter) printBreak() {
	p.StartNode()
	p.PrintString("break")
	p.EndNode()
}

// Continue statement printer
func (p *PrettyPrinter) printContinue() {
	p.StartNode()
	p.PrintString("continue")
	p.EndNode()
}

// Assignment statement printer
func (p *PrettyPrinter) printAssignment(node *BLangAssignment) {
	p.StartNode()
	p.PrintString("assignment")
	p.indentLevel++
	p.PrintInner(node.VarRef.(BLangNode))
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Index-based access expression printer
func (p *PrettyPrinter) printIndexBasedAccess(node *BLangIndexBasedAccess) {
	p.StartNode()
	p.PrintString("index-based-access")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.PrintInner(node.IndexExpr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// List constructor expression printer
func (p *PrettyPrinter) printListConstructorExpr(node *BLangListConstructorExpr) {
	p.StartNode()
	p.PrintString("list-constructor-expr")
	p.indentLevel++
	for _, expr := range node.Exprs {
		p.PrintInner(expr.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMappingConstructor(node *BLangMappingConstructorExpr) {
	p.StartNode()
	p.PrintString("mapping-constructor-expr")
	p.indentLevel++
	p.printReadonlyFields(node.ReadonlyFields)
	for _, f := range node.Fields {
		p.PrintInner(f.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMappingSpreadField(node *BLangMappingSpreadField) {
	p.StartNode()
	p.PrintString("mapping-spread-field")
	p.indentLevel++
	if node.Expr != nil {
		p.PrintInner(node.Expr.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printAnnotation(node *BLangAnnotation) {
	p.StartNode()
	p.PrintString("annotation")
	if node.Name != nil {
		p.printIdentifier(node.Name)
	}
	if node.IsPublic() {
		p.PrintString("public")
	}
	if node.IsConst() {
		p.PrintString("const")
	}
	p.indentLevel++
	p.printAnnotationAttachments(node)
	if node.typeDescriptor != nil {
		p.PrintInner(node.typeDescriptor.(BLangNode))
	}
	attachPoints := node.AttachPoints()
	slices.SortFunc(attachPoints, func(a, b AttachPoint) int {
		if a.Point != b.Point {
			return cmp.Compare(a.Point.String(), b.Point.String())
		}
		if a.Source == b.Source {
			return 0
		}
		if a.Source {
			return 1
		}
		return -1
	})
	for _, attachPoint := range attachPoints {
		p.StartNode()
		p.PrintString("attach-point")
		if attachPoint.Source {
			p.PrintString("source")
		}
		p.PrintString(attachPoint.Point.String())
		p.EndNode()
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printAnnotationAttachment(node *BLangAnnotationAttachment) {
	p.printAnnotationReference("annotation-attachment", node.PkgAlias, node.AnnotationName, node.Expr)
}

func (p *PrettyPrinter) printReadonlyFields(names []string) {
	if len(names) == 0 {
		return
	}
	p.StartNode()
	p.PrintString("readonly-fields")
	for _, name := range names {
		p.PrintString(name)
	}
	p.EndNode()
}

// Mapping key-value field printer: prints as (key-value (key) (value)) or (computed-key-value (key) (value))
func (p *PrettyPrinter) printMappingKeyValueField(kv *BLangMappingKeyValueField) {
	p.StartNode()
	if kv.Key != nil && kv.Key.Kind == MappingKeyComputed {
		p.PrintString("computed-key-value")
	} else {
		p.PrintString("key-value")
	}
	p.indentLevel++
	if kv.Key != nil && kv.Key.Expr != nil {
		p.StartNode()
		p.printInlineNode("key", kv.Key)
		p.indentLevel++
		p.PrintInner(kv.Key.Expr.(BLangNode))
		p.indentLevel--
		p.EndNode()
	}
	if kv.ValueExpr != nil {
		p.PrintInner(kv.ValueExpr.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

// Wildcard binding pattern printer
func (p *PrettyPrinter) printWildCardBindingPattern() {
	p.StartNode()
	p.PrintString("wildcard-binding-pattern")
	p.EndNode()
}

func (p *PrettyPrinter) printCaptureBindingPattern(node *BLangCaptureBindingPattern) {
	p.StartNode()
	p.PrintString("capture-binding-pattern")
	p.indentLevel++
	p.printPatternTarget(node.Var, node.Ref)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printListBindingPattern(node *BLangListBindingPattern) {
	p.StartNode()
	p.PrintString("list-binding-pattern")
	p.indentLevel++
	for _, member := range node.Members {
		p.PrintInner(member.(BLangNode))
	}
	if node.Rest != nil {
		p.PrintInner(node.Rest)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMappingBindingPattern(node *BLangMappingBindingPattern) {
	p.StartNode()
	p.PrintString("mapping-binding-pattern")
	p.indentLevel++
	for _, field := range node.Fields {
		p.PrintInner(field)
	}
	if node.Rest != nil {
		p.PrintInner(node.Rest)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printFieldBindingPattern(node *BLangFieldBindingPattern) {
	p.StartNode()
	p.PrintString("field-binding-pattern")
	p.printIdentifier(&node.FieldName)
	p.indentLevel++
	p.PrintInner(node.Pattern.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printErrorBindingPattern(node *BLangErrorBindingPattern) {
	p.StartNode()
	p.PrintString("error-binding-pattern")
	p.indentLevel++
	if node.TypeRef != nil {
		p.PrintInner(node.TypeRef)
	}
	p.PrintInner(node.Message.(BLangNode))
	if node.Cause != nil {
		p.PrintInner(node.Cause.(BLangNode))
	}
	for _, field := range node.Fields {
		p.PrintInner(field)
	}
	if node.Rest != nil {
		p.PrintInner(node.Rest)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printNamedArgBindingPattern(node *BLangNamedArgBindingPattern) {
	p.StartNode()
	p.PrintString("named-arg-binding-pattern")
	p.printIdentifier(node.ArgName)
	p.indentLevel++
	p.PrintInner(node.BindingPattern.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printRestBindingPattern(node *BLangRestBindingPattern) {
	p.StartNode()
	p.PrintString("rest-binding-pattern")
	p.indentLevel++
	p.printPatternTarget(node.Var, node.Ref)
	p.indentLevel--
	p.EndNode()
}

// printPatternTarget prints the variable a capture or rest binding pattern declares, or the reference it assigns.
func (p *PrettyPrinter) printPatternTarget(variable *BLangVariable, ref *BLangVarRef) {
	if variable != nil {
		p.PrintInner(variable)
	} else {
		p.PrintInner(ref)
	}
}

func (p *PrettyPrinter) printDestructuringAssignment(node *BLangDestructuringAssignment) {
	p.StartNode()
	p.PrintString("destructuring-assignment")
	p.indentLevel++
	p.PrintInner(node.Pattern.(BLangNode))
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Finite type node printer
func (p *PrettyPrinter) printFiniteTypeNode(node *BLangFiniteTypeNode) {
	p.StartNode()
	p.PrintString("finite-type")
	p.indentLevel++
	for _, value := range node.ValueSpace {
		p.PrintInner(value.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

// Union type node printer
func (p *PrettyPrinter) printUnionTypeNode(node *BLangUnionTypeNode) {
	p.StartNode()
	p.PrintString("union-type")
	p.indentLevel++
	p.PrintInner(node.lhs.TypeDescriptor.(BLangNode))
	p.PrintInner(node.rhs.TypeDescriptor.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Intersection type node printer
func (p *PrettyPrinter) printIntersectionTypeNode(node *BLangIntersectionTypeNode) {
	p.StartNode()
	p.PrintString("intersection-type")
	p.indentLevel++
	p.PrintInner(node.lhs.TypeDescriptor.(BLangNode))
	p.PrintInner(node.rhs.TypeDescriptor.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Markdown documentation printers
func (p *PrettyPrinter) printMarkdownDocumentation(node *BLangMarkdownDocumentation) {
	p.StartNode()
	p.PrintString("md-doc")
	p.indentLevel++

	// Print documentation lines
	if len(node.DocumentationLines) > 0 {
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		p.buffer.WriteString("(doc-lines")
		p.addSpaceBeforeNode = false
		p.indentLevel++
		for i := range node.DocumentationLines {
			p.PrintInner(&node.DocumentationLines[i])
		}
		p.indentLevel--
		p.buffer.WriteString(")")
		p.addSpaceBeforeNode = false
	}

	// Print parameters
	if len(node.Parameters) > 0 {
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		p.buffer.WriteString("(params")
		p.addSpaceBeforeNode = false
		p.indentLevel++
		for i := range node.Parameters {
			p.PrintInner(&node.Parameters[i])
		}
		p.indentLevel--
		p.buffer.WriteString(")")
		p.addSpaceBeforeNode = false
	}

	// Print return parameter
	if node.ReturnParameter != nil {
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		p.buffer.WriteString("(return-param")
		p.addSpaceBeforeNode = false
		p.indentLevel++
		p.PrintInner(node.ReturnParameter)
		p.indentLevel--
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		p.buffer.WriteString(")")
		p.addSpaceBeforeNode = false
	}

	// Print deprecation documentation
	if node.DeprecationDocumentation != nil {
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		p.buffer.WriteString("(deprec-doc")
		p.addSpaceBeforeNode = false
		p.indentLevel++
		p.PrintInner(node.DeprecationDocumentation)
		p.indentLevel--
		p.buffer.WriteString(")")
		p.addSpaceBeforeNode = false
	}

	if node.DeprecatedParametersDocumentation != nil {
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		p.buffer.WriteString("(deprec-params-doc")
		p.addSpaceBeforeNode = false
		p.indentLevel++
		p.PrintInner(node.DeprecatedParametersDocumentation)
		p.indentLevel--
		p.buffer.WriteString(")")
		p.addSpaceBeforeNode = false
	}

	// Print references
	if len(node.References) > 0 {
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		p.buffer.WriteString("(references")
		p.addSpaceBeforeNode = false
		p.indentLevel++
		for i := range node.References {
			p.PrintInner(&node.References[i])
		}
		p.indentLevel--
		p.buffer.WriteString(")")
		p.addSpaceBeforeNode = false
	}

	p.indentLevel--
	p.buffer.WriteString(")")
	p.addSpaceBeforeNode = true
}

// Error type node printer
func (p *PrettyPrinter) printErrorTypeNode(node *BLangErrorTypeNode) {
	p.StartNode()
	p.PrintString("error-type")
	if !node.IsTop() {
		p.indentLevel++
		p.PrintInner(node.DetailType.TypeDescriptor.(BLangNode))
		p.indentLevel--
	}
	p.EndNode()
}

func (p *PrettyPrinter) printMarkdownDocumentationLine(node *BLangMarkdownDocumentationLine) {
	p.StartNode()
	p.PrintString("md-doc-line")
	p.PrintString(fmt.Sprintf("\"%s\"", strings.ReplaceAll(node.Text, "\"", "\\\"")))
	p.EndNode()
}

func (p *PrettyPrinter) printQuotedLines(label string, lines []string) {
	if len(lines) == 0 {
		return
	}
	p.buffer.WriteString("\n")
	for i := 0; i < p.indentLevel; i++ {
		p.buffer.WriteString("  ")
	}
	p.buffer.WriteString("(" + label)
	p.addSpaceBeforeNode = false
	p.indentLevel++
	for _, line := range lines {
		p.buffer.WriteString("\n")
		for i := 0; i < p.indentLevel; i++ {
			p.buffer.WriteString("  ")
		}
		fmt.Fprintf(&p.buffer, "\"%s\"", strings.ReplaceAll(line, "\"", "\\\""))
		p.addSpaceBeforeNode = false
	}
	p.indentLevel--
	p.buffer.WriteString(")")
	p.addSpaceBeforeNode = false
}

func (p *PrettyPrinter) printMarkdownParameterDocumentation(node *BLangMarkdownParameterDocumentation) {
	p.StartNode()
	p.PrintString("md-param-doc")
	p.indentLevel++

	// Print parameter name
	if node.ParameterName != nil {
		p.PrintString("(param-name")
		p.printIdentifier(node.ParameterName)
		p.printSticky(")")
	}

	p.printQuotedLines("doc-lines", node.ParameterDocumentationLines)

	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMarkdownReturnParameterDocumentation(node *BLangMarkdownReturnParameterDocumentation) {
	p.StartNode()
	p.PrintString("md-return-param-doc")
	p.indentLevel++

	p.printQuotedLines("doc-lines", node.ReturnParameterDocumentationLines)

	// Print return type if present
	if node.ReturnType != nil {
		p.PrintString("(return-type")
		p.indentLevel++
		p.PrintInner(node.ReturnType)
		p.indentLevel--
		p.printSticky(")")
	}

	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMarkDownDeprecationDocumentation(node *BLangMarkDownDeprecationDocumentation) {
	p.StartNode()
	p.PrintString("md-deprec-doc")
	p.indentLevel++

	p.printQuotedLines("doc-lines", node.DeprecationDocumentationLines)

	p.printQuotedLines("deprec-lines", node.DeprecationLines)

	if node.IsCorrectDeprecationLine {
		p.PrintString("is-correct-deprec-line")
	}

	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMarkDownDeprecatedParametersDocumentation(node *BLangMarkDownDeprecatedParametersDocumentation) {
	p.StartNode()
	p.PrintString("md-deprec-params-doc")
	p.indentLevel++

	// Print deprecated parameters
	if len(node.Parameters) > 0 {
		p.PrintString("(params")
		p.indentLevel++
		for i := range node.Parameters {
			p.PrintInner(&node.Parameters[i])
		}
		p.indentLevel--
		p.printSticky(")")
	}

	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMarkdownReferenceDocumentation(node *BLangMarkdownReferenceDocumentation) {
	p.StartNode()
	p.PrintString("md-ref-doc")
	p.indentLevel++

	// Print reference type
	p.PrintString("(type")
	p.PrintString(string(node.Type))
	p.printSticky(")")

	// Print qualifier if present
	if node.Qualifier != "" {
		p.PrintString("(qualifier")
		p.PrintString(fmt.Sprintf("\"%s\"", strings.ReplaceAll(node.Qualifier, "\"", "\\\"")))
		p.printSticky(")")
	}

	// Print type name if present
	if node.TypeName != "" {
		p.PrintString("(type-name")
		p.PrintString(fmt.Sprintf("\"%s\"", strings.ReplaceAll(node.TypeName, "\"", "\\\"")))
		p.printSticky(")")
	}

	// Print identifier if present
	if node.Identifier != "" {
		p.PrintString("(identifier")
		p.PrintString(fmt.Sprintf("\"%s\"", strings.ReplaceAll(node.Identifier, "\"", "\\\"")))
		p.printSticky(")")
	}

	// Print reference name
	if node.ReferenceName != "" {
		p.PrintString("(reference-name")
		p.PrintString(fmt.Sprintf("\"%s\"", strings.ReplaceAll(node.ReferenceName, "\"", "\\\"")))
		p.printSticky(")")
	}

	if node.HasParserWarnings {
		p.PrintString("has-parser-warnings")
	}

	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printStreamType(node *BLangStreamType) {
	p.StartNode()
	p.PrintString("stream-type")
	p.indentLevel++
	if node.ValueType.TypeDescriptor != nil {
		p.PrintInner(node.ValueType.TypeDescriptor.(BLangNode))
	}
	if node.CompletionType.TypeDescriptor != nil {
		p.PrintInner(node.CompletionType.TypeDescriptor.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printTableType(node *BLangTableType) {
	p.StartNode()
	p.PrintString("table-type")
	p.indentLevel++
	if node.Row.TypeDescriptor != nil {
		p.PrintInner(node.Row.TypeDescriptor.(BLangNode))
	}
	if node.HasKeySpecifier() {
		p.printKeySpecifier(node.KeySpecifier)
	}
	if node.HasKeyConstraint() && node.KeyConstraint.TypeDescriptor != nil {
		p.StartNode()
		p.PrintString("key-constraint")
		p.indentLevel++
		p.PrintInner(node.KeyConstraint.TypeDescriptor.(BLangNode))
		p.indentLevel--
		p.EndNode()
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printKeySpecifier(names []string) {
	p.StartNode()
	p.PrintString("key-specifier")
	for _, name := range names {
		p.PrintString(name)
	}
	p.EndNode()
}

func (p *PrettyPrinter) printTableConstructor(node *BLangTableConstructorExpr) {
	p.StartNode()
	p.PrintString("table-constructor-expr")
	p.indentLevel++
	if node.HasKeySpecifier {
		p.printKeySpecifier(node.KeySpecifier)
	}
	for _, row := range node.Rows {
		p.PrintInner(row)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printConstrainedType(node *BLangConstrainedType) {
	p.StartNode()
	p.PrintString("constrained-type")
	p.indentLevel++
	if node.BaseType.TypeDescriptor != nil {
		p.PrintInner(node.BaseType.TypeDescriptor.(BLangNode))
	}
	if node.Constraint.TypeDescriptor != nil {
		p.PrintInner(node.Constraint.TypeDescriptor.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

// Type definition printer
func (p *PrettyPrinter) printTypeDefinition(node *BLangTypeDefinition) {
	p.StartNode()
	p.PrintString("type-definition")
	if node.Name != nil {
		p.printIdentifier(node.Name)
	}
	if node.IsEnum() {
		p.PrintString("enum")
	}
	p.indentLevel++
	p.printAnnotationAttachments(node)
	if node.GetTypeData().TypeDescriptor != nil {
		p.PrintInner(node.GetTypeData().TypeDescriptor.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

// Tuple type node printer
func (p *PrettyPrinter) printTupleTypeNode(node *BLangTupleTypeNode) {
	p.StartNode()
	p.PrintString("tuple-type")
	p.indentLevel++
	for i := range node.Members {
		member := &node.Members[i]
		p.StartNode()
		p.printInlineNode("member", member)
		p.indentLevel++
		p.printAnnotationAttachments(member)
		p.PrintInner(member.TypeDesc.(BLangNode))
		p.indentLevel--
		p.EndNode()
	}
	if node.Rest != nil {
		p.PrintString("(rest")
		p.indentLevel++
		p.PrintInner(node.Rest.(BLangNode))
		p.indentLevel--
		p.printSticky(")")
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printRecordType(node *BLangRecordType) {
	p.StartNode()
	p.PrintString("record-type")
	p.indentLevel++
	for _, inclusion := range node.TypeInclusions {
		p.PrintInner(inclusion.(BLangNode))
	}
	for name, field := range node.FieldPtrs() {
		p.StartNode()
		p.printInlineNode("field", field)
		p.PrintString(name)
		if field.IsReadonly() {
			p.PrintString("readonly")
		}
		if field.IsOptional() {
			p.PrintString("optional")
		}
		p.indentLevel++
		p.printAnnotationAttachments(field)
		p.PrintInner(field.Type.(BLangNode))
		if field.Default != nil {
			p.PrintInner(field.Default.Expr.(BLangNode))
		}
		p.indentLevel--
		p.EndNode()
	}
	if node.RestType != nil {
		p.StartNode()
		p.PrintString("rest")
		p.indentLevel++
		p.PrintInner(node.RestType.(BLangNode))
		p.indentLevel--
		p.EndNode()
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printObjectType(node *BLangObjectType) {
	p.StartNode()
	p.PrintString("object-type")
	if node.Isolated {
		p.PrintString("isolated")
	}
	switch node.NetworkQuals {
	case ObjectNetworkQualsNone:
		// No network qualifier to print.
	case ObjectNetworkQualsClient:
		p.PrintString("client")
	case ObjectNetworkQualsService:
		p.PrintString("service")
	}
	p.indentLevel++
	members := slices.SortedFunc(node.Members(), func(a, b ObjectMember) int {
		return cmp.Compare(a.Name(), b.Name())
	})
	for _, member := range members {
		p.PrintInner(member.(BLangNode))
	}
	for _, badNode := range node.BadMembers {
		p.PrintInner(badNode)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printObjectField(node *BObjectField) {
	p.StartNode()
	p.PrintString("field")
	p.PrintString(node.Name())
	if node.IsPublic() {
		p.PrintString("public")
	}
	p.indentLevel++
	p.printAnnotationAttachments(node)
	p.PrintInner(node.Ty.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMethodDecl(node *BMethodDecl) {
	p.StartNode()
	p.PrintString("method-decl")
	if node.MemberKind() == ObjectMemberKindResourceMethod {
		p.PrintString("resource")
		p.PrintString(node.Accessor)
		p.indentLevel++
		p.printResourcePath(node.ResourcePath)
		p.indentLevel--
	} else {
		p.PrintString(node.Name())
	}
	if node.IsPublic() {
		p.PrintString("public")
	}
	p.PrintString("(")
	if len(node.RequiredParams) > 0 {
		p.indentLevel++
		for _, param := range node.RequiredParams {
			p.StartNode()
			p.printInlineNode("param", param)
			if param.Name != nil {
				p.printIdentifier(param.Name)
			}
			p.indentLevel++
			p.PrintInner(param.TypeDesc.(BLangNode))
			if param.InitExpr != nil {
				p.PrintInner(param.InitExpr.(BLangNode))
			}
			p.indentLevel--
			p.EndNode()
		}
		p.indentLevel--
	}
	if node.RestParam != nil {
		p.indentLevel++
		p.PrintInner(node.RestParam)
		p.indentLevel--
	}
	p.printSticky(")")
	p.PrintString("(")
	if node.ReturnTypeDescriptor != nil {
		p.indentLevel++
		p.PrintInner(node.ReturnTypeDescriptor.(BLangNode))
		p.indentLevel--
	}
	p.printSticky(")")
	p.EndNode()
}

// Field-based access expression printer
func (p *PrettyPrinter) printFieldBaseAccess(node *BLangFieldBaseAccess) {
	p.StartNode()
	if node.IsOptionalAccess() {
		p.PrintString("optional-field-based-access")
	} else {
		p.PrintString("field-based-access")
	}
	if node.PkgAlias != nil {
		p.printIdentifier(node.PkgAlias)
		p.printSticky(":")
		p.addSpaceBeforeNode = false
	}
	p.printIdentifier(node.Field)
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Error constructor expression printer
func (p *PrettyPrinter) printErrorConstructorExpr(node *BLangErrorConstructorExpr) {
	p.StartNode()
	p.PrintString("error-constructor-expr")
	if node.ErrorTypeRef != nil {
		p.indentLevel++
		p.PrintInner(node.ErrorTypeRef)
		p.indentLevel--
	}
	p.PrintString("(")
	if len(node.PositionalArgs) > 0 {
		p.indentLevel++
		for _, arg := range node.PositionalArgs {
			p.PrintInner(arg.(BLangNode))
		}
		p.indentLevel--
	}
	p.printSticky(")")
	if len(node.NamedArgs) > 0 {
		p.PrintString("(")
		p.indentLevel++
		for i := range node.NamedArgs {
			p.PrintInner(&node.NamedArgs[i])
		}
		p.indentLevel--
		p.printSticky(")")
	}
	p.EndNode()
}

// Checked expression printer
func (p *PrettyPrinter) printCheckedExpr(node *BLangCheckedExpr) {
	p.StartNode()
	p.PrintString("checked-expr")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

// Check panicked expression printer
func (p *PrettyPrinter) printCheckPanickedExpr(node *BLangCheckPanickedExpr) {
	p.StartNode()
	p.PrintString("check-panicked-expr")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printTrapExpr(node *BLangTrapExpr) {
	p.StartNode()
	p.PrintString("trap-expr")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printClassDefinition(node *BLangClassDefinition) {
	p.StartNode()
	p.PrintString("class-definition")
	if node.IsPublic() {
		p.PrintString("public")
	}
	if node.IsDistinct() {
		p.PrintString("distinct")
	}
	p.printIdentifier(node.Name)
	p.indentLevel++
	p.printAnnotationAttachments(node)
	// Print fields
	for _, field := range node.Fields {
		p.PrintInner(field)
	}
	// Print init function
	if node.InitFunction != nil {
		p.PrintInner(node.InitFunction)
	}
	for _, name := range sortedMethodNames(node.Methods) {
		p.PrintInner(node.Methods[name])
	}
	for _, rm := range node.ResourceMethods {
		p.PrintInner(rm)
	}
	for _, badNode := range node.BadTopLevelNodes {
		p.PrintInner(badNode)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printService(node *BLangService) {
	p.StartNode()
	p.PrintString("service")
	if node.IsIsolated() {
		p.PrintString("isolated")
	}
	if node.GetTypeData().TypeDescriptor != nil {
		p.indentLevel++
		p.PrintInner(node.GetTypeData().TypeDescriptor.(BLangNode))
		p.indentLevel--
	}
	if node.AttachPointLiteral != nil {
		p.indentLevel++
		p.PrintInner(node.AttachPointLiteral)
		p.indentLevel--
	} else if node.AbsoluteResourcePath != nil {
		p.indentLevel++
		p.StartNode()
		p.PrintString("absolute-resource-path")
		if len(node.AbsoluteResourcePath) == 0 {
			p.PrintString("/")
		} else {
			for i := range node.AbsoluteResourcePath {
				p.printIdentifier(&node.AbsoluteResourcePath[i])
			}
		}
		p.EndNode()
		p.indentLevel--
	}
	p.indentLevel++
	p.StartNode()
	p.PrintString("on")
	for _, expr := range node.AttachedExprs {
		p.PrintInner(expr.(BLangNode))
	}
	p.EndNode()
	p.printAnnotationAttachments(node)
	// Print the embedded class members.
	for _, field := range node.Fields {
		p.PrintInner(field)
	}
	if node.InitFunction != nil {
		p.PrintInner(node.InitFunction)
	}
	for _, name := range sortedMethodNames(node.Methods) {
		p.PrintInner(node.Methods[name])
	}
	for _, rm := range node.ResourceMethods {
		p.PrintInner(rm)
	}
	for _, badNode := range node.BadTopLevelNodes {
		p.PrintInner(badNode)
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printNewExpression(node *BLangNewExpression) {
	p.StartNode()
	p.PrintString("new")
	if node.TypeDescriptor != nil {
		p.indentLevel++
		p.PrintInner(node.TypeDescriptor)
		p.indentLevel--
	}
	p.PrintString("(")
	if len(node.ArgsExprs) > 0 {
		p.indentLevel++
		for _, arg := range node.ArgsExprs {
			p.PrintInner(arg.(BLangNode))
		}
		p.indentLevel--
	}
	p.printSticky(")")
	p.EndNode()
}

// Function type printer
func (p *PrettyPrinter) printFunctionType(node *BLangFunctionType) {
	p.StartNode()
	p.PrintString("function-type")
	p.PrintString("(")
	if len(node.RequiredParams) > 0 {
		p.indentLevel++
		for _, param := range node.RequiredParams {
			p.PrintInner(param)
		}
		p.indentLevel--
	}
	if node.RestParam != nil {
		p.indentLevel++
		p.PrintInner(node.RestParam)
		p.indentLevel--
	}
	p.printSticky(")")
	p.PrintString("(")
	if node.ReturnTypeDescriptor != nil {
		p.indentLevel++
		p.PrintInner(node.ReturnTypeDescriptor.(BLangNode))
		p.indentLevel--
	}
	p.printSticky(")")
	p.EndNode()
}

func (p *PrettyPrinter) printLambdaFunction(node *BLangLambdaFunction) {
	p.StartNode()
	p.PrintString("lambda")
	if node.Function != nil {
		p.indentLevel++
		p.PrintInner(node.Function)
		p.indentLevel--
	}
	p.EndNode()
}

func (p *PrettyPrinter) printFunctionTypeParam(node *BLangFunctionTypeParam) {
	p.StartNode()
	p.PrintString("function-type-param")
	if node.Name != nil {
		p.printIdentifier(node.Name)
	}
	p.indentLevel++
	if node.TypeDesc != nil {
		p.PrintInner(node.TypeDesc.(BLangNode))
	}
	if node.InitExpr != nil {
		p.PrintInner(node.InitExpr.(BLangNode))
	}
	p.indentLevel--
	p.EndNode()
}

// User-defined type printer
func (p *PrettyPrinter) printUserDefinedType(node *BLangUserDefinedType) {
	p.StartNode()
	p.PrintString("user-defined-type")
	p.printQualifiedIdentifier(&node.PkgAlias, &node.TypeName)
	p.EndNode()
}

// Match statement printer
func (p *PrettyPrinter) printMatchStatement(node *BLangMatchStatement) {
	p.StartNode()
	p.PrintString("match")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	for i := range node.MatchClauses {
		p.PrintInner(&node.MatchClauses[i])
	}
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printMatchClause(node *BLangMatchClause) {
	p.StartNode()
	p.PrintString("match-clause")
	p.indentLevel++
	// Print patterns
	for _, pattern := range node.Patterns {
		p.PrintInner(pattern.(BLangNode))
	}
	// Print guard if present
	if node.Guard != nil {
		p.StartNode()
		p.PrintString("match-guard")
		p.indentLevel++
		p.PrintInner(node.Guard)
		p.indentLevel--
		p.EndNode()
	}
	p.PrintInner(&node.Body)
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printConstPattern(node *BLangConstPattern) {
	p.StartNode()
	p.PrintString("const-pattern")
	p.indentLevel++
	p.PrintInner(node.Expr.(BLangNode))
	p.indentLevel--
	p.EndNode()
}

func (p *PrettyPrinter) printWildCardMatchPattern() {
	p.StartNode()
	p.PrintString("wildcard-match-pattern")
	p.EndNode()
}
