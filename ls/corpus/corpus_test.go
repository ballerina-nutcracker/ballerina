// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License. You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an "AS IS"
// BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
// implied. See the License for the specific language governing permissions
// and limitations under the License.

package corpus

import (
	"bufio"
	"bytes"
	"context"
	"encoding/json"
	"flag"
	"fmt"
	"io"
	"io/fs"
	"os"
	"path"
	"path/filepath"
	"reflect"
	"sort"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/ballerina-nutcracker/ballerina/ls/core/compile"
	"github.com/ballerina-nutcracker/ballerina/ls/core/workspace"
	"github.com/ballerina-nutcracker/ballerina/ls/protocol"
	"github.com/ballerina-nutcracker/ballerina/ls/server"
	"github.com/ballerina-nutcracker/ballerina/projects"
)

var update = flag.Bool("update", false, "update LSP corpus golden files")

type transcript struct {
	Source                  string            `json:"source"`
	Sources                 map[string]string `json:"sources"`
	Root                    string            `json:"-"`
	Messages                []json.RawMessage `json:"messages"`
	Expected                []json.RawMessage `json:"expected"`
	HoldSignatureDependency bool              `json:"holdSignatureDependency,omitempty"`
	Unordered               bool              `json:"unordered,omitempty"`
}

// The connection pauses between batches; the server and output buffer are reused.
type stepTransport struct {
	reader *batchReader
	writer bytes.Buffer
	done   chan struct{}
	err    error
}

func (t *stepTransport) Read(p []byte) (int, error)  { return t.reader.Read(p) }
func (t *stepTransport) Write(p []byte) (int, error) { return t.writer.Write(p) }

type segment struct {
	input           bytes.Buffer
	diskWrite       *diskWriteAction
	signatureAction string
}
type diskWriteAction struct {
	Path    string `json:"path"`
	Content string `json:"content"`
	remove  bool
}

const diskWriteMethod = "$test/writeFile"
const diskDeleteMethod = "$test/deleteFile"

const awaitSignatureDependency = "$test/awaitSignatureDependency"
const releaseSignatureDependency = "$test/releaseSignatureDependency"

// Block dependency resolution so fixtures can issue requests before a generation seals.
type signatureGateRepository struct {
	projects.Repository
	entered     chan struct{}
	released    chan struct{}
	enterOnce   sync.Once
	releaseOnce sync.Once
}

func newSignatureGateRepository(repository projects.Repository) *signatureGateRepository {
	return &signatureGateRepository{Repository: repository, entered: make(chan struct{}), released: make(chan struct{})}
}

func (r *signatureGateRepository) await(ctx context.Context) error {
	r.enterOnce.Do(func() { close(r.entered) })
	select {
	case <-r.released:
		return nil
	case <-ctx.Done():
		return ctx.Err()
	}
}

func (r *signatureGateRepository) release() { r.releaseOnce.Do(func() { close(r.released) }) }

func (r *signatureGateRepository) GetPackageVersions(ctx context.Context, org, name string, options projects.ResolutionOptions) ([]projects.PackageVersion, error) {
	if err := r.await(ctx); err != nil {
		return nil, err
	}
	return r.Repository.GetPackageVersions(ctx, org, name, options)
}

func (r *signatureGateRepository) GetPackage(ctx context.Context, org, name, version string, options projects.ResolutionOptions) (*projects.Package, error) {
	if err := r.await(ctx); err != nil {
		return nil, err
	}
	return r.Repository.GetPackage(ctx, org, name, version, options)
}

func TestCorpus(t *testing.T) {
	t.Parallel()
	fixtures, err := discoverTranscripts(os.DirFS("."))
	if err != nil {
		t.Fatal(err)
	}
	for _, fixture := range fixtures {
		t.Run(fixture, func(t *testing.T) {
			t.Parallel()
			runTranscript(t, fixture)
		})
	}
}

func discoverTranscripts(files fs.FS) ([]string, error) {
	paths, err := fs.Glob(files, "*/testdata/*.json")
	if err != nil {
		return nil, err
	}
	for _, name := range paths {
		if _, err := readTranscript(files, name); err != nil {
			return nil, err
		}
	}
	return paths, nil
}

func readTranscript(files fs.FS, name string) (transcript, error) {
	var fixture transcript
	content, err := fs.ReadFile(files, name)
	if err != nil {
		return fixture, err
	}
	if err := json.Unmarshal(content, &fixture); err != nil {
		return fixture, fmt.Errorf("%s: %w", name, err)
	}
	if fixture.Messages == nil || fixture.Expected == nil {
		return fixture, fmt.Errorf("%s: transcript requires messages and expected arrays", name)
	}
	return fixture, nil
}

func TestTranscriptTemporaryRoots(t *testing.T) {
	t.Parallel()
	for _, tc := range []struct {
		name, fixture, document string
		wantOnDisk              bool
	}{
		{"without sources", "sync/testdata/incremental_edit.initialize.json", "incremental_edit.bal", false},
		{"with sources", "sync/testdata/overlay-over-disk.json", "main.bal", true},
	} {
		t.Run(tc.name, func(t *testing.T) {
			runTranscriptWithCheck(t, tc.fixture, func(_ *workspace.ProjectService, _ *compile.CompilationService, root string) {
				if !filepath.IsAbs(root) || !strings.Contains(root, " ") {
					t.Fatalf("fixture root must exercise a native absolute path with spaces: %q", root)
				}
				info, err := os.Stat(root)
				if err != nil || !info.IsDir() {
					t.Fatalf("fixture root is not a directory: %v", err)
				}
				_, err = os.Stat(filepath.Join(root, tc.document))
				if tc.wantOnDisk && err != nil {
					t.Fatalf("source file must remain on disk: %v", err)
				}
				if !tc.wantOnDisk && !os.IsNotExist(err) {
					t.Fatalf("overlay-only document must remain absent from disk: %v", err)
				}
			})
		})
	}
}

func runTranscript(t *testing.T, fixturePath string) {
	t.Helper()
	runTranscriptWithCheck(t, fixturePath, nil)
}

func runTranscriptWithCheck(t *testing.T, fixturePath string, check func(*workspace.ProjectService, *compile.CompilationService, string)) {
	t.Helper()
	fixture, err := readTranscript(os.DirFS("."), fixturePath)
	if err != nil {
		t.Fatal(err)
	}
	rootPath := materializeSources(t, fixture.Sources)
	rootURI, err := workspace.FileURIFromPath(rootPath)
	if err != nil {
		t.Fatal(err)
	}
	fixture.Root = rootURI.String()
	source := ""
	if fixture.Source != "" {
		data, err := fs.ReadFile(os.DirFS("."), path.Join(path.Dir(fixturePath), fixture.Source))
		if err != nil {
			t.Fatal(err)
		}
		source = string(data)
	}
	messages, err := fixtureMessages(fixture.Messages, source, fixture.Root)
	if err != nil {
		t.Fatal(err)
	}
	transport := &stepTransport{}

	var gate *signatureGateRepository
	var options []workspace.Option
	if fixture.HoldSignatureDependency {
		gate = newSignatureGateRepository(projects.NewFileSystemRepository(os.DirFS(filepath.Join(rootPath, "repository")), "."))
		options = append(options, workspace.WithRepositories([]projects.Repository{gate}))
	}
	projectService := workspace.New(os.DirFS, options...)
	var compilerOptions []compile.Option
	if gate == nil {
		// Only flush, shutdown, and sealed reads start work, so that slow input
		// cannot add diagnostics. Gated fixtures need the debounce to start work.
		compilerOptions = append(compilerOptions, compile.WithDebounce(time.Hour))
	}
	compiler := compile.New(projectService, compilerOptions...)
	projectService.SetListener(compiler)
	defer compiler.Shutdown()
	srv := server.New(transport, projectService, compiler)
	compiler.SetListener(srv)
	transport.start(srv)
	defer transport.stop(t)
	defer func() {
		if gate != nil {
			gate.release()
		}
		_ = srv.Flush(context.Background())
	}()
	var actual []json.RawMessage
	for _, seg := range buildSegments(messages) {
		if seg.signatureAction != "" {
			if gate == nil {
				t.Fatal("signature dependency action needs holdSignatureDependency")
			}
			if seg.signatureAction == awaitSignatureDependency {
				select {
				case <-gate.entered:
				case <-time.After(time.Minute):
					t.Fatal("no dependency fetch started within one minute")
				}
				if _, _, sealed := compiler.DiagnosticsFor(rootPath); sealed {
					t.Fatal("signature dependency gate must precede a sealed generation")
				}
			} else {
				gate.release()
			}
			continue
		}
		if seg.diskWrite != nil {
			applyDiskWrite(t, rootPath, seg.diskWrite)
			continue
		}
		if gate == nil {
			transport.writer.Reset()
		}
		if err := transport.exchange(seg.input.Bytes()); err != nil {
			t.Fatalf("Serve: %v", err)
		}
		if gate != nil {
			continue
		}
		batch, err := readMessages(transport.writer.Bytes())
		if err != nil {
			t.Fatal(err)
		}
		actual = append(actual, batch...)
	}
	if gate != nil {
		actual, err = readMessages(transport.writer.Bytes())
		if err != nil {
			t.Fatal(err)
		}
	}
	if check != nil {
		check(projectService, compiler, rootPath)
	}
	actualNorm := normalizeRoot(actual, fixture.Root)
	if *update {
		fixture.Expected = actualNorm
		if strings.HasPrefix(fixturePath, "signature/") {
			content, err := os.ReadFile(fixturePath)
			if err != nil {
				t.Fatal(err)
			}
			expected, err := json.MarshalIndent(fixture.Expected, "  ", "  ")
			if err != nil {
				t.Fatal(err)
			}
			updated, err := spliceTopLevelJSONField(content, "expected", expected)
			if err != nil {
				t.Fatal(err)
			}
			if err := os.WriteFile(fixturePath, updated, 0o644); err != nil {
				t.Fatal(err)
			}
			return
		}
		updated, err := json.MarshalIndent(fixture, "", "  ")
		if err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(fixturePath, append(updated, '\n'), 0o644); err != nil {
			t.Fatal(err)
		}
		return
	}
	actualValues, expectedValues := normalizeMessages(actualNorm), normalizeMessages(fixture.Expected)
	if fixture.Unordered {
		less := func(values []any, i, j int) bool {
			a, _ := json.Marshal(values[i])
			b, _ := json.Marshal(values[j])
			return bytes.Compare(a, b) < 0
		}
		sort.Slice(actualValues, func(i, j int) bool { return less(actualValues, i, j) })
		sort.Slice(expectedValues, func(i, j int) bool { return less(expectedValues, i, j) })
	}
	if !reflect.DeepEqual(actualValues, expectedValues) {
		t.Fatalf("transcript output mismatch\nactual: %s\nexpected: %s", formatMessages(actual), formatMessages(fixture.Expected))
	}
}

func normalizeRoot(messages []json.RawMessage, root string) []json.RawMessage {
	if root == "" {
		return messages
	}
	out := make([]json.RawMessage, len(messages))
	for i, m := range messages {
		out[i] = []byte(strings.ReplaceAll(string(m), root, "${root}"))
	}
	return out
}

func buildSegments(messages []protocol.Message) []segment {
	var segments []segment
	current := &segment{}
	flush := func() {
		if current.input.Len() > 0 {
			segments = append(segments, *current)
			current = &segment{}
		}
	}
	for _, message := range messages {
		if message.Method == awaitSignatureDependency || message.Method == releaseSignatureDependency {
			flush()
			segments = append(segments, segment{signatureAction: message.Method})
			continue
		}
		if message.Method == diskWriteMethod || message.Method == diskDeleteMethod {
			var action diskWriteAction
			if err := json.Unmarshal(message.Params, &action); err != nil {
				panic("invalid disk action: " + err.Error())
			}
			action.remove = message.Method == diskDeleteMethod
			flush()
			segments = append(segments, segment{diskWrite: &action})
			continue
		}
		if err := protocol.WriteMessage(&current.input, message); err != nil {
			panic("frame message: " + err.Error())
		}
	}
	flush()
	return segments
}

// Test-only writes remain separate from the production source-reading capability.
func applyDiskWrite(t *testing.T, root string, action *diskWriteAction) {
	t.Helper()
	if root == "" || !fs.ValidPath(action.Path) || action.Path == "." {
		t.Fatalf("disk action needs a fixture root and relative file: %q", action.Path)
	}
	file := filepath.Join(root, filepath.FromSlash(action.Path))
	if action.remove {
		if err := os.Remove(file); err != nil {
			t.Fatal(err)
		}
		return
	}
	if err := os.MkdirAll(filepath.Dir(file), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(file, []byte(action.Content), 0o644); err != nil {
		t.Fatal(err)
	}
}

func fixtureMessages(rawMessages []json.RawMessage, source, root string) ([]protocol.Message, error) {
	replacement, err := json.Marshal(source)
	if err != nil {
		return nil, err
	}
	messages := make([]protocol.Message, 0, len(rawMessages))
	for _, raw := range rawMessages {
		s := strings.ReplaceAll(string(raw), `"${source}"`, string(replacement))
		s = strings.ReplaceAll(s, "${root}", root)
		var message protocol.Message
		if err := json.Unmarshal([]byte(s), &message); err != nil {
			return nil, err
		}
		messages = append(messages, message)
	}
	return messages, nil
}

func readMessages(output []byte) ([]json.RawMessage, error) {
	reader := bufio.NewReader(bytes.NewReader(output))
	var messages []json.RawMessage
	for {
		message, err := protocol.ReadMessage(reader)
		if err == io.EOF {
			return messages, nil
		}
		if err != nil {
			return nil, err
		}
		encoded, err := json.Marshal(message)
		if err != nil {
			return nil, err
		}
		messages = append(messages, encoded)
	}
}

func materializeSources(t *testing.T, sources map[string]string) string {
	t.Helper()
	root := filepath.Join(t.TempDir(), "workspace with spaces")
	if err := os.MkdirAll(root, 0o755); err != nil {
		t.Fatal(err)
	}
	for rel, content := range sources {
		applyDiskWrite(t, root, &diskWriteAction{Path: rel, Content: content})
	}
	return root
}

func normalizeMessages(messages []json.RawMessage) []any {
	normalized := make([]any, len(messages))
	for i, message := range messages {
		_ = json.Unmarshal(message, &normalized[i])
	}
	return normalized
}
func formatMessages(messages []json.RawMessage) string {
	formatted, _ := json.MarshalIndent(messages, "", "  ")
	return string(formatted)
}
