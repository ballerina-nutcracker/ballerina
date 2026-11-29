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

package parser

import (
	"io/fs"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/test_util"
)

const jbalInputsDir = "testdata/bal"

// jbalInternalErrorInputs lists the inputs under testdata/bal, relative to it, for which the
// pointer-based parser this one replaced reported an INTERNAL_ERROR; this parser may report one
// for them too. That parser reported none on any input when it was removed.
var jbalInternalErrorInputs = []string{}

// TestJBalInputsParse parses every jBallerina input under testdata/bal, except those in
// test_util.RegexParserIgnoreList, and requires that the parser neither panics nor reports an
// INTERNAL_ERROR for an input not in jbalInternalErrorInputs.
// It is a Go test because these inputs are parser robustness cases, most of which no corpus
// category runs: they are jBallerina sources with constructs the later stages do not support.
func TestJBalInputsParse(t *testing.T) {
	if os.Getenv("GOARCH") == "wasm" {
		t.Skip("skipping parser testing wasm")
	}
	t.Parallel()
	for _, input := range jbalInputs(t) {
		t.Run(input, func(t *testing.T) {
			t.Parallel()
			defer func() {
				if r := recover(); r != nil {
					t.Fatalf("panic: %v", r)
				}
			}()
			content, err := os.ReadFile(filepath.Join(jbalInputsDir, input))
			if err != nil {
				t.Fatal(err)
			}
			cx := context.NewCompilerContext(context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff))
			if _, err := GetSyntaxTree(cx, input, string(content)); err != nil {
				t.Errorf("parsing: %v", err)
			}
			if slices.Contains(jbalInternalErrorInputs, input) {
				return
			}
			for _, d := range cx.Diagnostics() {
				if d.DiagnosticInfo().Code() == "INTERNAL_ERROR" {
					t.Errorf("internal error: %s", d.Message())
				}
			}
		})
	}
}

// jbalInputs returns the paths of the .bal files under jbalInputsDir, relative to it with
// forward slashes, except those in test_util.RegexParserIgnoreList.
func jbalInputs(t *testing.T) []string {
	t.Helper()
	var inputs []string
	err := filepath.WalkDir(jbalInputsDir, func(path string, entry fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if entry.IsDir() || !strings.HasSuffix(path, ".bal") {
			return nil
		}
		rel, err := filepath.Rel(jbalInputsDir, path)
		if err != nil {
			return err
		}
		rel = filepath.ToSlash(rel)
		if !slices.Contains(test_util.RegexParserIgnoreList, rel) {
			inputs = append(inputs, rel)
		}
		return nil
	})
	if err != nil {
		t.Fatalf("walking %s: %v", jbalInputsDir, err)
	}
	if len(inputs) == 0 {
		t.Fatalf("no .bal files found in %s", jbalInputsDir)
	}
	return inputs
}
