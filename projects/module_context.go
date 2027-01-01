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
	"fmt"
	"maps"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"sync"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/bir"
	"github.com/ballerina-nutcracker/ballerina/birgen"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/desugar"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/nodebuilder"
	"github.com/ballerina-nutcracker/ballerina/semantics"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// moduleContext holds internal state for a Module.
// It manages document contexts for source and test documents.
type moduleContext struct {
	project                Project
	moduleID               ModuleID
	moduleDescriptor       ModuleDescriptor
	isDefaultModule        bool
	srcDocContextMap       map[DocumentID]*documentContext
	srcDocIDs              []DocumentID
	testDocContextMap      map[DocumentID]*documentContext
	testSrcDocIDs          []DocumentID
	moduleDescDependencies []ModuleDescriptor

	// Compilation state tracking.
	compilationState  moduleCompilationState
	stateInitialized  bool
	moduleDiagnostics []diagnostics.Diagnostic

	// Compilation artifacts.
	bLangPkg        *ast.BLangPackage
	bPackageSymbol  any // TODO(S3): BPackageSymbol once compiler symbol types are migrated
	compilerCtx     *context.CompilerContext
	importedSymbols map[string]model.ExportedSymbolSpace
	explicitImports []moduleImport
	birPkg          *bir.BIRPackage
	// birGenAttempted distinguishes "never ran" from "ran and failed" (birPkg
	// is nil either way), so generateCodeInternal doesn't retry and duplicate
	// diagnostics.
	birGenAttempted bool
	// birGenDiagStart is the diagnostic count recorded just before BIR generation
	// ran, so a caller that only observes the cached result of an earlier attempt
	// (birGenAttempted already true) can still recover the diagnostics that attempt
	// added, by slicing getDiagnostics() from this index.
	birGenDiagStart int
	birGenWarnStart int

	// compilationUnits and pkgID bridge parseModule (Phase 1a) to
	// resolveSymbolsAndTypes (Phase 1b).
	compilationUnits []*ast.BLangCompilationUnit
	pkgID            *model.PackageID
}

// newModuleContext creates a moduleContext from ModuleConfig.
func newModuleContext(project Project, moduleConfig ModuleConfig, disableSyntaxTree bool) *moduleContext {
	srcDiagKeyPrefix := buildDiagKeyPrefix(project, moduleConfig.ModuleDescriptor(), false)
	testDiagKeyPrefix := buildDiagKeyPrefix(project, moduleConfig.ModuleDescriptor(), true)

	// Build source document context map
	srcDocContextMap := make(map[DocumentID]*documentContext)
	srcDocIDs := make([]DocumentID, 0, len(moduleConfig.SourceDocs()))
	for _, srcDocConfig := range moduleConfig.SourceDocs() {
		docID := srcDocConfig.DocumentID()
		srcDocContextMap[docID] = newDocumentContext(srcDocConfig, disableSyntaxTree, srcDiagKeyPrefix)
		srcDocIDs = append(srcDocIDs, docID)
	}

	// Build test document context map
	testDocContextMap := make(map[DocumentID]*documentContext)
	testSrcDocIDs := make([]DocumentID, 0, len(moduleConfig.TestSourceDocs()))
	for _, testDocConfig := range moduleConfig.TestSourceDocs() {
		docID := testDocConfig.DocumentID()
		testDocContextMap[docID] = newDocumentContext(testDocConfig, disableSyntaxTree, testDiagKeyPrefix)
		testSrcDocIDs = append(testSrcDocIDs, docID)
	}

	// Copy dependencies
	depsCopy := slices.Clone(moduleConfig.Dependencies())

	return &moduleContext{
		project:                project,
		moduleID:               moduleConfig.ModuleID(),
		moduleDescriptor:       moduleConfig.ModuleDescriptor(),
		isDefaultModule:        moduleConfig.IsDefaultModule(),
		srcDocContextMap:       srcDocContextMap,
		srcDocIDs:              srcDocIDs,
		testDocContextMap:      testDocContextMap,
		testSrcDocIDs:          testSrcDocIDs,
		moduleDescDependencies: depsCopy,
		compilerCtx:            context.NewCompilerContext(project.Environment().compilerEnvironment()),
	}
}

// buildDiagKeyPrefix returns the prefix prepended to a document name to form
// a globally-unique DiagnosticEnv key.
//
//   - bala dependency:    "<org>/<moduleName>/<version>::"
//   - workspace member:   "<member-dir>/[modules/<moduleNamePart>/]"
//   - build named module: "modules/<moduleNamePart>/"
//   - default module:     ""
//
// isTest appends "tests/" so a test document's key matches its path on disk.
func buildDiagKeyPrefix(project Project, md ModuleDescriptor, isTest bool) string {
	if project.Kind() == ProjectKindBala {
		return md.Org().Value() + "/" + md.Name().String() + "/" + md.Version().String() + "::"
	}

	prefix := ""
	// Normalize the source root to forward-slash form so DiagnosticEnv keys
	// stay consistent across OSes (project.SourceRoot() may use backslashes
	// on Windows).
	if root := filepath.ToSlash(project.SourceRoot()); root != "" && root != "." {
		// Workspace member (or any project loaded with a non-trivial source root):
		// scope all its files under the source-root directory.
		prefix = root + "/"
	}
	if !md.Name().IsDefaultModuleName() {
		prefix += ModulesDir + "/" + md.Name().ModuleNamePart() + "/"
	}
	if isTest {
		prefix += "tests/"
	}
	return prefix
}

// newModuleContextFromMaps creates a moduleContext directly from document context maps.
// This is used for creating modified module contexts.
// The srcDocIDs and testSrcDocIDs parameters provide deterministic ordering.
func newModuleContextFromMaps(
	project Project,
	moduleID ModuleID,
	moduleDescriptor ModuleDescriptor,
	isDefaultModule bool,
	srcDocIDs []DocumentID,
	testSrcDocIDs []DocumentID,
	srcDocContextMap map[DocumentID]*documentContext,
	testDocContextMap map[DocumentID]*documentContext,
	moduleDescDependencies []ModuleDescriptor,
) *moduleContext {
	if srcDocContextMap == nil {
		srcDocContextMap = make(map[DocumentID]*documentContext)
	}
	if testDocContextMap == nil {
		testDocContextMap = make(map[DocumentID]*documentContext)
	}

	return &moduleContext{
		project:                project,
		moduleID:               moduleID,
		moduleDescriptor:       moduleDescriptor,
		isDefaultModule:        isDefaultModule,
		srcDocContextMap:       srcDocContextMap,
		srcDocIDs:              srcDocIDs,
		testDocContextMap:      testDocContextMap,
		testSrcDocIDs:          testSrcDocIDs,
		moduleDescDependencies: slices.Clone(moduleDescDependencies),
		compilerCtx:            context.NewCompilerContext(project.Environment().compilerEnvironment()),
	}
}

// getModuleID returns the module identifier.
func (m *moduleContext) getModuleID() ModuleID {
	return m.moduleID
}

// getDescriptor returns the module descriptor.
func (m *moduleContext) getDescriptor() ModuleDescriptor {
	return m.moduleDescriptor
}

// getModuleName returns the module name.
func (m *moduleContext) getModuleName() ModuleName {
	return m.moduleDescriptor.Name()
}

// getSrcDocumentIDs returns a defensive copy of source document IDs.
func (m *moduleContext) getSrcDocumentIDs() []DocumentID {
	return slices.Clone(m.srcDocIDs)
}

// getTestSrcDocumentIDs returns a defensive copy of test document IDs.
func (m *moduleContext) getTestSrcDocumentIDs() []DocumentID {
	return slices.Clone(m.testSrcDocIDs)
}

// getDocumentContext returns the context for a document.
// It searches both source and test document maps.
func (m *moduleContext) getDocumentContext(documentID DocumentID) *documentContext {
	if ctx, ok := m.srcDocContextMap[documentID]; ok {
		return ctx
	}
	return m.testDocContextMap[documentID]
}

// getSrcDocContextMap returns the source document context map.
// This returns a shallow copy of the map.
func (m *moduleContext) getSrcDocContextMap() map[DocumentID]*documentContext {
	return maps.Clone(m.srcDocContextMap)
}

// getTestDocContextMap returns the test document context map.
// This returns a shallow copy of the map.
func (m *moduleContext) getTestDocContextMap() map[DocumentID]*documentContext {
	return maps.Clone(m.testDocContextMap)
}

// isDefault returns true if this is the default module.
func (m *moduleContext) isDefault() bool {
	return m.isDefaultModule
}

// getProject returns the project reference.
func (m *moduleContext) getProject() Project {
	return m.project
}

// getModuleDescDependencies returns a defensive copy of module descriptor dependencies.
func (m *moduleContext) getModuleDescDependencies() []ModuleDescriptor {
	return slices.Clone(m.moduleDescDependencies)
}

// parseModule performs parsing and AST building. Unlike resolveSymbolsAndTypes,
// it has no dependency on other modules, so it can run concurrently package-wide.
func parseModule(moduleCtx *moduleContext) {
	moduleCtx.moduleDiagnostics = nil

	compilerCtx := moduleCtx.compilerCtx

	// Per-module package ID so anonymous-name counters don't interleave across concurrently built modules.
	pkgID := createModelPackageID(compilerCtx, moduleCtx.moduleDescriptor)

	// Parse all documents in parallel; test documents are included only when
	// SkipTests is false (bal test).
	includeTestTrees := !moduleCtx.project.BuildOptions().SkipTests()
	// A single-file project has no tests/ dir — its one file plays both
	// roles, so its functions must be testable too.
	treatSourceAsTestable := includeTestTrees && moduleCtx.project.Kind() == ProjectKindSingleFile
	documents := parseDocumentsParallel(
		compilerCtx,
		moduleCtx.srcDocIDs,
		moduleCtx.srcDocContextMap,
		moduleCtx.testSrcDocIDs,
		moduleCtx.testDocContextMap,
		includeTestTrees,
		treatSourceAsTestable,
	)

	if compilerCtx.HasDiagnostics() || len(documents) == 0 {
		return
	}

	// Build compilation units from syntax trees.
	compilationOptions := moduleCtx.project.BuildOptions().CompilationOptions()
	compilationUnits := buildCompilationUnits(compilerCtx, pkgID, documents, compilationOptions)
	moduleCtx.explicitImports = collectExplicitImports(compilationUnits, moduleCtx.moduleDescriptor.Org().Value())

	if compilerCtx.HasErrors() {
		return
	}

	for _, cu := range compilationUnits {
		cu.SetPackageID(pkgID)
	}

	moduleCtx.compilationUnits = compilationUnits
	moduleCtx.pkgID = pkgID
}

// resolveSymbolsAndTypes performs import, symbol, and top-level type resolution.
// Runs sequentially in topological order, after every dependency has published
// its symbols.
func resolveSymbolsAndTypes(moduleCtx *moduleContext) {
	compilerCtx := moduleCtx.compilerCtx
	if moduleCtx.compilationUnits == nil || compilerCtx.HasDiagnostics() {
		return
	}
	compilationUnits := moduleCtx.compilationUnits
	pkgID := moduleCtx.pkgID

	// Resolve symbols and imports before type resolution.
	publicSymbols := moduleCtx.getProject().Environment().publicSymbols
	moduleVisibility := moduleCtx.getProject().Environment().moduleVisibility
	// PR-TODO: remove this after migration all lang libraries
	implicitImports := make(map[string]model.ExportedSymbolSpace)
	seedMigratedLangLibs(implicitImports, publicSymbols)
	pkgScope, exported, importedSymbols := semantics.ResolveSymbols(
		compilerCtx,
		*pkgID,
		compilationUnits,
		implicitImports,
		publicSymbols,
		moduleVisibility,
		moduleCtx.moduleDescriptor.Org().value,
		moduleCtx.moduleDescriptor.PackageName().Value(),
	)
	moduleCtx.importedSymbols = importedSymbols
	pkgNode := nodebuilder.ToPackageFromCompilationUnits(compilerCtx, compilationUnits)
	pkgNode.Imports = nil
	pkgNode.PackageID = pkgID
	pkgNode.Scope = pkgScope
	moduleCtx.bLangPkg = pkgNode

	if compilerCtx.HasErrors() {
		// Do not publish a half-built symbol space; dependents would otherwise
		// see symbols with unresolved types and panic during type resolution.
		return
	}

	moduleID := semantics.PackageIdentifier{
		OrgName:    moduleCtx.moduleDescriptor.Org().value,
		ModuleName: moduleCtx.moduleID.moduleName,
	}
	publicSymbols[moduleID] = exported
	manifest := moduleCtx.getProject().CurrentPackage().Manifest()
	moduleVisibility[moduleID] = semantics.ModuleVisibility{
		PackageOrg:  moduleCtx.moduleDescriptor.Org().value,
		PackageName: moduleCtx.moduleDescriptor.PackageName().Value(),
		Exported:    slices.Contains(manifest.ExportedModules(), moduleCtx.moduleID.moduleName),
	}

	// Add type resolution step (this only resolve types of top level nodes)
	semantics.ResolvePublicNodeTypes(compilerCtx, pkgNode, moduleCtx.importedSymbols)
}

// analyzeAndCreateCFG performs local type resolution, semantic analysis, definite assignment analysis, and CFG analysis.
func analyzeAndCreateCFG(moduleCtx *moduleContext) {
	if moduleCtx.bLangPkg == nil || moduleCtx.compilerCtx == nil {
		return
	}

	pkgNode := moduleCtx.bLangPkg
	compilerCtx := moduleCtx.compilerCtx
	compilationOptions := moduleCtx.project.BuildOptions().CompilationOptions()

	if compilerCtx.HasErrors() {
		return
	}

	// Resolve types of function bodies and inner nodes
	semantics.ResolvePrivateNodesTypes(compilerCtx, pkgNode, moduleCtx.importedSymbols)
	if compilerCtx.HasErrors() {
		return
	}

	semantics.AnalyzeSemantics(moduleCtx.compilerCtx, pkgNode, moduleCtx.importedSymbols)
	if compilerCtx.HasErrors() {
		return
	}

	semantics.AnalyzeDefiniteAssignment(compilerCtx, pkgNode)
	if compilerCtx.HasErrors() {
		return
	}

	// Create control flow graph after semantic analysis.
	cfg := semantics.CreateControlFlowGraph(compilerCtx, pkgNode)
	if compilerCtx.HasErrors() {
		return
	}

	// Dump CFG if requested
	if compilationOptions.DumpCFG() {
		fmt.Fprintln(os.Stderr)
		fmt.Fprintln(os.Stderr, "==================BEGIN CFG==================")
		if compilationOptions.DumpCFGFormat() == CFGFormatDot {
			fmt.Fprintln(os.Stderr, strings.TrimSpace(semantics.PrintCFGDot(compilerCtx, cfg)))
		} else {
			fmt.Fprintln(os.Stderr, strings.TrimSpace(semantics.PrettyPrintCFG(compilerCtx, cfg)))
		}
		fmt.Fprintln(os.Stderr, "===================END CFG===================")
	}

	if compilerCtx.HasErrors() {
		return
	}

	// Run CFG analyses (reachability and explicit return) after semantic analysis.
	semantics.AnalyzeCFG(moduleCtx.compilerCtx, pkgNode, cfg)
}

func desugarModule(moduleCtx *moduleContext) {
	if moduleCtx.bLangPkg == nil || moduleCtx.compilerCtx == nil {
		return
	}
	compilerCtx := moduleCtx.compilerCtx
	// Desugar package "lowering" AST to an AST that BIR gen can handle.
	moduleCtx.bLangPkg = desugar.DesugarPackage(moduleCtx.compilerCtx, moduleCtx.bLangPkg, moduleCtx.importedSymbols, moduleCtx.moduleDescriptor.PackageName().Value())
	if compilerCtx.HasErrors() {
		return
	}

	compilationOptions := moduleCtx.project.BuildOptions().CompilationOptions()
	if compilationOptions.DumpDesugaredAST() {
		prettyPrinter := ast.PrettyPrinter{Fallback: desugar.PrettyPrintFallback, DiagnosticEnv: compilerCtx.DiagnosticEnv()}
		// Single write so concurrently compiled modules do not interleave.
		fmt.Fprintf(os.Stderr, "\n==================BEGIN DESUGARED AST==================\n%s\n===================END DESUGARED AST===================\n",
			strings.TrimSpace(prettyPrinter.Print(moduleCtx.bLangPkg)))
	}

	moduleCtx.compilationState = moduleCompilationStateCompiled
}

type moduleImport struct {
	org        string
	moduleName string
	position   diagnostics.Location
}

func collectExplicitImports(compilationUnits []*ast.BLangCompilationUnit, defaultOrg string) []moduleImport {
	var imports []moduleImport
	for _, unit := range compilationUnits {
		for _, node := range unit.GetTopLevelNodes() {
			importNode, ok := node.(*ast.BLangImportPackage)
			if !ok {
				continue
			}
			org := defaultOrg
			if importNode.OrgName != nil && importNode.OrgName.Value != "" {
				org = importNode.OrgName.Value
			}
			parts := make([]string, len(importNode.PkgNameComps))
			for i := range importNode.PkgNameComps {
				parts[i] = importNode.PkgNameComps[i].Value
			}
			imports = append(imports, moduleImport{
				org:        org,
				moduleName: strings.Join(parts, "."),
				position:   importNode.GetPosition(),
			})
		}
	}
	return imports
}

// parsedDocument is the syntax tree of one document, with whether its functions are testable.
type parsedDocument struct {
	unit   *cst.Unit
	isTest bool
}

// parseDocumentsParallel parses source and test documents in parallel,
// returning test trees too only when includeTestTrees is set (otherwise
// test docs are still parsed for diagnostics, but their trees are dropped).
func parseDocumentsParallel(
	compilerCtx *context.CompilerContext,
	srcDocIDs []DocumentID,
	srcDocContextMap map[DocumentID]*documentContext,
	testDocIDs []DocumentID,
	testDocContextMap map[DocumentID]*documentContext,
	includeTestTrees bool,
	treatSourceAsTestable bool,
) []parsedDocument {
	var wg sync.WaitGroup

	// One slot per document so results stay in document order.
	treesBySlot := make([]*cst.Unit, len(srcDocIDs))
	for i, docID := range srcDocIDs {
		docCtx := srcDocContextMap[docID]
		if docCtx == nil {
			continue
		}

		wg.Add(1)
		go func(dc *documentContext, slot int) {
			defer wg.Done()
			treesBySlot[slot] = dc.parse(compilerCtx)
		}(docCtx, i)
	}

	// Parse test documents - only collect syntax trees if requested
	testTreesBySlot := make([]*cst.Unit, len(testDocIDs))
	for i, docID := range testDocIDs {
		docCtx := testDocContextMap[docID]
		if docCtx == nil {
			continue
		}

		wg.Add(1)
		go func(dc *documentContext, slot int) {
			defer wg.Done()
			tree := dc.parse(compilerCtx)
			if includeTestTrees {
				testTreesBySlot[slot] = tree
			}
		}(docCtx, i)
	}

	wg.Wait()

	documents := make([]parsedDocument, 0, len(treesBySlot)+len(testTreesBySlot))
	for _, tree := range treesBySlot {
		if tree != nil {
			documents = append(documents, parsedDocument{unit: tree, isTest: treatSourceAsTestable})
		}
	}
	for _, tree := range testTreesBySlot {
		if tree != nil {
			documents = append(documents, parsedDocument{unit: tree, isTest: true})
		}
	}
	return documents
}

func buildCompilationUnits(cx *context.CompilerContext, pkgID *model.PackageID, documents []parsedDocument, compilationOptions CompilationOptions) []*ast.BLangCompilationUnit {
	dumpRecoveredAST := compilationOptions.DumpRecoveredAST()
	dumpAST := compilationOptions.DumpAST() || dumpRecoveredAST
	prettyPrinter := ast.PrettyPrinter{DiagnosticEnv: cx.DiagnosticEnv()}

	compilationUnits := make([]*ast.BLangCompilationUnit, 0, len(documents))
	for _, document := range documents {
		var cu *ast.BLangCompilationUnit
		if dumpRecoveredAST {
			cu = nodebuilder.GetRecoveredCompilationUnit(cx, pkgID, document.unit)
		} else {
			cu = nodebuilder.GetCompilationUnit(cx, pkgID, document.unit)
		}
		cu.IsTest = document.isTest
		if dumpAST {
			fmt.Fprintln(os.Stderr, prettyPrinter.Print(cu))
		}
		compilationUnits = append(compilationUnits, cu)
	}
	return compilationUnits
}

// seedMigratedLangLibs adds the migrated lang libraries (compiled as real
// packages and published to publicSymbols) to the implicit-imports map under
// their langlib key, so they are usable without an import statement. No-op
// until the lib has been compiled (e.g. while compiling the lib itself).
func seedMigratedLangLibs(implicitImports map[string]model.ExportedSymbolSpace, publicSymbols map[semantics.PackageIdentifier]model.ExportedSymbolSpace) {
	for _, name := range []string{"lang.__internal", "lang.int", "lang.boolean", "lang.decimal", "lang.error", "lang.string", "lang.value", "lang.xml", "lang.float", "lang.array", "lang.map", "lang.object", "lang.table"} {
		if space, ok := publicSymbols[semantics.PackageIdentifier{OrgName: "ballerina", ModuleName: name}]; ok {
			implicitImports[name] = space
		}
	}
}

// createModelPackageID builds a model.PackageID from the module descriptor so BIR gen
// produces module-qualified function lookup keys that match cross-module call sites.
func createModelPackageID(compilerCtx *context.CompilerContext, desc ModuleDescriptor) *model.PackageID {
	orgName := model.Name(desc.Org().Value())
	moduleName := desc.Name().String()
	nameComps := make([]model.Name, 0)
	for _, part := range strings.Split(moduleName, ".") {
		nameComps = append(nameComps, model.Name(part))
	}
	version := model.Name(desc.Version().String())
	if version == "" {
		version = model.DEFAULT_VERSION
	}
	return compilerCtx.NewPackageID(orgName, nameComps, version)
}

// generateCodeInternal generates BIR for this module from the compiled BLangPackage.
// -> CompilerPhaseRunner.performBirGenPhases(bLangPackage)
// Idempotent: returns the prior outcome if already attempted, so performCodeGen can
// safely call this as a backfill without retrying (and duplicating diagnostics for)
// a failed attempt.
func generateCodeInternal(moduleCtx *moduleContext) bool {
	if moduleCtx.birGenAttempted {
		return moduleCtx.birPkg != nil
	}
	if moduleCtx.bLangPkg == nil || moduleCtx.compilerCtx == nil {
		return false
	}
	moduleCtx.birGenAttempted = true
	moduleCtx.birGenDiagStart = len(moduleCtx.getDiagnostics())
	moduleCtx.birGenWarnStart = len(moduleCtx.getWarnings())
	moduleCtx.birPkg = birgen.GenBir(moduleCtx.compilerCtx, moduleCtx.bLangPkg)
	return moduleCtx.birPkg != nil
}

// getBLangPackage returns the compiled BLangPackage.
func (m *moduleContext) getBLangPackage() *ast.BLangPackage {
	return m.bLangPkg
}

// getBIRPackage returns the generated BIR package.
func (m *moduleContext) getBIRPackage() *bir.BIRPackage {
	return m.birPkg
}

// getCompilationState returns the current compilation state of the module.
func (m *moduleContext) getCompilationState() moduleCompilationState {
	if !m.stateInitialized {
		// TODO: Check compilationCache.getBir() for pre-compiled BIR
		m.compilationState = moduleCompilationStateLoadedFromSources
		m.stateInitialized = true
	}
	return m.compilationState
}

// setCompilationState sets the compilation state of the module.
func (m *moduleContext) setCompilationState(state moduleCompilationState) {
	m.compilationState = state
	m.stateInitialized = true
}

// getDiagnostics returns the error diagnostics produced during module compilation; warnings are returned by getWarnings.
func (m *moduleContext) getDiagnostics() []diagnostics.Diagnostic {
	return m.compilerCtx.Diagnostics()
}

func (m *moduleContext) getWarnings() []diagnostics.Diagnostic {
	return m.compilerCtx.Warnings()
}

// duplicate creates a copy of the context.
// The duplicated context has all document contexts duplicated as well.
func (m *moduleContext) duplicate(project Project) *moduleContext {
	// Duplicate source document contexts
	srcDocContextMap := make(map[DocumentID]*documentContext, len(m.srcDocIDs))
	for _, docID := range m.srcDocIDs {
		if docCtx := m.srcDocContextMap[docID]; docCtx != nil {
			srcDocContextMap[docID] = docCtx.duplicate()
		}
	}

	// Duplicate test document contexts
	testDocContextMap := make(map[DocumentID]*documentContext, len(m.testSrcDocIDs))
	for _, docID := range m.testSrcDocIDs {
		if docCtx := m.testDocContextMap[docID]; docCtx != nil {
			testDocContextMap[docID] = docCtx.duplicate()
		}
	}

	return newModuleContextFromMaps(
		project,
		m.moduleID,
		m.moduleDescriptor,
		m.isDefaultModule,
		slices.Clone(m.srcDocIDs),
		slices.Clone(m.testSrcDocIDs),
		srcDocContextMap,
		testDocContextMap,
		m.moduleDescDependencies,
	)
}

// containsDocument checks if the module contains the given document ID.
func (m *moduleContext) containsDocument(documentID DocumentID) bool {
	_, inSrc := m.srcDocContextMap[documentID]
	_, inTest := m.testDocContextMap[documentID]
	return inSrc || inTest
}

// isTestDocument returns true if the given document ID is a test document.
func (m *moduleContext) isTestDocument(documentID DocumentID) bool {
	_, ok := m.testDocContextMap[documentID]
	return ok
}

func (m *moduleContext) populateModuleLoadRequests() []*moduleLoadRequest {
	var requests []*moduleLoadRequest
	for _, docID := range m.srcDocIDs {
		docCtx := m.srcDocContextMap[docID]
		if docCtx != nil {
			requests = append(requests, docCtx.moduleLoadRequests(m.compilerCtx)...)
		}
	}
	return requests
}

func (m *moduleContext) populateTestModuleLoadRequests() []*moduleLoadRequest {
	var requests []*moduleLoadRequest
	for _, docID := range m.testSrcDocIDs {
		docCtx := m.testDocContextMap[docID]
		if docCtx != nil {
			requests = append(requests, docCtx.moduleLoadRequests(m.compilerCtx)...)
		}
	}
	return requests
}
