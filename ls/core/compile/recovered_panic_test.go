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
	"bytes"
	"context"
	"os"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"github.com/ballerina-nutcracker/ballerina/ls/core/observability"
	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	"github.com/ballerina-nutcracker/ballerina/projects"
)

type sealedWaitContext struct {
	context.Context
	waiting chan<- struct{}
	once    sync.Once
}

func (c *sealedWaitContext) Done() <-chan struct{} {
	c.once.Do(func() { c.waiting <- struct{}{} })
	return c.Context.Done()
}

func TestRecoveredPanicLifecycleResetAllowsNextGeneration(t *testing.T) {
	t.Parallel()
	for _, tc := range []struct {
		name string
		kind string
	}{
		{"registration", "registration"},
		{"eviction", "eviction"},
		{"kind transition", "kind transition"},
	} {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			projectService, svc := newEngineTestServices(t)
			svc.compileFn = func(*projects.Package, compileCycle) cycleResult { panic("lifecycle reset panic") }
			u := openDoc(t, projectService, tempFileURI(t, "reset-panic.bal").String(), "public function main() {}\n")
			_ = svc.Flush(context.Background())
			if !svc.generationFailed(u.Path(), 1) {
				t.Fatal("missing failure marker before lifecycle reset")
			}
			switch tc.kind {
			case "registration":
				svc.ProjectRegistered(u.Path())
			case "eviction":
				svc.ProjectEvicted(u.Path())
				svc.ProjectRegistered(u.Path())
			case "kind transition":
				svc.ProjectKindTransitioned(u.Path(), u.Path())
			}
			svc.compileFn = realCompilePackage
			// Real lifecycle reloads always assign a fresh lifetime generation.
			projectService.Supersede(u.Path())
			svc.enqueueImmediately(u.Path(), 2)
			_ = svc.Flush(context.Background())
			if svc.generationFailed(u.Path(), 1) {
				t.Fatal("lifecycle reset retained the failure marker")
			}
			if _, ok := svc.SealedModuleFor(context.Background(), u); !ok {
				t.Fatal("lifecycle reset did not allow real compilation of the next generation")
			}
		})
	}
}

func TestRecoveredPanicRejectsAlreadyPendingGeneration(t *testing.T) {
	t.Parallel()
	projectService, svc := newEngineTestServices(t)
	failed := collectGen(t, svc, cycleFailed)
	succeeded := collectGen(t, svc, cycleSucceeded)
	started, release := make(chan struct{}), make(chan struct{})
	var releaseOnce sync.Once
	releaseNow := func() { releaseOnce.Do(func() { close(release) }) }
	defer releaseNow()
	var attempts atomic.Int32
	svc.compileFn = func(*projects.Package, compileCycle) cycleResult {
		if attempts.Add(1) == 1 {
			close(started)
			<-release
		}
		panic("pending panic")
	}
	u := openDoc(t, projectService, tempFileURI(t, "pending-panic.bal").String(), "public function main() {}\n")
	<-started
	svc.enqueueImmediately(u.Path(), 1)
	releaseNow()
	_ = svc.Flush(context.Background())
	if got := attempts.Load(); got != 1 {
		t.Errorf("attempts including pre-failure pending request = %d, want 1", got)
	}
	if got := failed.slice(); len(got) != 1 || got[0] != 1 {
		t.Errorf("failure events = %v, want [1]", got)
	}
	if got := succeeded.slice(); len(got) != 0 {
		t.Errorf("success events for failed generation = %v", got)
	}
}

func TestRecoveredPanicSealedWaitersAndLaterGeneration(t *testing.T) {
	t.Parallel()
	projectService, svc := newEngineTestServices(t)
	failed := collectGen(t, svc, cycleFailed)
	succeeded := collectGen(t, svc, cycleSucceeded)
	var attempts atomic.Int32
	started, release := make(chan struct{}), make(chan struct{})
	var releaseOnce sync.Once
	releaseNow := func() { releaseOnce.Do(func() { close(release) }) }
	defer releaseNow()
	svc.compileFn = func(*projects.Package, compileCycle) cycleResult {
		if attempts.Add(1) == 1 {
			close(started)
			<-release
		}
		panic("sealed panic")
	}

	u := openDoc(t, projectService, tempFileURI(t, "sealed-panic.bal").String(), "public function main() {}\n")
	<-started
	var waiters sync.WaitGroup
	ready := make(chan struct{}, 8)
	for range 8 {
		waiters.Go(func() {
			deadline, cancel := context.WithTimeout(context.Background(), 500*time.Millisecond)
			defer cancel()
			ctx := &sealedWaitContext{Context: deadline, waiting: ready}
			if _, ok := svc.SealedModuleFor(ctx, u); ok {
				t.Error("panicked generation supplied a sealed module")
			}
			if ctx.Err() != nil {
				t.Error("sealed read waited for context expiry instead of failure")
			}
			if !svc.generationFailed(u.Path(), 1) {
				t.Error("failure marker absent after waiter release")
			}
		})
	}
	for range 8 {
		<-ready
	}
	releaseNow()
	waiters.Wait()
	_ = svc.Flush(context.Background())
	for range 3 {
		ctx, cancel := context.WithTimeout(context.Background(), 500*time.Millisecond)
		_, ok := svc.SealedModuleFor(ctx, u)
		if ok || ctx.Err() != nil {
			t.Errorf("repeated read: ok=%v context=%v", ok, ctx.Err())
		}
		cancel()
	}
	_ = svc.Flush(context.Background())
	if got := attempts.Load(); got != 1 {
		t.Errorf("compilation attempts = %d, want 1", got)
	}
	if got := failed.slice(); len(got) != 1 || got[0] != 1 {
		t.Errorf("failure events = %v, want [1]", got)
	}
	if got := succeeded.slice(); len(got) != 0 {
		t.Errorf("successful events for panicked generation = %v", got)
	}
	if _, ok := svc.store.Stable(u.Path()); ok {
		t.Error("panicked generation stored a successful snapshot")
	}

	svc.compileFn = realCompilePackage
	after := "public function main() { /* next generation */ }\n"
	updateDoc(t, projectService, u.String(), after, 2)
	_ = svc.Flush(context.Background())
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	view, ok := svc.SealedModuleFor(ctx, u)
	if !ok {
		t.Fatal("real compilation after failure did not supply a sealed module")
	}
	if text, ok := view.SourceText(u); !ok || text != after {
		t.Errorf("later generation source = %q, %v", text, ok)
	}
	_ = svc.Flush(context.Background())
	if got := succeeded.slice(); len(got) != 1 || got[0] != 2 {
		t.Errorf("later generation successes = %v, want [2]", got)
	}
}

type panicLogWriter struct {
	bytes.Buffer
	closes int
}

func (w *panicLogWriter) Close() error {
	w.closes++
	return nil
}

func TestRecoveredPanicHostWriter(t *testing.T) {
	t.Parallel()
	var logs panicLogWriter
	logger := observability.New(&logs)

	projectService := workspace.New(os.DirFS)
	svc := New(projectService, WithDebounce(0), WithLogger(logger), WithLogger(nil))
	projectService.SetListener(svc)
	defer svc.Shutdown()
	if svc.logger != logger {
		t.Fatal("nil logger option replaced the injected logger")
	}
	svc.compileFn = func(*projects.Package, compileCycle) cycleResult { panic("host-writer panic") }
	u := openDoc(t, projectService, tempFileURI(t, "log-panic.bal").String(), "public function main() {}\n")
	_ = svc.Flush(context.Background())
	svc.Shutdown()
	out := logs.String()
	for _, want := range []string{"level=ERROR", "recovered=\"host-writer panic\"", "root=", u.Path(), "generation=1", "stack=", "runtime/debug.Stack", "runCycle", "TestRecoveredPanicHostWriter"} {
		if !strings.Contains(out, want) {
			t.Errorf("host log missing %q: %s", want, out)
		}
	}
	if got := strings.Count(out, "level=ERROR"); got != 1 {
		t.Errorf("recovery records = %d, want 1", got)
	}
	if logs.closes != 0 {
		t.Errorf("compiler closed host writer %d times", logs.closes)
	}
}

func TestRecoveredPanicNilLogger(t *testing.T) {
	t.Parallel()
	projectService, svc := newEngineTestServices(t)
	WithLogger(nil)(svc)
	if svc.logger == nil {
		t.Fatal("nil logger option removed the quiet default")
	}
	svc.compileFn = func(*projects.Package, compileCycle) cycleResult { panic("quiet panic") }
	u := openDoc(t, projectService, tempFileURI(t, "quiet-panic.bal").String(), "public function main() {}\n")
	_ = svc.Flush(context.Background())
	if !svc.generationFailed(u.Path(), 1) {
		t.Fatal("nil logger prevented panic recovery")
	}
}

func TestRecoveredStalePanicDoesNotBlockCurrentGeneration(t *testing.T) {
	t.Parallel()
	projectService, svc := newEngineTestServices(t)
	failed := collectGen(t, svc, cycleFailed)
	succeeded := collectGen(t, svc, cycleSucceeded)
	var attempts atomic.Int32
	started, release := make(chan struct{}), make(chan struct{})
	var releaseOnce sync.Once
	releaseNow := func() { releaseOnce.Do(func() { close(release) }) }
	defer releaseNow()
	svc.compileFn = func(pkg *projects.Package, cyc compileCycle) cycleResult {
		if attempts.Add(1) == 1 {
			close(started)
			<-release
			panic("superseded panic")
		}
		return realCompilePackage(pkg, cyc)
	}
	u := openDoc(t, projectService, tempFileURI(t, "stale-panic.bal").String(), "public function main() {}\n")
	<-started
	after := "public function main() { /* superseding generation */ }\n"
	updateDoc(t, projectService, u.String(), after, 2)

	releaseNow()
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
	defer cancel()
	readStart := time.Now()
	view, ok := svc.SealedModuleFor(ctx, u)
	if !ok {
		current, known := svc.reader.Generation(u.Path())
		stable, hasStable := svc.store.Stable(u.Path())
		progress, compiling := svc.store.InProgress(u.Path())
		t.Fatalf("current sealed read failed after %s: context=%v attempts=%d current=%d known=%v failed=%v stable=%v stableGeneration=%d compiling=%v compilingGeneration=%d",
			time.Since(readStart), ctx.Err(), attempts.Load(), current, known, svc.generationFailed(u.Path(), current),
			hasStable, stable.key.Generation, compiling, progress.key.Generation)
	}
	if text, ok := view.SourceText(u); !ok || text != after {
		t.Errorf("current source = %q, %v", text, ok)
	}
	_ = svc.Flush(context.Background())
	if !svc.generationFailed(u.Path(), 1) || svc.generationFailed(u.Path(), 2) {
		t.Error("failure marker is not generation-specific")
	}
	if got := attempts.Load(); got != 2 {
		t.Errorf("compilation attempts = %d, want 2", got)
	}
	if got := failed.slice(); len(got) != 1 || got[0] != 1 {
		t.Errorf("failure events = %v, want [1]", got)
	}
	if got := succeeded.slice(); len(got) != 1 || got[0] != 2 {
		t.Errorf("success events = %v, want [2]", got)
	}
}
