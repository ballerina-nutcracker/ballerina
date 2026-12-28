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

package corpus

import (
	"bytes"
	"io"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/ls/server"
)

// A batch boundary pauses reads, not the connection. EOF now tears down the
// server, so a fixture's filesystem actions must not end its LSP session.
type batchReader struct {
	input     chan signatureBatch
	current   *bytes.Reader
	completed chan error
	before    func(string)
}

func (r *batchReader) Read(p []byte) (int, error) {
	for {
		if r.current != nil {
			n, err := r.current.Read(p)
			if err != io.EOF {
				return n, err
			}
			r.completed <- nil
			r.current = nil
		}
		batch, ok := <-r.input
		if !ok {
			return 0, io.EOF
		}
		if r.before != nil {
			r.before(batch.root)
		}
		r.current = bytes.NewReader(batch.input)
		r.completed = batch.done
	}
}

func (t *stepTransport) start(srv *server.Server) {
	t.reader = &batchReader{input: make(chan signatureBatch)}
	t.done = make(chan struct{})
	go func() { t.err = srv.Serve(); close(t.done) }()
}

func (t *stepTransport) exchange(input []byte) error {
	batch := signatureBatch{input: input, done: make(chan error, 1)}
	select {
	case t.reader.input <- batch:
	case <-t.done:
		return t.err
	}
	select {
	case err := <-batch.done:
		return err
	case <-t.done:
		return t.err
	}
}

func (t *stepTransport) stop(test *testing.T) {
	close(t.reader.input)
	<-t.done
	if t.err != nil {
		test.Error(t.err)
	}
}
