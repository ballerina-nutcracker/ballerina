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

package compile

import (
	"context"
	"errors"
	"fmt"
	"os"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	"github.com/ballerina-nutcracker/ballerina/projects"
)

func TestFlushIncludesDebounce(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	s := New(p, WithDebounce(time.Hour))
	p.SetListener(s)
	defer s.Shutdown()
	u := openDoc(t, p, tempFileURI(t, "debounce.bal").String(), "public function main() {}\n")

	_ = s.Flush(context.Background())
	if snap, ok := s.store.Stable(u.Path()); !ok || snap.Key().Generation != 1 {
		t.Fatal("Flush returned without compiling the accepted debounced edit")
	}
}

func TestLateOlderRequestCannotReplaceLatest(t *testing.T) {
	t.Parallel()
	p, s := newEngineTestServices(t)
	started, release := make(chan struct{}), make(chan struct{})
	var once sync.Once
	defer once.Do(func() { close(release) })
	var calls int
	s.compileFn = func(*projects.Package, compileCycle) cycleResult {
		calls++
		if calls == 1 {
			close(started)
			<-release
		}
		return cycleResult{}
	}
	u := openDoc(t, p, tempFileURI(t, "late.bal").String(), "public function main() {}\n")
	<-started
	p.Supersede(u.Path())
	p.Supersede(u.Path())
	s.enqueueImmediately(u.Path(), 3)
	s.enqueueImmediately(u.Path(), 2)
	once.Do(func() { close(release) })
	_ = s.Flush(context.Background())
	if snap, ok := s.store.Stable(u.Path()); !ok || snap.Key().Generation != 3 {
		t.Fatal("late older request replaced generation 3")
	}
}

func TestBusyWorkersDoNotBlockListener(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	s := New(p, WithDebounce(0), WithMaxWorkers(1))
	p.SetListener(s)
	defer s.Shutdown()
	started, release := make(chan struct{}), make(chan struct{})
	var once sync.Once
	defer once.Do(func() { close(release) })
	var first sync.Once
	s.compileFn = func(*projects.Package, compileCycle) cycleResult {
		first.Do(func() { close(started); <-release })
		return cycleResult{}
	}
	openDoc(t, p, tempFileURI(t, "busy.bal").String(), "public function main() {}\n")
	<-started
	// Only the listener call is under the limit, not the temporary directory.
	waitingURI := tempFileURI(t, "waiting.bal").String()
	done := make(chan struct{})
	go func() {
		openDoc(t, p, waitingURI, "public function main() {}\n")
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(10 * time.Second):
		t.Error("listener waited for a compile worker")
	}
	once.Do(func() { close(release) })
	<-done
	_ = s.Flush(context.Background())
}

func TestFlushCapturesGenerationBeforeLaterDebouncedEdits(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	s := New(p, WithDebounce(time.Hour))
	p.SetListener(s)
	defer s.Shutdown()
	started, release := make(chan struct{}), make(chan struct{})
	var once sync.Once
	defer once.Do(func() { close(release) })
	var first sync.Once
	s.compileFn = func(*projects.Package, compileCycle) cycleResult {
		first.Do(func() { close(started); <-release })
		return cycleResult{}
	}
	u := openDoc(t, p, tempFileURI(t, "wait-target.bal").String(), "public function main() {}\n")
	flushed := make(chan error, 1)
	go func() { flushed <- s.Flush(context.Background()) }()
	<-started
	updateDoc(t, p, u.String(), "public function main() { /* later */ }\n", 2)
	once.Do(func() { close(release) })
	select {
	case err := <-flushed:
		if !errors.Is(err, ErrObsolete) {
			t.Fatalf("superseded target: %v", err)
		}
	case <-time.After(time.Second):
		t.Fatal("later debounced edit extended the wait")
	}
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	if snap, ok := s.store.Stable(u.Path()); !ok || snap.Key().Generation != 2 {
		t.Fatal("later edit lost")
	}
}

func TestMoreThan256UpdatesRetainLatest(t *testing.T) {
	t.Parallel()
	p, s := newEngineTestServices(t)
	started, release := make(chan struct{}), make(chan struct{})
	var once sync.Once
	defer once.Do(func() { close(release) })
	var calls atomic.Int32
	s.compileFn = func(*projects.Package, compileCycle) cycleResult {
		if calls.Add(1) == 1 {
			close(started)
			<-release
		}
		return cycleResult{}
	}
	u := openDoc(t, p, tempFileURI(t, "burst.bal").String(), "public function main() {}\n")
	<-started
	// 300 exceeds the removed critical queue's capacity of 256.
	for version := int32(2); version <= 301; version++ {
		updateDoc(t, p, u.String(), "public function main() {}\n", version)
	}
	once.Do(func() { close(release) })
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	snap, ok := s.store.Stable(u.Path())
	if !ok || snap.Key().Generation != 301 || calls.Load() != 2 {
		t.Fatalf("latest=%v present=%v compile calls=%d", snap.Key(), ok, calls.Load())
	}
}

func TestReadyProjectsUseBoundedWorkersAndDrain(t *testing.T) {
	t.Parallel()
	const roots, workers = 12, 2 // More waiting roots than worker slots.
	p := workspace.New(os.DirFS, workspace.WithMaxProjects(roots))
	s := New(p, WithDebounce(0), WithMaxWorkers(workers))
	p.SetListener(s)
	defer s.Shutdown()
	started := make(chan struct{}, roots)
	release := make(chan struct{})
	var once sync.Once
	defer once.Do(func() { close(release) })
	var active, peak, calls atomic.Int32
	s.compileFn = func(*projects.Package, compileCycle) cycleResult {
		n := active.Add(1)
		for old := peak.Load(); old < n && !peak.CompareAndSwap(old, n); old = peak.Load() {
		}
		started <- struct{}{}
		<-release
		calls.Add(1)
		active.Add(-1)
		return cycleResult{}
	}
	for i := range roots {
		openDoc(t, p, tempFileURI(t, fmt.Sprintf("root-%d.bal", i)).String(), "public function main() {}\n")
	}
	for range workers {
		<-started
	}
	s.cycleMu.Lock()
	running, waiting := s.workers, len(s.ready)
	s.cycleMu.Unlock()
	if running != workers || waiting != roots-workers {
		t.Fatalf("workers=%d ready=%d", running, waiting)
	}
	once.Do(func() { close(release) })
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	if peak.Load() != workers || calls.Load() != roots {
		t.Fatalf("peak=%d completed=%d", peak.Load(), calls.Load())
	}
	ctx, cancel := context.WithTimeout(context.Background(), time.Second)
	defer cancel()
	for {
		s.cycleMu.Lock()
		running, changed := s.workers, s.cycleChanged
		s.cycleMu.Unlock()
		if running == 0 {
			break
		}
		select {
		case <-changed:
		case <-ctx.Done():
			t.Fatal("idle compile workers did not stop")
		}
	}
}

func TestSealedReadAfterDiscardDoesNotWaitForContextExpiry(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	s := New(p, WithDebounce(time.Hour))
	p.SetListener(s)
	u := openDoc(t, p, tempFileURI(t, "discarded-read.bal").String(), "public function main() {}\n")
	s.Shutdown()
	ctx, cancel := context.WithTimeout(context.Background(), 200*time.Millisecond)
	defer cancel()
	if _, ok := s.SealedModuleFor(ctx, u); ok || ctx.Err() != nil {
		t.Fatalf("discarded read: ok=%v context=%v", ok, ctx.Err())
	}
}

type pausedFlushContext struct {
	context.Context
	entered chan struct{}
	resume  chan struct{}
	once    sync.Once
}

func (c *pausedFlushContext) Done() <-chan struct{} {
	c.once.Do(func() { close(c.entered); <-c.resume })
	return c.Context.Done()
}

func TestEvictionCannotEraseOutcomeOfExistingWait(t *testing.T) {
	t.Parallel()
	p, s := newEngineTestServices(t)
	started, release := make(chan struct{}), make(chan struct{})
	s.compileFn = func(*projects.Package, compileCycle) cycleResult { close(started); <-release; return cycleResult{} }
	u := openDoc(t, p, tempFileURI(t, "evicted-wait.bal").String(), "public function main() {}\n")
	<-started
	deadline, cancel := context.WithTimeout(context.Background(), time.Second)
	defer cancel()
	ctx := &pausedFlushContext{Context: deadline, entered: make(chan struct{}), resume: make(chan struct{})}
	waited := make(chan error, 1)
	go func() { waited <- s.Flush(ctx) }()
	<-ctx.entered
	close(release)
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	s.ProjectEvicted(u.Path())
	close(ctx.resume)
	if err := <-waited; err != nil {
		t.Fatalf("completed outcome erased during eviction: %v", err)
	}
}

func TestFlushSkipsRootEvictedWithPendingWork(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS, workspace.WithMaxProjects(1))
	s := New(p, WithDebounce(time.Hour))
	p.SetListener(s)
	defer s.Shutdown()
	text := "public function main() {}\n"
	evicted := openDoc(t, p, tempFileURI(t, "evicted-pending.bal").String(), text)
	retained := openDoc(t, p, tempFileURI(t, "retained.bal").String(), text)
	if s.isKnown(evicted.Path()) {
		t.Fatal("first project was not evicted")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	for flush := 1; flush <= 2; flush++ {
		if err := s.Flush(ctx); err != nil {
			t.Fatalf("flush %d: %v", flush, err)
		}
		if _, ok := s.store.Stable(retained.Path()); !ok {
			t.Fatalf("flush %d: retained project has no stable result", flush)
		}
	}
}

func TestReadyRootsCompileOldestFirst(t *testing.T) {
	t.Parallel()
	const roots = 8
	p := workspace.New(os.DirFS)
	s := New(p, WithDebounce(0), WithMaxWorkers(1))
	p.SetListener(s)
	defer s.Shutdown()
	recorder := &diagnosticRecorder{}
	s.SetListener(recorder)
	started, release := make(chan struct{}), make(chan struct{})
	var once sync.Once
	defer once.Do(func() { close(release) })
	var first sync.Once
	s.compileFn = func(*projects.Package, compileCycle) cycleResult {
		first.Do(func() { close(started); <-release })
		return cycleResult{}
	}
	var expected []string
	for i := range roots {
		u := openDoc(t, p, tempFileURI(t, fmt.Sprintf("fifo-%d.bal", i)).String(), "public function main() {}\n")
		expected = append(expected, u.Path())
		if i == 0 {
			<-started
		}
	}
	once.Do(func() { close(release) })
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	if len(recorder.results) != roots {
		t.Fatalf("completed %d roots, want %d", len(recorder.results), roots)
	}
	for i, result := range recorder.results {
		if result.Key.SourceRoot != expected[i] {
			t.Fatalf("result %d root = %q, want oldest %q", i, result.Key.SourceRoot, expected[i])
		}
	}
}

func TestSealedReadRebuildsEvictedSnapshot(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	s := New(p, WithDebounce(0), WithMaxStableSnapshots(1))
	p.SetListener(s)
	defer s.Shutdown()
	text := "public function main() {}\n"
	first := openDoc(t, p, tempFileURI(t, "sealed-cache-victim.bal").String(), text)
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	openDoc(t, p, tempFileURI(t, "sealed-cache-newest.bal").String(), text)
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	if _, ok := s.store.Stable(first.Path()); ok {
		t.Fatal("first snapshot was not evicted")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()
	view, ok := s.SealedModuleFor(ctx, first)
	if !ok {
		t.Fatalf("sealed read did not rebuild an evicted snapshot: %v", ctx.Err())
	}
	if got, ok := view.SourceText(first); !ok || got != text {
		t.Fatalf("rebuilt source = %q, available=%v", got, ok)
	}
}

func TestLaterEditKeepsFlushPromotionBehindRunningCycle(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	s := New(p, WithDebounce(time.Hour), WithMaxWorkers(1))
	p.SetListener(s)
	defer s.Shutdown()
	started, release := make(chan struct{}), make(chan struct{})
	var once sync.Once
	defer once.Do(func() { close(release) })
	var first sync.Once
	s.compileFn = func(*projects.Package, compileCycle) cycleResult {
		first.Do(func() { close(started); <-release })
		return cycleResult{}
	}
	u := openDoc(t, p, tempFileURI(t, "promoted-pending.bal").String(), "public function main() {}\n")
	s.enqueueImmediately(u.Path(), 1)
	<-started
	updateDoc(t, p, u.String(), "public function main() { }\n", 2)
	deadline, cancel := context.WithCancel(context.Background())
	defer cancel()
	waiting := make(chan struct{}, 1)
	ctx := &sealedWaitContext{Context: deadline, waiting: waiting}
	done := make(chan error, 1)
	go func() { done <- s.Flush(ctx) }()
	<-waiting
	updateDoc(t, p, u.String(), "public function main() {  }\n", 3)
	once.Do(func() { close(release) })
	select {
	case err := <-done:
		if err != nil {
			t.Fatal(err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("later edit re-armed the debounce of flush-promoted work")
	}
	if snap, ok := s.store.Stable(u.Path()); !ok || snap.Key().Generation != 3 {
		t.Fatalf("latest promoted result = %v, present=%v", snap.Key(), ok)
	}
}
