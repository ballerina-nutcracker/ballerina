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

package server

import (
	"bufio"
	"bytes"
	"encoding/json"
	"errors"
	"io"
	"os"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/ls/core/compile"
	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	"github.com/ballerina-nutcracker/ballerina/ls/protocol"
)

// Buffered writes let request goroutines reply while Serve drains them via
// $test/flushRequests, without requiring a concurrent reader.
type batchTransport struct {
	reader       *bytes.Reader
	writer       bytes.Buffer
	batches      chan []byte
	acknowledged chan struct{}
	done         chan struct{}
	err          error
}

func (t *batchTransport) Read(p []byte) (int, error) {
	if t.batches == nil {
		return t.reader.Read(p)
	}
	for {
		if t.reader != nil {
			n, err := t.reader.Read(p)
			if err != io.EOF {
				return n, err
			}
			t.acknowledged <- struct{}{}
			t.reader = nil
		}
		data, ok := <-t.batches
		if !ok {
			return 0, io.EOF
		}
		t.reader = bytes.NewReader(data)
	}
}
func (t *batchTransport) Write(p []byte) (int, error) { return t.writer.Write(p) }

func newBatchServer(t *testing.T) (*Server, *batchTransport) {
	t.Helper()

	projects := workspace.New(os.DirFS)
	compiler := compile.New(projects, compile.WithDebounce(0))
	projects.SetListener(compiler)
	t.Cleanup(func() { compiler.Shutdown() })
	bt := &batchTransport{}
	srv := New(bt, projects, compiler)
	compiler.SetListener(srv)
	return srv, bt
}

// Callers must drain tracked requests before Serve returns to avoid racing response reads.
func runBatch(t *testing.T, srv *Server, bt *batchTransport, messages []protocol.Message) ([]protocol.Message, error) {
	t.Helper()
	var input bytes.Buffer
	for _, m := range messages {
		if err := protocol.WriteMessage(&input, m); err != nil {
			t.Fatalf("frame message: %v", err)
		}
	}
	if bt.batches == nil {
		bt.batches = make(chan []byte)
		bt.acknowledged = make(chan struct{}, 1)
		bt.done = make(chan struct{})
		go func() { bt.err = srv.Serve(); close(bt.done) }()
		t.Cleanup(func() { close(bt.batches); <-bt.done })
	}
	bt.writer.Reset()
	var err error
	select {
	case bt.batches <- input.Bytes():
	case <-bt.done:
		err = bt.err
	}
	if err == nil {
		select {
		case <-bt.acknowledged:
		case <-bt.done:
			err = bt.err
		}
	}
	reader := bufio.NewReader(bytes.NewReader(bt.writer.Bytes()))
	var responses []protocol.Message
	for {
		m, rerr := protocol.ReadMessage(reader)
		if rerr == io.EOF {
			break
		}
		if rerr != nil {
			t.Fatalf("read response: %v", rerr)
		}
		responses = append(responses, m)
	}
	return responses, err
}

func reqMessage(id, method string, params any) protocol.Message {
	encoded, _ := json.Marshal(params)
	return protocol.Message{JSONRPC: "2.0", ID: json.RawMessage(id), Method: method, Params: encoded}
}

func notifMessage(method string, params any) protocol.Message {
	encoded, _ := json.Marshal(params)
	return protocol.Message{JSONRPC: "2.0", Method: method, Params: encoded}
}

func mustFindResponse(t *testing.T, responses []protocol.Message, id string) protocol.Message {
	t.Helper()
	for _, m := range responses {
		if string(m.ID) == id {
			return m
		}
	}
	t.Fatalf("no response with id %s among %d responses", id, len(responses))
	return protocol.Message{}
}

func TestRegistryEntryRemovedOnCompletion(t *testing.T) {
	t.Parallel()
	srv, bt := newBatchServer(t)
	if _, err := runBatch(t, srv, bt, []protocol.Message{
		reqMessage(`"1"`, "initialize", map[string]any{}),
		notifMessage("initialized", map[string]any{}),
		reqMessage(`"r1"`, "$test/blockRequest", map[string]any{}),
		notifMessage("$test/releaseRequest", map[string]any{"id": "r1"}),
		notifMessage("$test/flushRequests", map[string]any{}),
	}); err != nil {
		t.Fatal(err)
	}
	if entry := srv.registry.lookup(`"r1"`); entry != nil {
		t.Fatal("registry still has entry for completed request \"r1\"")
	}
}

func TestCancelAfterCompletionIsNoop(t *testing.T) {
	t.Parallel()
	srv, bt := newBatchServer(t)
	responses, err := runBatch(t, srv, bt, []protocol.Message{
		reqMessage(`"1"`, "initialize", map[string]any{}),
		notifMessage("initialized", map[string]any{}),
		reqMessage(`"c1"`, "$test/blockRequest", map[string]any{}),
		notifMessage("$test/releaseRequest", map[string]any{"id": "c1"}),
		notifMessage("$test/flushRequests", map[string]any{}),
		notifMessage("$/cancelRequest", map[string]any{"id": "c1"}),
		notifMessage("$test/flushRequests", map[string]any{}),
	})
	if err != nil {
		t.Fatalf("Serve: %v", err)
	}
	if len(responses) != 2 {
		t.Fatalf("got %d responses, want 2 (initialize + result; stale cancel must be a no-op): %+v", len(responses), responses)
	}
	r := mustFindResponse(t, responses, `"c1"`)
	if r.Error != nil {
		t.Fatalf("completion response = %+v, want result for \"c1\"", r)
	}
}

func TestShutdownDrainsTrackedRequests(t *testing.T) {
	t.Parallel()
	srv, bt := newBatchServer(t)
	responses, err := runBatch(t, srv, bt, []protocol.Message{
		reqMessage(`"1"`, "initialize", map[string]any{}),
		notifMessage("initialized", map[string]any{}),
		reqMessage(`"sd"`, "$test/blockRequest", map[string]any{}),
		reqMessage(`"sh"`, "shutdown", nil),
		notifMessage("exit", map[string]any{}),
	})
	if err != nil {
		t.Fatalf("Serve: %v", err)
	}
	cancelled := mustFindResponse(t, responses, `"sd"`)
	if cancelled.Error == nil || cancelled.Error.Code != rpcRequestCancelled {
		t.Fatalf("in-flight response = %+v, want RequestCancelled -32800", cancelled)
	}
	sh := mustFindResponse(t, responses, `"sh"`)
	if string(sh.Result) != "null" {
		t.Fatalf("shutdown response = %+v, want null result", sh)
	}
}

func TestExitWithoutShutdownDrains(t *testing.T) {
	t.Parallel()
	srv, bt := newBatchServer(t)
	responses, err := runBatch(t, srv, bt, []protocol.Message{
		reqMessage(`"1"`, "initialize", map[string]any{}),
		notifMessage("initialized", map[string]any{}),
		reqMessage(`"xd"`, "$test/blockRequest", map[string]any{}),
		notifMessage("exit", map[string]any{}),
	})
	if !errors.Is(err, errExitedWithoutShutdown) {
		t.Fatalf("Serve = %v, want %v", err, errExitedWithoutShutdown)
	}
	cancelled := mustFindResponse(t, responses, `"xd"`)
	if cancelled.Error == nil || cancelled.Error.Code != rpcRequestCancelled {
		t.Fatalf("in-flight response = %+v, want RequestCancelled -32800", cancelled)
	}
}

func TestCancelIDKeyDistinguishesStringAndInteger(t *testing.T) {
	t.Parallel()
	srv, bt := newBatchServer(t)
	responses, err := runBatch(t, srv, bt, []protocol.Message{
		reqMessage(`"1"`, "initialize", map[string]any{}),
		notifMessage("initialized", map[string]any{}),
		reqMessage(`"5"`, "$test/blockRequest", map[string]any{}),
		reqMessage(`5`, "$test/blockRequest", map[string]any{}),
		notifMessage("$/cancelRequest", map[string]any{"id": "5"}),
		notifMessage("$test/releaseRequest", map[string]any{"id": 5}),
		notifMessage("$test/flushRequests", map[string]any{}),
	})
	if err != nil {
		t.Fatalf("Serve: %v", err)
	}
	str := mustFindResponse(t, responses, `"5"`)
	if str.Error == nil || str.Error.Code != rpcRequestCancelled {
		t.Fatalf("string id \"5\" response = %+v, want -32800", str)
	}
	num := mustFindResponse(t, responses, `5`)
	if num.Error != nil {
		t.Fatalf("integer id 5 response = %+v, want result (must not be cancelled by string-id cancel)", num)
	}
}
