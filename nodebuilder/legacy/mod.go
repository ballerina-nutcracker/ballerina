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

package legacy

import (
	"fmt"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/st"
)

// GetCompilationUnit builds the AST of a syntax tree, reporting its syntax errors and substituting bad nodes for
// the constructs that contain them.
//
//funcusage:test-hook the comparison test builds the legacy AST until slice 4
func GetCompilationUnit(cx *context.CompilerContext, pkgID *model.PackageID, syntaxTree *st.SyntaxTree) *ast.BLangCompilationUnit {
	span := cx.StartNamedSpan("AST Build", syntaxTree.FilePath())
	defer span.End()
	builder := newNodeBuilder(cx, pkgID, st.Node.TextRange)
	return builder.transformModulePart(syntaxTree.RootNode.(*st.ModulePart))
}

// GetRecoveredCompilationUnit is GetCompilationUnit with node positions that include surrounding minutiae.
//
//funcusage:test-hook the comparison test builds the legacy AST until slice 4
func GetRecoveredCompilationUnit(cx *context.CompilerContext, pkgID *model.PackageID, syntaxTree *st.SyntaxTree) *ast.BLangCompilationUnit {
	span := cx.StartNamedSpan("AST Build (recovered)", syntaxTree.FilePath())
	defer span.End()
	builder := newNodeBuilder(cx, pkgID, st.Node.TextRangeWithMinutiae)
	return builder.transformModulePart(syntaxTree.RootNode.(*st.ModulePart))
}

//funcusage:test-hook the comparison test builds the legacy AST until slice 4
func ToPackageFromCompilationUnits(cx *context.CompilerContext, compilationUnits []*ast.BLangCompilationUnit) *ast.BLangPackage {
	span := cx.StartPackageSpan("Package Assembly", packageAssemblyID(compilationUnits))
	defer span.End()
	pkg := ast.NewBLangPackage()
	for _, compilationUnit := range compilationUnits {
		packageID := compilationUnit.GetPackageID()
		if pkg.PackageID == nil {
			pkg.PackageID = packageID
		} else if packageID != nil && pkg.PackageID != packageID {
			cx.InternalError("compilation units have different package IDs", compilationUnit.GetPosition())
			return pkg
		}
		addCompilationUnitNodesToPackage(cx, pkg, compilationUnit)
	}
	return pkg
}

// packageAssemblyID returns the package identity of the compilation units, or
// nil when there are none.
func packageAssemblyID(compilationUnits []*ast.BLangCompilationUnit) *model.PackageID {
	if len(compilationUnits) == 0 {
		return nil
	}
	return compilationUnits[0].GetPackageID()
}

func addCompilationUnitNodesToPackage(cx *context.CompilerContext, pkg *ast.BLangPackage, compilationUnit *ast.BLangCompilationUnit) {
	for _, node := range compilationUnit.GetTopLevelNodes() {
		switch node := node.(type) {
		case *ast.BLangBadTopLevelNode:
			pkg.BadTopLevelNodes = append(pkg.BadTopLevelNodes, node)
		case *ast.BLangImportPackage:
			pkg.Imports = append(pkg.Imports, node)
		case *ast.BLangVariable:
			if node.IsConstant() {
				pkg.Constants = append(pkg.Constants, node)
			} else {
				pkg.GlobalVars = append(pkg.GlobalVars, node)
			}
		case *ast.BLangService:
			pkg.Services = append(pkg.Services, node)
		case *ast.BLangFunction:
			if compilationUnit.IsTest {
				node.SetTestable()
			}
			if node.Name.GetValue() == "init" {
				pkg.InitFunction = node
			} else {
				pkg.Functions = append(pkg.Functions, node)
			}
		case *ast.BLangTypeDefinition:
			pkg.TypeDefinitions = append(pkg.TypeDefinitions, node)
		case *ast.BLangAnnotation:
			pkg.Annotations = append(pkg.Annotations, node)
		case *ast.BLangXMLNS:
			pkg.XmlnsList = append(pkg.XmlnsList, node)
		case *ast.BLangClassDefinition:
			pkg.ClassDefinitions = append(pkg.ClassDefinitions, node)
		default:
			pos := compilationUnit.GetPosition()
			if node != nil {
				pos = node.GetPosition()
			}
			cx.InternalError(fmt.Sprintf("unexpected top-level node type: %T", node), pos)
			return
		}
	}
}
