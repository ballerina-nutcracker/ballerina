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
	"bufio"
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/ballerina-nutcracker/ballerina/ls/core/compile"
	"github.com/ballerina-nutcracker/ballerina/ls/core/observability"
	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	"github.com/ballerina-nutcracker/ballerina/ls/protocol"
)

func openPublicationProject(t *testing.T, p *workspace.ProjectService, root string, i int) workspace.DocumentURI {
	t.Helper()
	u, err := workspace.FileURIFromPath(filepath.Join(root, fmt.Sprintf("project-%d.bal", i)))
	if err != nil {
		t.Fatal(err)
	}
	if _, err := p.Apply(context.Background(), workspace.DocumentChange{
		Kind: workspace.ChangeOpen, URI: u, Version: 1, Text: "public function main() { missing(); }\n",
	}); err != nil {
		t.Fatal(err)
	}
	return u
}

func TestPendingDiagnosticsSurviveCacheEvictionAndOldRingLimit(t *testing.T) {
	t.Parallel()
	// 70 roots exceeds both the old 64-result ring and the 16-snapshot cache.
	const roots = 70
	p := workspace.New(os.DirFS, workspace.WithMaxProjects(roots))
	c := compile.New(p, compile.WithDebounce(0), compile.WithMaxWorkers(2))
	p.SetListener(c)
	defer c.Shutdown()
	transport := &diagnosticBarrierTransport{entered: make(chan struct{}), release: make(chan struct{})}
	defer transport.releaseWrite()
	s := New(transport, p, c)
	s.versionSupport = true
	c.SetListener(s)
	root := t.TempDir()
	first := openPublicationProject(t, p, root, 0)
	select {
	case <-transport.entered:
	case <-time.After(receiveTimeout):
		t.Fatal("writer did not reach barrier")
	}
	for i := 1; i < roots; i++ {
		u := openPublicationProject(t, p, root, i)
		if _, err := p.Apply(context.Background(), workspace.DocumentChange{Kind: workspace.ChangeUpdate, URI: u, Version: 2, Text: "public function main() { latest(); }\n"}); err != nil {
			t.Fatal(err)
		}
	}
	if err := c.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	if _, _, ok := c.DiagnosticsFor(first.Path()); ok {
		t.Fatal("test did not exceed snapshot cache capacity")
	}
	s.pendingMu.Lock()
	pending, writing := len(s.pendingDiagnostics), s.writing
	s.pendingMu.Unlock()
	if pending != roots-1 || !writing {
		t.Fatalf("pending=%d writing=%v", pending, writing)
	}
	transport.releaseWrite()
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	reader := bufio.NewReader(bytes.NewReader(transport.output.Bytes()))
	seen := make(map[string]bool)
	for {
		message, err := protocol.ReadMessage(reader)
		if err == io.EOF {
			break
		}
		if err != nil {
			t.Fatal(err)
		}
		params := decodePublishDiagnostics(t, message)
		if seen[params.URI] || len(params.Diagnostics) != 1 {
			t.Fatalf("duplicate or lost diagnostics: %+v", params)
		}
		version, ok := params.Version.Value()
		wantVersion := int32(2)
		if params.URI == first.String() {
			wantVersion = 1
		}
		if !ok || version != wantVersion {
			t.Fatalf("wrong final diagnostic version: %+v", params)
		}
		seen[params.URI] = true
	}
	if len(seen) != roots {
		t.Fatalf("diagnostics for %d roots, want %d", len(seen), roots)
	}
	ctx, cancel := context.WithTimeout(context.Background(), receiveTimeout)
	defer cancel()
	for {
		s.pendingMu.Lock()
		writing, changed := s.writing, s.outputChanged
		s.pendingMu.Unlock()
		if !writing {
			break
		}
		select {
		case <-changed:
		case <-ctx.Done():
			t.Fatal("idle diagnostic writer did not stop")
		}
	}
}

type publicationWaitContext struct {
	context.Context
	waiting chan struct{}
	once    sync.Once
}

func (c *publicationWaitContext) Done() <-chan struct{} {
	c.once.Do(func() { close(c.waiting) })
	return c.Context.Done()
}

func TestFlushCancellationDoesNotInterruptBlockedWrite(t *testing.T) {
	t.Parallel()
	p, c := newCoreServices()
	defer c.Shutdown()
	transport := &diagnosticBarrierTransport{entered: make(chan struct{}), release: make(chan struct{})}
	defer transport.releaseWrite()
	s := New(transport, p, c)
	c.SetListener(s)
	openPublicationProject(t, p, t.TempDir(), 0)
	select {
	case <-transport.entered:
	case <-time.After(receiveTimeout):
		t.Fatal("no blocked write")
	}
	if err := c.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	cancelled, cancel := context.WithCancel(context.Background())
	ctx := &publicationWaitContext{Context: cancelled, waiting: make(chan struct{})}
	done := make(chan error, 1)
	go func() { done <- s.Flush(ctx) }()
	<-ctx.waiting
	cancel()
	select {
	case err := <-done:
		if !errors.Is(err, context.Canceled) {
			t.Fatalf("Flush error = %v", err)
		}
	case <-time.After(receiveTimeout):
		t.Fatal("cancelled wait remained blocked on write")
	}
	if transport.output.Len() != 0 {
		t.Fatal("cancellation interrupted the admitted write")
	}
	transport.releaseWrite()
	if err := s.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
}

type failingDiagnosticTransport struct {
	output     bytes.Buffer
	first      sync.Once
	err        error
	panicWrite bool
	entered    chan struct{}
	release    chan struct{}
}

func (*failingDiagnosticTransport) Read([]byte) (int, error) { return 0, io.EOF }
func (t *failingDiagnosticTransport) Write(p []byte) (n int, err error) {
	failed := false
	t.first.Do(func() { failed = true })
	if failed {
		if t.entered != nil {
			close(t.entered)
			<-t.release
		}
		if t.panicWrite {
			panic("injected output panic")
		}
		return 0, t.err
	}
	return t.output.Write(p)
}

func TestOutputFailureAndPanicDoNotStopNextProject(t *testing.T) {
	t.Parallel()
	for _, panicWrite := range []bool{false, true} {
		t.Run(fmt.Sprintf("panic=%v", panicWrite), func(t *testing.T) {
			t.Parallel()
			p, c := newCoreServices()
			defer c.Shutdown()
			failure := errors.New("injected write failure")
			transport := &failingDiagnosticTransport{err: failure, panicWrite: panicWrite, entered: make(chan struct{}), release: make(chan struct{})}
			var releaseOnce sync.Once
			release := func() { releaseOnce.Do(func() { close(transport.release) }) }
			defer release()
			var logs bytes.Buffer
			s := New(transport, p, c, WithLogger(observability.New(&logs)))
			c.SetListener(s)
			root := t.TempDir()
			first := openPublicationProject(t, p, root, 0)
			select {
			case <-transport.entered:
			case <-time.After(receiveTimeout):
				t.Fatal("no admitted output")
			}
			second := openPublicationProject(t, p, root, 1)
			if err := c.Flush(context.Background()); err != nil {
				t.Fatal(err)
			}
			release()
			err := s.Flush(context.Background())
			if err == nil || (!panicWrite && !errors.Is(err, failure)) {
				t.Fatalf("failed output was reported as %v", err)
			}
			s.pendingMu.Lock()
			outputErr := s.outputEnded[first.Path()].err
			s.pendingMu.Unlock()
			if outputErr == nil {
				t.Fatal("failed generation has no output error")
			}
			// The first root's failure remains visible; output for the next root still finishes.
			if err := s.Flush(context.Background()); err == nil {
				t.Fatal("failed write was forgotten")
			}
			message, err := protocol.ReadMessage(bufio.NewReader(bytes.NewReader(transport.output.Bytes())))
			if err != nil {
				t.Fatal(err)
			}
			if got := decodePublishDiagnostics(t, message); got.URI != second.String() || len(got.Diagnostics) != 1 {
				t.Fatalf("next project output = %+v", got)
			}
			if !strings.Contains(logs.String(), "level=ERROR") {
				t.Fatal("output failure was not logged")
			}
		})
	}
}

func TestImmediateShutdownDrainsLastEditAndIsRepeatable(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	c := compile.New(p, compile.WithDebounce(time.Hour))
	p.SetListener(c)
	defer c.Shutdown()
	transport := &failingDiagnosticTransport{}
	// Disable failure injection: this scenario observes successful output.
	transport.first.Do(func() {})
	s := New(transport, p, c)
	c.SetListener(s)
	openPublicationProject(t, p, t.TempDir(), 0)
	if err := s.handleShutdown(); err != nil {
		t.Fatal(err)
	}
	if err := s.handleShutdown(); err != nil {
		t.Fatal(err)
	}
	message, err := protocol.ReadMessage(bufio.NewReader(bytes.NewReader(transport.output.Bytes())))
	if err != nil {
		t.Fatal(err)
	}
	if got := decodePublishDiagnostics(t, message); len(got.Diagnostics) != 1 {
		t.Fatalf("last edit diagnostics = %+v", got)
	}
}

func TestConnectionEOFDiscardsDebouncedWork(t *testing.T) {
	t.Parallel()
	p := workspace.New(os.DirFS)
	c := compile.New(p, compile.WithDebounce(time.Hour))
	p.SetListener(c)
	defer c.Shutdown()
	var input, output bytes.Buffer
	uri := tempFileURI(t, "disconnect.bal")
	messages := []protocol.Message{
		reqMessage("1", "initialize", map[string]any{}),
		notifMessage("textDocument/didOpen", map[string]any{"textDocument": map[string]any{"uri": uri, "version": 1, "text": "public function main() { missing(); }\n"}}),
	}
	for _, message := range messages {
		if err := protocol.WriteMessage(&input, message); err != nil {
			t.Fatal(err)
		}
	}
	s := New(pipeTransport{reader: &input, writer: &output}, p, c)
	c.SetListener(s)
	done := make(chan error, 1)
	go func() { done <- s.Serve() }()
	select {
	case err := <-done:
		if err != nil {
			t.Fatal(err)
		}
	case <-time.After(receiveTimeout):
		t.Fatal("EOF waited for debounced work")
	}
	if err := c.Flush(context.Background()); !errors.Is(err, compile.ErrObsolete) {
		t.Fatalf("discarded work reported as %v", err)
	}
	reader := bufio.NewReader(bytes.NewReader(output.Bytes()))
	message, err := protocol.ReadMessage(reader)
	if err != nil || string(message.ID) != "1" {
		t.Fatalf("initialization response = %+v, %v", message, err)
	}
	if _, err := protocol.ReadMessage(reader); err != io.EOF {
		t.Fatalf("unexpected diagnostics after EOF: %v", err)
	}
}

func TestNewerReadyGenerationRejectsLateOlderResult(t *testing.T) {
	t.Parallel()
	p, c := newCoreServices()
	defer c.Shutdown()
	root := t.TempDir()
	first := openPublicationProject(t, p, root, 0)
	u := openPublicationProject(t, p, root, 1)
	if err := c.Flush(context.Background()); err != nil {
		t.Fatal(err)
	}
	p.Supersede(u.Path())
	generation, _ := p.Generation(u.Path())
	transport := &diagnosticBarrierTransport{entered: make(chan struct{}), release: make(chan struct{})}
	defer transport.releaseWrite()
	s := New(transport, p, nil)
	firstGen, _ := p.Generation(first.Path())
	s.DiagnosticsReady(compile.DiagnosticsResult{Key: compile.CompilationKey{SourceRoot: first.Path(), Generation: firstGen}})
	select {
	case <-transport.entered:
	case <-time.After(receiveTimeout):
		t.Fatal("no blocked output")
	}
	current := compile.DiagnosticsResult{Key: compile.CompilationKey{SourceRoot: u.Path(), Generation: generation}, Diagnostics: map[workspace.DocumentURI][]compile.CompilerDiagnostic{u: {{Code: "latest", Message: "latest"}}}}
	s.DiagnosticsReady(current)
	s.DiagnosticsReady(compile.DiagnosticsResult{Key: compile.CompilationKey{SourceRoot: u.Path(), Generation: generation - 1}})
	transport.releaseWrite()
	ctx, cancel := context.WithTimeout(context.Background(), receiveTimeout)
	defer cancel()
	s.pendingMu.Lock()
	for s.writing {
		changed := s.outputChanged
		s.pendingMu.Unlock()
		select {
		case <-changed:
		case <-ctx.Done():
			t.Fatal("no output")
		}
		s.pendingMu.Lock()
	}
	s.pendingMu.Unlock()
	reader := bufio.NewReader(bytes.NewReader(transport.output.Bytes()))
	if _, err := protocol.ReadMessage(reader); err != nil {
		t.Fatal(err)
	}
	message, err := protocol.ReadMessage(reader)
	if err != nil {
		t.Fatal(err)
	}
	got := decodePublishDiagnostics(t, message)
	encoded, _ := json.Marshal(got.Diagnostics)
	if !bytes.Contains(encoded, []byte("latest")) {
		t.Fatalf("late result displaced newest diagnostics: %s", encoded)
	}
}

// diagnosticsGate blocks only the first diagnostics write, so that earlier
// responses pass.
type diagnosticsGate struct{ *diagnosticBarrierTransport }

func (g diagnosticsGate) Write(p []byte) (int, error) {
	if !bytes.Contains(p, []byte(publishDiagnosticsMethod)) {
		return g.output.Write(p)
	}
	return g.diagnosticBarrierTransport.Write(p)
}

func TestConnectionEOFDoesNotWaitForBlockedWrite(t *testing.T) {
	t.Parallel()
	for _, pendingRequest := range []bool{false, true} {
		t.Run(fmt.Sprintf("pendingRequest=%v", pendingRequest), func(t *testing.T) {
			t.Parallel()
			p, c := newCoreServices()
			defer c.Shutdown()
			transport := &diagnosticBarrierTransport{entered: make(chan struct{}), release: make(chan struct{})}
			input, client := io.Pipe()
			s := New(pipeTransport{reader: input, writer: diagnosticsGate{transport}}, p, c)
			c.SetListener(s)
			done := make(chan struct{})
			var serveErr error
			go func() {
				defer close(done)
				serveErr = s.Serve()
			}()
			defer func() {
				_ = client.Close()
				transport.releaseWrite()
				<-done
				s.requestWG.Wait()
				s.pendingMu.Lock()
				for s.writing {
					changed := s.outputChanged
					s.pendingMu.Unlock()
					<-changed
					s.pendingMu.Lock()
				}
				s.pendingMu.Unlock()
			}()
			send := func(message protocol.Message) {
				t.Helper()
				if err := protocol.WriteMessage(client, message); err != nil {
					t.Fatal(err)
				}
			}
			uri := tempFileURI(t, "blocked.bal")
			send(reqMessage("1", "initialize", map[string]any{}))
			send(notifMessage("textDocument/didOpen", map[string]any{"textDocument": map[string]any{"uri": uri, "version": 1, "text": "public function main() { missing(); }\n"}}))
			select {
			case <-transport.entered:
			case <-time.After(receiveTimeout):
				t.Fatal("no blocked diagnostics write")
			}
			if pendingRequest {
				// The blocked write holds the write lock, so this response cannot finish.
				send(reqMessage("2", "textDocument/completion", map[string]any{
					"textDocument": map[string]any{"uri": uri},
					"position":     map[string]any{"line": 0, "character": 25},
				}))
			}
			if err := client.Close(); err != nil {
				t.Fatal(err)
			}
			select {
			case <-done:
				if serveErr != nil {
					t.Fatal(serveErr)
				}
			case <-time.After(receiveTimeout):
				t.Fatal("Serve did not return during a blocked write")
			}
		})
	}
}
