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
	"context"
	"encoding/json"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	"github.com/ballerina-nutcracker/ballerina/ls/protocol"
	"github.com/ballerina-nutcracker/ballerina/projects"
)

// Block dependency resolution so tests can issue requests before a generation seals.
type dependencyGate struct {
	projects.Repository
	entered     chan struct{}
	released    chan struct{}
	enterOnce   sync.Once
	releaseOnce sync.Once
}

func newDependencyGate(repository projects.Repository) *dependencyGate {
	return &dependencyGate{Repository: repository, entered: make(chan struct{}), released: make(chan struct{})}
}

func (r *dependencyGate) await(ctx context.Context) error {
	r.enterOnce.Do(func() { close(r.entered) })
	select {
	case <-r.released:
		return nil
	case <-ctx.Done():
		return ctx.Err()
	}
}

func (r *dependencyGate) release() { r.releaseOnce.Do(func() { close(r.released) }) }

func (r *dependencyGate) GetPackageVersions(ctx context.Context, org, name string, options projects.ResolutionOptions) ([]projects.PackageVersion, error) {
	if err := r.await(ctx); err != nil {
		return nil, err
	}
	return r.Repository.GetPackageVersions(ctx, org, name, options)
}

func (r *dependencyGate) GetPackage(ctx context.Context, org, name, version string, options projects.ResolutionOptions) (*projects.Package, error) {
	if err := r.await(ctx); err != nil {
		return nil, err
	}
	return r.Repository.GetPackage(ctx, org, name, version, options)
}

type session struct {
	*signatureClient
	t    *testing.T
	root string
	uri  string
}

func startSession(t *testing.T, capabilities json.RawMessage, root string, gate *dependencyGate) session {
	t.Helper()
	uri, err := workspace.FileURIFromPath(filepath.Join(root, "main.bal"))
	if err != nil {
		t.Fatal(err)
	}
	return session{newSessionClient(t, capabilities, gate), t, root, uri.String()}
}

func (s session) send(messages ...json.RawMessage) {
	s.t.Helper()
	var input bytes.Buffer
	for _, raw := range messages {
		var message protocol.Message
		if err := json.Unmarshal(raw, &message); err != nil {
			s.t.Fatal(err)
		}
		if err := protocol.WriteMessage(&input, message); err != nil {
			s.t.Fatal(err)
		}
	}
	if err := s.write(s.root, input.Bytes()); err != nil {
		s.t.Fatal(err)
	}
}

func (s session) open(uri, text string) {
	s.t.Helper()
	s.send(signatureConfigMessage(nil, "textDocument/didOpen", map[string]any{
		"textDocument": map[string]any{"uri": uri, "languageId": "ballerina", "version": 1, "text": text},
	}))
}

func (s session) edit(text string) {
	s.t.Helper()
	s.send(signatureConfigMessage(nil, "textDocument/didChange", map[string]any{
		"textDocument":   map[string]any{"uri": s.uri, "version": 2},
		"contentChanges": []map[string]string{{"text": text}},
	}))
}

func positionParams(uri string, line, character uint32) any {
	return map[string]any{"textDocument": map[string]string{"uri": uri}, "position": protocol.Position{Line: line, Character: character}}
}

type pendingReply struct {
	id    int
	reply <-chan json.RawMessage
}

func (s session) issue(method string, params any) pendingReply {
	s.t.Helper()
	id, request, reply := s.request(method, params)
	s.send(request)
	return pendingReply{id, reply}
}

func (s session) expect(p pendingReply, code int) json.RawMessage {
	s.t.Helper()
	raw := s.await(s.t, p.id, p.reply)
	var response struct {
		Result json.RawMessage
		Error  *protocol.RPCError
	}
	if err := json.Unmarshal(raw, &response); err != nil {
		s.t.Fatal(err)
	}
	if code != 0 {
		if response.Error == nil || int(response.Error.Code) != code || response.Result != nil {
			s.t.Fatalf("want error %d, got %s", code, raw)
		}
	} else if response.Error != nil || len(response.Result) == 0 {
		s.t.Fatalf("want result, got %s", raw)
	}
	return response.Result
}

func (s session) signature(p pendingReply, want string) {
	s.t.Helper()
	actual := s.expect(p, 0)
	if !signatureResponsesEqual([]json.RawMessage{json.RawMessage(want)}, []json.RawMessage{actual}) {
		s.t.Fatalf("signature help: got %s, want %s", actual, want)
	}
}

func (s session) checkNames(p pendingReply, want, absent string) {
	s.t.Helper()
	var items []protocol.CompletionItem
	if err := json.Unmarshal(s.expect(p, 0), &items); err != nil {
		s.t.Fatal(err)
	}
	var labels []string
	for _, item := range items {
		labels = append(labels, item.Label)
	}
	if !slices.Contains(labels, want) || (absent != "" && slices.Contains(labels, absent)) {
		s.t.Fatalf("expected %q, excluded %q, got %v", want, absent, labels)
	}
}

func readSource(t *testing.T, name string) string {
	t.Helper()
	content, err := os.ReadFile(name)
	if err != nil {
		t.Fatal(err)
	}
	return string(content)
}

// Hold the imported module until the test cancels the request or edits an open file.
func gatedSession(t *testing.T, source string) (session, *dependencyGate) {
	t.Helper()
	root := t.TempDir()
	copyCompletionProject(t, "signature/testdata/projects/pending", root)
	if filepath.Base(source) == "main.bal" {
		copyCompletionProject(t, filepath.Dir(source), root)
	} else {
		applyDiskWrite(t, root, &diskWriteAction{Path: "main.bal", Content: readSource(t, source)})
	}
	text := readSource(t, filepath.Join(root, "main.bal"))
	gate := newDependencyGate(projects.NewFileSystemRepository(os.DirFS(filepath.Join(root, "repository")), "."))
	s := startSession(t, json.RawMessage(signatureClientCapabilities), root, gate)
	s.open(s.uri, text)
	select {
	case <-gate.entered:
	case <-time.After(10 * time.Second):
		t.Fatal("dependency resolution did not start")
	}
	return s, gate
}

const completionMethod = "textDocument/completion"
const signatureMethod = "textDocument/signatureHelp"

func TestCancelPendingRequest(t *testing.T) {
	t.Parallel()
	for _, tc := range []struct {
		name, method, source string
		line                 uint32
	}{
		{"completion", completionMethod, "completion/testdata/cancelled-wait-remains-usable.bal", 2},
		{"signature", signatureMethod, "signature/testdata/projects/cancellation/main.bal", 19},
		{"documentation", signatureMethod, "signature/testdata/projects/documentation-lifetime/main.bal", 22},
	} {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			s, gate := gatedSession(t, tc.source)
			character := uint32(11)
			if tc.method == completionMethod {
				character = 0
			}
			params := positionParams(s.uri, tc.line, character)
			pending := s.issue(tc.method, params)
			cancel := signatureConfigMessage(nil, "$/cancelRequest", map[string]int{"id": pending.id})
			s.send(cancel, cancel)
			s.expect(pending, -32800)
			gate.release()
			next := s.issue(tc.method, params)
			switch tc.name {
			case "completion":
				s.checkNames(next, "usable", "")
			case "signature":
				s.signature(next, originalSignature)
			case "documentation":
				s.signature(next, originalDocumentation)
			}
		})
	}
}

func TestCompletionAfterEdit(t *testing.T) {
	t.Parallel()
	s := startSession(t, nil, t.TempDir(), nil)
	s.open(s.uri, readSource(t, "completion/testdata/current-generation-after-edit.bal"))
	s.edit("function freshName() {}\n\n")
	s.checkNames(s.issue(completionMethod, positionParams(s.uri, 1, 0)), "freshName", "oldName")
}

func TestCompletionAfterFixingUndefinedType(t *testing.T) {
	t.Parallel()
	s := startSession(t, nil, t.TempDir(), nil)
	const source = "function main() {\n    Missing value = 1;\n\n    _ = value;\n}\n"
	s.open(s.uri, source)
	params := positionParams(s.uri, 2, 0)
	checkDetail := func(want string) {
		t.Helper()
		var items []protocol.CompletionItem
		if err := json.Unmarshal(s.expect(s.issue(completionMethod, params), 0), &items); err != nil {
			t.Fatal(err)
		}
		for _, item := range items {
			if item.Label == "value" {
				if detail := item.Detail.Or(""); detail != want {
					t.Fatalf("detail for value = %q, want %q", detail, want)
				}
				return
			}
		}
		t.Fatalf("completion did not include value with detail %q", want)
	}
	checkDetail("")
	s.edit(strings.Replace(source, "Missing", "int", 1))
	checkDetail("int")
}

func TestCompletionInvalidParameters(t *testing.T) {
	t.Parallel()
	s := startSession(t, nil, t.TempDir(), nil)
	doc := map[string]string{"uri": s.uri}
	pos := protocol.Position{}
	for _, params := range []any{
		map[string]any{"textDocument": doc, "position": "oops"},
		nil,
		map[string]any{"position": pos},
		map[string]any{"textDocument": doc},
		map[string]any{"textDocument": doc, "position": nil},
		map[string]any{"textDocument": map[string]string{"uri": ""}, "position": pos},
	} {
		s.expect(s.issue(completionMethod, params), -32602)
	}
	s.expect(s.issue("completionItem/resolve", map[string]any{}), -32601)
	const untitled = "untitled:Untitled-1"
	s.open(untitled, "function main() {\n    \n}\n")
	for _, params := range []any{positionParams(s.uri, 0, 0), positionParams(untitled, 1, 4)} {
		if result := s.expect(s.issue(completionMethod, params), 0); string(result) != "[]" {
			t.Fatalf("want [], got %s", result)
		}
	}
}

func TestSignatureTargetEdit(t *testing.T) {
	t.Parallel()
	for _, tc := range []struct {
		name string
		line uint32
	}{
		{"cancellation", 19}, {"documentation-lifetime", 22},
	} {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			source := "signature/testdata/projects/" + tc.name + "/main.bal"
			s, gate := gatedSession(t, source)
			pending := s.issue(signatureMethod, positionParams(s.uri, tc.line, 11))
			edited := strings.ReplaceAll(readSource(t, source), "Original", "Edited")
			s.edit(strings.Replace(edited, `foo(1, "hi")`, `foo(2, "edited")`, 1))
			gate.release()
			s.signature(pending, "null")
			if tc.name == "documentation-lifetime" {
				s.signature(s.issue(signatureMethod, positionParams(s.uri, 22, 14)), editedDocumentation)
			}
		})
	}
}

func TestSignatureDependencyEdit(t *testing.T) {
	t.Parallel()
	const dir = "signature/testdata/projects/dependency-retarget/"
	s, gate := gatedSession(t, dir+"main.bal")
	pending := s.issue(signatureMethod, positionParams(s.uri, 18, 35))
	lib := readSource(t, dir+"modules/lib/lib.bal")
	edited := strings.NewReplacer("count", "newCount", "title", "newTitle").Replace(lib)
	s.open(strings.TrimSuffix(s.uri, "main.bal")+"modules/lib/lib.bal", edited)
	gate.release()
	s.signature(pending, retargetedSignature)
}

func TestSignatureEditorSettings(t *testing.T) {
	t.Parallel()
	for _, tc := range []struct {
		name, source, capabilities string
		line, character            uint32
		expected                   string
	}{
		{"capability", "function.bal", `{"textDocument":{"signatureHelp":{"signatureInformation":{"documentationFormat":["markdown"]}}}}`, 18, 11, `{"signatures":[{"label":"foo(int count, string title)","parameters":[{"label":"int count","documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `int` + "`" + ` count**"}},{"label":"string title","documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `string` + "`" + ` title**"}}]}],"activeSignature":0,"activeParameter":1}`},
		{"docs-format-absent", "docs-format.bal", `{"textDocument":{"signatureHelp":{"signatureInformation":{"parameterInformation":{"labelOffsetSupport":true}}}}}`, 20, 13, plainDocumentation},
		{"docs-format-empty", "docs-format.bal", `{"textDocument":{"signatureHelp":{"signatureInformation":{"documentationFormat":[],"parameterInformation":{"labelOffsetSupport":true}}}}}`, 20, 13, plainDocumentation},
		{"docs-format-plaintext-first", "docs-format.bal", `{"textDocument":{"signatureHelp":{"signatureInformation":{"documentationFormat":["plaintext","markdown"],"parameterInformation":{"labelOffsetSupport":true}}}}}`, 20, 13, plainDocumentation},
		{"no-active-parameter-null", "no-active-parameter-null.bal", `{"textDocument":{"signatureHelp":{"signatureInformation":{"noActiveParameterSupport":true}}}}`, 18, 15, `{"signatures":[{"label":"pair(int first, int second)","parameters":[{"label":"int first","documentation":"Parameter\nint first"},{"label":"int second","documentation":"Parameter\nint second"}]}],"activeSignature":0,"activeParameter":null}`},
	} {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			s := startSession(t, json.RawMessage(tc.capabilities), t.TempDir(), nil)
			s.open(s.uri, readSource(t, "signature/testdata/"+tc.source))
			s.signature(s.issue(signatureMethod, positionParams(s.uri, tc.line, tc.character)), tc.expected)
		})
	}
}

const originalSignature = `{"signatures":[{"label":"foo(int count, string title)","parameters":[{"label":[4,13],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `int` + "`" + ` count**"}},{"label":[15,27],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `string` + "`" + ` title**"}}]}],"activeSignature":0,"activeParameter":1}`

const originalDocumentation = `{"signatures":[{"label":"foo(int count, string title)","documentation":{"kind":"markdown","value":"**Description**  \nOriginal description."},"parameters":[{"label":[4,13],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `int` + "`" + ` count**: Original count."}},{"label":[15,27],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `string` + "`" + ` title**: Original title."}}]}],"activeSignature":0,"activeParameter":1}`

const editedDocumentation = `{"signatures":[{"label":"foo(int count, string title)","documentation":{"kind":"markdown","value":"**Description**  \nEdited description."},"parameters":[{"label":[4,13],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `int` + "`" + ` count**: Edited count."}},{"label":[15,27],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `string` + "`" + ` title**: Edited title."}}]}],"activeSignature":0,"activeParameter":1}`

const retargetedSignature = `{"signatures":[{"label":"foo(int newCount, string newTitle)","parameters":[{"label":[4,16],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `int` + "`" + ` newCount**"}},{"label":[18,33],"documentation":{"kind":"markdown","value":"**Parameter**  \n**` + "`" + `string` + "`" + ` newTitle**"}}]}],"activeSignature":0,"activeParameter":1}`

const plainDocumentation = `{"signatures":[{"label":"describe(int value)","documentation":"Description\nDescription with ` + "`" + `references` + "`" + ` unchanged.","parameters":[{"label":[9,18],"documentation":"Parameter\nint value: Documented value."}]}],"activeSignature":0,"activeParameter":0}`
