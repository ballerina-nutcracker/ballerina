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

package main

import (
	"bufio"
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"slices"
	"strings"
	"syscall"
	"testing"
	"time"
)

const (
	baseRef                = "HEAD~1"
	headRef                = "HEAD"
	integrationSinglePath  = "./testdata/single-file/1-v.bal"
	integrationDirPath     = "./testdata/directory"
	integrationProjectPath = "./testdata/project"
	benchmarkTool          = "bal-benchmark-tool"
	integrationCoverDirEnv = "CODECOV_INTEGRATION_COVERDIR"
)

// integrationTargets are paths relative to compiler-tools/benchmark (the test binary cwd).
var integrationTargets = []string{
	integrationSinglePath,
}

func TestBenchmarkBinaryRunExportsHTML(t *testing.T) {
	skipUnlessBenchmarkIntegration(t)

	bin := buildBenchmarkBinary(t)
	for _, targetPath := range integrationTargets {
		t.Run(filepath.Base(targetPath), func(t *testing.T) {
			tmp := t.TempDir()
			htmlPath := filepath.Join(tmp, "output.html")
			htmlReport := assertBenchmarkBinarySuccessAndReadReport(t, bin, htmlPath,
				"--warmup", "0",
				"--runs", "1",
				"--export-html", htmlPath,
				baseRef, headRef, targetPath,
			)
			if len(htmlReport) == 0 {
				t.Fatalf("expected non-empty html report at %q", htmlPath)
			}
			text := string(htmlReport)
			if !strings.Contains(text, baseRef) || !strings.Contains(text, headRef) {
				t.Fatalf("expected report to compare refs %q and %q", baseRef, headRef)
			}
		})
	}
}

func TestBenchmarkBinaryRunExportsReportsForDirectoryTarget(t *testing.T) {
	skipUnlessBenchmarkIntegration(t)

	target, err := resolveTarget(integrationDirPath)
	if err != nil {
		t.Fatalf("failed to resolve directory target %q: %v", integrationDirPath, err)
	}
	if target.mode != multipleFilesMode {
		t.Fatalf("expected multipleFilesMode for %q, got %v", integrationDirPath, target.mode)
	}

	bin := buildBenchmarkBinary(t)
	tmp := t.TempDir()
	htmlPath := filepath.Join(tmp, "output.html")
	countsPath := filepath.Join(tmp, "counts.json")
	if err := os.WriteFile(countsPath, []byte(`{"version":1,"counts":{"1-v.bal":1,"2-v.bal":2}}`), 0o600); err != nil {
		t.Fatal(err)
	}
	samplesPath := filepath.Join(tmp, "samples.jsonl")
	htmlReport := assertBenchmarkBinarySuccessAndReadReport(t, bin, htmlPath,
		"--warmup", "0",
		"--runs-file", countsPath,
		"--phase", "final",
		"--samples-jsonl", samplesPath,
		"--export-html", htmlPath,
		baseRef, headRef, integrationDirPath,
	)
	text := string(htmlReport)
	for _, path := range target.paths {
		if !strings.Contains(text, getRelativeLabel(target.root, path)) {
			t.Fatalf("expected report to include case label %q", getRelativeLabel(target.root, path))
		}
	}
	assertDirectorySamples(t, samplesPath)
}

func assertDirectorySamples(t *testing.T, path string) {
	t.Helper()
	data, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	dec := json.NewDecoder(bytes.NewReader(data))
	var metadata sampleMetadata
	if err := dec.Decode(&metadata); err != nil {
		t.Fatal(err)
	}
	shas, err := exec.Command("git", "rev-parse", baseRef, headRef).Output()
	if err != nil {
		t.Fatal(err)
	}
	cases := []string{"1-v.bal", "2-v.bal"}
	if metadata.Type != "metadata" || metadata.Version != 1 || metadata.Phase != "final" ||
		metadata.Suite != "time" || metadata.Unit != "s" || !slices.Equal(metadata.Cases, cases) ||
		!slices.Equal([]string{metadata.BaseSHA, metadata.HeadSHA}, strings.Fields(string(shas))) {
		t.Fatalf("unexpected sample metadata: %+v", metadata)
	}
	for i, id := range cases {
		count := i + 1
		if metadata.Counts[id] != count {
			t.Fatalf("count for %s = %d, want %d", id, metadata.Counts[id], count)
		}
		for pair := range count {
			for position := range 2 {
				var sample sampleEvent
				if err := dec.Decode(&sample); err != nil {
					t.Fatal(err)
				}
				role := [2]string{"base", "head"}[(pair+position)%2]
				if sample.Type != "sample" || sample.CaseID != id || sample.Pair != pair ||
					sample.Position != position || sample.Role != role || sample.Unit != "s" || sample.Value <= 0 {
					t.Fatalf("unexpected sample for %s pair %d position %d: %+v", id, pair, position, sample)
				}
			}
		}
		var event sampleEvent
		if err := dec.Decode(&event); err != nil || event.Type != "case_complete" || event.CaseID != id {
			t.Fatalf("missing completion for %s: %+v (%v)", id, event, err)
		}
	}
	var event sampleEvent
	if err := dec.Decode(&event); err != nil || event.Type != "complete" {
		t.Fatalf("missing stream completion: %+v (%v)", event, err)
	}
	if err := dec.Decode(&event); err != io.EOF {
		t.Fatalf("expected end of sample stream, got %v", err)
	}
}

func TestResolveDirectoryTargetIncludesProjectRootWithoutProjectFiles(t *testing.T) {
	t.Parallel()

	root := t.TempDir()
	directFile := filepath.Join(root, "1-v.bal")
	projectDir := filepath.Join(root, "project-v")
	projectFile := filepath.Join(projectDir, "main.bal")
	moduleFile := filepath.Join(projectDir, "modules", "mod", "mod.bal")
	for _, path := range []string{directFile, projectFile, moduleFile} {
		if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(path, []byte("public function main() {}"), 0o644); err != nil {
			t.Fatal(err)
		}
	}
	if err := os.WriteFile(filepath.Join(projectDir, "Ballerina.toml"), []byte("[package]\norg = \"benchorg\"\nname = \"project\"\nversion = \"0.1.0\"\n"), 0o644); err != nil {
		t.Fatal(err)
	}

	target, err := resolveTarget(root)
	if err != nil {
		t.Fatalf("resolveTarget(%q): %v", root, err)
	}
	want := []string{directFile, projectDir}
	if !slices.Equal(target.paths, want) {
		t.Fatalf("target paths = %v, want %v", target.paths, want)
	}
}

func TestBenchmarkBinaryRunExportsHTMLForPackageTarget(t *testing.T) {
	skipUnlessBenchmarkIntegration(t)

	target, err := resolveTarget(integrationProjectPath)
	if err != nil {
		t.Fatalf("failed to resolve package target %q: %v", integrationProjectPath, err)
	}
	if target.mode != packageMode {
		t.Fatalf("expected packageMode for %q, got %v", integrationProjectPath, target.mode)
	}

	bin := buildBenchmarkBinary(t)
	tmp := t.TempDir()
	htmlPath := filepath.Join(tmp, "output.html")
	htmlReport := assertBenchmarkBinarySuccessAndReadReport(t, bin, htmlPath,
		"--warmup", "0",
		"--runs", "1",
		"--export-html", htmlPath,
		baseRef, headRef, integrationProjectPath,
	)
	text := string(htmlReport)
	if !strings.Contains(text, target.label) {
		t.Fatalf("expected report to include package label %q", target.label)
	}
}

func TestConfigValidateAllowsEmptyExportPath(t *testing.T) {
	t.Parallel()
	target := filepath.Join(t.TempDir(), "test.bal")
	if err := os.WriteFile(target, []byte(""), 0o644); err != nil {
		t.Fatal(err)
	}
	cfg := &config{
		baseRef:    baseRef,
		headRef:    headRef,
		target:     target,
		warmup:     0,
		runs:       1,
		exportPath: "",
	}
	if err := cfg.validate(); err != nil {
		t.Fatalf("validate() returned error for empty export path: %v", err)
	}
}

func TestParseConfigDefaultsToEmptyExportPath(t *testing.T) {
	t.Parallel()
	target := filepath.Join(t.TempDir(), "test.bal")
	if err := os.WriteFile(target, []byte(""), 0o644); err != nil {
		t.Fatal(err)
	}
	originalArgs := os.Args
	t.Cleanup(func() {
		os.Args = originalArgs
	})
	os.Args = []string{
		"bal-bench",
		baseRef,
		headRef,
		target,
	}
	cfg, err := parseConfig()
	if err != nil {
		t.Fatalf("parseConfig() returned error: %v", err)
	}
	if cfg.exportPath != "" {
		t.Fatalf("expected exportPath to default to empty, got %q", cfg.exportPath)
	}
	if cfg.mode != timeMode {
		t.Fatalf("expected mode to default to %q, got %q", timeMode, cfg.mode)
	}
}

func TestBenchmarkBinaryFailsForInvalidMode(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--mode", "unknown",
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef, integrationSinglePath,
		},
		"mode must be one of",
	)
}

func TestBenchmarkBinaryFailsForInvalidRunsInMemoryMode(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--mode", "memory",
			"--runs", "0",
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef, integrationSinglePath,
		},
		"runs must be greater than zero",
	)
}

func TestBenchmarkBinaryFailsForInvalidWarmupInMemoryMode(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--mode", "memory",
			"--warmup", "-1",
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef, integrationSinglePath,
		},
		"warmup must be non-negative",
	)
}

func TestParseGNUMaxRSSMiB(t *testing.T) {
	t.Parallel()
	got, err := parseGNUMaxRSSMiB("Maximum resident set size (kbytes): 1536\n")
	if err != nil {
		t.Fatalf("parseGNUMaxRSSMiB() returned error: %v", err)
	}
	if got != 1.5 {
		t.Fatalf("parseGNUMaxRSSMiB() = %v, want 1.5", got)
	}
}

func TestParseMacOSMaxRSSMiB(t *testing.T) {
	t.Parallel()
	got, err := parseMacOSMaxRSSMiB("1572864  maximum resident set size\n")
	if err != nil {
		t.Fatalf("parseMacOSMaxRSSMiB() returned error: %v", err)
	}
	if got != 1.5 {
		t.Fatalf("parseMacOSMaxRSSMiB() = %v, want 1.5", got)
	}
}

func TestHyperfineFlagsWithPositiveWarmup(t *testing.T) {
	t.Parallel()
	b := &benchmark{config: config{warmup: 3, runs: 7}}
	got := b.hyperfineFlags(b.runs, b.warmup, "1-v.bal")
	want := []string{"--show-output", "--warmup", "3", "--runs", "7"}
	if !slices.Equal(got, want) {
		t.Fatalf("hyperfineFlags() = %v, want %v", got, want)
	}
}

func TestHyperfineFlagsIgnoreExpectedFailures(t *testing.T) {
	t.Parallel()
	b := &benchmark{}
	for _, target := range []string{"cases/errors-e.bal", "cases/services-p.bal", "cases/project-p", "cases/project-p/."} {
		got := b.hyperfineFlags(2, 0, target)
		want := []string{"--ignore-failure=1", "--warmup", "0", "--runs", "2"}
		if !slices.Equal(got, want) {
			t.Fatalf("hyperfineFlags(%q) = %v, want %v", target, got, want)
		}
	}
}

func TestHyperfineFlagsOmitsWarmupWhenZero(t *testing.T) {
	t.Parallel()
	b := &benchmark{config: config{warmup: 0, runs: 2}}
	got := b.hyperfineFlags(b.runs, b.warmup, "1-v.bal")
	want := []string{"--show-output", "--warmup", "0", "--runs", "2"}
	if !slices.Equal(got, want) {
		t.Fatalf("hyperfineFlags() = %v, want %v", got, want)
	}
}

func TestGetRelativeLabel(t *testing.T) {
	t.Parallel()
	t.Run("empty_root_uses_base_name", func(t *testing.T) {
		t.Parallel()
		path := filepath.Join("some", "dir", "file.bal")
		got := getRelativeLabel("", path)
		want := filepath.Base(path)
		if got != want {
			t.Fatalf("getRelativeLabel(%q, %q) = %q, want %q", "", path, got, want)
		}
	})
	t.Run("under_root_uses_relative_path", func(t *testing.T) {
		t.Parallel()
		root := t.TempDir()
		path := filepath.Join(root, "nested", "case.bal")
		if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
			t.Fatal(err)
		}
		got := getRelativeLabel(root, path)
		want := filepath.Join("nested", "case.bal")
		if got != want {
			t.Fatalf("getRelativeLabel(%q, %q) = %q, want %q", root, path, got, want)
		}
	})
}

func TestBenchmarkResultLabel(t *testing.T) {
	t.Parallel()
	t.Run("non_directory_mode_uses_target_label", func(t *testing.T) {
		t.Parallel()
		target := &benchmarkTarget{mode: singleFileMode, label: "main.bal"}
		got := benchmarkResultLabel(target, "/ignored/path.bal")
		if got != "main.bal" {
			t.Fatalf("got %q, want main.bal", got)
		}
	})
	t.Run("multiple_files_returns_path_when_no_dotdot_prefix", func(t *testing.T) {
		t.Parallel()
		target := &benchmarkTarget{mode: multipleFilesMode, label: "cases"}
		path := filepath.Join("cases", "sub", "1-v.bal")
		got := benchmarkResultLabel(target, path)
		if got != path {
			t.Fatalf("got %q, want %q", got, path)
		}
	})
	t.Run("multiple_files_strips_leading_dotdot_slash", func(t *testing.T) {
		t.Parallel()
		target := &benchmarkTarget{mode: multipleFilesMode, label: "cases"}
		got := benchmarkResultLabel(target, "../outer/cases/sub/1-v.bal")
		want := "outer/cases/sub/1-v.bal"
		if got != want {
			t.Fatalf("got %q, want %q", got, want)
		}
	})
}

func TestBenchmarkBinaryFailsForMissingTarget(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef, filepath.Join(t.TempDir(), "does-not-exist.bal"),
		},
		"target does not exist",
	)
}

func TestBenchmarkBinaryFailsForNonBalFileTarget(t *testing.T) {
	requireHyperfine(t)
	t.Parallel()

	bin := buildBenchmarkBinary(t)
	tmp := t.TempDir()
	txtPath := filepath.Join(tmp, "sample.txt")
	if err := os.WriteFile(txtPath, []byte("not ballerina"), 0o644); err != nil {
		t.Fatal(err)
	}
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--export-html", filepath.Join(tmp, "output.html"),
			baseRef, headRef, txtPath,
		},
		"not a .bal file",
	)
}

func TestBenchmarkBinaryFailsForDirectoryWithNoBalFiles(t *testing.T) {
	requireHyperfine(t)
	t.Parallel()

	bin := buildBenchmarkBinary(t)
	tmp := t.TempDir()
	if err := os.WriteFile(filepath.Join(tmp, "notes.txt"), []byte("readme"), 0o644); err != nil {
		t.Fatal(err)
	}
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--export-html", filepath.Join(tmp, "output.html"),
			baseRef, headRef, tmp,
		},
		"no .bal files found in directory",
	)
}

func TestBenchmarkBinaryFailsForInvalidRuns(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--runs", "0",
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef, integrationSinglePath,
		},
		"runs must be greater than zero",
	)
}

func TestBenchmarkBinaryFailsForInvalidWarmup(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--warmup", "-1",
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef, integrationSinglePath,
		},
		"warmup must be non-negative",
	)
}

func TestBenchmarkBinaryFailsForMissingRequiredArguments(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef,
		},
		"missing required arguments",
	)
}

func TestBenchmarkBinaryFailsForEmptyBaseRef(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			"", headRef, integrationSinglePath,
		},
		"baseRef is required",
	)
}

func TestBenchmarkBinaryFailsForEmptyHeadRef(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, "", integrationSinglePath,
		},
		"headRef is required",
	)
}

func TestBenchmarkBinaryFailsForEmptyTarget(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	assertBenchmarkBinaryFailure(t, bin,
		[]string{
			"--export-html", filepath.Join(t.TempDir(), "output.html"),
			baseRef, headRef, "",
		},
		"target is required",
	)
}

func TestBenchmarkBinaryFailsWithoutHyperfine(t *testing.T) {
	t.Parallel()
	bin := buildBenchmarkBinary(t)
	cmd := exec.Command(bin,
		"--warmup", "0",
		"--runs", "1",
		"--export-html", filepath.Join(t.TempDir(), "output.html"),
		baseRef, headRef, integrationSinglePath,
	)
	cmd.Dir = "."
	cmd.Env = []string{}
	var stdout bytes.Buffer
	var stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	err := cmd.Run()
	if err == nil {
		t.Fatalf("expected command to fail without hyperfine\nstdout:\n%s\nstderr:\n%s", stdout.String(), stderr.String())
	}
	if !strings.Contains(stderr.String(), "hyperfine is required but was not found in PATH") {
		t.Fatalf("stderr mismatch, expected hyperfine lookup failure\nstderr:\n%s", stderr.String())
	}
}

type commandResult struct {
	stdout string
	stderr string
	err    error
}

func buildBenchmarkBinary(t *testing.T) string {
	t.Helper()
	coverDir, err := resolveIntegrationCoverDir()
	if err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(t.TempDir(), benchmarkTool)
	if runtime.GOOS == "windows" {
		path += ".exe"
	}
	args := []string{"build", "-o", path}
	if coverDir != "" {
		args = append(args, "-cover", "-coverpkg=./...")
	}
	args = append(args, ".")
	cmd := exec.Command("go", args...)
	cmd.Dir = "."
	var stderr bytes.Buffer
	cmd.Stderr = &stderr
	if err := cmd.Run(); err != nil {
		t.Fatalf("failed to build benchmark tool: %v", &buildError{err: err, stderr: stderr.String()})
	}
	return path
}

func runBenchmarkBinary(t *testing.T, bin string, args ...string) commandResult {
	t.Helper()
	cmd := exec.Command(bin, args...)
	cmd.Dir = "."
	if coverDir := os.Getenv(integrationCoverDirEnv); coverDir != "" {
		cmd.Env = append(os.Environ(), "GOCOVERDIR="+coverDir)
	}
	var stdout bytes.Buffer
	var stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	err := cmd.Run()
	return commandResult{
		stdout: stdout.String(),
		stderr: stderr.String(),
		err:    err,
	}
}

func assertBenchmarkBinaryFailure(t *testing.T, bin string, args []string, wantInStdErr string) {
	t.Helper()
	result := runBenchmarkBinary(t, bin, args...)
	if result.err == nil {
		t.Fatalf("expected command to fail\nstdout:\n%s\nstderr:\n%s", result.stdout, result.stderr)
	}
	if !strings.Contains(result.stderr, wantInStdErr) {
		t.Fatalf("stderr mismatch, want %q\nstderr:\n%s", wantInStdErr, result.stderr)
	}
}

func assertBenchmarkBinarySuccessAndReadReport(t *testing.T, bin, htmlPath string, args ...string) []byte {
	t.Helper()
	result := runBenchmarkBinary(t, bin, args...)
	if result.err != nil {
		t.Fatalf("benchmark run failed: %v\nstderr:\n%s", result.err, result.stderr)
	}
	htmlReport, err := os.ReadFile(htmlPath)
	if err != nil {
		t.Fatalf("expected html report at %q: %v", htmlPath, err)
	}
	return htmlReport
}

type buildError struct {
	err    error
	stderr string
}

func (e *buildError) Error() string {
	if e.stderr == "" {
		return e.err.Error()
	}
	return e.err.Error() + ": " + e.stderr
}

func resolveIntegrationCoverDir() (string, error) {
	d := os.Getenv(integrationCoverDirEnv)
	if d == "" {
		return "", nil
	}
	if err := os.MkdirAll(d, 0o755); err != nil {
		return "", fmt.Errorf("mkdir %s %q: %w", integrationCoverDirEnv, d, err)
	}
	return d, nil
}

func skipUnlessBenchmarkIntegration(t *testing.T) {
	t.Helper()
	if testing.Short() {
		t.Skip("skipping benchmark integration test in short mode")
	}
	requireHyperfine(t)
	if err := exec.Command("git", "rev-parse", "--verify", baseRef).Run(); err != nil {
		t.Skipf("skipping benchmark integration test because base ref %q is unavailable: %v", baseRef, err)
	}
	if err := exec.Command("git", "rev-parse", "--verify", headRef).Run(); err != nil {
		t.Skipf("skipping benchmark integration test because head ref %q is unavailable: %v", headRef, err)
	}
	for _, p := range append(integrationTargets, integrationDirPath, integrationProjectPath) {
		if _, err := os.Stat(p); err != nil {
			t.Fatalf("benchmark target %q is unavailable: %v", p, err)
		}
	}
}

func requireHyperfine(t *testing.T) {
	t.Helper()
	if _, err := exec.LookPath("hyperfine"); err != nil {
		t.Fatalf("hyperfine is required but unavailable: %v", err)
	}
}

// newBareWorktree registers a worktree without materializing the checkout.
func newBareWorktree(t *testing.T, name string) string {
	t.Helper()
	if runtime.GOOS == "windows" {
		t.Skip("git worktree integration is exercised on Linux/macOS only")
	}
	path := filepath.Join(t.TempDir(), name)
	if err := runCmdSilent(".", "git", "worktree", "add", "--no-checkout", "--detach", path, "HEAD"); err != nil {
		t.Fatalf("git worktree add: %v", err)
	}
	return path
}

// TestRemoveWorktreeRemovesLockedWorktree covers the interrupted-`worktree
// add` case: git leaves a "locked" marker behind, which a single --force
// refuses to remove and `git worktree prune` skips entirely.
func TestRemoveWorktreeRemovesLockedWorktree(t *testing.T) {
	var b benchmark
	wt := newBareWorktree(t, "locked")
	// Torn down with raw git so a regression in removeWorktree fails the test
	// without also leaking the locked registration it is meant to reclaim.
	defer func() {
		_ = runCmdSilent(".", "git", "worktree", "unlock", wt)
		_ = runCmdSilent(".", "git", "worktree", "remove", "--force", "--force", wt)
	}()
	if err := runCmdSilent(".", "git", "worktree", "lock", wt); err != nil {
		t.Fatalf("git worktree lock: %v", err)
	}

	b.removeWorktree(wt)
	if worktreeRegistered(t, wt) {
		t.Fatalf("expected %q to be unregistered after removeWorktree", wt)
	}
}

func TestPruneWorktreesReclaimsReapedCheckouts(t *testing.T) {
	var b benchmark
	wt := newBareWorktree(t, "reaped")
	if err := os.RemoveAll(wt); err != nil {
		t.Fatalf("removing the checkout behind git's back: %v", err)
	}

	pruneWorktrees()
	if worktreeRegistered(t, wt) {
		b.removeWorktree(wt)
		t.Fatalf("expected pruneWorktrees to reclaim the registration for %q", wt)
	}
}

func worktreeRegistered(t *testing.T, path string) bool {
	t.Helper()
	out, err := exec.Command("git", "worktree", "list", "--porcelain").Output()
	if err != nil {
		t.Fatalf("git worktree list: %v", err)
	}
	resolved := resolvedWorktreePath(t, path)
	for _, line := range strings.Split(string(out), "\n") {
		if p, ok := strings.CutPrefix(line, "worktree "); ok && (p == path || p == resolved) {
			return true
		}
	}
	return false
}

// resolvedWorktreePath renders path the way `git worktree list` does. It
// resolves the parent, because callers ask about already deleted checkouts.
func resolvedWorktreePath(t *testing.T, path string) string {
	t.Helper()
	parent, err := filepath.EvalSymlinks(filepath.Dir(path))
	if err != nil {
		return path
	}
	return filepath.Join(parent, filepath.Base(path))
}

// interruptHelperEnv names the marker file the helper writes from its cleanup.
const interruptHelperEnv = "BALBENCH_INTERRUPT_HELPER_MARKER"

func TestInterruptRunsCleanupBeforeExit(t *testing.T) {
	if runtime.GOOS == "windows" {
		t.Skip("sending SIGTERM to a child process is unsupported on windows")
	}
	marker := filepath.Join(t.TempDir(), "cleanup-ran")
	cmd := exec.Command(os.Args[0], "-test.run=TestInterruptHelperProcess")
	cmd.Env = append(os.Environ(), interruptHelperEnv+"="+marker)
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		t.Fatalf("stdout pipe: %v", err)
	}
	var stderr bytes.Buffer
	cmd.Stderr = &stderr
	if err := cmd.Start(); err != nil {
		t.Fatalf("starting helper: %v", err)
	}
	// Reaped on every path: the early t.Fatalf returns below would otherwise
	// orphan a child sleeping out its timeout.
	defer func() {
		_ = cmd.Process.Kill()
		_ = cmd.Wait()
	}()
	// The helper prints once its handler is installed; signalling earlier would
	// kill it with the default disposition.
	if _, err := bufio.NewReader(stdout).ReadString('\n'); err != nil {
		t.Fatalf("waiting for helper to install its handler: %v\nhelper stderr:\n%s", err, stderr.String())
	}
	if err := cmd.Process.Signal(syscall.SIGTERM); err != nil {
		t.Fatalf("signalling helper: %v", err)
	}

	var exitErr *exec.ExitError
	if err := cmd.Wait(); !errors.As(err, &exitErr) {
		t.Fatalf("helper exit = %v, want an ExitError\nhelper stderr:\n%s", err, stderr.String())
	} else if got := exitErr.ExitCode(); got != interruptExitCode {
		t.Errorf("helper exit code = %d, want %d", got, interruptExitCode)
	}
	if _, err := os.Stat(marker); err != nil {
		t.Errorf("cleanup did not run before exit: %v", err)
	}
}

// TestInterruptHelperProcess is the child half of
// TestInterruptRunsCleanupBeforeExit; it is inert unless re-executed.
func TestInterruptHelperProcess(t *testing.T) {
	marker := os.Getenv(interruptHelperEnv)
	if marker == "" {
		t.Skip("helper process for TestInterruptRunsCleanupBeforeExit")
	}
	onInterrupt(func() { _ = os.WriteFile(marker, []byte("ran"), 0o600) })
	fmt.Println("ready")
	// Bounded so a missed signal fails the parent's assertions promptly rather
	// than running out the test timeout.
	time.Sleep(10 * time.Second) // the signal handler exits the process
}

func TestOnInterruptStopIsIdempotentAndSkipsCleanup(t *testing.T) {
	t.Parallel()
	called := false
	stop := onInterrupt(func() { called = true })
	stop()
	stop()
	if called {
		t.Error("cleanup ran without a signal")
	}
}

func TestConfigValidateAllowsEmptySummaryPath(t *testing.T) {
	target := filepath.Join(t.TempDir(), "test.bal")
	if err := os.WriteFile(target, []byte(""), 0o644); err != nil {
		t.Fatal(err)
	}
	cfg := &config{
		baseRef:     baseRef,
		headRef:     headRef,
		target:      target,
		warmup:      0,
		runs:        1,
		summaryPath: "",
	}
	if err := cfg.validate(); err != nil {
		t.Fatalf("validate() returned error for empty summary path: %v", err)
	}
}

func TestParseConfigSummaryPath(t *testing.T) {
	target := filepath.Join(t.TempDir(), "test.bal")
	if err := os.WriteFile(target, []byte(""), 0o644); err != nil {
		t.Fatal(err)
	}
	cases := []struct {
		name  string
		flags []string
		want  string
	}{
		{name: "defaults_to_empty"},
		{name: "reads_export_summary_flag", flags: []string{"-export-summary", "summary.md"}, want: "summary.md"},
	}
	originalArgs := os.Args
	t.Cleanup(func() {
		os.Args = originalArgs
	})
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			os.Args = append(append([]string{"bal-bench"}, tc.flags...), baseRef, headRef, target)
			cfg, err := parseConfig()
			if err != nil {
				t.Fatalf("parseConfig() returned error: %v", err)
			}
			if cfg.summaryPath != tc.want {
				t.Fatalf("summaryPath = %q, want %q", cfg.summaryPath, tc.want)
			}
		})
	}
}
