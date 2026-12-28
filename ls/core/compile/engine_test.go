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

package compile

import (
	"context"
	"errors"
	"os"
	"sync"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	proj "github.com/ballerina-nutcracker/ballerina/projects"
)

func makeStableSnap(root string, gen uint64, byFile, resByFile map[string][]CompilerDiagnostic) StableSnapshot {
	if byFile == nil {
		byFile = map[string][]CompilerDiagnostic{}
	}
	if resByFile == nil {
		resByFile = map[string][]CompilerDiagnostic{}
	}
	return StableSnapshot{
		key:        CompilationKey{SourceRoot: root, Generation: gen},
		byFile:     byFile,
		resByFile:  resByFile,
		descriptor: "pkg",
	}
}

// newEngineTestServices wires a real workspace + engine with debounce(0) and
// a deferred shutdown so async cycles drain before the test ends.
func newEngineTestServices(t *testing.T) (*workspace.ProjectService, *CompilationService) {
	t.Helper()

	projects := workspace.New(os.DirFS)
	svc := New(projects, WithDebounce(0), WithMaxWorkers(2))
	projects.SetListener(svc)
	t.Cleanup(func() { svc.Shutdown() })
	return projects, svc
}

func openDoc(t *testing.T, p *workspace.ProjectService, raw, text string) workspace.DocumentURI {
	t.Helper()
	u, err := workspace.NewFileURI(raw)
	if err != nil {
		t.Fatalf("NewFileURI: %v", err)
	}
	if _, err := p.Apply(context.Background(), workspace.DocumentChange{
		Kind: workspace.ChangeOpen, URI: u, Text: text, Version: 1, LanguageID: "ballerina",
	}); err != nil {
		t.Fatalf("Apply open: %v", err)
	}
	return u
}

func updateDoc(t *testing.T, p *workspace.ProjectService, raw, text string, version int32) {
	t.Helper()
	u, err := workspace.NewFileURI(raw)
	if err != nil {
		t.Fatalf("NewFileURI: %v", err)
	}
	if _, err := p.Apply(context.Background(), workspace.DocumentChange{
		Kind: workspace.ChangeUpdate, URI: u, Text: text, Version: version,
	}); err != nil {
		t.Fatalf("Apply update: %v", err)
	}
}

type cycleOutcome uint8

const (
	cycleSucceeded cycleOutcome = iota
	cycleFailed
	cycleObsolete
)

func collectGen(t *testing.T, svc *CompilationService, outcome cycleOutcome) *genCollector {
	t.Helper()
	c := &genCollector{}
	previous := svc.cycleHook
	svc.cycleHook = func(key CompilationKey, err error) {
		if previous != nil {
			previous(key, err)
		}
		if (outcome == cycleSucceeded && err == nil) || (outcome == cycleFailed && errors.Is(err, ErrCompilationFailed)) || (outcome == cycleObsolete && errors.Is(err, ErrObsolete)) {
			c.add(key.Generation)
		}
	}
	return c
}

type genCollector struct {
	mu  sync.Mutex
	got []uint64
}

func (c *genCollector) add(g uint64) {
	c.mu.Lock()
	c.got = append(c.got, g)
	c.mu.Unlock()
}

func (c *genCollector) slice() []uint64 {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.got
}

func lastGen(c *genCollector) uint64 {
	s := c.slice()
	if len(s) == 0 {
		return 0
	}
	return s[len(s)-1]
}

func TestSnapshotStoreStaleGate(t *testing.T) {
	t.Parallel()

	var current uint64 = 1
	store := newSnapshotStore(16, func(root string) (uint64, bool) { return current, true })

	if !store.publishStable(makeStableSnap("/r", 1, nil, nil)) {
		t.Fatal("current snapshot rejected")
	}
	current = 2
	if store.publishStable(makeStableSnap("/r", 1, nil, nil)) {
		t.Fatal("stale snapshot accepted")
	}
	if got := store.latestStableGen("/r"); got != 1 {
		t.Fatalf("stable generation = %d, want 1", got)
	}
}

func TestSnapshotStoreEvictRoot(t *testing.T) {
	t.Parallel()

	store := newSnapshotStore(16, func(string) (uint64, bool) { return 1, true })

	store.publishStable(makeStableSnap("/r", 1, nil, nil))
	if _, ok := store.Stable("/r"); !ok {
		t.Fatal("expected stable for /r")
	}
	store.evictRoot("/r")
	if _, ok := store.Stable("/r"); ok {
		t.Fatal("expected stable evicted for /r")
	}
}

func TestEngineSingleFlightAndStaleGate(t *testing.T) {
	t.Parallel()
	projects, svc := newEngineTestServices(t)
	succeeded := collectGen(t, svc, cycleSucceeded)
	cancelled := collectGen(t, svc, cycleObsolete)

	started, release := make(chan struct{}), make(chan struct{})
	var first sync.Once
	svc.compileFn = func(pkg *proj.Package, cyc compileCycle) cycleResult {
		first.Do(func() { close(started); <-release })
		return realCompilePackage(pkg, cyc)
	}
	u := openDoc(t, projects, tempFileURI(t, "sf.bal").String(), "public function main() {}\n")
	<-started
	updateDoc(t, projects, u.String(), "public function main() {}\nfunction f(){}\n", 2)
	close(release)
	_ = svc.Flush(context.Background())

	if len(succeeded.slice()) == 0 || lastGen(succeeded) != 2 {
		t.Fatalf("CompilationSucceeded generations = %v, want last == 2", succeeded.slice())
	}
	snap, ok := svc.store.Stable(u.Path())
	if !ok || snap.Key().Generation != 2 {
		t.Fatalf("stable gen = %v ok=%v, want 2", snap.Key().Generation, ok)
	}
	if len(cancelled.slice()) == 0 {
		t.Fatalf("expected at least one CompilationCancelled event for the superseded generation, got %v", cancelled.slice())
	}
}

func TestEnginePanicRecovery(t *testing.T) {
	t.Parallel()
	projects, svc := newEngineTestServices(t)
	failed := collectGen(t, svc, cycleFailed)

	svc.compileFn = func(pkg *proj.Package, cyc compileCycle) cycleResult { panic("boom") }
	u := openDoc(t, projects, tempFileURI(t, "panic.bal").String(), "public function main() {}\n")
	if err := svc.Flush(context.Background()); !errors.Is(err, ErrCompilationFailed) {
		t.Fatalf("panic Flush error = %v", err)
	}

	if len(failed.slice()) != 1 || failed.slice()[0] != 1 {
		t.Fatalf("CompilationFailed generations = %v, want [1]", failed.slice())
	}
	if _, ok := svc.store.Stable(u.Path()); ok {
		t.Fatal("panicking compile must not store a snapshot")
	}

	succeeded := collectGen(t, svc, cycleSucceeded)
	svc.compileFn = realCompilePackage
	updateDoc(t, projects, u.String(), "public function main() {}\n", 2)
	_ = svc.Flush(context.Background())
	if len(succeeded.slice()) == 0 || lastGen(succeeded) != 2 {
		t.Fatalf("after recovery: CompilationSucceeded generations = %v, want last 2", succeeded.slice())
	}
}

type diagnosticRecorder struct{ results []DiagnosticsResult }

func (r *diagnosticRecorder) DiagnosticsReady(result DiagnosticsResult) {
	r.results = append(r.results, result)
}
func (*diagnosticRecorder) ProjectEvicted(string) {}

func TestEngineOneDiagnosticsCallPerCycle(t *testing.T) {
	t.Parallel()
	for _, resolutionError := range []bool{false, true} {
		projects, svc := newEngineTestServices(t)
		recorder := &diagnosticRecorder{}
		svc.SetListener(recorder)
		svc.compileFn = func(*proj.Package, compileCycle) cycleResult { return cycleResult{resolutionErrored: resolutionError} }
		openDoc(t, projects, tempFileURI(t, "ready.bal").String(), "public function main() {}\n")
		if err := svc.Flush(context.Background()); err != nil {
			t.Fatal(err)
		}
		if len(recorder.results) != 1 || recorder.results[0].Key.Generation != 1 {
			t.Fatalf("ready calls = %v", recorder.results)
		}
	}
}

func TestEngineDiagnosticsFor(t *testing.T) {
	t.Parallel()
	projects, svc := newEngineTestServices(t)
	u := openDoc(t, projects, tempFileURI(t, "df.bal").String(), "public function main() {\n int x = 1;\n}\n")
	_ = svc.Flush(context.Background())

	diags, gen, ok := svc.DiagnosticsFor(u.Path())
	if !ok {
		t.Fatalf("expected stable snapshot for %s", u.Path())
	}
	if gen != 1 {
		t.Fatalf("generation = %d, want 1", gen)
	}
	if len(diags[u]) == 0 {
		t.Fatalf("expected diagnostics for %s", u)
	}
}

func TestEngineCancelSupersedesInFlight(t *testing.T) {
	t.Parallel()
	projects, svc := newEngineTestServices(t)
	succeeded := collectGen(t, svc, cycleSucceeded)
	cancelled := collectGen(t, svc, cycleObsolete)

	started := make(chan struct{})
	release := make(chan struct{})
	var releaseOnce sync.Once
	releaseNow := func() { releaseOnce.Do(func() { close(release) }) }
	defer releaseNow()
	svc.compileFn = func(pkg *proj.Package, cyc compileCycle) cycleResult {
		close(started)
		<-release
		return cycleResult{byFile: map[string][]CompilerDiagnostic{}, resByFile: map[string][]CompilerDiagnostic{}}
	}

	u := openDoc(t, projects, tempFileURI(t, "cancel.bal").String(), "public function main() {}\n")
	<-started

	svc.cancel()
	if g, ok := projects.Generation(u.Path()); !ok || g != 2 {
		t.Fatalf("after cancel: generation = %d ok=%v, want 2", g, ok)
	}

	releaseNow()
	_ = svc.Flush(context.Background())

	if len(succeeded.slice()) != 0 {
		t.Fatalf("cancelled compile must not emit CompilationSucceeded; got %v", succeeded.slice())
	}
	if len(cancelled.slice()) != 1 || cancelled.slice()[0] != 1 {
		t.Fatalf("cancelled compile must emit CompilationCancelled for gen 1; got %v", cancelled.slice())
	}
	if _, ok := svc.store.Stable(u.Path()); ok {
		t.Fatal("cancelled compile must store no stable snapshot")
	}
}
