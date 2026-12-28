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
// KIND, either express or implied. See the License for the
// specific language governing permissions and limitations
// under the License.

// Package compile provides staged compilation with a bounded worker pool,
// one running cycle and one latest-wins pending cycle per project root.
// Accepted generations supply stable diagnostics and sealed semantic views.
package compile

import (
	"runtime"
	"sync"
	"time"

	"github.com/ballerina-nutcracker/ballerina/ls/core/observability"
	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	"github.com/ballerina-nutcracker/ballerina/projects"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// CompileRequest identifies the document to compile.
type CompileRequest struct {
	URI workspace.DocumentURI
}

// CompileResult holds the core-defined diagnostics from a compilation.
type CompileResult struct {
	Diagnostics []CompilerDiagnostic
}

// Severity is a core-defined diagnostic severity.
type Severity uint8

const (
	SeverityError Severity = iota
	SeverityWarning
)

// CompilerDiagnostic uses zero-based lines and byte columns, not UTF-16 code
// units. The server converts positions at the protocol boundary.
type CompilerDiagnostic struct {
	StartLine uint32
	StartChar uint32
	EndLine   uint32
	EndChar   uint32
	Severity  Severity
	Code      string
	Message   string
}

type projectReader interface {
	CurrentProject(root string) (projects.Project, uint64, bool)
	Generation(root string) (uint64, bool)
	OpenDocumentsUnder(root string) []workspace.DocumentURI
}

type cycleResult struct {
	byFile            map[string][]CompilerDiagnostic
	resByFile         map[string][]CompilerDiagnostic
	resolutionErrored bool
	descriptor        string
}

// compileCycle supplies live text, prior module state, a supersession check,
// a module-state commit callback, and the logger for dependency recovery.
// Nil callbacks disable their operations; a nil logger uses the quiet default.
type compileCycle struct {
	openText   textProvider
	priorState *packageGenState
	stale      func() bool
	commit     func(map[projects.ModuleID]moduleGenSnapshot)
	logger     *observability.Logger
}

// compileFunc compiles a package and extracts diagnostics. runCycle recovers
// panics and reports a failed cycle.
type compileFunc func(pkg *projects.Package, cyc compileCycle) cycleResult

// Option configures the CompilationService at construction.
type Option func(*CompilationService)

// WithLogger sets the logger used for recovered compilation panics.
// Logging is disabled by default; a nil logger leaves the current logger unchanged.
func WithLogger(logger *observability.Logger) Option {
	return func(s *CompilationService) {
		if logger != nil {
			s.logger = logger
		}
	}
}

// WithMaxWorkers overrides the worker pool size.
func WithMaxWorkers(n int) Option {
	return func(s *CompilationService) {
		if n > 0 {
			s.maxWorkers = n
		}
	}
}

// WithMaxStableSnapshots overrides the stable-snapshot count bound.
func WithMaxStableSnapshots(n int) Option {
	return func(s *CompilationService) {
		if n > 0 {
			s.store.maxStable = n
		}
	}
}

// WithDebounce overrides the per-source-root debounce. Zero disables the timer;
// changes are enqueued immediately.
func WithDebounce(d time.Duration) Option {
	return func(s *CompilationService) {
		s.debounce = d
	}
}

// CompilationService schedules per-project compilation and retains stable results.
type CompilationService struct {
	projects  *workspace.ProjectService
	reader    projectReader
	listener  DiagnosticsListener
	store     *SnapshotStore
	compileFn compileFunc
	logger    *observability.Logger

	cycleMu      sync.Mutex
	inFlight     map[string]bool
	pending      map[string]*cycleRequest
	queued       map[string]bool
	ready        []string
	accepted     map[string]uint64
	ended        map[string]cycleEnd
	cycleChanged chan struct{}
	workers      int
	maxWorkers   int
	debounce     time.Duration
	debounceWake chan struct{}
	debounceDone chan struct{}
	cycleHook    func(CompilationKey, error)

	knownRootsMu sync.Mutex
	knownRoots   map[string]struct{}

	openText textProvider

	genStatesMu sync.Mutex
	genStates   map[string]*packageGenState

	// failedGens holds failed-generation markers checked by sealed reads;
	// guarded by cycleMu.
	failedGens map[string]uint64

	shutdownOnce sync.Once
	closed       bool
}

// New creates a compilation service. Install its listener before submitting work.
func New(projectService *workspace.ProjectService, opts ...Option) *CompilationService {
	s := &CompilationService{
		projects:     projectService,
		reader:       projectService,
		store:        newSnapshotStore(16, projectService.Generation),
		compileFn:    realCompilePackage,
		logger:       observability.NewNoop(),
		inFlight:     make(map[string]bool),
		pending:      make(map[string]*cycleRequest),
		queued:       make(map[string]bool),
		accepted:     make(map[string]uint64),
		ended:        make(map[string]cycleEnd),
		cycleChanged: make(chan struct{}),
		debounce:     150 * time.Millisecond,
		debounceWake: make(chan struct{}, 1),
		debounceDone: make(chan struct{}),
		knownRoots:   make(map[string]struct{}),
		openText:     projectService.OpenText,
		genStates:    make(map[string]*packageGenState),
		failedGens:   make(map[string]uint64),
		maxWorkers:   defaultMaxWorkers(),
	}
	for _, opt := range opts {
		opt(s)
	}
	go s.debounceLoop()
	return s
}

func defaultMaxWorkers() int {
	n := runtime.NumCPU()
	if n < 1 {
		n = 1
	}
	if n > 4 {
		n = 4
	}
	return n
}

func (s *CompilationService) isKnown(root string) bool {
	s.knownRootsMu.Lock()
	defer s.knownRootsMu.Unlock()
	_, ok := s.knownRoots[root]
	return ok
}

// DiagnosticsFor returns the latest stable diagnostics for open documents and
// the snapshot's generation, or ok=false if none exists. Callers must check
// generation freshness before publishing.
func (s *CompilationService) DiagnosticsFor(root string) (diags map[workspace.DocumentURI][]CompilerDiagnostic, generation uint64, ok bool) {
	snap, has := s.store.Stable(root)
	if !has {
		return nil, 0, false
	}
	return s.diagnosticsForSnapshot(snap), snap.key.Generation, true
}

func (s *CompilationService) diagnosticsForSnapshot(snap StableSnapshot) map[workspace.DocumentURI][]CompilerDiagnostic {
	out := make(map[workspace.DocumentURI][]CompilerDiagnostic)
	paths := s.projects.Paths(snap.project)
	for _, u := range s.reader.OpenDocumentsUnder(snap.key.SourceRoot) {
		if name, ok := paths.NameOf(u); ok {
			out[u] = snap.diagsForFile(name)
		}
	}
	return out
}

// realCompilePackage drives all modules, commits module state unless aborted,
// and extracts file diagnostics plus the package-resolution diagnostics.
// An aborted run returns an empty result without committing.
func realCompilePackage(pkg *projects.Package, cyc compileCycle) cycleResult {
	descriptor := pkg.Descriptor().Name().Value()
	compEnv := pkg.Project().Environment().CompilerEnvironment()

	pd := newPackageDriver(pkg, cyc.openText, cyc.priorState, cyc.stale)
	if cyc.logger != nil {
		pd.logger = cyc.logger
	}
	pd.advanceAll(stageCFGAnalyzed)
	if pd.aborted() {
		return cycleResult{}
	}
	if cyc.commit != nil {
		cyc.commit(pd.snapshotForCommit())
	}

	resolution := pkg.Resolution().DiagnosticResult()
	byFile, resByFile := extractByFile(pkg, pd.allDiagnostics(), resolution.Diagnostics(), compEnv.DiagnosticEnv(), cyc.openText)
	return cycleResult{
		byFile:            byFile,
		resByFile:         resByFile,
		resolutionErrored: resolution.HasErrors(),
		descriptor:        descriptor,
	}
}

type docInfo struct {
	text       string
	lineStarts []int
}

func buildDocIndex(pkg *projects.Package, openText textProvider) map[string]docInfo {
	idx := make(map[string]docInfo)
	for _, moduleID := range pkg.ModuleIDs() {
		module := pkg.Module(moduleID)
		if module == nil {
			continue
		}
		for _, docID := range module.DocumentIDs() {
			doc := module.Document(docID)
			if doc == nil {
				continue
			}
			text := documentText(module, doc, openText)
			key := moduleFileRegistrationKey(module, doc.Name())
			idx[key] = docInfo{text: text, lineStarts: computeLineStarts(text)}
		}
	}
	return idx
}

// extractByFile groups diagnostics by compiler registration name using pkg's
// documents and live text. Diagnostics outside those documents are skipped.
func extractByFile(pkg *projects.Package, compileDiags, resDiags []diagnostics.Diagnostic, env *diagnostics.DiagnosticEnv, openText textProvider) (byFile, resByFile map[string][]CompilerDiagnostic) {
	byFile = make(map[string][]CompilerDiagnostic)
	resByFile = make(map[string][]CompilerDiagnostic)
	idx := buildDocIndex(pkg, openText)
	extract := func(diags []diagnostics.Diagnostic, target map[string][]CompilerDiagnostic) {
		for _, diag := range diags {
			location := diag.Location()
			if !diagnostics.LocationHasSource(location) {
				continue
			}
			fname := env.FileName(location)
			info, ok := idx[fname]
			if !ok {
				continue
			}
			target[fname] = append(target[fname], convertDiag(info.text, info.lineStarts, diag))
		}
	}
	extract(compileDiags, byFile)
	extract(resDiags, resByFile)
	return byFile, resByFile
}

func convertDiag(text string, lineStarts []int, diag diagnostics.Diagnostic) CompilerDiagnostic {
	location := diag.Location()
	startLine, startChar, ok := byteOffsetToLineChar(text, lineStarts, location.StartOffset())
	if !ok {
		return CompilerDiagnostic{}
	}
	endLine, endChar, ok := byteOffsetToLineChar(text, lineStarts, location.EndOffset())
	if !ok {
		return CompilerDiagnostic{}
	}
	info := diag.DiagnosticInfo()
	return CompilerDiagnostic{
		StartLine: startLine,
		StartChar: startChar,
		EndLine:   endLine,
		EndChar:   endChar,
		Severity:  toCoreSeverity(info.Severity()),
		Code:      info.Code(),
		Message:   diag.Message(),
	}
}

func byteOffsetToLineChar(text string, lineStarts []int, offset int) (uint32, uint32, bool) {
	if offset < 0 || offset > len(text) {
		return 0, 0, false
	}
	line := findLine(lineStarts, offset)
	lineStart := lineStarts[line]
	contentEnd := lineContentEnd(text, lineStart)
	column := offset - lineStart
	if column > contentEnd-lineStart {
		column = contentEnd - lineStart
	}
	if column < 0 {
		column = 0
	}
	return uint32(line), uint32(column), true
}

func toCoreSeverity(sev diagnostics.DiagnosticSeverity) Severity {
	switch sev {
	case diagnostics.Error, diagnostics.Fatal:
		return SeverityError
	case diagnostics.Warning:
		return SeverityWarning
	default:
		return SeverityError
	}
}

func findLine(lineStarts []int, offset int) int {
	for i := len(lineStarts) - 1; i >= 0; i-- {
		if offset >= lineStarts[i] {
			return i
		}
	}
	return 0
}

func lineContentEnd(text string, lineStart int) int {
	end := lineStart
	for end < len(text) && text[end] != '\r' && text[end] != '\n' {
		end++
	}
	return end
}

func computeLineStarts(text string) []int {
	starts := []int{0}
	for i := 0; i < len(text); {
		switch text[i] {
		case '\r':
			if i+1 < len(text) && text[i+1] == '\n' {
				starts = append(starts, i+2)
				i += 2
			} else {
				starts = append(starts, i+1)
				i++
			}
		case '\n':
			starts = append(starts, i+1)
			i++
		default:
			i++
		}
	}
	return starts
}
