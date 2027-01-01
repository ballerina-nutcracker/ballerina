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
	"runtime/debug"
	"time"

	"github.com/ballerina-nutcracker/ballerina/projects"
)

var (
	// ErrObsolete distinguishes discarded or superseded work from completed work.
	ErrObsolete = errors.New("compilation work became obsolete")
	// ErrCompilationFailed reports a recovered compilation panic.
	ErrCompilationFailed = errors.New("compilation failed")
)

type cycleRequest struct {
	root string
	gen  uint64
	due  time.Time
}

type cycleEnd struct {
	gen uint64
	err error
}

// All scheduling state is protected by cycleMu. A root occurs at most once
// in ready; a running root's newer pending request joins it only on completion.
func (s *CompilationService) enqueue(root string, gen uint64, immediate bool) {
	s.cycleMu.Lock()
	defer s.cycleMu.Unlock()
	if s.closed || (gen != 0 && s.failedGens[root] == gen) {
		return
	}
	if gen < s.accepted[root] {
		return
	}
	if gen == s.accepted[root] {
		if s.pending[root] != nil {
			if immediate {
				s.pending[root].due = time.Time{}
				s.makeReadyLocked(root)
			}
			return
		}
		if !immediate || s.inFlight[root] {
			return
		}
		// A sealed read may rebuild this generation after snapshot-cache eviction.
	}
	s.accepted[root] = gen
	due := time.Time{}
	if !immediate && s.debounce > 0 {
		// Once ready or promoted by a wait, a root must stay ready even if an
		// older cycle is still running. Later edits cannot re-arm that wait.
		if pending := s.pending[root]; pending == nil || !pending.due.IsZero() {
			due = time.Now().Add(s.debounce)
		}
	}
	s.pending[root] = &cycleRequest{root: root, gen: gen, due: due}
	s.makeReadyLocked(root)
	s.wakeDebounceLocked()
}

func (s *CompilationService) enqueueImmediately(root string, gen uint64) { s.enqueue(root, gen, true) }

func (s *CompilationService) makeReadyLocked(root string) {
	p := s.pending[root]
	if p == nil || s.inFlight[root] || s.queued[root] || (!p.due.IsZero() && time.Now().Before(p.due)) {
		return
	}
	s.queued[root] = true
	s.ready = append(s.ready, root)
	if s.workers < s.maxWorkers {
		s.workers++
		go s.worker()
	}
}

func (s *CompilationService) wakeDebounceLocked() {
	select {
	case s.debounceWake <- struct{}{}:
	default:
	}
}

// One timer loop serves all roots, independent of the number of updates.
func (s *CompilationService) debounceLoop() {
	defer close(s.debounceDone)
	timer := time.NewTimer(0)
	timer.Stop()
	defer timer.Stop()
	for {
		s.cycleMu.Lock()
		if s.closed {
			s.cycleMu.Unlock()
			return
		}
		var earliest time.Time
		now := time.Now()
		for root, p := range s.pending {
			if p.due.IsZero() {
				continue
			}
			if !now.Before(p.due) {
				p.due = time.Time{}
				s.makeReadyLocked(root)
			} else if earliest.IsZero() || p.due.Before(earliest) {
				earliest = p.due
			}
		}
		s.cycleMu.Unlock()
		var tick <-chan time.Time
		if !earliest.IsZero() {
			timer.Reset(time.Until(earliest))
			tick = timer.C
		}
		select {
		case <-s.debounceWake:
			if !timer.Stop() {
				select {
				case <-timer.C:
				default:
				}
			}
		case <-tick:
		}
	}
}

func (s *CompilationService) worker() {
	for {
		s.cycleMu.Lock()
		if len(s.ready) == 0 {
			s.workers--
			s.notifyCycleLocked()
			s.cycleMu.Unlock()
			return
		}
		root := s.ready[0]
		s.ready[0] = ""
		s.ready = s.ready[1:]
		delete(s.queued, root)
		req := s.pending[root]
		delete(s.pending, root)
		s.inFlight[root] = true
		s.cycleMu.Unlock()

		err := s.runCycle(req)
		// The test hook observes the end before waiters are released, just as the
		// diagnostics listener does. It is installed only while the service is idle.
		if s.cycleHook != nil {
			s.cycleHook(CompilationKey{root, req.gen}, err)
		}
		s.cycleMu.Lock()
		if req.gen >= s.ended[root].gen {
			s.ended[root] = cycleEnd{req.gen, err}
		}
		delete(s.inFlight, root)
		s.makeReadyLocked(root)
		s.notifyCycleLocked()
		s.cycleMu.Unlock()
	}
}

func (s *CompilationService) notifyCycleLocked() {
	close(s.cycleChanged)
	s.cycleChanged = make(chan struct{})
}

func (s *CompilationService) isClosed() bool {
	s.cycleMu.Lock()
	defer s.cycleMu.Unlock()
	return s.closed
}

func (s *CompilationService) newCompileCycle(req *cycleRequest) compileCycle {
	return compileCycle{
		openText: s.openText, priorState: s.genStateFor(req.root), logger: s.logger,
		stale: func() bool {
			current, ok := s.reader.Generation(req.root)
			return !ok || current != req.gen || s.isClosed()
		},
		commit: func(modules map[projects.ModuleID]moduleGenSnapshot) { s.setGenState(req.root, modules) },
	}
}

func (s *CompilationService) runCycle(req *cycleRequest) (err error) {
	if s.isClosed() {
		return ErrObsolete
	}
	project, gen, ok := s.reader.CurrentProject(req.root)
	if !ok || project == nil || gen != req.gen {
		return ErrObsolete
	}
	pkg := project.CurrentPackage()
	if pkg == nil {
		return ErrObsolete
	}
	if s.generationFailed(req.root, req.gen) {
		return ErrCompilationFailed
	}
	done := make(chan struct{})
	s.store.setInProgress(req.root, InProgressSnapshot{key: CompilationKey{req.root, req.gen}, done: done})
	defer func() { close(done); s.store.clearInProgress(req.root) }()
	defer func() {
		if r := recover(); r != nil {
			s.markGenerationFailed(req.root, req.gen)
			s.logger.Error("compile: recovered panic", "recovered", r, "root", req.root, "generation", req.gen, "stack", string(debug.Stack()))
			err = fmt.Errorf("%w: %v", ErrCompilationFailed, r)
		}
	}()
	result := s.compileFn(pkg, s.newCompileCycle(req))
	snap := StableSnapshot{
		key:               CompilationKey{req.root, req.gen},
		project:           project,
		pkg:               pkg,
		descriptor:        result.descriptor,
		byFile:            result.byFile,
		resByFile:         result.resByFile,
		resolutionErrored: result.resolutionErrored,
	}
	if s.isClosed() || !s.store.publishStable(snap) {
		return ErrObsolete
	}
	if s.listener != nil {
		s.listener.DiagnosticsReady(DiagnosticsResult{Key: snap.key, Diagnostics: s.diagnosticsForSnapshot(snap)})
	}
	return nil
}

// Flush captures accepted generations and starts their debounced work now.
// Later edits do not extend the wait. Obsolete work is not reported as success.
func (s *CompilationService) Flush(ctx context.Context) error {
	_, err := s.FlushGenerations(ctx)
	return err
}

// FlushGenerations returns the successfully compiled targets as well as errors
// for failed or obsolete targets. The diagnostics writer waits for these same
// generations, not for edits accepted after this call.
func (s *CompilationService) FlushGenerations(ctx context.Context) (map[string]uint64, error) {
	s.cycleMu.Lock()
	targets := make(map[string]uint64, len(s.accepted))
	for root, gen := range s.accepted {
		// accepted keeps evicted roots, so that a late update cannot add them again.
		if !s.isKnown(root) {
			continue
		}
		targets[root] = gen
		if p := s.pending[root]; p != nil {
			p.due = time.Time{}
			s.makeReadyLocked(root)
		}
	}
	s.cycleMu.Unlock()
	for {
		if err := ctx.Err(); err != nil {
			return targets, err
		}
		s.cycleMu.Lock()
		complete := true
		var errs []error
		successful := make(map[string]uint64)
		for root, gen := range targets {
			end := s.ended[root]
			if end.gen < gen {
				complete = false
			} else if end.err != nil {
				errs = append(errs, fmt.Errorf("%s generation %d: %w", root, end.gen, end.err))
			} else {
				successful[root] = gen
			}
		}
		changed := s.cycleChanged
		s.cycleMu.Unlock()
		if complete {
			return successful, errors.Join(errs...)
		}
		select {
		case <-changed:
		case <-ctx.Done():
			return targets, ctx.Err()
		}
	}
}

// Shutdown discards pending work, waits for running cycles, and releases snapshots.
// Graceful callers must Flush first. Repeated calls are safe.
func (s *CompilationService) Shutdown() {
	s.shutdownOnce.Do(func() {
		s.cycleMu.Lock()
		s.closed = true
		for root, p := range s.pending {
			s.ended[root] = cycleEnd{p.gen, ErrObsolete}
		}
		clear(s.pending)
		clear(s.queued)
		s.ready = nil
		s.wakeDebounceLocked()
		s.notifyCycleLocked()
		for s.workers > 0 {
			changed := s.cycleChanged
			s.cycleMu.Unlock()
			<-changed
			s.cycleMu.Lock()
		}
		s.cycleMu.Unlock()
		<-s.debounceDone
		s.store.evictAll()
	})
}

func (s *CompilationService) cancel() {
	s.cycleMu.Lock()
	roots := make(map[string]struct{}, len(s.inFlight)+len(s.pending))
	for r := range s.inFlight {
		roots[r] = struct{}{}
	}
	for r := range s.pending {
		roots[r] = struct{}{}
	}
	s.cycleMu.Unlock()
	for r := range roots {
		s.projects.Supersede(r)
	}
}
