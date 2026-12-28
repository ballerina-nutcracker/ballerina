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

package server

import (
	"context"
	"errors"
	"fmt"
	"runtime/debug"

	"github.com/ballerina-nutcracker/ballerina/ls/core/compile"
	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
)

type publicationEnd struct {
	generation uint64
	err        error
}

// DiagnosticsReady records only the latest generation. No other lock is taken
// while pendingMu is held, including diagnosticMu and the transport write lock.
func (s *Server) DiagnosticsReady(result compile.DiagnosticsResult) {
	s.pendingMu.Lock()
	defer s.pendingMu.Unlock()
	root, gen := result.Key.SourceRoot, result.Key.Generation
	if s.outputClosed || gen <= s.outputLatest[root] {
		return
	}
	s.outputLatest[root] = gen
	if _, ok := s.pendingDiagnostics[root]; !ok {
		s.diagnosticRoots = append(s.diagnosticRoots, root)
	}
	s.pendingDiagnostics[root] = result
	if !s.writing {
		s.writing = true
		go s.writeDiagnostics()
	}
}

func (s *Server) ProjectEvicted(root string) {
	s.pendingMu.Lock()
	delete(s.lastPublished, root)
	s.pendingMu.Unlock()
}

func (s *Server) writeDiagnostics() {
	for {
		s.pendingMu.Lock()
		if len(s.diagnosticRoots) == 0 {
			s.writing = false
			s.notifyOutputLocked()
			s.pendingMu.Unlock()
			return
		}
		root := s.diagnosticRoots[0]
		s.diagnosticRoots[0] = ""
		s.diagnosticRoots = s.diagnosticRoots[1:]
		result := s.pendingDiagnostics[root]
		delete(s.pendingDiagnostics, root)
		s.pendingMu.Unlock()
		err := s.outputDiagnostics(result)
		s.pendingMu.Lock()
		gen := result.Key.Generation
		if gen >= s.outputEnded[root].generation {
			s.outputEnded[root] = publicationEnd{gen, err}
		}
		if err == nil && gen > s.lastPublished[root] {
			s.lastPublished[root] = gen
		}
		s.notifyOutputLocked()
		s.pendingMu.Unlock()
	}
}

func (s *Server) notifyOutputLocked() {
	close(s.outputChanged)
	s.outputChanged = make(chan struct{})
}

func (s *Server) outputDiagnostics(result compile.DiagnosticsResult) (err error) {
	defer func() {
		if r := recover(); r != nil {
			err = fmt.Errorf("diagnostics output panic: %v", r)
			s.logger.Error("diagnostics output panic", "root", result.Key.SourceRoot, "generation", result.Key.Generation, "recovered", r, "stack", string(debug.Stack()))
		}
	}()
	root, gen := result.Key.SourceRoot, result.Key.Generation
	if current, ok := s.projects.Generation(root); !ok || current != gen {
		return compile.ErrObsolete
	}
	var errs []error
	for _, u := range s.projects.OpenDocumentsUnder(root) {
		if err := s.publishDocumentDiagnostics(root, gen, u, result.Diagnostics[u]); err != nil {
			errs = append(errs, err)
		}
	}
	return errors.Join(errs...)
}

func (s *Server) publishDocumentDiagnostics(root string, gen uint64, u workspace.DocumentURI, diags []compile.CompilerDiagnostic) error {
	s.diagnosticMu.Lock()
	defer s.diagnosticMu.Unlock()
	if g, ok := s.projects.Generation(root); !ok || g != gen {
		return compile.ErrObsolete
	}
	snap, open := s.projects.Snapshot(u)
	if !open {
		return compile.ErrObsolete
	}
	s.pendingMu.Lock()
	closed := s.outputClosed
	s.pendingMu.Unlock()
	if closed {
		return compile.ErrObsolete
	}
	note := s.publishDiagnostics(snap.ClientURI, snap.Version, true, convertDiagnostics(diags, snap.Text))
	if err := s.write(*note); err != nil {
		s.logger.Error("diagnostics write failed", "error", err)
		return err
	}
	return nil
}

// Flush waits for accepted compilation and the output of the same generations.
// It does not wait for later edits and never interrupts a blocked write.
func (s *Server) Flush(ctx context.Context) error {
	var targets map[string]uint64
	var compileErr error
	if s.compiler != nil {
		targets, compileErr = s.compiler.FlushGenerations(ctx)
	}
	if ctx.Err() != nil {
		return ctx.Err()
	}
	for {
		s.pendingMu.Lock()
		done := true
		var errs []error
		for root, gen := range targets {
			end := s.outputEnded[root]
			if end.generation < gen {
				done = false
			} else if end.err != nil {
				errs = append(errs, fmt.Errorf("%s generation %d: %w", root, end.generation, end.err))
			}
		}
		changed := s.outputChanged
		s.pendingMu.Unlock()
		if done {
			return errors.Join(append(errs, compileErr)...)
		}
		select {
		case <-changed:
		case <-ctx.Done():
			return ctx.Err()
		}
	}
}

func (s *Server) discard() {
	s.pendingMu.Lock()
	s.outputClosed = true
	for root, result := range s.pendingDiagnostics {
		s.outputEnded[root] = publicationEnd{result.Key.Generation, compile.ErrObsolete}
	}
	clear(s.pendingDiagnostics)
	s.diagnosticRoots = nil
	s.notifyOutputLocked()
	s.pendingMu.Unlock()
	s.cancelAndDrainTrackedRequests()
	if s.compiler != nil {
		s.compiler.Shutdown()
	}
	if s.projects != nil {
		_ = s.projects.Shutdown(context.Background())
	}
	s.pendingMu.Lock()
	for s.writing {
		changed := s.outputChanged
		s.pendingMu.Unlock()
		<-changed
		s.pendingMu.Lock()
	}
	s.pendingMu.Unlock()
}
