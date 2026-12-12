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
	"archive/zip"
	"bytes"
	"debug/elf"
	"debug/macho"
	"debug/pe"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"sort"
	"strconv"
	"strings"
	"sync"
	"testing"
	"time"

	bircodec "github.com/ballerina-nutcracker/ballerina/bir/codec"
	"github.com/ballerina-nutcracker/ballerina/projects"
	balruntime "github.com/ballerina-nutcracker/ballerina/runtime"
	"github.com/ballerina-nutcracker/ballerina/runtime/extern"
	"github.com/ballerina-nutcracker/ballerina/test_util"
	"github.com/ballerina-nutcracker/ballerina/test_util/testharness"
	"github.com/ballerina-nutcracker/ballerina/values"
)

const (
	cliCoverDirEnv   = "BAL_GOCOVERDIR"
	cliCoverPackages = "github.com/ballerina-nutcracker/ballerina/..."
)

var cliIntegrationCoverMerge sync.Mutex

// balCLI is the set of bal binaries shared by every CLI integration test.
// They are built once by TestBalCLI into its t.TempDir(), which outlives
// all of its subtests.
type balCLI struct {
	relBin   string
	debugBin string
	repoRoot string
	coverDir string
	balEnv   string
}

// TestBalCLI is the root of every test that runs the bal CLI binaries. It
// owns the directory the binaries are built into, so they are built once and
// removed after all subtests finish.
func TestBalCLI(t *testing.T) {
	t.Parallel()
	if runtime.GOOS == "js" || runtime.GOARCH == "wasm" {
		t.Skip("skipping CLI integration test on WASM (js/wasm)")
	}
	cli := newBalCLI(t)
	tests := []struct {
		name string
		run  func(t *testing.T, cli *balCLI)
	}{
		{"BalHelp", testBalHelp},
		{"LanguageServerLauncher", testLanguageServerLauncher},
		{"BalVersion", testBalVersion},
		{"BalRunDumpFlags", testBalRunDumpFlags},
		{"BalRunCorpus", testBalRunCorpus},
		{"BalRunWorkspaceCorpus", testBalRunWorkspaceCorpus},
		{"BalRunCompilerPluginManifestCorpus", testBalRunCompilerPluginManifestCorpus},
		{"BalRunCompilerPluginFromBala", testBalRunCompilerPluginFromBala},
		{"BalRunTargetDir", testBalRunTargetDir},
		{"BalTestCorpus", testBalTestCorpus},
		{"BalTestFlagsCorpus", testBalTestFlagsCorpus},
		{"BalTestStepsCorpus", testBalTestStepsCorpus},
		{"BalPackCorpus", testBalPackCorpus},
		{"BalPackCorpus_IncludeField", testBalPackCorpus_IncludeField},
		{"BalPackCorpus_InvalidIncludePattern", testBalPackCorpus_InvalidIncludePattern},
		{"BalPackCorpus_IncludeFieldFromWorkspaceMember", testBalPackCorpus_IncludeFieldFromWorkspaceMember},
		{"BalPackTargetDir", testBalPackTargetDir},
		{"BalBuildCorpus", testBalBuildCorpus},
		{"BalBuildTargetDir", testBalBuildTargetDir},
		{"BalTestTargetDir", testBalTestTargetDir},
		{"BalCleanCorpus", testBalCleanCorpus},
		{"BalAddCorpus", testBalAddCorpus},
		{"BalNewCorpus", testBalNewCorpus},
		{"BalBuildScenarios", testBalBuildScenarios},
		{"BalBuildWorkspace", testBalBuildWorkspace},
		{"BalBuildWorkspaceCrossDependency", testBalBuildWorkspaceCrossDependency},
		{"BalBuildFromWorkspaceMemberDirectory", testBalBuildFromWorkspaceMemberDirectory},
		{"BalPackFromWorkspaceMemberDirectory", testBalPackFromWorkspaceMemberDirectory},
		{"BalPushExplicitPath", testBalPushExplicitPath},
		{"BalPushArbitraryFilename", testBalPushArbitraryFilename},
		{"BalPushAutoDiscovery", testBalPushAutoDiscovery},
		{"BalPushOverwrite", testBalPushOverwrite},
		{"BalPushMultipleBalas", testBalPushMultipleBalas},
		{"BalPushNoBalaInTarget", testBalPushNoBalaInTarget},
		{"BalPushEmptyTargetBalaDir", testBalPushEmptyTargetBalaDir},
		{"BalPushDirectoryAsBalaPath", testBalPushDirectoryAsBalaPath},
		{"BalPushExplicitPathDoesNotExist", testBalPushExplicitPathDoesNotExist},
		{"BalPushAutoDiscoverySkipsDirectory", testBalPushAutoDiscoverySkipsDirectory},
		{"BalPushZipWithDirectoryEntry", testBalPushZipWithDirectoryEntry},
		{"BalPushZipSlip", testBalPushZipSlip},
		{"BalPushZipSlipBackslash", testBalPushZipSlipBackslash},
		{"BalPushDestinationParentIsFile", testBalPushDestinationParentIsFile},
		{"BalPushNotAZipArchive", testBalPushNotAZipArchive},
		{"BalPushMissingBallerinaToml", testBalPushMissingBallerinaToml},
		{"BalPushMissingBalaToml", testBalPushMissingBalaToml},
		{"BalPushMalformedBallerinaToml", testBalPushMalformedBallerinaToml},
		{"BalPushMissingOrgField", testBalPushMissingOrgField},
		{"BalPushMissingNameField", testBalPushMissingNameField},
		{"BalPushMissingVersionField", testBalPushMissingVersionField},
		{"BalPushMalformedBalaToml", testBalPushMalformedBalaToml},
		{"BalPushMissingPlatformField", testBalPushMissingPlatformField},
		{"BalPushMaliciousManifestFields", testBalPushMaliciousManifestFields},
		{"BalPushMissingRepositoryFlag", testBalPushMissingRepositoryFlag},
		{"BalPushUnsupportedRepositoryValue", testBalPushUnsupportedRepositoryValue},
		{"BalPushHelp", testBalPushHelp},
		{"BalBuildLoadWarning", testBalBuildLoadWarning},
		{"BalBuildWorkspacePartialFailure", testBalBuildWorkspacePartialFailure},
		{"BalBuildWorkspaceMemberManifestError", testBalBuildWorkspaceMemberManifestError},
		{"BalBuildCustomOutputPath", testBalBuildCustomOutputPath},
		{"BalBuildEmitBIR", testBalBuildEmitBIR},
		{"BalBuildOutputPathBlocked", testBalBuildOutputPathBlocked},
		{"BalBuildOutputDirNotWritable", testBalBuildOutputDirNotWritable},
		{"BalBuildNoHomeNoBalEnv", testBalBuildNoHomeNoBalEnv},
		{"BalStatsFlagsRemoved", testBalStatsFlagsRemoved},
		{"BalTraceFlagIsDebugRunOnly", testBalTraceFlagIsDebugRunOnly},
		{"BalRunWithoutTraceFlagWritesNoTrace", testBalRunWithoutTraceFlagWritesNoTrace},
		{"BalRunTraceOutputPaths", testBalRunTraceOutputPaths},
		{"BalRunTraceWriteFailureFailsTheRun", testBalRunTraceWriteFailureFailsTheRun},
		{"BalRunTraceLabels", testBalRunTraceLabels},
		{"BalRunTraceOnCompilationFailure", testBalRunTraceOnCompilationFailure},
		{"BalRunTraceIsCompleteBeforeRuntime", testBalRunTraceIsCompleteBeforeRuntime},
		{"BalRunTraceRejectsNativeDependencyHandoff", testBalRunTraceRejectsNativeDependencyHandoff},
		{"BalRunTraceChildSpans", testBalRunTraceChildSpans},
		{"BalRunTraceChildSpansOnCompilationFailure", testBalRunTraceChildSpansOnCompilationFailure},
		{"BalRunTraceChildSpansOnBirGenerationFailure", testBalRunTraceChildSpansOnBirGenerationFailure},
		{"BalRunTraceIsFlatWithoutNested", testBalRunTraceIsFlatWithoutNested},
		{"BalNestedFlagIsDebugRunOnly", testBalNestedFlagIsDebugRunOnly},
		{"BalBuildRuntimeStubPathOverride", testBalBuildRuntimeStubPathOverride},
		{"BalBuildAtomicWriteOnPackFailure", testBalBuildAtomicWriteOnPackFailure},
		{"BalBuildRebuildPreservesExecutableBit", testBalBuildRebuildPreservesExecutableBit},
		{"BalrtRejectsPlainExecution", testBalrtRejectsPlainExecution},
		{"BalBuildCorruptedOutputReportsError", testBalBuildCorruptedOutputReportsError},
		{"BalBinaryAsRuntimeStub", testBalBinaryAsRuntimeStub},
		{"BalBinaryAsRuntimeStub_CorruptedOutputReportsError", testBalBinaryAsRuntimeStub_CorruptedOutputReportsError},
		{"BalBuildFlatRuntimeStubDefault", testBalBuildFlatRuntimeStubDefault},
		{"BalBuildCrossCompile", testBalBuildCrossCompile},
		{"BalBuildLinuxTargetPayloadRoundTrips", testBalBuildLinuxTargetPayloadRoundTrips},
		{"BalBuildLinuxTargetRunsOnHost", testBalBuildLinuxTargetRunsOnHost},
		{"BalBuildWindowsTargetPayloadRoundTrips", testBalBuildWindowsTargetPayloadRoundTrips},
		{"BalBuildWindowsArm64TargetPayloadRoundTrips", testBalBuildWindowsArm64TargetPayloadRoundTrips},
		{"BalBuildWindowsTargetExecutes", testBalBuildWindowsTargetExecutes},
		{"BalBuildDarwinTargetPayloadRoundTrips", testBalBuildDarwinTargetPayloadRoundTrips},
		{"BalBuildDarwinTargetPassesCodesignStrict", testBalBuildDarwinTargetPassesCodesignStrict},
		{"BalBuildDarwinCrossCompileAmd64PassesCodesignStrict", testBalBuildDarwinCrossCompileAmd64PassesCodesignStrict},
		{"BalBuildUnsupportedTargetPlatform", testBalBuildUnsupportedTargetPlatform},
		{"BalBuildNativeDependency", testBalBuildNativeDependency},
		{"BalBuildNativeDependencyCrossCompile", testBalBuildNativeDependencyCrossCompile},
		{"BalBuildNativeDependencyInvalidTarget", testBalBuildNativeDependencyInvalidTarget},
		{"BalBuildNativeDependencyUnsupportedButBuildable", testBalBuildNativeDependencyUnsupportedButBuildable},
		{"BalBuildNativeDependencyCacheByTarget", testBalBuildNativeDependencyCacheByTarget},
		{"BalBuildNativeDependencyPartialTargetOverride", testBalBuildNativeDependencyPartialTargetOverride},
		{"NativeRunner_EmbeddedOnlyProjectNoRebuild", testNativeRunner_EmbeddedOnlyProjectNoRebuild},
		{"NativeRunner_ColdBuildAndCacheHit", testNativeRunner_ColdBuildAndCacheHit},
		{"NativeRunner_GoToolchainUnavailable", testNativeRunner_GoToolchainUnavailable},
		{"BalBuildNativeDependencyGoToolchainUnavailable", testBalBuildNativeDependencyGoToolchainUnavailable},
		{"BalBuildEmitBIRNativeDependencyWarns", testBalBuildEmitBIRNativeDependencyWarns},
		{"NativeRunner_DriverSourceUnresolvable", testNativeRunner_DriverSourceUnresolvable},
		{"NativeRunner_OutputPathBlocked", testNativeRunner_OutputPathBlocked},
		{"NativeRunner_FingerprintInvalidatesOnSourceChange", testNativeRunner_FingerprintInvalidatesOnSourceChange},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			tt.run(t, cli)
		})
	}
}

func testBalHelp(t *testing.T, cli *balCLI) {
	assertBalCommandMatchesTxtarFragments(t, cli, []string{"--help"}, "help", "help.txtar")
}

func testBalVersion(t *testing.T, cli *balCLI) {
	assertBalCommandMatchesTxtarFragments(t, cli, []string{"version"}, "version", "version.txtar")
}

func testBalRunDumpFlags(t *testing.T, cli *balCLI) {
	singleBal := filepath.Join("corpus", "cli", "testdata", "run", "single-bal-files", "run-and-print.bal")
	recoveryBal := filepath.Join("corpus", "cli", "testdata", "run", "dump-flags", "recovered-ast.bal")
	missingIntLiteralBal := filepath.Join("corpus", "cli", "testdata", "run", "dump-flags", "missing-int-literal.bal")
	desugaredBal := filepath.Join("corpus", "cli", "testdata", "run", "dump-flags", "desugared-ast.bal")

	tests := []struct {
		name   string
		flag   string
		file   string
		source string
	}{
		{"dump-bir", "--dump-bir", "dump-bir.txtar", singleBal},
		{"dump-st", "--dump-st", "dump-st.txtar", singleBal},
		{"dump-tokens", "--dump-tokens", "dump-tokens.txtar", singleBal},
		{"dump-ast", "--dump-ast", "dump-ast.txtar", singleBal},
		{"dump-recovered-ast", "--dump-recovered-ast", "dump-recovered-ast.txtar", recoveryBal},
		{"dump-recovered-ast-missing-int-literal", "--dump-recovered-ast", "dump-recovered-ast-missing-int-literal.txtar", missingIntLiteralBal},
		{"dump-cfg", "--dump-cfg", "dump-cfg.txtar", singleBal},
		{"dump-desugared-ast", "--dump-desugared-ast", "dump-desugared-ast.txtar", desugaredBal},
	}
	balBin, repoRoot, coverDir := cli.debugBin, cli.repoRoot, cli.coverDir

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			assertBalCommandMatchesTxtarFragmentsForBinary(t, balBin, repoRoot, coverDir,
				[]string{"run", tt.flag, tt.source},
				"run-dump-flags", tt.file)
		})
	}
}

func testBalRunCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testDataRoot := filepath.Join(repoRoot, "corpus", "cli", "testdata", "run")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "run")

	singleBalFiles := listBalRunCorpusPaths(t, filepath.Join(testDataRoot, "single-bal-files"), true)
	projects := listBalRunCorpusPaths(t, filepath.Join(testDataRoot, "projects"), false)

	for _, singleBalFile := range singleBalFiles {
		rel := filepath.Join("single-bal-files", strings.TrimSuffix(filepath.Base(singleBalFile), ".bal"))
		runBalRunCorpusCase(t, balBin, repoRoot, coverDir, outputsRoot, singleBalFile, rel)
	}

	for _, projectDir := range projects {
		rel := filepath.Join("projects", filepath.Base(projectDir))
		runBalRunCorpusCase(t, balBin, repoRoot, coverDir, outputsRoot, projectDir, rel)
	}
}

// testBalRunWorkspaceCorpus tests the workspace branch in runBallerina (cli/cmd/run.go:206-229).
// It covers three behaviours:
//  1. workspace_root_rejected  — running the workspace root directly is rejected.
//  2. member_resolves          — running a member package path succeeds.
//  3. missing_member           — running a non-existent sub-path is rejected.
//
// Java equivalent: N/A — this is CLI-level integration coverage for the Go workspace branch.
func testBalRunWorkspaceCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	wsRoot := filepath.Join(repoRoot, "corpus", "cli", "testdata", "run", "workspaces", "run-workspace-corpus")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "run", "workspaces")

	t.Run("workspace_root_rejected", func(t *testing.T) {
		t.Parallel()
		assertBalCommandMatchesTxtarFragmentsForBinary(t, balBin, repoRoot, coverDir,
			[]string{"run", wsRoot},
			"run", "workspaces", "workspace-root-rejected.txtar")
	})

	t.Run("member_resolves", func(t *testing.T) {
		t.Parallel()
		assertBalCommandMatchesTxtarFragmentsForBinary(t, balBin, repoRoot, coverDir,
			[]string{"run", filepath.Join(wsRoot, "pkgmain")},
			"run", "workspaces", "member-resolves.txtar")
	})

	t.Run("missing_member", func(t *testing.T) {
		t.Parallel()
		// "notamember" is a real directory inside the workspace root but is NOT listed
		// in the workspace Ballerina.toml packages array, so the CLI must reject it.
		assertBalCommandMatchesTxtarFragmentsLoose(t, balBin, repoRoot, coverDir,
			[]string{"run", filepath.Join(wsRoot, "notamember")},
			filepath.Join(outputsRoot, "missing-member.txtar"))
	})
}

// testBalRunCompilerPluginManifestCorpus runs member pkga of the
// compiler-plugin workspace once per manifest in
// testdata/run/compiler-plugin-manifests, installed as the CompilerPlugin.toml
// of the imported member pkgb, and compares the result with the golden of the
// same name in output/run/compiler-plugin-manifests. Both modules of pkga
// import pkgb, so each golden also shows a provider error is reported once.
func testBalRunCompilerPluginManifestCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testDataRoot := filepath.Join(repoRoot, "corpus", "cli", "testdata", "run")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "run", "compiler-plugin-manifests")
	workspace := filepath.Join(testDataRoot, "workspaces", "compiler-plugin")

	manifests, err := filepath.Glob(filepath.Join(testDataRoot, "compiler-plugin-manifests", "*.toml"))
	if err != nil {
		t.Fatal(err)
	}
	if len(manifests) == 0 {
		t.Fatal("no compiler plugin manifests found")
	}
	for _, manifest := range manifests {
		name := strings.TrimSuffix(filepath.Base(manifest), ".toml")
		t.Run(name, func(t *testing.T) {
			t.Parallel()
			sandbox := t.TempDir()
			copyDir(t, workspace, sandbox)
			content, err := os.ReadFile(manifest)
			if err != nil {
				t.Fatal(err)
			}
			if err := os.WriteFile(filepath.Join(sandbox, "pkgb", "CompilerPlugin.toml"), content, 0o644); err != nil {
				t.Fatal(err)
			}
			assertBalRunMatchesTxtar(t, balBin, repoRoot, coverDir, filepath.Join(sandbox, "pkga"),
				filepath.Join(outputsRoot, name+".txtar"))
		})
	}
}

// testBalRunCompilerPluginFromBala packs a provider whose CompilerPlugin.toml
// names an unlinked plugin, pushes it to a local repository and runs a
// consumer that imports it, so the plugin must survive packing and be
// activated from the bala dependency.
func testBalRunCompilerPluginFromBala(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	fixture := filepath.Join(repoRoot, "corpus", "cli", "testdata", "run", "compiler-plugin-bala")
	sandbox := t.TempDir()
	copyDir(t, fixture, sandbox)
	balEnv := []string{"BAL_ENV=" + t.TempDir()}

	provider := filepath.Join(sandbox, "provider")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir, balEnv, "pack", provider)
	if exitCode != 0 {
		t.Fatalf("bal pack failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}
	balas, err := filepath.Glob(filepath.Join(provider, "target", "bala", "*.bala"))
	if err != nil || len(balas) != 1 {
		t.Fatalf("expected one packed bala, got %v (err %v)", balas, err)
	}
	stdout, stderr, exitCode = runCLICommandWithEnv(t, balBin, repoRoot, coverDir, balEnv, "push", "--repository", "local", balas[0])
	if exitCode != 0 {
		t.Fatalf("bal push failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	stdout, stderr, exitCode = runCLICommandWithEnv(t, balBin, repoRoot, coverDir, balEnv, "run", filepath.Join(sandbox, "consumer"))
	expectedOutput, expectedError, expectedExitCode, err := test_util.LoadTxtarStdoutStderrExitcode(
		filepath.Join(repoRoot, "corpus", "cli", "output", "run", "compiler-plugin-bala.txtar"))
	if err != nil {
		t.Fatal(err)
	}
	actualOutput := test_util.NormalizeNewlines(stdout)
	actualError := test_util.NormalizeNewlines(stderr)
	if actualOutput != expectedOutput || actualError != expectedError || strconv.Itoa(exitCode) != expectedExitCode {
		t.Fatalf("unexpected bal run output\nexpected stdout:\n%s\nactual stdout:\n%s\nexpected stderr:\n%s\nactual stderr:\n%s\nexpected exitcode: %s\nactual exitcode: %d",
			expectedOutput, actualOutput, expectedError, actualError, expectedExitCode, exitCode)
	}
}

// testBalRunTargetDir verifies `bal run --target-dir <dir>` is accepted and
// doesn't break execution. Unlike build/pack, run's --target-dir only
// produces a visible artifact (<dir>/bin/bal) when the package has a
// genuine third-party native-Go .bala dependency — embedded stdlibs like
// ballerina/io don't count (isEmbeddedPackage) — so no fixture here
// exercises that path; this only proves the flag threads through and the
// program still runs correctly.
func testBalRunTargetDir(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	balFile := filepath.Join("corpus", "cli", "testdata", "run", "single-bal-files", "run-and-print.bal")
	dir := t.TempDir()

	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir,
		"run", balFile, "--target-dir", dir)
	if exitCode != 0 {
		t.Fatalf("bal run --target-dir failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	expectedOut, expectedErr, expectedExit, err := test_util.LoadTxtarStdoutStderrExitcode(
		filepath.Join(repoRoot, "corpus", "cli", "output", "run", "single-bal-files", "run-and-print.txtar"))
	if err != nil {
		t.Fatalf("failed to parse expected txtar: %v", err)
	}
	stdout = test_util.NormalizeNewlines(stdout)
	stderr = test_util.NormalizeNewlines(stderr)
	if stdout != expectedOut {
		t.Fatalf("unexpected stdout\n%s", test_util.FormatExpectedGot(expectedOut, stdout))
	}
	if stderr != expectedErr {
		t.Fatalf("unexpected stderr\n%s", test_util.FormatExpectedGot(expectedErr, stderr))
	}
	if strconv.Itoa(exitCode) != expectedExit {
		t.Fatalf("unexpected exit code\n%s", test_util.FormatExpectedGot(expectedExit, strconv.Itoa(exitCode)))
	}
}

// testBalPackCorpus exercises `bal pack` end-to-end through the coverage-aware
// CLI harness. Each subtest invokes the binary with the scenario's args and
// substring-matches the captured stdout/stderr/exitcode against the txtar at
// corpus/cli/output/pack/<scenario>.txtar. This is the corpus replacement for
// the in-process cli/cmd/pack_test.go suite — running via the real binary
// keeps subprocess coverage flowing into the cli/cmd profile.
//
// Java equivalent: N/A — pack is Go-only CLI integration coverage.
func testBalPackCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testdataRoot := filepath.Join("corpus", "cli", "testdata", "pack")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "pack")

	// Use a guaranteed-missing path under the testdata root for the
	// nonexistent-path scenario. The directory's parent exists (testdata/pack)
	// so the stat error is "no such file or directory" rather than something
	// else like "permission denied".
	missingPath := filepath.Join(testdataRoot, "this-path-does-not-exist")

	basicProject := filepath.Join(testdataRoot, "basic", "project")

	// useDebugBinary, when true, dispatches through the debug-tagged bal binary
	// instead of the release binary. Scenarios that exercise debug-only flags
	// (e.g. --prof, which is registered by prof_debug.go) must set this. If the
	// debug binary build failed (e.g. missing -tags debug support), the scenario
	// is t.Skip()ed rather than failed.
	tests := []struct {
		name           string
		args           []string
		txtar          string
		useDebugBinary bool
	}{
		{
			name:  "basic",
			args:  []string{"pack", basicProject},
			txtar: "basic.txtar",
		},
		{
			name:  "rejects-single-file",
			args:  []string{"pack", filepath.Join(testdataRoot, "rejects-single-file", "main.bal")},
			txtar: "rejects-single-file.txtar",
		},
		{
			name:  "nonexistent-path",
			args:  []string{"pack", missingPath},
			txtar: "nonexistent-path.txtar",
		},
		{
			name:  "not-ballerina-project",
			args:  []string{"pack", filepath.Join(testdataRoot, "not-ballerina-project", "empty")},
			txtar: "not-ballerina-project.txtar",
		},
		{
			name:  "too-many-args",
			args:  []string{"pack", "a", "b"},
			txtar: "too-many-args.txtar",
		},
		{
			name:  "compile-error",
			args:  []string{"pack", filepath.Join(testdataRoot, "compile-error", "project")},
			txtar: "compile-error.txtar",
		},
		{
			name:  "help",
			args:  []string{"pack", "--help"},
			txtar: "help.txtar",
		},
		{
			// These all just check that a debug flag doesn't break an
			// otherwise-successful pack, so they share basic.txtar.
			name:  "pack-with-dump-tokens",
			args:  []string{"pack", basicProject, "--dump-tokens"},
			txtar: "basic.txtar",
		},
		{
			name:  "pack-with-dump-st",
			args:  []string{"pack", basicProject, "--dump-st"},
			txtar: "basic.txtar",
		},
		{
			name:  "pack-with-trace-recovery",
			args:  []string{"pack", basicProject, "--trace-recovery"},
			txtar: "basic.txtar",
		},
		{
			name:  "pack-with-log-file",
			args:  []string{"pack", basicProject, "--dump-tokens", "--log-file={{TMPDIR}}/bal.log"},
			txtar: "basic.txtar",
		},
		{
			name:           "pack-with-prof",
			args:           []string{"pack", basicProject, "--prof"},
			txtar:          "basic.txtar",
			useDebugBinary: true,
		},
		{
			// --cpuprofile/--memprofile work independently of --prof (which
			// only gates the pprof HTTP server) — tested without --prof here
			// to avoid two parallel subtests both binding the server's
			// default :6060 address.
			name:           "pack-with-cpu-mem-profile",
			args:           []string{"pack", basicProject, "--cpuprofile={{TMPDIR}}/cpu.prof", "--memprofile={{TMPDIR}}/mem.prof"},
			txtar:          "basic.txtar",
			useDebugBinary: true,
		},
		{
			name:  "pack-malformed-manifest",
			args:  []string{"pack", filepath.Join(testdataRoot, "malformed-manifest", "project")},
			txtar: "pack-malformed-manifest.txtar",
		},
		{
			name:  "rejects-workspace",
			args:  []string{"pack", filepath.Join(testdataRoot, "rejects-workspace", "project")},
			txtar: "rejects-workspace.txtar",
		},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()

			binToUse := balBin
			if tt.useDebugBinary {
				binToUse = cli.debugBin
			}

			// Substitute the per-scenario {{TMPDIR}} placeholder in each arg
			// with t.TempDir(). The TempDir is created lazily on first use
			// per subtest and cleaned up by the testing package. Only the
			// literal token "{{TMPDIR}}" is recognised — any other "{{...}}"
			// placeholder is rejected to prevent silent typos.
			args := substituteScenarioPlaceholders(t, tt.args)

			assertBalCommandMatchesTxtarFragmentsLoose(t, binToUse, repoRoot, coverDir,
				args, filepath.Join(outputsRoot, tt.txtar))
		})
	}
}

// testBalPackTargetDir verifies `bal pack --target-dir <dir>` writes the bala
// into <dir>/bala instead of the project's own target/bala, matching how
// bal clean's own --target-dir corpus tests already cover the flag on that
// command — build and run get the equivalent coverage in their own
// testBal*TargetDir tests below.
func testBalPackTargetDir(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	basicProject := filepath.Join("corpus", "cli", "testdata", "pack", "basic", "project")
	dir := t.TempDir()

	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir,
		"pack", basicProject, "--target-dir", dir)
	if exitCode != 0 {
		t.Fatalf("bal pack --target-dir failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal pack stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	balaPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])
	wantPrefix := filepath.Join(dir, "bala") + string(filepath.Separator)
	if !strings.HasPrefix(balaPath, wantPrefix) {
		t.Fatalf("expected bal pack to report a path under %q, got %q", wantPrefix, balaPath)
	}
	if _, err := os.Stat(balaPath); err != nil {
		t.Fatalf("expected bala at %s: %v", balaPath, err)
	}
}

// testBalPackCorpus_IncludeField exercises the package manifest's `include`
// glob patterns end-to-end through the real `bal pack` binary: it packs
// corpus/cli/testdata/pack/includes/project (include = ["docs/**",
// "assets/*.txt", "!assets/secret.txt"]) and asserts the produced .bala
// contains the matched files and excludes the negated one.
// Java equivalent: TestBalaWriter#testBuildProjectWithIncludes.
func testBalPackCorpus_IncludeField(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	workDir := t.TempDir()
	copyDir(t, filepath.Join(repoRoot, "corpus", "cli", "testdata", "pack", "includes", "project"), workDir)

	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "pack", workDir)
	if exitCode != 0 {
		t.Fatalf("bal pack failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}

	balaPath := filepath.Join(workDir, "target", "bala", "testorg-includespkg-any-0.1.0.bala")
	zr, err := zip.OpenReader(balaPath)
	if err != nil {
		t.Fatalf("open bala %s: %v", balaPath, err)
	}
	defer func() { _ = zr.Close() }()

	entries := make(map[string]bool, len(zr.File))
	for _, f := range zr.File {
		entries[f.Name] = true
	}

	for _, want := range []string{"docs/guide.md", "assets/data.txt"} {
		if !entries[want] {
			t.Errorf("bala missing included entry %q, got entries: %v", want, entryNames(entries))
		}
	}
	if entries["assets/secret.txt"] {
		t.Error("bala contains assets/secret.txt, which the !assets/secret.txt pattern should have excluded")
	}
}

// testBalPackCorpus_InvalidIncludePattern checks that a malformed include
// glob fails bal pack with a user-facing error.
func testBalPackCorpus_InvalidIncludePattern(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	workDir := t.TempDir()
	copyDir(t, filepath.Join(repoRoot, "corpus", "cli", "testdata", "pack", "invalid-include", "project"), workDir)

	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "pack", workDir)
	if exitCode == 0 {
		t.Fatalf("expected bal pack to fail for an invalid include pattern, got success\nstdout: %s", stdout)
	}
	if !strings.Contains(stderr, "invalid include pattern") {
		t.Errorf("expected 'invalid include pattern' in stderr, got: %s", stderr)
	}
}

// testBalPackCorpus_IncludeFieldFromWorkspaceMember checks include-pattern
// matching end-to-end for a workspace member, whose SourceRoot() is its own
// subdirectory (e.g. "pkga") rather than fsys's own root: zip paths must
// come out root-relative ("assets/data.txt"), not prefixed with the
// member's own directory name.
func testBalPackCorpus_IncludeFieldFromWorkspaceMember(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	workDir := t.TempDir()
	copyDir(t, filepath.Join(repoRoot, "corpus", "cli", "testdata", "pack", "workspace-member-includes", "project"), workDir)
	memberDir := filepath.Join(workDir, "pkga")

	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "pack", memberDir)
	if exitCode != 0 {
		t.Fatalf("bal pack failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}

	balaPath := filepath.Join(memberDir, "target", "bala", "testorg-pkgaincludes-any-0.1.0.bala")
	zr, err := zip.OpenReader(balaPath)
	if err != nil {
		t.Fatalf("open bala %s: %v", balaPath, err)
	}
	defer func() { _ = zr.Close() }()

	entries := make(map[string]bool, len(zr.File))
	for _, f := range zr.File {
		entries[f.Name] = true
	}

	if !entries["assets/data.txt"] {
		t.Errorf("bala missing included entry %q, got entries: %v", "assets/data.txt", entryNames(entries))
	}
	if entries["pkga/assets/data.txt"] {
		t.Error("bala contains assets/data.txt prefixed with the member's own directory name (\"pkga/\"), want it root-relative")
	}
	if entries["assets/secret.txt"] {
		t.Error("bala contains assets/secret.txt, which the !assets/secret.txt pattern should have excluded")
	}
}

// entryNames returns the keys of a zip-entry presence map, for error messages.
func entryNames(entries map[string]bool) []string {
	names := make([]string, 0, len(entries))
	for name := range entries {
		names = append(names, name)
	}
	sort.Strings(names)
	return names
}

// testBalBuildCorpus exercises `bal build` end-to-end: it runs `bal build` on
// a fixture project, then executes the *produced binary* directly (not the
// bal CLI) and checks its stdout/stderr/exitcode. This is the Phase 1
// "end-to-end working sample" milestone from
// migration-docs/specs/build-command-architecture.md — one fixture uses only
// pure Ballerina, the other calls a native (lib/rt) stdlib function
// (time:utcToString) to prove the embedded-binary output already dispatches
// to native Go code with no extra wiring.
func testBalBuildCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testdataRoot := filepath.Join("corpus", "cli", "testdata", "build")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "build")

	tests := []struct {
		name       string
		projectDir string // relative to repoRoot; a package directory, or (if isFile) a single .bal file
		isFile     bool   // true for a single-file build — target/ lives beside the file, not "inside" it
		pkgName    string
		runTxtar   string // expected stdout/stderr/exitcode of the produced binary
	}{
		{
			name:       "pure-ballerina",
			projectDir: filepath.Join(testdataRoot, "pure-ballerina", "project"),
			pkgName:    "build_pure_sample",
			runTxtar:   "pure-ballerina.txtar",
		},
		{
			name:       "native-stdlib",
			projectDir: filepath.Join(testdataRoot, "native-stdlib", "project"),
			pkgName:    "build_native_sample",
			runTxtar:   "native-stdlib.txtar",
		},
		{
			// Single .bal files are supported, the same as bal run — the
			// default output name is derived from the file's base name
			// (hello.bal -> hello), and target/ lands beside the file.
			name:       "single-file",
			projectDir: filepath.Join(testdataRoot, "single-file", "hello.bal"),
			isFile:     true,
			pkgName:    "hello",
			runTxtar:   "single-file.txtar",
		},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			absProjectDir := filepath.Join(repoRoot, tt.projectDir)
			targetDirBase := absProjectDir
			if tt.isFile {
				targetDirBase = filepath.Dir(absProjectDir)
			}
			t.Cleanup(func() { _ = os.RemoveAll(filepath.Join(targetDirBase, "target")) })

			stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
				[]string{"BAL_ENV=" + cli.balEnv}, "build", tt.projectDir)
			if exitCode != 0 {
				t.Fatalf("bal build failed for %s: exit=%d\nstdout:\n%s\nstderr:\n%s", tt.projectDir, exitCode, stdout, stderr)
			}

			// Assert the default output path's shape (<project>/target/bin/<package-name>),
			// not just that some "Created " message was printed — this is the one
			// piece of runBuild's own behavior (as opposed to Pack/TryLoad's framing,
			// covered separately in cli/internal/executable) that this end-to-end
			// test is relied on to verify, since there's no separate in-process test
			// for it. The reported path's prefix isn't predictable up front:
			// runCLICommandWithEnv transparently rewrites testdata-rooted args into
			// a per-test sandbox copy (sandboxCLICommandArgs), so parse the actual
			// path out of stdout instead of assuming repoRoot/targetDirBase.
			binName := tt.pkgName
			if runtime.GOOS == "windows" {
				binName += ".exe"
			}
			wantSuffix := filepath.Join("target", "bin", binName)
			const createdPrefix = "Created "
			idx := strings.Index(stdout, createdPrefix)
			if idx == -1 {
				t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
			}
			binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])
			if !strings.HasSuffix(binPath, wantSuffix) {
				t.Fatalf("expected bal build to report a path ending in %q, got %q", wantSuffix, binPath)
			}

			builtInfo, err := os.Stat(binPath)
			if err != nil {
				t.Fatalf("expected built binary at %s: %v", binPath, err)
			}

			// The produced binary must be built on the slim balrt stub
			// looked up alongside the bal binary's own distribution
			// (executable.ResolveStub, executable.DistributionDir), not the
			// full bal CLI binary — assert it's meaningfully smaller than
			// bal itself so this fails loudly if that lookup ever silently
			// used the wrong stub instead of erroring.
			balInfo, err := os.Stat(balBin)
			if err != nil {
				t.Fatalf("failed to stat bal binary %s: %v", balBin, err)
			}
			if builtInfo.Size() >= balInfo.Size()/2 {
				t.Fatalf("built binary %s (%d bytes) is not meaningfully smaller than bal (%d bytes); expected the slim balrt stub to be used",
					binPath, builtInfo.Size(), balInfo.Size())
			}

			runOut, runErr, runExit := runCLICommand(t, binPath, repoRoot, coverDir)
			runOut = test_util.NormalizeNewlines(runOut)
			runErr = test_util.NormalizeNewlines(runErr)

			expectedOut, expectedErr, expectedExit, err := test_util.LoadTxtarStdoutStderrExitcode(filepath.Join(outputsRoot, tt.runTxtar))
			if err != nil {
				t.Fatalf("failed to parse txtar file for %s: %v", tt.name, err)
			}
			if runOut != expectedOut {
				t.Fatalf("unexpected stdout from built binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedOut, runOut))
			}
			if runErr != expectedErr {
				t.Fatalf("unexpected stderr from built binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedErr, runErr))
			}
			if strconv.Itoa(runExit) != expectedExit {
				t.Fatalf("unexpected exit code from built binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedExit, strconv.Itoa(runExit)))
			}
		})
	}
}

// testBalBuildTargetDir verifies `bal build --target-dir <dir>` writes the
// binary to <dir>/bin/<pkgName> instead of <projectDir>/target/bin/<pkgName>.
func testBalBuildTargetDir(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	dir := t.TempDir()

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "--target-dir", dir)
	if exitCode != 0 {
		t.Fatalf("bal build --target-dir failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	binName := "build_pure_sample"
	if runtime.GOOS == "windows" {
		binName += ".exe"
	}
	wantPath := filepath.Join(dir, "bin", binName)
	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])
	if binPath != wantPath {
		t.Fatalf("expected bal build to report path %q, got %q", wantPath, binPath)
	}
	if _, err := os.Stat(binPath); err != nil {
		t.Fatalf("expected built binary at %s: %v", binPath, err)
	}
}

// testBalTestTargetDir verifies `bal test --target-dir <dir>` writes every
// test artifact (rerun_test.json, cache/tests_cache/<module>/
// module_status.json, report/test_results.json) directly under <dir>
// instead of <projectDir>/target, for both an absolute and a relative
// override, and for a workspace as well as a single package. Regression
// test for #1718.
func testBalTestTargetDir(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	flagsRoot := filepath.Join(repoRoot, "corpus", "cli", "testdata", "test", "flags")

	// sandboxFixture copies fixture into a fresh sandbox so the run never
	// touches the checked-in testdata tree, regardless of targetDir.
	sandboxFixture := func(t *testing.T, fixture string) string {
		t.Helper()
		sandbox := t.TempDir()
		copyDir(t, filepath.Join(flagsRoot, fixture), sandbox)
		return sandbox
	}

	runWithTargetDir := func(t *testing.T, projectDir, targetDir string) {
		t.Helper()
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir,
			"test", projectDir, "--test-report", "--target-dir", targetDir)
		if exitCode != 1 {
			t.Fatalf("expected exit 1 (one failing test), got %d\nstderr:\n%s", exitCode, stderr)
		}
		if _, err := os.Stat(filepath.Join(projectDir, "target")); !os.IsNotExist(err) {
			t.Errorf("expected no target/ dir under the project itself, stat error: %v", err)
		}
	}

	checkSinglePackageReport := func(t *testing.T, dir string) {
		t.Helper()
		data, err := os.ReadFile(filepath.Join(dir, "report", "test_results.json"))
		if err != nil {
			t.Fatalf("expected report/test_results.json under %s: %v", dir, err)
		}
		var report corpusPackageTestResult
		if err := json.Unmarshal(data, &report); err != nil {
			t.Fatalf("test_results.json is not valid JSON: %v", err)
		}
		if report.TotalTests != 2 || report.Passed != 1 || report.Failed != 1 {
			t.Errorf("expected 2 total/1 passed/1 failed, got %+v", report)
		}
		for _, p := range []string{
			filepath.Join(dir, "rerun_test.json"),
			filepath.Join(dir, "cache", "tests_cache", "reportsinglemod", "module_status.json"),
		} {
			if _, err := os.Stat(p); err != nil {
				t.Errorf("expected %s to exist: %v", p, err)
			}
		}
	}

	t.Run("absolute", func(t *testing.T) {
		t.Parallel()
		projectDir := sandboxFixture(t, "report-single-package")
		dir := t.TempDir()
		runWithTargetDir(t, projectDir, dir)
		checkSinglePackageReport(t, dir)
	})

	t.Run("relative", func(t *testing.T) {
		t.Parallel()
		// --target-dir is resolved relative to the process's own cwd
		// (matching build.go), not to projectDir, so this must land under
		// repoRoot (the CLI's cmd.Dir) rather than under projectDir.
		projectDir := sandboxFixture(t, "report-single-package")
		relName := fmt.Sprintf("bal-test-target-dir-tmp-%d", time.Now().UnixNano())
		absDir := filepath.Join(repoRoot, relName)
		t.Cleanup(func() { _ = os.RemoveAll(absDir) })
		runWithTargetDir(t, projectDir, relName)
		checkSinglePackageReport(t, absDir)
	})

	t.Run("workspace", func(t *testing.T) {
		t.Parallel()
		workspaceDir := sandboxFixture(t, "report-workspace")
		dir := t.TempDir()
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir,
			"test", workspaceDir, "--test-report", "--target-dir", dir)
		if exitCode != 1 {
			t.Fatalf("expected exit 1 (one member failing), got %d\nstderr:\n%s", exitCode, stderr)
		}
		for _, member := range []string{"passing", "failing"} {
			if _, err := os.Stat(filepath.Join(workspaceDir, member, "target")); !os.IsNotExist(err) {
				t.Errorf("expected no target/ dir under member %q, stat error: %v", member, err)
			}
		}
		data, err := os.ReadFile(filepath.Join(dir, "report", "test_results.json"))
		if err != nil {
			t.Fatalf("expected report/test_results.json under %s: %v", dir, err)
		}
		var report corpusWorkspaceTestReport
		if err := json.Unmarshal(data, &report); err != nil {
			t.Fatalf("test_results.json is not valid JSON: %v", err)
		}
		if report.TotalTests != 2 || report.Passed != 1 || report.Failed != 1 || len(report.Packages) != 2 {
			t.Errorf("expected 2 total/1 passed/1 failed across both members, got %+v", report)
		}
	})
}

// testBalCleanCorpus exercises `bal clean` end-to-end through the
// coverage-aware CLI harness. It deliberately adds no new checked-in project
// fixtures of its own: "basic"/"noop-absent-target"/"workspace" copy
// existing pack/run fixtures into a temp dir (via copyDir) and inject the
// target/ marker directories clean needs to delete, and
// "single-file-rejected"/"not-ballerina-project" point straight at existing
// pack fixtures through the sandboxCLICommandArgs path-rewrite (so the
// destructive delete never touches a checked-in tree either way). Only
// "non-bal-file-rejected" needs genuinely new content — no other fixture in
// the repo is a bare non-.bal, non-project file — so that one small fixture
// stays under testdata/clean. The --target-dir scenarios build their own ad
// hoc temp directory, since that flag operates on an arbitrary directory
// rather than a loaded package.
//
// Java equivalent: N/A — clean is Go-only CLI integration coverage.
func testBalCleanCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testdataRoot := filepath.Join("corpus", "cli", "testdata", "clean")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "clean")
	packBasicFixture := filepath.Join(repoRoot, "corpus", "cli", "testdata", "pack", "basic", "project")
	runWorkspaceFixture := filepath.Join(repoRoot, "corpus", "cli", "testdata", "run", "workspaces", "run-workspace-corpus")

	// runCleanInCopy copies src into a fresh temp dir, optionally injecting
	// target/ marker directories (paths relative to the copy root), then runs
	// `bal clean` against that copy.
	runCleanInCopy := func(t *testing.T, src string, targetDirsToCreate []string) (stdout, stderr string, exitCode int) {
		t.Helper()
		workDir := t.TempDir()
		copyDir(t, src, workDir)
		for _, rel := range targetDirsToCreate {
			if err := os.MkdirAll(filepath.Join(workDir, rel), 0o755); err != nil {
				t.Fatalf("failed to create %s: %v", rel, err)
			}
		}
		return runCLICommand(t, balBin, repoRoot, coverDir, "clean", workDir)
	}

	t.Run("basic", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, exitCode := runCleanInCopy(t, packBasicFixture, []string{filepath.Join("target", "cache")})
		if exitCode != 0 {
			t.Fatalf("expected exit code 0, got %d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Successfully deleted") {
			t.Errorf("stdout = %q, want to contain 'Successfully deleted'", stdout)
		}
	})

	t.Run("noop-absent-target", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, exitCode := runCleanInCopy(t, packBasicFixture, nil)
		if exitCode != 0 {
			t.Fatalf("expected exit code 0, got %d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if stdout != "" {
			t.Errorf("stdout = %q, want empty (silent no-op when target/ is already absent)", stdout)
		}
	})

	// Regression test: cleanDir must reject (not delete) a "target" that
	// resolves to a regular file instead of a directory — os.Stat alone
	// can't tell the two apart.
	t.Run("target-is-a-regular-file", func(t *testing.T) {
		t.Parallel()
		workDir := t.TempDir()
		copyDir(t, packBasicFixture, workDir)
		if err := os.WriteFile(filepath.Join(workDir, "target"), []byte("not a directory"), 0o644); err != nil {
			t.Fatalf("failed to create target as a file: %v", err)
		}
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", workDir)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "is not a directory") {
			t.Errorf("stderr = %q, want to contain 'is not a directory'", stderr)
		}
		if _, err := os.Stat(filepath.Join(workDir, "target")); err != nil {
			t.Errorf("expected target file to survive a rejected clean, stat err = %v", err)
		}
	})

	// A bala project (identified by Bala.toml) has no target directory of
	// its own — BalaProject.TargetDir() returns "". Before this test's
	// fix, runClean's switch fell through to its default branch for any
	// non-single-file, non-workspace project kind, and
	// filepath.Join(absPath, "") resolves to absPath itself, so `bal clean`
	// on a bala directory would delete the entire package, not a target/
	// subdirectory of it.
	t.Run("bala-project-rejected", func(t *testing.T) {
		t.Parallel()
		balaFixture := filepath.Join(repoRoot, "projects", "testdata", "repo", "bala", "mockorg", "greetpkg", "1.0.0", "any")
		workDir := t.TempDir()
		copyDir(t, balaFixture, workDir)
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", workDir)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "not supported for projects without a target directory") {
			t.Errorf("stderr = %q, want to contain 'not supported for projects without a target directory'", stderr)
		}
		for _, name := range []string{"Bala.toml", "Ballerina.toml", "greetpkg.bal"} {
			if _, err := os.Stat(filepath.Join(workDir, name)); err != nil {
				t.Errorf("expected %s to survive a rejected clean, stat err = %v", name, err)
			}
		}
	})

	t.Run("workspace", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, exitCode := runCleanInCopy(t, runWorkspaceFixture, []string{
			filepath.Join("pkgmain", "target", "cache"),
			filepath.Join("pkglib", "target", "cache"),
		})
		if exitCode != 0 {
			t.Fatalf("expected exit code 0, got %d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Successfully deleted") {
			t.Errorf("stdout = %q, want to contain 'Successfully deleted'", stdout)
		}
	})

	tests := []struct {
		name  string
		args  []string
		txtar string
	}{
		{
			// Reuses pack's fixture rather than adding a near-identical
			// "empty directory" fixture under testdata/clean.
			name:  "not-ballerina-project",
			args:  []string{"clean", filepath.Join("corpus", "cli", "testdata", "pack", "not-ballerina-project", "empty")},
			txtar: "not-ballerina-project.txtar",
		},
		{
			// Reuses pack's single-.bal-file fixture rather than adding a
			// near-identical one under testdata/clean.
			name:  "single-file-rejected",
			args:  []string{"clean", filepath.Join("corpus", "cli", "testdata", "pack", "rejects-single-file", "main.bal")},
			txtar: "single-file-rejected.txtar",
		},
		{
			name:  "non-bal-file-rejected",
			args:  []string{"clean", filepath.Join(testdataRoot, "non-bal-file", "notes.txt")},
			txtar: "non-bal-file-rejected.txtar",
		},
		{
			name:  "too-many-args",
			args:  []string{"clean", "a", "b"},
			txtar: "too-many-args.txtar",
		},
		{
			name:  "help",
			args:  []string{"clean", "--help"},
			txtar: "help.txtar",
		},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			assertBalCommandMatchesTxtarFragmentsLoose(t, balBin, repoRoot, coverDir,
				tt.args, filepath.Join(outputsRoot, tt.txtar))
		})
	}

	// --target-dir scenarios build their own temp directory rather than a
	// checked-in fixture, since the flag operates directly on an arbitrary
	// directory (identified by marker subdirs) instead of a loaded package.
	// The exhaustive per-branch validation (missing/not-a-directory/every
	// marker combination) already lives in cli/cmd/clean_test.go; these two
	// cases only need to prove the flag works end-to-end through the real
	// binary.
	t.Run("target-dir-valid", func(t *testing.T) {
		t.Parallel()
		dir := t.TempDir()
		if err := os.MkdirAll(filepath.Join(dir, "cache"), 0o755); err != nil {
			t.Fatalf("failed to create cache dir: %v", err)
		}
		if err := os.MkdirAll(filepath.Join(dir, "bala"), 0o755); err != nil {
			t.Fatalf("failed to create bala dir: %v", err)
		}
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", dir)
		if exitCode != 0 {
			t.Fatalf("expected exit code 0, got %d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Successfully deleted") {
			t.Errorf("stdout = %q, want to contain 'Successfully deleted'", stdout)
		}
	})

	t.Run("target-dir-invalid", func(t *testing.T) {
		t.Parallel()
		dir := t.TempDir()
		if err := os.MkdirAll(filepath.Join(dir, "unrelated"), 0o755); err != nil {
			t.Fatalf("failed to create unrelated dir: %v", err)
		}
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", dir)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "is not a valid target directory") {
			t.Errorf("stderr = %q, want to contain 'is not a valid target directory'", stderr)
		}
	})

	// bal pack never creates a cache/ dir, only bala/ — a target-dir made up
	// of just that one recognized marker must still be accepted.
	t.Run("target-dir-bala-only", func(t *testing.T) {
		t.Parallel()
		dir := t.TempDir()
		if err := os.MkdirAll(filepath.Join(dir, "bala"), 0o755); err != nil {
			t.Fatalf("failed to create bala dir: %v", err)
		}
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", dir)
		if exitCode != 0 {
			t.Fatalf("expected exit code 0, got %d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Successfully deleted") {
			t.Errorf("stdout = %q, want to contain 'Successfully deleted'", stdout)
		}
	})

	// "bin" alone must NOT be accepted as a target-dir marker — it's too
	// common a directory name outside any Ballerina context (~/bin,
	// language-toolchain output dirs, etc.) to safely prove dir is a real
	// Ballerina target/ directory. Regression test for a real
	// security/data-loss bug: `bal clean --target-dir "$HOME"` would have
	// been accepted (and $HOME deleted) whenever $HOME/bin existed.
	t.Run("target-dir-bin-only-rejected", func(t *testing.T) {
		t.Parallel()
		dir := t.TempDir()
		if err := os.MkdirAll(filepath.Join(dir, "bin"), 0o755); err != nil {
			t.Fatalf("failed to create bin dir: %v", err)
		}
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", dir)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "is not a valid target directory") {
			t.Errorf("stderr = %q, want to contain 'is not a valid target directory'", stderr)
		}
		if _, err := os.Stat(dir); err != nil {
			t.Errorf("expected dir to survive a rejected clean, stat err = %v", err)
		}
	})

	t.Run("target-dir-does-not-exist", func(t *testing.T) {
		t.Parallel()
		missing := filepath.Join(t.TempDir(), "nope")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", missing)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "does not exist") {
			t.Errorf("stderr = %q, want to contain 'does not exist'", stderr)
		}
	})

	t.Run("target-dir-not-a-directory", func(t *testing.T) {
		t.Parallel()
		dir := t.TempDir()
		file := filepath.Join(dir, "afile")
		if err := os.WriteFile(file, []byte("x"), 0o644); err != nil {
			t.Fatalf("failed to write file: %v", err)
		}
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", file)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "is not a directory") {
			t.Errorf("stderr = %q, want to contain 'is not a directory'", stderr)
		}
	})

	// target-dir-stat-permission-error covers cleanCustomTargetDir's
	// non-"does not exist" os.Stat error branch: removing the parent
	// directory's read/execute bits makes any lookup underneath it fail
	// with a permission error rather than "does not exist".
	t.Run("target-dir-stat-permission-error", func(t *testing.T) {
		skipIfNoPermissionEnforcement(t, "permission-based stat-failure injection")
		t.Parallel()
		parent := t.TempDir()
		target := filepath.Join(parent, "targetdir")
		if err := os.MkdirAll(target, 0o755); err != nil {
			t.Fatalf("failed to create target dir: %v", err)
		}
		if err := os.Chmod(parent, 0); err != nil {
			t.Fatalf("failed to chmod parent unreadable: %v", err)
		}
		t.Cleanup(func() { _ = os.Chmod(parent, 0o755) })

		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", target)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if strings.Contains(stderr, "does not exist") {
			t.Errorf("stderr = %q, want a raw stat error, not 'does not exist'", stderr)
		}
		if !strings.Contains(stderr, "failed to stat") {
			t.Errorf("stderr = %q, want to contain 'failed to stat'", stderr)
		}
	})

	// target-dir-delete-failure covers cleanCustomTargetDir's os.RemoveAll
	// error branch, the --target-dir counterpart of the delete-failure
	// subtest below for the project-based clean path.
	t.Run("target-dir-delete-failure", func(t *testing.T) {
		skipIfNoPermissionEnforcement(t, "permission-based delete-failure injection")
		t.Parallel()
		parent := t.TempDir()
		target := filepath.Join(parent, "targetdir")
		if err := os.MkdirAll(filepath.Join(target, "cache"), 0o755); err != nil {
			t.Fatalf("failed to create target dir: %v", err)
		}
		if err := os.Chmod(parent, 0o555); err != nil {
			t.Fatalf("failed to chmod parent read-only: %v", err)
		}
		t.Cleanup(func() { _ = os.Chmod(parent, 0o755) })

		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", "--target-dir", target)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "failed to delete") {
			t.Errorf("stderr = %q, want to contain 'failed to delete'", stderr)
		}
	})

	// TestCleanDir_DeleteFailure (formerly a white-box cli/cmd test calling
	// cleanDir directly) covers cleanDir's error branch through the real
	// binary: removing a directory requires write permission on its
	// *parent*, not on the directory itself, so this makes the parent
	// read-only rather than the target/ dir being deleted — the only
	// reliable way to force os.RemoveAll to fail on an otherwise normal,
	// non-empty directory.
	t.Run("delete-failure", func(t *testing.T) {
		skipIfNoPermissionEnforcement(t, "permission-based delete-failure injection")
		t.Parallel()
		workDir := t.TempDir()
		copyDir(t, packBasicFixture, workDir)
		if err := os.MkdirAll(filepath.Join(workDir, "target", "cache"), 0o755); err != nil {
			t.Fatalf("failed to create target/cache: %v", err)
		}
		if err := os.Chmod(workDir, 0o555); err != nil {
			t.Fatalf("failed to chmod workDir read-only: %v", err)
		}
		t.Cleanup(func() { _ = os.Chmod(workDir, 0o755) })

		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "clean", workDir)
		if exitCode == 0 {
			t.Fatalf("expected a non-zero exit code\nstdout: %s\nstderr: %s", stdout, stderr)
		}
		if !strings.Contains(stderr, "failed to delete") {
			t.Errorf("stderr = %q, want to contain 'failed to delete'", stderr)
		}
	})
}

// testBalAddCorpus exercises `bal add` end-to-end through the coverage-aware
// CLI harness. Unlike pack/clean, `bal add` takes no package-path argument —
// it always operates on the process cwd — so each scenario needing a real
// package copies its checked-in fixture (under corpus/cli/testdata/add) into
// a fresh t.TempDir() via copyDir and runs the binary with that copy as its
// working directory, rather than relying on sandboxCLICommandArgs (which
// only rewrites path arguments, not cwd). This keeps the checked-in
// fixtures — which `bal add` would otherwise write new files into —
// untouched. There's no dedicated testdata/add fixture at all: every
// scenario needing a real package reuses pack's existing basic/project
// fixture (a plain valid package with no modules/ yet, which is all `add`
// needs); "duplicate-module" pre-creates modules/util/util.bal in its own
// copy rather than checking in a near-identical second project fixture.
//
// Java equivalent: N/A — add is Go-only CLI integration coverage.
func testBalAddCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	basicFixture := filepath.Join(repoRoot, "corpus", "cli", "testdata", "pack", "basic", "project")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "add")

	// runInFixtureCopy copies src into a fresh temp dir and runs `bal add`
	// with that copy as the working directory. It also returns workDir so
	// callers can inspect generated files, not just stdout/stderr.
	runInFixtureCopy := func(t *testing.T, src string, addArgs ...string) (stdout, stderr string, exitCode int, workDir string) {
		t.Helper()
		workDir = t.TempDir()
		copyDir(t, src, workDir)
		env := os.Environ()
		if coverDir != "" {
			env = append(env, "GOCOVERDIR="+coverDir)
		}
		args := append([]string{"add"}, addArgs...)
		stdout, stderr, exitCode = runNativeCLICommandWithEnv(t, balBin, workDir, args, env)
		return stdout, stderr, exitCode, workDir
	}

	// assertMatches delegates to the shared comparison helper — see its doc
	// comment for why bal add needs this rather than
	// assertBalCommandMatchesTxtarFragmentsLoose directly.
	assertMatches := func(t *testing.T, stdout, stderr string, exitCode int, txtar string) {
		t.Helper()
		assertStdoutStderrMatchesTxtarFragments(t, stdout, stderr, exitCode, filepath.Join(outputsRoot, txtar))
	}

	t.Run("basic-lib", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, code, workDir := runInFixtureCopy(t, basicFixture, "util")
		assertMatches(t, stdout, stderr, code, "basic-lib.txtar")

		content, err := os.ReadFile(filepath.Join(workDir, "modules", "util", "util.bal"))
		if err != nil {
			t.Fatalf("expected modules/util/util.bal to exist: %v", err)
		}
		if !strings.Contains(string(content), "public function hello") {
			t.Errorf("modules/util/util.bal missing expected lib template content:\n%s", content)
		}
	})

	t.Run("basic-service", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, code, workDir := runInFixtureCopy(t, basicFixture, "svc", "-t", "service")
		assertMatches(t, stdout, stderr, code, "basic-service.txtar")

		content, err := os.ReadFile(filepath.Join(workDir, "modules", "svc", "svc.bal"))
		if err != nil {
			t.Fatalf("expected modules/svc/svc.bal to exist: %v", err)
		}
		if !strings.Contains(string(content), "service / on new http:Listener") {
			t.Errorf("modules/svc/svc.bal missing expected service template content:\n%s", content)
		}
	})

	t.Run("duplicate-module", func(t *testing.T) {
		t.Parallel()
		workDir := t.TempDir()
		copyDir(t, basicFixture, workDir)
		existingModule := filepath.Join(workDir, "modules", "util")
		if err := os.MkdirAll(existingModule, 0o755); err != nil {
			t.Fatalf("failed to pre-create modules/util: %v", err)
		}
		const original = "public function hello() returns string {\n}\n"
		existingBal := filepath.Join(existingModule, "util.bal")
		if err := os.WriteFile(existingBal, []byte(original), 0o644); err != nil {
			t.Fatalf("failed to write modules/util/util.bal: %v", err)
		}
		env := os.Environ()
		if coverDir != "" {
			env = append(env, "GOCOVERDIR="+coverDir)
		}
		stdout, stderr, code := runNativeCLICommandWithEnv(t, balBin, workDir, []string{"add", "util"}, env)
		assertMatches(t, stdout, stderr, code, "duplicate-module.txtar")

		// The rejected add must leave the existing module untouched —
		// createModule's atomic os.Mkdir claim fails before ever writing or
		// removing anything under modulePath.
		after, err := os.ReadFile(existingBal)
		if err != nil {
			t.Fatalf("expected the existing module to remain intact: %v", err)
		}
		if string(after) != original {
			t.Errorf("existing module content changed:\nbefore:\n%s\nafter:\n%s", original, after)
		}
	})

	invalidNames := []struct {
		name   string
		module string
		txtar  string
	}{
		{"bad-characters", "bad-name!", "invalid-name.txtar"},
		{"initial-underscore", "_bad", "invalid-name-initial-underscore.txtar"},
		{"trailing-underscore", "bad_", "invalid-name-trailing-underscore.txtar"},
		{"consecutive-underscore", "ba__d", "invalid-name-consecutive-underscore.txtar"},
		{"initial-digit", "1bad", "invalid-name-initial-digit.txtar"},
	}
	for _, tc := range invalidNames {
		t.Run("invalid-name/"+tc.name, func(t *testing.T) {
			t.Parallel()
			stdout, stderr, code, _ := runInFixtureCopy(t, basicFixture, tc.module)
			assertMatches(t, stdout, stderr, code, tc.txtar)
		})
	}

	t.Run("invalid-template", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, code, _ := runInFixtureCopy(t, basicFixture, "util", "-t", "bogus")
		assertMatches(t, stdout, stderr, code, "invalid-template.txtar")
	})

	t.Run("not-a-package", func(t *testing.T) {
		t.Parallel()
		workDir := t.TempDir()
		env := os.Environ()
		if coverDir != "" {
			env = append(env, "GOCOVERDIR="+coverDir)
		}
		stdout, stderr, code := runNativeCLICommandWithEnv(t, balBin, workDir, []string{"add", "util"}, env)
		assertMatches(t, stdout, stderr, code, "not-a-package.txtar")
	})

	// Ballerina.toml existing as a directory (not a regular file) must be
	// rejected the same way a missing Ballerina.toml is — os.Stat alone
	// can't distinguish the two.
	t.Run("ballerina-toml-is-a-directory", func(t *testing.T) {
		t.Parallel()
		workDir := t.TempDir()
		if err := os.MkdirAll(filepath.Join(workDir, "Ballerina.toml"), 0o755); err != nil {
			t.Fatalf("failed to create Ballerina.toml as a directory: %v", err)
		}
		env := os.Environ()
		if coverDir != "" {
			env = append(env, "GOCOVERDIR="+coverDir)
		}
		stdout, stderr, code := runNativeCLICommandWithEnv(t, balBin, workDir, []string{"add", "util"}, env)
		assertMatches(t, stdout, stderr, code, "not-a-package.txtar")
		if _, err := os.Stat(filepath.Join(workDir, "modules")); err == nil {
			t.Error("expected no modules/ directory to be created")
		}
	})

	// A workspace-root Ballerina.toml has a [workspace] table and no
	// [package] table, so os.Stat alone can't tell it apart from a package
	// manifest — this must be rejected explicitly instead of creating
	// modules/ at the workspace root, where it would belong to no package.
	t.Run("workspace-root", func(t *testing.T) {
		t.Parallel()
		workDir := t.TempDir()
		tomlContent := "[workspace]\npackages = []\n"
		if err := os.WriteFile(filepath.Join(workDir, "Ballerina.toml"), []byte(tomlContent), 0o644); err != nil {
			t.Fatalf("failed to create workspace Ballerina.toml: %v", err)
		}
		env := os.Environ()
		if coverDir != "" {
			env = append(env, "GOCOVERDIR="+coverDir)
		}
		stdout, stderr, code := runNativeCLICommandWithEnv(t, balBin, workDir, []string{"add", "util"}, env)
		assertMatches(t, stdout, stderr, code, "workspace-root.txtar")
		if _, err := os.Stat(filepath.Join(workDir, "modules")); err == nil {
			t.Error("expected no modules/ directory to be created")
		}
	})

	t.Run("no-args", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, code, _ := runInFixtureCopy(t, basicFixture)
		assertMatches(t, stdout, stderr, code, "no-args.txtar")
	})

	t.Run("too-many-args", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, code, _ := runInFixtureCopy(t, basicFixture, "a", "b")
		assertMatches(t, stdout, stderr, code, "too-many-args.txtar")
	})

	t.Run("help", func(t *testing.T) {
		t.Parallel()
		stdout, stderr, code, _ := runInFixtureCopy(t, basicFixture, "--help")
		assertMatches(t, stdout, stderr, code, "help.txtar")
	})
}

// testBalNewCorpus exercises `bal new` end-to-end through the coverage-aware
// CLI harness. `new.go` already has extensive branch-level unit coverage
// (cli/cmd/new_test.go), so this is a representative sample proving the
// command works through the real binary + cobra wiring + filesystem, not an
// exhaustive re-verification of every validation branch. Scenarios targeting
// a not-yet-existing path (basic, template-*, invalid-package-name,
// workspace-new) don't need a checked-in fixture — sandboxCLICommandArgs
// copies the whole testdata/new tree into a temp sandbox and `bal new`
// creates the target directory fresh inside it. Of the two
// pre-existing-directory scenarios, "already-a-project" reuses pack's
// basic/project fixture (any directory with a Ballerina.toml triggers the
// same rejection) rather than checking in a near-identical one; only
// "conflicting-files" needs its own minimal fixture, since no existing
// fixture is a bare directory containing just a conflicting marker file.
//
// Java equivalent: N/A — this is CLI-level integration coverage for the Go
// implementation of `bal new`.
func testBalNewCorpus(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testdataRoot := filepath.Join("corpus", "cli", "testdata", "new")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "new")

	tests := []struct {
		name  string
		args  []string
		txtar string
	}{
		{
			name:  "basic",
			args:  []string{"new", filepath.Join(testdataRoot, "basic", "newpkg")},
			txtar: "basic.txtar",
		},
		{
			name:  "template-service",
			args:  []string{"new", filepath.Join(testdataRoot, "template-service", "newpkg"), "-t", "service"},
			txtar: "template-service.txtar",
		},
		{
			name:  "template-lib",
			args:  []string{"new", filepath.Join(testdataRoot, "template-lib", "newpkg"), "-t", "lib"},
			txtar: "template-lib.txtar",
		},
		{
			name:  "already-a-project",
			args:  []string{"new", filepath.Join("corpus", "cli", "testdata", "pack", "basic", "project")},
			txtar: "already-a-project.txtar",
		},
		{
			name:  "conflicting-files",
			args:  []string{"new", filepath.Join(testdataRoot, "conflicting-files", "project")},
			txtar: "conflicting-files.txtar",
		},
		{
			name:  "invalid-package-name",
			args:  []string{"new", filepath.Join(testdataRoot, "invalid-package-name", "Bad-Name!")},
			txtar: "invalid-package-name.txtar",
		},
		{
			name:  "workspace-new",
			args:  []string{"new", "--workspace", filepath.Join(testdataRoot, "workspace-new", "newws")},
			txtar: "workspace-new.txtar",
		},
		{
			name:  "no-args",
			args:  []string{"new"},
			txtar: "no-args.txtar",
		},
		{
			name:  "too-many-args",
			args:  []string{"new", "a", "b"},
			txtar: "too-many-args.txtar",
		},
		{
			name:  "help",
			args:  []string{"new", "--help"},
			txtar: "help.txtar",
		},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			assertBalCommandMatchesTxtarFragmentsLoose(t, balBin, repoRoot, coverDir,
				tt.args, filepath.Join(outputsRoot, tt.txtar))
		})
	}

	// The subtests below (formerly cli/cmd/new_test.go's white-box unit
	// tests, which called createNewCmd() in-process) exercise the same
	// behavior through the real binary, since bal new's CLI surface fully
	// reaches every branch they cover — content assertions the txtar-table
	// scenarios above don't attempt.

	t.Run("nested-paths", func(t *testing.T) {
		for _, tc := range []struct {
			name string
			rel  string
		}{
			{"single-level", "projectA"},
			{"two-levels", filepath.Join("dir1", "projectA")},
			{"three-levels", filepath.Join("dir2", "dir1", "projectA")},
		} {
			t.Run(tc.name, func(t *testing.T) {
				t.Parallel()
				projectPath := filepath.Join(t.TempDir(), tc.rel)
				stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
				if exitCode != 0 {
					t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
				}
				if !strings.Contains(stdout, "Created new package") {
					t.Errorf("expected success message, got stdout: %s", stdout)
				}
				assertNewPackageStructure(t, projectPath)
			})
		}
	})

	t.Run("existing-empty-directory", func(t *testing.T) {
		t.Parallel()
		projectPath := filepath.Join(t.TempDir(), "existing_project")
		if err := os.MkdirAll(projectPath, 0o755); err != nil {
			t.Fatalf("failed to create directory: %v", err)
		}
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
		if exitCode != 0 {
			t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Created new package") {
			t.Errorf("expected success message, got stdout: %s", stdout)
		}
		assertNewPackageStructure(t, projectPath)
	})

	t.Run("generated-file-content", func(t *testing.T) {
		t.Parallel()
		projectPath := filepath.Join(t.TempDir(), "myproject")
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
		if exitCode != 0 {
			t.Fatalf("command failed: exit=%d\nstderr: %s", exitCode, stderr)
		}

		tomlContent := readFileT(t, filepath.Join(projectPath, "Ballerina.toml"))
		for _, pattern := range []string{
			"[package]", "org = ", `name = "myproject"`, `version = "0.1.0"`,
			"[build-options]", "observabilityIncluded = true",
		} {
			if !strings.Contains(tomlContent, pattern) {
				t.Errorf("Ballerina.toml missing %q\nContent:\n%s", pattern, tomlContent)
			}
		}

		gitignoreContent := readFileT(t, filepath.Join(projectPath, ".gitignore"))
		for _, pattern := range []string{"target/", "generated/", "Config.toml"} {
			if !strings.Contains(gitignoreContent, pattern) {
				t.Errorf(".gitignore missing %q\nContent:\n%s", pattern, gitignoreContent)
			}
		}

		mainBalContent := readFileT(t, filepath.Join(projectPath, "main.bal"))
		for _, pattern := range []string{
			"import ballerina/io;", "public function main()", "io:println", "Hello, World!",
		} {
			if !strings.Contains(mainBalContent, pattern) {
				t.Errorf("main.bal missing %q\nContent:\n%s", pattern, mainBalContent)
			}
		}
	})

	t.Run("invalid-name-derivation", func(t *testing.T) {
		for _, tc := range []struct {
			name        string
			dirName     string
			derivedName string
		}{
			{"hyphen", "hello-app", "hello_app"},
			{"dollar", "my$project", "my_project"},
			{"at-sign", "my@project", "my_project"},
		} {
			t.Run(tc.name, func(t *testing.T) {
				t.Parallel()
				projectPath := filepath.Join(t.TempDir(), tc.dirName)
				stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
				if exitCode != 0 {
					t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
				}
				if !strings.Contains(stderr, "package name is derived as") {
					t.Errorf("expected name derivation warning in stderr, got: %s", stderr)
				}
				if !strings.Contains(stdout, "Created new package") {
					t.Errorf("expected success message, got stdout: %s", stdout)
				}
				tomlContent := readFileT(t, filepath.Join(projectPath, "Ballerina.toml"))
				if !strings.Contains(tomlContent, `name = "`+tc.derivedName+`"`) {
					t.Errorf("expected derived name %q in Ballerina.toml, got:\n%s", tc.derivedName, tomlContent)
				}
			})
		}
	})

	t.Run("digit-prefix-derivation", func(t *testing.T) {
		t.Parallel()
		projectPath := filepath.Join(t.TempDir(), "9project")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
		if exitCode != 0 {
			t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stderr, "package name is derived as") {
			t.Errorf("expected name derivation warning, got stderr: %s", stderr)
		}
		tomlContent := readFileT(t, filepath.Join(projectPath, "Ballerina.toml"))
		if !strings.Contains(tomlContent, `name = "app9project"`) {
			t.Errorf("expected name 'app9project' in Ballerina.toml, got:\n%s", tomlContent)
		}
	})

	t.Run("only-non-alphanumeric-derivation", func(t *testing.T) {
		dirNames := []string{"#", "_"}
		if runtime.GOOS != "windows" {
			dirNames = append(dirNames, "...")
		}
		for _, dirName := range dirNames {
			t.Run(dirName, func(t *testing.T) {
				t.Parallel()
				projectPath := filepath.Join(t.TempDir(), dirName)
				stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
				if exitCode != 0 {
					t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
				}
				if !strings.Contains(stderr, "package name is derived as") {
					t.Errorf("expected name derivation warning, got stderr: %s", stderr)
				}
				tomlContent := readFileT(t, filepath.Join(projectPath, "Ballerina.toml"))
				if !strings.Contains(tomlContent, `name = "my_package"`) {
					t.Errorf("expected name 'my_package' in Ballerina.toml, got:\n%s", tomlContent)
				}
			})
		}
	})

	t.Run("invalid-template-flag", func(t *testing.T) {
		t.Parallel()
		projectPath := filepath.Join(t.TempDir(), "project")
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath, "--template", "bogus")
		if exitCode == 0 {
			t.Fatal("expected an error for an unsupported template")
		}
		if !strings.Contains(stderr, "invalid template 'bogus'") {
			t.Errorf("expected invalid template error, got: %s", stderr)
		}
	})

	// too-many-args (above) covers newErrorFor's non-workspace branch; this
	// covers its --workspace branch, which picks the workspace-specific
	// USAGE line instead.
	t.Run("too-many-args-workspace-flag", func(t *testing.T) {
		t.Parallel()
		tmpDir := t.TempDir()
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir,
			"new", "--workspace", filepath.Join(tmpDir, "a"), filepath.Join(tmpDir, "b"))
		if exitCode == 0 {
			t.Fatal("expected an error, got success")
		}
		if !strings.Contains(stderr, "too many arguments") {
			t.Errorf("expected 'too many arguments' error, got: %s", stderr)
		}
		if !strings.Contains(stderr, "new --workspace <path>") {
			t.Errorf("expected the workspace-specific USAGE line, got: %s", stderr)
		}
	})

	t.Run("path-is-existing-file", func(t *testing.T) {
		t.Parallel()
		filePath := filepath.Join(t.TempDir(), "not-a-dir")
		if err := os.WriteFile(filePath, []byte("x"), 0o644); err != nil {
			t.Fatalf("failed to create file: %v", err)
		}
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", filePath)
		if exitCode == 0 {
			t.Fatal("expected an error for a path that already exists as a file")
		}
		if !strings.Contains(stderr, "path exists and is not a directory") {
			t.Errorf("expected 'path exists and is not a directory' error, got: %s", stderr)
		}
	})

	t.Run("existing-bal-files-suppress-main", func(t *testing.T) {
		t.Parallel()
		projectPath := filepath.Join(t.TempDir(), "dir_with_bal")
		if err := os.MkdirAll(projectPath, 0o755); err != nil {
			t.Fatalf("failed to create directory: %v", err)
		}
		balFile := filepath.Join(projectPath, "existing.bal")
		if err := os.WriteFile(balFile, []byte("// existing file"), 0o644); err != nil {
			t.Fatalf("failed to create .bal file: %v", err)
		}

		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
		if exitCode != 0 {
			t.Fatalf("command should succeed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Created new package") {
			t.Errorf("expected success message, got stdout: %s", stdout)
		}
		if _, err := os.Stat(filepath.Join(projectPath, "Ballerina.toml")); err != nil {
			t.Errorf("Ballerina.toml should be created: %v", err)
		}
		if _, err := os.Stat(filepath.Join(projectPath, ".gitignore")); err != nil {
			t.Errorf(".gitignore should be created: %v", err)
		}
		if _, err := os.Stat(filepath.Join(projectPath, "main.bal")); err == nil {
			t.Error("main.bal should NOT be created when .bal files already exist")
		}
		if content := readFileT(t, balFile); content != "// existing file" {
			t.Errorf("existing .bal file was modified: %q", content)
		}
	})

	t.Run("conflicting-files-more", func(t *testing.T) {
		for _, item := range []struct {
			name  string
			isDir bool
		}{
			{"Dependencies.toml", false},
			{"Module.md", false},
			{"BalTool.toml", false},
			{"modules", true},
			{"tests", true},
		} {
			t.Run(item.name, func(t *testing.T) {
				t.Parallel()
				projectPath := filepath.Join(t.TempDir(), "project")
				if err := os.MkdirAll(projectPath, 0o755); err != nil {
					t.Fatalf("failed to create directory: %v", err)
				}
				conflictPath := filepath.Join(projectPath, item.name)
				if item.isDir {
					if err := os.MkdirAll(conflictPath, 0o755); err != nil {
						t.Fatalf("failed to create directory: %v", err)
					}
				} else if err := os.WriteFile(conflictPath, nil, 0o644); err != nil {
					t.Fatalf("failed to create file: %v", err)
				}

				_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
				if exitCode == 0 {
					t.Fatalf("expected an error for conflicting %q", item.name)
				}
				if !strings.Contains(stderr, "file/directory(s) were found") {
					t.Errorf("expected conflict error for %q, got: %s", item.name, stderr)
				}
			})
		}
	})

	// TestInitPackage_CleansUpOnWriteFailure/OnReadmeWriteFailure (formerly
	// white-box tests calling initPackage directly) are reachable through
	// the real CLI: checkExistingDirectory doesn't flag .gitignore or
	// README.md as conflicting paths, so pre-creating either as a directory
	// forces the identical WriteFile failure/cleanup branch during a real
	// `bal new` run.
	t.Run("cleans-up-on-gitignore-write-failure", func(t *testing.T) {
		if runtime.GOOS == "windows" {
			t.Skip("directory-as-file write-failure injection is unix-only")
		}
		t.Parallel()
		projectPath := t.TempDir()
		if err := os.MkdirAll(filepath.Join(projectPath, ".gitignore"), 0o755); err != nil {
			t.Fatalf("failed to pre-create .gitignore as a directory: %v", err)
		}
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", projectPath)
		if exitCode == 0 {
			t.Fatal("expected an error writing .gitignore over an existing directory")
		}
		if !strings.Contains(stderr, "failed to create .gitignore") {
			t.Errorf("stderr = %q, want 'failed to create .gitignore'", stderr)
		}
		if _, err := os.Stat(filepath.Join(projectPath, "Ballerina.toml")); !os.IsNotExist(err) {
			t.Errorf("expected Ballerina.toml to be cleaned up, stat err = %v", err)
		}
		if _, err := os.Stat(filepath.Join(projectPath, "main.bal")); !os.IsNotExist(err) {
			t.Errorf("expected main.bal to be cleaned up, stat err = %v", err)
		}
	})

	t.Run("workspace-empty-dir-content", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-workspace")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode != 0 {
			t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		for _, msg := range []string{"Created new workspace", "Created new package 'hello-app'", "Workspace created successfully"} {
			if !strings.Contains(stdout, msg) {
				t.Errorf("expected %q in stdout, got: %s", msg, stdout)
			}
		}
		tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
		if !strings.Contains(tomlContent, "[workspace]") || !strings.Contains(tomlContent, `"hello-app"`) {
			t.Errorf("workspace Ballerina.toml missing [workspace]/hello-app:\n%s", tomlContent)
		}
		assertNewPackageStructure(t, filepath.Join(workspacePath, "hello-app"))
	})

	t.Run("workspace-with-template", func(t *testing.T) {
		for _, tc := range []struct {
			template, packageName, sourceFile, sourceContains string
		}{
			{"default", "hello-app", "main.bal", "public function main()"},
			{"main", "hello-app", "main.bal", "public function main()"},
			{"service", "hello-service", "service.bal", "service / on new http:Listener"},
			{"lib", "hello-lib", "lib.bal", "public function hello(string? name) returns string"},
		} {
			t.Run(tc.template, func(t *testing.T) {
				t.Parallel()
				workspacePath := filepath.Join(t.TempDir(), "my-workspace")
				stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir,
					"new", workspacePath, "--workspace", "-t", tc.template)
				if exitCode != 0 {
					t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
				}
				if !strings.Contains(stdout, "Created new package '"+tc.packageName+"'") {
					t.Errorf("expected package name %q in stdout, got: %s", tc.packageName, stdout)
				}
				pkgPath := filepath.Join(workspacePath, tc.packageName)
				sourceContent := readFileT(t, filepath.Join(pkgPath, tc.sourceFile))
				if !strings.Contains(sourceContent, tc.sourceContains) {
					t.Errorf("%s missing %q:\n%s", tc.sourceFile, tc.sourceContains, sourceContent)
				}
				assertOnlyTemplateSourceExists(t, pkgPath, tc.sourceFile)
				tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
				if !strings.Contains(tomlContent, `"`+tc.packageName+`"`) {
					t.Errorf("workspace Ballerina.toml missing %s:\n%s", tc.packageName, tomlContent)
				}
			})
		}
	})

	t.Run("package-with-template", func(t *testing.T) {
		for _, tc := range []struct {
			template, sourceFile, sourceContains, testFile, testContains string
		}{
			{"default", "main.bal", "public function main()", "main_test.bal", "@test:Config {}"},
			{"main", "main.bal", "public function main()", "main_test.bal", "@test:Config {}"},
			{"service", "service.bal", "service / on new http:Listener", "service_test.bal", "@test:Config {}"},
			{"lib", "lib.bal", "public function hello(string? name) returns string", "lib_test.bal", "test:assertEquals"},
		} {
			t.Run(tc.template, func(t *testing.T) {
				t.Parallel()
				pkgPath := filepath.Join(t.TempDir(), "mypackage")
				_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", pkgPath, "-t", tc.template)
				if exitCode != 0 {
					t.Fatalf("command failed: exit=%d\nstderr: %s", exitCode, stderr)
				}
				sourceContent := readFileT(t, filepath.Join(pkgPath, tc.sourceFile))
				if !strings.Contains(sourceContent, tc.sourceContains) {
					t.Errorf("%s missing %q:\n%s", tc.sourceFile, tc.sourceContains, sourceContent)
				}
				assertOnlyTemplateSourceExists(t, pkgPath, tc.sourceFile)

				// The sample test file scaffolded alongside the source file
				// (see cli/templates/{main,lib,service}_test.bal) — matches
				// the chosen template, imports ballerina/test, and is the
				// only one of the three test templates present.
				testContent := readFileT(t, filepath.Join(pkgPath, "tests", tc.testFile))
				if !strings.Contains(testContent, tc.testContains) {
					t.Errorf("%s missing %q:\n%s", tc.testFile, tc.testContains, testContent)
				}
				if !strings.Contains(testContent, "import ballerina/test;") {
					t.Errorf("%s missing 'import ballerina/test;':\n%s", tc.testFile, testContent)
				}
				assertOnlyTemplateTestExists(t, pkgPath, tc.testFile)
			})
		}
	})

	t.Run("package-inside-workspace-with-template", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-workspace")
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode != 0 {
			t.Fatalf("failed to create workspace: exit=%d\nstderr: %s", exitCode, stderr)
		}

		libPkgPath := filepath.Join(workspacePath, "mylib")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", libPkgPath, "-t", "lib")
		if exitCode != 0 {
			t.Fatalf("failed to create lib package: exit=%d\nstderr: %s", exitCode, stderr)
		}
		if _, err := os.Stat(filepath.Join(libPkgPath, "lib.bal")); err != nil {
			t.Errorf("expected lib.bal to be created: %v", err)
		}
		if _, err := os.Stat(filepath.Join(libPkgPath, "main.bal")); err == nil {
			t.Error("main.bal should NOT be created for lib template")
		}
		if !strings.Contains(stdout, "Added package to workspace") {
			t.Errorf("expected 'Added package to workspace' message, got stdout: %s", stdout)
		}
		tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
		if !strings.Contains(tomlContent, `"mylib"`) {
			t.Errorf("workspace Ballerina.toml missing mylib:\n%s", tomlContent)
		}
	})

	t.Run("workspace-convert-existing", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-project")
		for _, name := range []string{"pkg-a", "pkg-b"} {
			pkgPath := filepath.Join(workspacePath, name)
			if err := os.MkdirAll(pkgPath, 0o755); err != nil {
				t.Fatalf("failed to create %s: %v", name, err)
			}
			content := "[package]\norg = \"testorg\"\nname = \"" + strings.ReplaceAll(name, "-", "") + "\"\nversion = \"1.0.0\"\n"
			if err := os.WriteFile(filepath.Join(pkgPath, "Ballerina.toml"), []byte(content), 0o644); err != nil {
				t.Fatalf("failed to create %s/Ballerina.toml: %v", name, err)
			}
		}

		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode != 0 {
			t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Converting directory to workspace") {
			t.Errorf("expected conversion message, got stdout: %s", stdout)
		}
		if !strings.Contains(stdout, "Discovered 2 package(s)") {
			t.Errorf("expected 'Discovered 2 package(s)', got stdout: %s", stdout)
		}
		if !strings.Contains(stdout, "pkg-a") || !strings.Contains(stdout, "pkg-b") {
			t.Errorf("expected discovered packages listed, got stdout: %s", stdout)
		}
		if _, err := os.Stat(filepath.Join(workspacePath, "hello-app")); err == nil {
			t.Error("hello-app should NOT be created when existing packages are found")
		}
		tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
		for _, want := range []string{"[workspace]", `"pkg-a"`, `"pkg-b"`} {
			if !strings.Contains(tomlContent, want) {
				t.Errorf("workspace Ballerina.toml missing %q:\n%s", want, tomlContent)
			}
		}
	})

	t.Run("workspace-convert-existing-nested-member", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-project")
		// "packages" itself has no Ballerina.toml — only its child does.
		nestedPkgPath := filepath.Join(workspacePath, "packages", "pkg-a")
		if err := os.MkdirAll(nestedPkgPath, 0o755); err != nil {
			t.Fatalf("failed to create nested pkg-a: %v", err)
		}
		if err := os.WriteFile(filepath.Join(nestedPkgPath, "Ballerina.toml"),
			[]byte("[package]\norg = \"testorg\"\nname = \"pkga\"\nversion = \"1.0.0\"\n"), 0o644); err != nil {
			t.Fatalf("failed to create pkg-a/Ballerina.toml: %v", err)
		}

		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode != 0 {
			t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Discovered 1 package(s)") {
			t.Errorf("expected 'Discovered 1 package(s)', got stdout: %s", stdout)
		}
		if !strings.Contains(stdout, filepath.ToSlash(filepath.Join("packages", "pkg-a"))) {
			t.Errorf("expected discovered path 'packages/pkg-a', got stdout: %s", stdout)
		}
		tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
		if !strings.Contains(tomlContent, `"packages/pkg-a"`) {
			t.Errorf("workspace Ballerina.toml missing 'packages/pkg-a':\n%s", tomlContent)
		}
	})

	t.Run("workspace-already-workspace", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "existing-workspace")
		if err := os.MkdirAll(workspacePath, 0o755); err != nil {
			t.Fatalf("failed to create directory: %v", err)
		}
		if err := os.WriteFile(filepath.Join(workspacePath, "Ballerina.toml"),
			[]byte("[workspace]\npackages = [\"pkg1\"]\n"), 0o644); err != nil {
			t.Fatalf("failed to create Ballerina.toml: %v", err)
		}
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode == 0 {
			t.Fatal("expected an error, got success")
		}
		if !strings.Contains(stderr, "directory is already a workspace") {
			t.Errorf("expected 'already a workspace' error, got: %s", stderr)
		}
	})

	t.Run("workspace-already-package", func(t *testing.T) {
		t.Parallel()
		pkgPath := filepath.Join(t.TempDir(), "existing-package")
		if err := os.MkdirAll(pkgPath, 0o755); err != nil {
			t.Fatalf("failed to create directory: %v", err)
		}
		if err := os.WriteFile(filepath.Join(pkgPath, "Ballerina.toml"),
			[]byte("[package]\norg = \"testorg\"\nname = \"test\"\nversion = \"1.0.0\"\n"), 0o644); err != nil {
			t.Fatalf("failed to create Ballerina.toml: %v", err)
		}
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", pkgPath, "--workspace")
		if exitCode == 0 {
			t.Fatal("expected an error, got success")
		}
		if !strings.Contains(stderr, "directory is already a Ballerina package") {
			t.Errorf("expected 'already a Ballerina package' error, got: %s", stderr)
		}
	})

	// workspace-validate-path-stat-error/workspace-mkdir-failure (formerly
	// white-box tests calling validateWorkspacePath directly / relying on
	// executeNewCommandWithArgs) cover runNewWorkspace's early error
	// branches, both reachable through the real CLI via the same chmod
	// tricks used elsewhere in this file (e.g. testBalCleanCorpus's
	// delete-failure subtest).
	t.Run("workspace-validate-path-stat-error", func(t *testing.T) {
		skipIfNoPermissionEnforcement(t, "permission-based stat-failure injection")
		t.Parallel()
		parent := t.TempDir()
		target := filepath.Join(parent, "wsdir")
		if err := os.Chmod(parent, 0); err != nil {
			t.Fatalf("failed to chmod parent unreadable: %v", err)
		}
		t.Cleanup(func() { _ = os.Chmod(parent, 0o755) })

		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", target, "--workspace")
		if exitCode == 0 {
			t.Fatal("expected an error for a path under an inaccessible parent")
		}
		if strings.Contains(stderr, "already a workspace") || strings.Contains(stderr, "already a Ballerina package") {
			t.Errorf("stderr = %q, want a raw stat error, not a workspace/package classification", stderr)
		}
	})

	t.Run("workspace-mkdir-failure", func(t *testing.T) {
		skipIfNoPermissionEnforcement(t, "permission-based mkdir-failure injection")
		t.Parallel()
		parent := t.TempDir()
		target := filepath.Join(parent, "newws")
		if err := os.Chmod(parent, 0o555); err != nil {
			t.Fatalf("failed to chmod parent read-only: %v", err)
		}
		t.Cleanup(func() { _ = os.Chmod(parent, 0o755) })

		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", target, "--workspace")
		if exitCode == 0 {
			t.Fatal("expected an error creating a workspace under a read-only parent")
		}
		if stderr == "" {
			t.Error("expected a non-empty stderr message")
		}
	})

	t.Run("package-inside-workspace", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-workspace")
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode != 0 {
			t.Fatalf("failed to create workspace: exit=%d\nstderr: %s", exitCode, stderr)
		}

		newPkgPath := filepath.Join(workspacePath, "new-pkg")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", newPkgPath)
		if exitCode != 0 {
			t.Fatalf("failed to create package inside workspace: exit=%d\nstderr: %s", exitCode, stderr)
		}
		if !strings.Contains(stdout, "Created new package") || !strings.Contains(stdout, "Added package to workspace") {
			t.Errorf("expected creation + workspace-add messages, got stdout: %s", stdout)
		}
		assertNewPackageStructure(t, newPkgPath)

		tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
		if !strings.Contains(tomlContent, `"hello-app"`) || !strings.Contains(tomlContent, `"new-pkg"`) {
			t.Errorf("workspace Ballerina.toml missing hello-app/new-pkg:\n%s", tomlContent)
		}

		helloAppOrg := extractTomlOrg(t, filepath.Join(workspacePath, "hello-app", "Ballerina.toml"))
		newPkgOrg := extractTomlOrg(t, filepath.Join(newPkgPath, "Ballerina.toml"))
		if helloAppOrg != newPkgOrg {
			t.Errorf("org names should match: hello-app=%q, new-pkg=%q", helloAppOrg, newPkgOrg)
		}
	})

	t.Run("package-inside-workspace-no-packages-line-yet", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-workspace")
		if err := os.MkdirAll(workspacePath, 0o755); err != nil {
			t.Fatalf("failed to create workspace dir: %v", err)
		}
		tomlPath := filepath.Join(workspacePath, "Ballerina.toml")
		if err := os.WriteFile(tomlPath, []byte("[workspace]\n"), 0o644); err != nil {
			t.Fatalf("failed to create workspace Ballerina.toml: %v", err)
		}

		newPkgPath := filepath.Join(workspacePath, "new-pkg")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", newPkgPath)
		if exitCode != 0 {
			t.Fatalf("failed to create package inside workspace: exit=%d\nstderr: %s", exitCode, stderr)
		}
		if !strings.Contains(stdout, "Added package to workspace") {
			t.Errorf("expected 'Added package to workspace', got stdout: %s", stdout)
		}
		assertNewPackageStructure(t, newPkgPath)

		tomlContent := readFileT(t, tomlPath)
		if !strings.Contains(tomlContent, `packages = ["new-pkg"]`) {
			t.Errorf("workspace Ballerina.toml should have a fresh packages line with new-pkg:\n%s", tomlContent)
		}
	})

	t.Run("package-inside-workspace-first-member-has-no-org", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-workspace")
		pkgAPath := filepath.Join(workspacePath, "pkg-a")
		if err := os.MkdirAll(pkgAPath, 0o755); err != nil {
			t.Fatalf("failed to create pkg-a: %v", err)
		}
		if err := os.WriteFile(filepath.Join(workspacePath, "Ballerina.toml"),
			[]byte("[workspace]\npackages = [\"pkg-a\"]\n"), 0o644); err != nil {
			t.Fatalf("failed to create workspace Ballerina.toml: %v", err)
		}
		// Deliberately no "org" line.
		if err := os.WriteFile(filepath.Join(pkgAPath, "Ballerina.toml"),
			[]byte("[package]\nname = \"pkga\"\nversion = \"1.0.0\"\n"), 0o644); err != nil {
			t.Fatalf("failed to create pkg-a/Ballerina.toml: %v", err)
		}

		newPkgPath := filepath.Join(workspacePath, "new-pkg")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", newPkgPath)
		if exitCode != 0 {
			t.Fatalf("failed to create package inside workspace: exit=%d\nstderr: %s", exitCode, stderr)
		}
		if !strings.Contains(stdout, "Created new package") {
			t.Errorf("expected 'Created new package', got stdout: %s", stdout)
		}
		assertNewPackageStructure(t, newPkgPath)
	})

	t.Run("package-inside-workspace-already-registered", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-workspace")
		if err := os.MkdirAll(workspacePath, 0o755); err != nil {
			t.Fatalf("failed to create workspace dir: %v", err)
		}
		tomlPath := filepath.Join(workspacePath, "Ballerina.toml")
		// "future-pkg" is already listed even though the directory doesn't exist yet.
		if err := os.WriteFile(tomlPath, []byte("[workspace]\npackages = [\"future-pkg\"]\n"), 0o644); err != nil {
			t.Fatalf("failed to create workspace Ballerina.toml: %v", err)
		}

		newPkgPath := filepath.Join(workspacePath, "future-pkg")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", newPkgPath)
		if exitCode != 0 {
			t.Fatalf("failed to create pre-declared package: exit=%d\nstderr: %s", exitCode, stderr)
		}
		if !strings.Contains(stdout, "Added package to workspace") {
			t.Errorf("expected 'Added package to workspace', got stdout: %s", stdout)
		}
		tomlContent := readFileT(t, tomlPath)
		if got := strings.Count(tomlContent, `"future-pkg"`); got != 1 {
			t.Errorf("expected exactly one \"future-pkg\" entry, got %d in:\n%s", got, tomlContent)
		}
	})

	t.Run("package-inside-workspace-nested-dir", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-workspace")
		_, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode != 0 {
			t.Fatalf("failed to create workspace: exit=%d\nstderr: %s", exitCode, stderr)
		}

		nestedPkgPath := filepath.Join(workspacePath, "packages", "nested-pkg")
		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", nestedPkgPath)
		if exitCode != 0 {
			t.Fatalf("failed to create nested package: exit=%d\nstderr: %s", exitCode, stderr)
		}
		if !strings.Contains(stdout, "Created new package") || !strings.Contains(stdout, "Added package to workspace") {
			t.Errorf("expected creation + workspace-add messages, got stdout: %s", stdout)
		}
		tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
		if !strings.Contains(tomlContent, "packages/nested-pkg") {
			t.Errorf("workspace Ballerina.toml should contain 'packages/nested-pkg':\n%s", tomlContent)
		}
	})

	t.Run("workspace-skips-hidden-dirs", func(t *testing.T) {
		t.Parallel()
		workspacePath := filepath.Join(t.TempDir(), "my-project")
		pkgPath := filepath.Join(workspacePath, "pkg-a")
		if err := os.MkdirAll(pkgPath, 0o755); err != nil {
			t.Fatalf("failed to create pkg-a: %v", err)
		}
		if err := os.WriteFile(filepath.Join(pkgPath, "Ballerina.toml"),
			[]byte("[package]\norg = \"testorg\"\nname = \"pkga\"\nversion = \"1.0.0\"\n"), 0o644); err != nil {
			t.Fatalf("failed to create Ballerina.toml: %v", err)
		}
		hiddenPath := filepath.Join(workspacePath, ".hidden-pkg")
		if err := os.MkdirAll(hiddenPath, 0o755); err != nil {
			t.Fatalf("failed to create .hidden-pkg: %v", err)
		}
		if err := os.WriteFile(filepath.Join(hiddenPath, "Ballerina.toml"),
			[]byte("[package]\norg = \"testorg\"\nname = \"hidden\"\nversion = \"1.0.0\"\n"), 0o644); err != nil {
			t.Fatalf("failed to create Ballerina.toml: %v", err)
		}

		stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "new", workspacePath, "--workspace")
		if exitCode != 0 {
			t.Fatalf("command failed: exit=%d\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
		}
		if !strings.Contains(stdout, "Discovered 1 package(s)") {
			t.Errorf("expected 'Discovered 1 package(s)', got stdout: %s", stdout)
		}
		if strings.Contains(stdout, ".hidden-pkg") {
			t.Errorf("hidden directory should not be discovered, got stdout: %s", stdout)
		}
		tomlContent := readFileT(t, filepath.Join(workspacePath, "Ballerina.toml"))
		if strings.Contains(tomlContent, ".hidden-pkg") {
			t.Errorf("workspace Ballerina.toml should not contain hidden directory:\n%s", tomlContent)
		}
	})
}

// assertNewPackageStructure verifies the expected package structure exists,
// mirroring bal new's default-template output (formerly
// cli/cmd/new_test.go's assertPackageStructure).
func assertNewPackageStructure(t *testing.T, projectPath string) {
	t.Helper()
	if _, err := os.Stat(projectPath); os.IsNotExist(err) {
		t.Errorf("project directory does not exist: %s", projectPath)
		return
	}
	if _, err := os.Stat(filepath.Join(projectPath, "Ballerina.toml")); os.IsNotExist(err) {
		t.Errorf("Ballerina.toml does not exist: %s", projectPath)
	}
	if _, err := os.Stat(filepath.Join(projectPath, "main.bal")); os.IsNotExist(err) {
		t.Errorf("main.bal does not exist: %s", projectPath)
	}
	if _, err := os.Stat(filepath.Join(projectPath, ".gitignore")); os.IsNotExist(err) {
		t.Errorf(".gitignore does not exist: %s", projectPath)
	}
	if _, err := os.Stat(filepath.Join(projectPath, "tests", "main_test.bal")); os.IsNotExist(err) {
		t.Errorf("tests/main_test.bal does not exist: %s", projectPath)
	}
	if _, err := os.Stat(filepath.Join(projectPath, "Package.md")); err == nil {
		t.Errorf("Package.md should not exist for default template: %s", projectPath)
	}
}

// assertOnlyTemplateTestExists verifies that of main_test.bal/lib_test.bal/
// service_test.bal under dir/tests, only wantFile exists.
func assertOnlyTemplateTestExists(t *testing.T, dir, wantFile string) {
	t.Helper()
	for _, other := range []string{"main_test.bal", "lib_test.bal", "service_test.bal"} {
		if other == wantFile {
			continue
		}
		if _, err := os.Stat(filepath.Join(dir, "tests", other)); err == nil {
			t.Errorf("unexpected test file %s exists alongside %s", other, wantFile)
		}
	}
}

// assertOnlyTemplateSourceExists verifies that of main.bal/lib.bal/service.bal,
// only wantFile exists in dir.
func assertOnlyTemplateSourceExists(t *testing.T, dir, wantFile string) {
	t.Helper()
	for _, other := range []string{"main.bal", "lib.bal", "service.bal"} {
		if other == wantFile {
			continue
		}
		if _, err := os.Stat(filepath.Join(dir, other)); err == nil {
			t.Errorf("unexpected source file %s exists alongside %s", other, wantFile)
		}
	}
}

// extractTomlOrg returns the value of the first "org = ..." line in the
// Ballerina.toml at path, or "" if none is found.
func extractTomlOrg(t *testing.T, path string) string {
	t.Helper()
	content := readFileT(t, path)
	for _, line := range strings.Split(content, "\n") {
		if strings.HasPrefix(strings.TrimSpace(line), "org") {
			if _, value, ok := strings.Cut(line, "="); ok {
				return strings.Trim(strings.TrimSpace(value), "\"")
			}
		}
	}
	return ""
}

// readFileT reads path and fails the test if it can't, returning the
// content as a string for substring assertions.
func readFileT(t *testing.T, path string) string {
	t.Helper()
	content, err := os.ReadFile(path)
	if err != nil {
		t.Fatalf("failed to read %s: %v", path, err)
	}
	return string(content)
}

// skipIfNoPermissionEnforcement skips t on Windows (no POSIX permission
// bits) and when running as root: root bypasses file-permission checks
// entirely on Unix, so a chmod-based read-only/unreadable-parent trick
// doesn't actually block the operation it's meant to block, and the test
// would fail for the wrong reason instead of exercising the failure path —
// notably relevant since CI containers commonly run as root.
func skipIfNoPermissionEnforcement(t *testing.T, reason string) {
	t.Helper()
	if runtime.GOOS == "windows" {
		t.Skip(reason + " (unix-only)")
	}
	if os.Geteuid() == 0 {
		t.Skip(reason + " (root bypasses permission checks)")
	}
}

// substituteScenarioPlaceholders replaces the token "{{TMPDIR}}" in each arg
// with a fresh t.TempDir() (one TempDir per scenario, reused across args).
// Any other "{{...}}" token is treated as an unknown placeholder and fails
// the test — only TMPDIR is supported today.
func substituteScenarioPlaceholders(t *testing.T, args []string) []string {
	t.Helper()
	const tmpdirToken = "{{TMPDIR}}"
	var tmpDir string
	out := make([]string, len(args))
	for i, a := range args {
		if strings.Contains(a, tmpdirToken) {
			if tmpDir == "" {
				tmpDir = t.TempDir()
			}
			a = strings.ReplaceAll(a, tmpdirToken, tmpDir)
		}
		// Detect any leftover placeholder of the form "{{NAME}}" — these are
		// unsupported and must fail loudly rather than be passed verbatim.
		if openIdx := strings.Index(a, "{{"); openIdx != -1 {
			closeIdx := strings.Index(a[openIdx:], "}}")
			if closeIdx != -1 {
				t.Fatalf("unsupported scenario placeholder %q in arg %q (only {{TMPDIR}} is supported)",
					a[openIdx:openIdx+closeIdx+2], a)
			}
		}
		out[i] = a
	}
	return out
}

// normalizePaths replaces the absolute repo root in CLI output with the
// portable placeholder <ROOT> so txtar fixtures are machine-independent.
// It is applied to both the --update write path and the comparison path so
// the txtar content and the actual output are compared on equal footing.
func normalizePaths(s, repoRoot string) string {
	if repoRoot == "" {
		return s
	}
	return strings.ReplaceAll(s, repoRoot, "<ROOT>")
}

// assertStdoutStderrMatchesTxtarFragments compares already-captured
// stdout/stderr/exitCode against a txtar fixture, using substring (not
// exact) matching for each non-blank fixture line. For callers (like
// testBalAddCorpus) that must run the command through their own
// fixture-copy/working-directory setup before comparing — as opposed to
// assertBalCommandMatchesTxtarFragmentsLoose below, which runs a plain-args
// command itself — so they call this directly instead of reimplementing
// the comparison.
//
// The comparison normalizes both sides with filepath.ToSlash first — never
// the real stdout/stderr shown on failure or returned to the caller — since
// some commands (e.g. bal add's success message) intentionally print an
// OS-native path while fixtures always write the portable forward-slash form.
func assertStdoutStderrMatchesTxtarFragments(t *testing.T, stdout, stderr string, exitCode int, txtarPath string) {
	t.Helper()
	stdout = test_util.NormalizeNewlines(stdout)
	stderr = test_util.NormalizeNewlines(stderr)

	expectedStdout, expectedStderr, expectedExitCode, err := test_util.LoadTxtarStdoutStderrExitcode(txtarPath)
	if err != nil {
		t.Fatalf("failed to parse txtar file %s: %v", txtarPath, err)
	}
	if strconv.Itoa(exitCode) != expectedExitCode {
		t.Fatalf("unexpected exit code, want %s got %d\nstdout:\n%s\nstderr:\n%s", expectedExitCode, exitCode, stdout, stderr)
	}

	combined := filepath.ToSlash(stdout + "\n" + stderr)
	for _, fragment := range strings.Split(expectedStdout, "\n") {
		if strings.TrimSpace(fragment) == "" {
			continue
		}
		if !strings.Contains(combined, fragment) {
			t.Errorf("output missing expected fragment %q\nstdout:\n%s\nstderr:\n%s", fragment, stdout, stderr)
		}
	}
	normalizedStderr := filepath.ToSlash(stderr)
	for _, fragment := range strings.Split(expectedStderr, "\n") {
		if strings.TrimSpace(fragment) == "" {
			continue
		}
		if !strings.Contains(normalizedStderr, fragment) {
			t.Errorf("stderr missing expected fragment %q\nstderr:\n%s", fragment, stderr)
		}
	}
}

// assertBalCommandMatchesTxtarFragmentsLoose is like assertBalCommandMatchesTxtarFragmentsForBinary
// but uses fragment (substring) matching for both stdout and stderr. This is needed when stderr
// contains machine-specific absolute paths that cannot be captured exactly in a txtar fixture.
func assertBalCommandMatchesTxtarFragmentsLoose(t *testing.T, balBin, repoRoot, coverDir string, args []string, txtarPath string) {
	t.Helper()

	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, args...)
	stdout = normalizePaths(test_util.NormalizeNewlines(stdout), repoRoot)
	stderr = normalizePaths(test_util.NormalizeNewlines(stderr), repoRoot)

	expectedStdoutFragments, expectedStderrFragments, expectedExitCode, err := test_util.LoadTxtarStdoutStderrExitcode(txtarPath)
	if err != nil {
		t.Fatalf("failed to parse txtar file %s: %v", txtarPath, err)
	}

	if strconv.Itoa(exitCode) != expectedExitCode {
		t.Fatalf("unexpected exit code for command %q with expected file %s\n%s\nstdout:\n%s\nstderr:\n%s",
			strings.Join(args, " "), txtarPath,
			test_util.FormatExpectedGot(expectedExitCode, strconv.Itoa(exitCode)), stdout, stderr)
	}

	combinedOut := stdout + "\n" + stderr
	for _, fragment := range strings.Split(expectedStdoutFragments, "\n") {
		if strings.TrimSpace(fragment) == "" {
			continue
		}
		if !strings.Contains(combinedOut, fragment) {
			t.Fatalf("output missing expected stdout fragment %q for command %q with expected file %s\nstdout:\n%s\nstderr:\n%s",
				fragment, strings.Join(args, " "), txtarPath, stdout, stderr)
		}
	}
	for _, fragment := range strings.Split(expectedStderrFragments, "\n") {
		if strings.TrimSpace(fragment) == "" {
			continue
		}
		if !strings.Contains(stderr, fragment) {
			t.Fatalf("stderr missing expected fragment %q for command %q with expected file %s\nstdout:\n%s\nstderr:\n%s",
				fragment, strings.Join(args, " "), txtarPath, stdout, stderr)
		}
	}
}

// assertBalCommandMatchesTxtarFragmentsLooseWithEnv is like
// assertBalCommandMatchesTxtarFragmentsLoose but appends extraEnv on top of
// the process environment (via runCLICommandWithEnv) — needed for build
// scenarios that require a specific BAL_ENV (e.g. one with no runner stub
// installed, to exercise the missing-stub error path).
func assertBalCommandMatchesTxtarFragmentsLooseWithEnv(t *testing.T, balBin, repoRoot, coverDir string, extraEnv, args []string, txtarPath string) {
	t.Helper()

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir, extraEnv, args...)
	stdout = test_util.NormalizeNewlines(stdout)
	stderr = test_util.NormalizeNewlines(stderr)

	expectedStdoutFragments, expectedStderrFragments, expectedExitCode, err := test_util.LoadTxtarStdoutStderrExitcode(txtarPath)
	if err != nil {
		t.Fatalf("failed to parse txtar file %s: %v", txtarPath, err)
	}

	if strconv.Itoa(exitCode) != expectedExitCode {
		t.Fatalf("unexpected exit code for command %q with expected file %s\n%s",
			strings.Join(args, " "), txtarPath,
			test_util.FormatExpectedGot(expectedExitCode, strconv.Itoa(exitCode)))
	}

	combinedOut := stdout + "\n" + stderr
	for _, fragment := range strings.Split(expectedStdoutFragments, "\n") {
		if strings.TrimSpace(fragment) == "" {
			continue
		}
		if !strings.Contains(combinedOut, fragment) {
			t.Fatalf("output missing expected stdout fragment %q for command %q with expected file %s\nstdout:\n%s\nstderr:\n%s",
				fragment, strings.Join(args, " "), txtarPath, stdout, stderr)
		}
	}
	for _, fragment := range strings.Split(expectedStderrFragments, "\n") {
		if strings.TrimSpace(fragment) == "" {
			continue
		}
		if !strings.Contains(stderr, fragment) {
			t.Fatalf("stderr missing expected fragment %q for command %q with expected file %s\nstdout:\n%s\nstderr:\n%s",
				fragment, strings.Join(args, " "), txtarPath, stdout, stderr)
		}
	}
}

// testBalBuildScenarios covers bal build's error/edge-case paths — as
// opposed to testBalBuildCorpus, which covers the successful build+run
// paths — mirroring testBalPackCorpus's scenario-table pattern rather than
// an in-process cli/cmd/build_test.go (see corpus/cli_integration_test.go's
// testBalPackCorpus doc comment for why: keeps subprocess coverage flowing
// into the cli/cmd profile, consistent with how pack's equivalent in-process
// suite was replaced).
func testBalBuildScenarios(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testdataRoot := filepath.Join("corpus", "cli", "testdata", "build")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "build")

	missingPath := filepath.Join(testdataRoot, "this-path-does-not-exist")

	tests := []struct {
		name                 string
		args                 []string
		txtar                string
		useBalWithoutRuntime bool // dispatch through a bal binary with no rt/ sibling
		projectTargetDir     string
	}{
		{
			name:  "nonexistent-path",
			args:  []string{"build", missingPath},
			txtar: "nonexistent-path.txtar",
		},
		{
			name:  "not-a-bal-file",
			args:  []string{"build", filepath.Join(testdataRoot, "not-a-bal-file", "notes.txt")},
			txtar: "not-a-bal-file.txtar",
		},
		{
			name:             "compile-error",
			args:             []string{"build", filepath.Join(testdataRoot, "compile-error", "project")},
			txtar:            "compile-error.txtar",
			projectTargetDir: filepath.Join(repoRoot, testdataRoot, "compile-error", "project", "target"),
		},
		{
			name:  "workspace-with-custom-output",
			args:  []string{"build", filepath.Join(testdataRoot, "workspace", "project"), "-o", "out"},
			txtar: "workspace-with-custom-output.txtar",
		},
		{
			name:  "workspace-with-emit-bir",
			args:  []string{"build", filepath.Join(testdataRoot, "workspace", "project"), "--emit-bir", "{{TMPDIR}}/program.bir"},
			txtar: "workspace-with-emit-bir.txtar",
		},
		{
			name:  "emit-bir-with-custom-output",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--emit-bir", "{{TMPDIR}}/program.bir", "-o", "{{TMPDIR}}/out"},
			txtar: "emit-bir-with-custom-output.txtar",
		},
		{
			name:  "emit-bir-with-target-os",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--emit-bir", "{{TMPDIR}}/program.bir", "--target-os", "linux"},
			txtar: "emit-bir-with-target-platform.txtar",
		},
		{
			name:  "emit-bir-with-target-arch",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--emit-bir", "{{TMPDIR}}/program.bir", "--target-arch", "amd64"},
			txtar: "emit-bir-with-target-platform.txtar",
		},
		{
			// Invalid version in Ballerina.toml is a load-phase (manifest)
			// error, not a compile-phase one: it's reported via
			// result.Diagnostics(), distinct from compile-error's semantic
			// error via compilation.DiagnosticResult().
			name:  "invalid-package-version",
			args:  []string{"build", filepath.Join(testdataRoot, "invalid-package-version", "project")},
			txtar: "invalid-package-version.txtar",
		},
		{
			name:                 "missing-runtime",
			args:                 []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project")},
			txtar:                "missing-runtime.txtar",
			useBalWithoutRuntime: true,
		},
		{
			// Genuine TOML syntax error: projects.Load itself returns an
			// error, distinct from invalid-package-version's diagnostic
			// (Load succeeds, but its DiagnosticResult has errors).
			name:  "malformed-manifest",
			args:  []string{"build", filepath.Join(testdataRoot, "malformed-manifest", "project")},
			txtar: "malformed-manifest.txtar",
		},
		{
			// These four scenarios all just check that a debug flag doesn't
			// break an otherwise-successful build, so they share one txtar.
			name:  "build-with-dump-tokens",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--dump-tokens"},
			txtar: "build-debug-flag-success.txtar",
		},
		{
			name:  "build-with-dump-st",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--dump-st"},
			txtar: "build-debug-flag-success.txtar",
		},
		{
			name:  "build-with-trace-recovery",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--trace-recovery"},
			txtar: "build-debug-flag-success.txtar",
		},
		{
			name:  "build-with-log-file",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--dump-tokens", "--log-file={{TMPDIR}}/bal.log"},
			txtar: "build-debug-flag-success.txtar",
		},
		{
			// os.Create doesn't create parent directories, so a --log-file
			// under a nonexistent subdirectory of the fresh TMPDIR fails.
			name:  "build-log-file-blocked",
			args:  []string{"build", filepath.Join(testdataRoot, "pure-ballerina", "project"), "--dump-tokens", "--log-file={{TMPDIR}}/nonexistent-subdir/bal.log"},
			txtar: "build-log-file-blocked.txtar",
		},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			if tt.projectTargetDir != "" {
				t.Cleanup(func() { _ = os.RemoveAll(tt.projectTargetDir) })
			}
			binToUse := balBin
			if tt.useBalWithoutRuntime {
				binToUse = balBinaryWithoutRuntimeStub(t, repoRoot, coverDir)
			}
			args := substituteScenarioPlaceholders(t, tt.args)
			assertBalCommandMatchesTxtarFragmentsLooseWithEnv(t, binToUse, repoRoot, coverDir,
				[]string{"BAL_ENV=" + cli.balEnv}, args, filepath.Join(outputsRoot, tt.txtar))
		})
	}
}

// testBalBuildWorkspace covers `bal build <workspace-root>`: every member
// must be built to its own target/bin/<name>. Each member also depends on
// mockorg/leafpkg via repository = "local" (missing locally, falls back to
// central with a warning), so this also checks per-member diagnostics: the
// warning must appear once per member and the build must still succeed.
func testBalBuildWorkspace(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testdataRoot := filepath.Join("corpus", "cli", "testdata", "build")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "build")
	workspaceDir := filepath.Join(testdataRoot, "workspace", "project")

	// leafpkg only exists in this mock central cache, not cli.balEnv.
	tempHome := t.TempDir()
	centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
	copyDir(t, filepath.Join(repoRoot, "projects", "testdata", "repo", "bala"), centralCache)

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + tempHome}, "build", workspaceDir)
	if exitCode != 0 {
		t.Fatalf("bal build on a workspace failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	const wantWarning = "dependency mockorg/leafpkg:1.0.0 cannot be found in the 'local' repository. falling back to default repositories"
	if got := strings.Count(stderr, wantWarning); got != 2 {
		t.Errorf("expected the local-repo-miss warning once per workspace member (2 total), got %d\nstderr:\n%s", got, stderr)
	}

	members := []struct {
		name     string
		runTxtar string
	}{
		{"pkga", "workspace-pkga.txtar"},
		{"pkgb", "workspace-pkgb.txtar"},
	}

	// Members build in manifest order, so parse each "Created " line in
	// turn rather than assuming a fixed path (sandboxCLICommandArgs rewrites
	// testdata-rooted args to a per-test sandbox copy).
	remaining := stdout
	const createdPrefix = "Created "
	for _, m := range members {
		idx := strings.Index(remaining, createdPrefix)
		if idx == -1 {
			t.Fatalf("expected a %q line for member %s, remaining stdout:\n%s", createdPrefix, m.name, remaining)
		}
		rest := remaining[idx+len(createdPrefix):]
		line, after, _ := strings.Cut(rest, "\n")
		binPath := strings.TrimSpace(line)
		wantSuffix := filepath.Join(m.name, "target", "bin", hostExeSuffix(m.name))
		if !strings.HasSuffix(binPath, wantSuffix) {
			t.Fatalf("expected bal build to report a path ending in %q for member %s, got %q", wantSuffix, m.name, binPath)
		}
		remaining = after

		if _, err := os.Stat(binPath); err != nil {
			t.Fatalf("expected built binary for member %s at %s: %v", m.name, binPath, err)
		}

		runOut, runErr, runExit := runCLICommand(t, binPath, repoRoot, coverDir)
		runOut = test_util.NormalizeNewlines(runOut)
		runErr = test_util.NormalizeNewlines(runErr)

		expectedOut, expectedErr, expectedExit, err := test_util.LoadTxtarStdoutStderrExitcode(filepath.Join(outputsRoot, m.runTxtar))
		if err != nil {
			t.Fatalf("failed to parse txtar file for member %s: %v", m.name, err)
		}
		if runOut != expectedOut {
			t.Fatalf("unexpected stdout from member %s binary %s\n%s", m.name, binPath, test_util.FormatExpectedGot(expectedOut, runOut))
		}
		if runErr != expectedErr {
			t.Fatalf("unexpected stderr from member %s binary %s\n%s", m.name, binPath, test_util.FormatExpectedGot(expectedErr, runErr))
		}
		if strconv.Itoa(runExit) != expectedExit {
			t.Fatalf("unexpected exit code from member %s binary %s\n%s", m.name, binPath, test_util.FormatExpectedGot(expectedExit, strconv.Itoa(runExit)))
		}
	}
}

// testBalBuildWorkspaceCrossDependency covers a workspace member (pkga)
// depending on a sibling member (pkgb) by org/name, resolved via
// workspaceRepository. Regression test: runBuild's workspace loop reloads
// each member into its own fresh Environment (to avoid sharing one
// CompilerEnvironment across members — see the comment in runBuild), and
// an earlier version of that reload loaded just the member's own directory
// in isolation, which lost workspaceRepository entirely and broke this
// exact scenario ("Unknown import"). The fix reloads the whole workspace
// per member instead, so sibling resolution stays intact.
func testBalBuildWorkspaceCrossDependency(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	testdataRoot := filepath.Join("corpus", "cli", "testdata", "build")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "build")
	workspaceDir := filepath.Join(testdataRoot, "workspace-cross-dependency", "project")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", workspaceDir)
	if exitCode != 0 {
		t.Fatalf("bal build on a workspace with a cross-member dependency failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	idx := strings.Index(stdout, "Created ")
	if idx == -1 {
		t.Fatalf("expected a 'Created' line for pkga, got stdout:\n%s", stdout)
	}
	rest := stdout[idx+len("Created "):]
	line, _, _ := strings.Cut(rest, "\n")
	binPath := strings.TrimSpace(line)
	wantSuffix := filepath.Join("pkga", "target", "bin", hostExeSuffix("pkga"))
	if !strings.HasSuffix(binPath, wantSuffix) {
		t.Fatalf("expected the first built member to be pkga (path ending in %q), got %q", wantSuffix, binPath)
	}

	runOut, runErr, runExit := runCLICommand(t, binPath, repoRoot, coverDir)
	runOut = test_util.NormalizeNewlines(runOut)
	runErr = test_util.NormalizeNewlines(runErr)
	expectedOut, expectedErr, expectedExit, err := test_util.LoadTxtarStdoutStderrExitcode(filepath.Join(outputsRoot, "workspace-cross-dependency-pkga.txtar"))
	if err != nil {
		t.Fatalf("failed to parse golden txtar: %v", err)
	}
	if runOut != expectedOut {
		t.Fatalf("unexpected stdout from pkga binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedOut, runOut))
	}
	if runErr != expectedErr {
		t.Fatalf("unexpected stderr from pkga binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedErr, runErr))
	}
	if strconv.Itoa(runExit) != expectedExit {
		t.Fatalf("unexpected exit code from pkga binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedExit, strconv.Itoa(runExit)))
	}
}

// testBalBuildFromWorkspaceMemberDirectory covers running bal build with the
// process cwd set to a workspace member's own directory (args empty, so
// path defaults to "."), rather than passing the member's path from outside
// the workspace. Regression test: build.go used to load straight from cwd
// with no workspace-root detection, so workspaceRepository-based sibling
// resolution (pkga importing pkgb by org/name) was invisible and failed
// with "Unknown import" — bal run already handled this correctly via
// findWorkspaceRoot.
func testBalBuildFromWorkspaceMemberDirectory(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "build")

	srcWorkspace := filepath.Join(repoRoot, "corpus", "cli", "testdata", "build", "workspace-cross-dependency", "project")
	workspaceDir := t.TempDir()
	copyDir(t, srcWorkspace, workspaceDir)
	memberDir := filepath.Join(workspaceDir, "pkga")

	env := append(os.Environ(), "BAL_ENV="+cli.balEnv)
	if coverDir != "" {
		commandCoverDir := t.TempDir()
		env = append(env, "GOCOVERDIR="+commandCoverDir)
		defer mergeCLICoverageDir(t, commandCoverDir, coverDir)
	}
	stdout, stderr, exitCode := runNativeCLICommandWithEnv(t, balBin, memberDir, []string{"build"}, env)
	if exitCode != 0 {
		t.Fatalf("bal build from inside a workspace member directory failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	idx := strings.Index(stdout, "Created ")
	if idx == -1 {
		t.Fatalf("expected a 'Created' line, got stdout:\n%s", stdout)
	}
	rest := stdout[idx+len("Created "):]
	line, _, _ := strings.Cut(rest, "\n")
	binPath := strings.TrimSpace(line)
	wantSuffix := filepath.Join("pkga", "target", "bin", hostExeSuffix("pkga"))
	if !strings.HasSuffix(binPath, wantSuffix) {
		t.Fatalf("expected the built member to be pkga (path ending in %q), got %q", wantSuffix, binPath)
	}

	runOut, runErr, runExit := runCLICommand(t, binPath, repoRoot, coverDir)
	runOut = test_util.NormalizeNewlines(runOut)
	runErr = test_util.NormalizeNewlines(runErr)
	expectedOut, expectedErr, expectedExit, err := test_util.LoadTxtarStdoutStderrExitcode(filepath.Join(outputsRoot, "workspace-cross-dependency-pkga.txtar"))
	if err != nil {
		t.Fatalf("failed to parse golden txtar: %v", err)
	}
	if runOut != expectedOut {
		t.Fatalf("unexpected stdout from pkga binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedOut, runOut))
	}
	if runErr != expectedErr {
		t.Fatalf("unexpected stderr from pkga binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedErr, runErr))
	}
	if strconv.Itoa(runExit) != expectedExit {
		t.Fatalf("unexpected exit code from pkga binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedExit, strconv.Itoa(runExit)))
	}
}

// testBalPackFromWorkspaceMemberDirectory is
// testBalBuildFromWorkspaceMemberDirectory's counterpart for bal pack: pack
// already rejects being pointed at a workspace root directly, but a member's
// own directory (cwd inside it, no positional arg) must still resolve
// sibling dependencies via the workspace root rather than failing with
// "Unknown import".
func testBalPackFromWorkspaceMemberDirectory(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	srcWorkspace := filepath.Join(repoRoot, "corpus", "cli", "testdata", "build", "workspace-cross-dependency", "project")
	workspaceDir := t.TempDir()
	copyDir(t, srcWorkspace, workspaceDir)
	memberDir := filepath.Join(workspaceDir, "pkga")

	env := append(os.Environ(), "BAL_ENV="+cli.balEnv)
	if coverDir != "" {
		commandCoverDir := t.TempDir()
		env = append(env, "GOCOVERDIR="+commandCoverDir)
		defer mergeCLICoverageDir(t, commandCoverDir, coverDir)
	}
	stdout, stderr, exitCode := runNativeCLICommandWithEnv(t, balBin, memberDir, []string{"pack"}, env)
	if exitCode != 0 {
		t.Fatalf("bal pack from inside a workspace member directory failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}
	if !strings.Contains(stdout, "Created ") || !strings.Contains(stdout, ".bala") {
		t.Fatalf("expected a 'Created ... .bala' line, got stdout:\n%s", stdout)
	}
}

// =============================================================================
// bal push corpus tests
// =============================================================================
//
// testBalPush* exercises `bal push` end-to-end through the coverage-aware CLI
// harness, mirroring (and replacing) the in-process cli/cmd/push_test.go
// suite so subprocess coverage flows into the cli/cmd profile the same way
// testBalPackCorpus/testBalBuildCorpus already do for pack/build. Each test
// gets its own isolated BAL_ENV (a fresh t.TempDir()) since push writes into
// <BAL_ENV>/repositories/local/bala/..., unlike the shared cli.balEnv
// build/pack use read-only.

func testBalPushExplicitPath(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml":           []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml":      []byte("[package]\norg = \"testorg\"\nname = \"myproject\"\nversion = \"0.1.0\"\n"),
		"Dependencies.toml":   []byte("[ballerina]\ndependencies-toml-version = \"2\"\n"),
		"main.bal":            []byte("public function main() {}\n"),
		"modules/sub/sub.bal": []byte("public function sub() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "testorg-myproject-any-0.1.0.bala", entries)

	stdout, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err != nil {
		t.Fatalf("push failed: %v\nstderr: %s", err, stderr)
	}

	destDir := filepath.Join(balaEnv, "repositories", "local", "bala",
		"testorg", "myproject", "0.1.0", "any")

	if !strings.Contains(stdout, "Pushed ") ||
		!strings.Contains(stdout, balaPath) ||
		!strings.Contains(stdout, destDir) {
		t.Errorf("expected stdout to announce push of %s to %s, got: %s",
			balaPath, destDir, stdout)
	}

	for name, want := range entries {
		got, err := os.ReadFile(filepath.Join(destDir, filepath.FromSlash(name)))
		if err != nil {
			t.Errorf("expected extracted entry %s: %v", name, err)
			continue
		}
		if !bytes.Equal(got, want) {
			t.Errorf("entry %s: contents differ\nwant: %q\ngot:  %q",
				name, want, got)
		}
	}

	manifestBytes, err := os.ReadFile(filepath.Join(destDir, projects.BallerinaTomlFile))
	if err != nil {
		t.Fatalf("expected %s extracted: %v", projects.BallerinaTomlFile, err)
	}
	for _, want := range []string{
		`org = "testorg"`,
		`name = "myproject"`,
		`version = "0.1.0"`,
	} {
		if !strings.Contains(string(manifestBytes), want) {
			t.Errorf("expected manifest to contain %q, got: %s", want, manifestBytes)
		}
	}
}

// Filename intentionally disagrees with the manifest; destination must
// follow the manifest, not the filename.
func testBalPushArbitraryFilename(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"mockorg\"\nname = \"testpkg\"\nversion = \"1.0.0\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "foo-bar-any-9.9.9.zip", entries)

	stdout, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err != nil {
		t.Fatalf("push with non-.bala extension failed: %v\nstderr: %s", err, stderr)
	}

	manifestDest := filepath.Join(balaEnv, "repositories", "local", "bala",
		"mockorg", "testpkg", "1.0.0", "any")
	if _, err := os.Stat(manifestDest); err != nil {
		t.Fatalf("expected destination at manifest path %s, stat err: %v",
			manifestDest, err)
	}
	if !strings.Contains(stdout, manifestDest) {
		t.Errorf("expected stdout to mention manifest-derived destination %s, got: %s",
			manifestDest, stdout)
	}

	filenameDest := filepath.Join(balaEnv, "repositories", "local", "bala",
		"foo", "bar", "9.9.9", "any")
	if _, err := os.Stat(filenameDest); !os.IsNotExist(err) {
		t.Errorf("expected filename-derived destination %s absent, stat err: %v",
			filenameDest, err)
	}

	for name := range entries {
		if _, err := os.Stat(filepath.Join(manifestDest, name)); err != nil {
			t.Errorf("expected entry %s extracted: %v", name, err)
		}
	}
}

func testBalPushAutoDiscovery(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	projectDir := t.TempDir()
	balaDir := filepath.Join(projectDir, projects.TargetDir, "bala")
	if err := os.MkdirAll(balaDir, 0o755); err != nil {
		t.Fatalf("mkdir target/bala: %v", err)
	}

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"acme\"\nname = \"widgets\"\nversion = \"1.2.3\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := filepath.Join(balaDir, "acme-widgets-any-1.2.3.bala")
	writePushBalaFile(t, balaPath, entries)

	stdout, stderr, err := executePushCLI(t, cli, projectDir, balaEnv, "--repository", "local")
	if err != nil {
		t.Fatalf("push failed: %v\nstderr: %s", err, stderr)
	}

	destDir := filepath.Join(balaEnv, "repositories", "local", "bala",
		"acme", "widgets", "1.2.3", "any")
	if !strings.Contains(stdout, destDir) {
		t.Errorf("expected stdout to mention destination %s, got: %s",
			destDir, stdout)
	}

	for name := range entries {
		if _, err := os.Stat(filepath.Join(destDir, name)); err != nil {
			t.Errorf("expected entry %s extracted: %v", name, err)
		}
	}
}

func testBalPushOverwrite(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	destDir := filepath.Join(balaEnv, "repositories", "local", "bala",
		"acme", "widgets", "0.1.0", "any")
	if err := os.MkdirAll(destDir, 0o755); err != nil {
		t.Fatalf("seed destination: %v", err)
	}
	junkPath := filepath.Join(destDir, "stale.txt")
	if err := os.WriteFile(junkPath, []byte("stale"), 0o644); err != nil {
		t.Fatalf("write stale file: %v", err)
	}

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"acme\"\nname = \"widgets\"\nversion = \"0.1.0\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "acme-widgets-any-0.1.0.bala", entries)

	if _, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local"); err != nil {
		t.Fatalf("push failed: %v\nstderr: %s", err, stderr)
	}

	if _, err := os.Stat(junkPath); !os.IsNotExist(err) {
		t.Errorf("expected stale file removed, stat err: %v", err)
	}
	for name := range entries {
		if _, err := os.Stat(filepath.Join(destDir, name)); err != nil {
			t.Errorf("expected entry %s extracted: %v", name, err)
		}
	}
}

func testBalPushMultipleBalas(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	projectDir := t.TempDir()
	balaDir := filepath.Join(projectDir, projects.TargetDir, "bala")
	if err := os.MkdirAll(balaDir, 0o755); err != nil {
		t.Fatalf("mkdir target/bala: %v", err)
	}
	for _, name := range []string{
		"acme-widgets-any-0.1.0.bala",
		"acme-widgets-any-0.2.0.bala",
	} {
		writePushBalaFile(t, filepath.Join(balaDir, name), map[string][]byte{
			"Bala.toml": []byte("[build]\nplatform = \"any\"\n"),
		})
	}

	_, stderr, err := executePushCLI(t, cli, projectDir, balaEnv, "--repository", "local")
	if err == nil {
		t.Fatal("expected ambiguity error for multiple bala files, got success")
	}
	if !strings.Contains(stderr, "multiple") {
		t.Errorf("expected 'multiple' in stderr, got: %s", stderr)
	}
}

func testBalPushNoBalaInTarget(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()
	projectDir := t.TempDir()

	_, stderr, err := executePushCLI(t, cli, projectDir, balaEnv, "--repository", "local")
	if err == nil {
		t.Fatal("expected error when no bala is present, got success")
	}
	if !strings.Contains(stderr, "no .bala") &&
		!strings.Contains(stderr, ".bala file found") {
		t.Errorf("expected 'no .bala' error, got stderr: %s", stderr)
	}
}

// target/bala exists but is empty, unlike testBalPushNoBalaInTarget where
// target/bala itself is missing.
func testBalPushEmptyTargetBalaDir(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()
	projectDir := t.TempDir()
	balaDir := filepath.Join(projectDir, projects.TargetDir, "bala")
	if err := os.MkdirAll(balaDir, 0o755); err != nil {
		t.Fatalf("mkdir target/bala: %v", err)
	}

	_, stderr, err := executePushCLI(t, cli, projectDir, balaEnv, "--repository", "local")
	if err == nil {
		t.Fatal("expected error when target/bala is empty, got success")
	}
	if !strings.Contains(stderr, "no .bala file found under") {
		t.Errorf("expected 'no .bala file found under' error, got stderr: %s", stderr)
	}
}

func testBalPushDirectoryAsBalaPath(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	dir := t.TempDir()
	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, dir, "--repository", "local")
	if err == nil {
		t.Fatal("expected directory-rejection error, got success")
	}
	if !strings.Contains(stderr, "push requires a bala file; got directory") {
		t.Errorf("expected directory-rejection error, got: %s", stderr)
	}
}

func testBalPushExplicitPathDoesNotExist(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	missing := filepath.Join(t.TempDir(), "does-not-exist.bala")
	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, missing, "--repository", "local")
	if err == nil {
		t.Fatal("expected error for a nonexistent explicit path, got success")
	}
	if !strings.Contains(stderr, "invalid bala path") {
		t.Errorf("expected 'invalid bala path' error, got: %s", stderr)
	}
}

func testBalPushAutoDiscoverySkipsDirectory(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	projectDir := t.TempDir()
	balaDir := filepath.Join(projectDir, projects.TargetDir, "bala")
	if err := os.MkdirAll(filepath.Join(balaDir, "staging"), 0o755); err != nil {
		t.Fatalf("mkdir target/bala/staging: %v", err)
	}
	writePushBalaFile(t, filepath.Join(balaDir, "acme-widgets-any-0.1.0.bala"),
		validPushBalaEntries())

	_, stderr, err := executePushCLI(t, cli, projectDir, balaEnv, "--repository", "local")
	if err != nil {
		t.Fatalf("expected push to succeed, got error: %v\nstderr: %s", err, stderr)
	}
	dest := filepath.Join(balaEnv, "repositories", "local", "bala",
		"acme", "widgets", "1.2.3", "any")
	if _, err := os.Stat(dest); err != nil {
		t.Fatalf("destination not created at %s: %v", dest, err)
	}
}

// bal pack never emits explicit directory entries, but a third-party tool
// might; guards the IsDir branch in extractZipEntry.
func testBalPushZipWithDirectoryEntry(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	tmp := t.TempDir()
	balaPath := filepath.Join(tmp, "mockorg-foo-any-1.0.0.bala")
	writePushBalaFileWithDirEntries(t, balaPath, []pushBalaEntry{
		{"Bala.toml", []byte("[build]\nplatform = \"any\"\n")},
		{"Ballerina.toml", []byte("[package]\norg = \"mockorg\"\nname = \"foo\"\nversion = \"1.0.0\"\n")},
		{"modules/", nil},
		{"modules/sub/lib.bal", []byte("public function libfn() {}\n")},
	})

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err != nil {
		t.Fatalf("expected push to succeed, got error: %v\nstderr: %s", err, stderr)
	}

	dest := filepath.Join(balaEnv, "repositories", "local", "bala",
		"mockorg", "foo", "1.0.0", "any")
	if info, err := os.Stat(filepath.Join(dest, "modules")); err != nil || !info.IsDir() {
		t.Errorf("expected modules/ directory at destination, stat err: %v", err)
	}
	if _, err := os.Stat(filepath.Join(dest, "modules", "sub", "lib.bal")); err != nil {
		t.Errorf("expected modules/sub/lib.bal at destination, stat err: %v", err)
	}
}

// Entries are written in a fixed order so the malicious one is encountered first.
func testBalPushZipSlip(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	tmp := t.TempDir()
	balaPath := filepath.Join(tmp, "evil-pkg-any-0.1.0.bala")
	writePushOrderedBalaFile(t, balaPath, []pushBalaEntry{
		{"../evil", []byte("pwned")},
		{"Bala.toml", []byte("[build]\nplatform = \"any\"\n")},
		{"Ballerina.toml", []byte("[package]\norg = \"evil\"\nname = \"pkg\"\nversion = \"0.1.0\"\n")},
	})

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected zip-slip rejection, got success")
	}
	if !strings.Contains(stderr, "zip-slip") &&
		!strings.Contains(stderr, "escapes destination") {
		t.Errorf("expected zip-slip error in stderr, got: %s", stderr)
	}

	destDir := filepath.Join(balaEnv, "repositories", "local", "bala",
		"evil", "pkg", "0.1.0", "any")
	escaped := filepath.Join(filepath.Dir(destDir), "evil")
	if _, err := os.Stat(escaped); !os.IsNotExist(err) {
		t.Errorf("expected zip-slip target absent, stat err: %v", err)
	}
}

// A literal backslash is a separate zip-slip guard from the "../" check
// testBalPushZipSlip exercises.
func testBalPushZipSlipBackslash(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	tmp := t.TempDir()
	balaPath := filepath.Join(tmp, "evil-pkg-any-0.1.0.bala")
	writePushOrderedBalaFile(t, balaPath, []pushBalaEntry{
		{`..\evil`, []byte("pwned")},
		{"Bala.toml", []byte("[build]\nplatform = \"any\"\n")},
		{"Ballerina.toml", []byte("[package]\norg = \"evil\"\nname = \"pkg\"\nversion = \"0.1.0\"\n")},
	})

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected zip-slip rejection, got success")
	}
	if !strings.Contains(stderr, "zip-slip") {
		t.Errorf("expected zip-slip error in stderr, got: %s", stderr)
	}

	// destParent (.../evil/pkg/0.1.0) is created before extraction starts;
	// only destDir itself (the "any" platform leaf) must stay absent.
	destDir := filepath.Join(balaEnv, "repositories", "local", "bala",
		"evil", "pkg", "0.1.0", "any")
	if _, err := os.Stat(destDir); !os.IsNotExist(err) {
		t.Errorf("expected destination %s absent, stat err: %v", destDir, err)
	}
}

func testBalPushDestinationParentIsFile(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	// destDir's parent (.../acme/widgets/1.2.3) collides with a regular file,
	// so os.MkdirAll can't create it.
	destParent := filepath.Join(balaEnv, "repositories", "local", "bala", "acme", "widgets", "1.2.3")
	if err := os.MkdirAll(filepath.Dir(destParent), 0o755); err != nil {
		t.Fatalf("mkdir %s: %v", filepath.Dir(destParent), err)
	}
	if err := os.WriteFile(destParent, []byte("blocking file"), 0o644); err != nil {
		t.Fatalf("write %s: %v", destParent, err)
	}

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"acme\"\nname = \"widgets\"\nversion = \"1.2.3\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "acme-widgets-any-1.2.3.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected error when destination parent collides with a file, got success")
	}
	if !strings.Contains(stderr, "create destination parent") {
		t.Errorf("expected 'create destination parent' error, got: %s", stderr)
	}
}

func testBalPushNotAZipArchive(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	dir := t.TempDir()
	balaPath := filepath.Join(dir, "mockorg-foo-any-1.0.0.bala")
	if err := os.WriteFile(balaPath, []byte("not a zip archive"), 0o644); err != nil {
		t.Fatalf("write %s: %v", balaPath, err)
	}

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected error for a non-zip bala file, got success")
	}
	if !strings.Contains(stderr, "open bala archive") {
		t.Errorf("expected 'open bala archive' error, got: %s", stderr)
	}
}

func testBalPushMissingBallerinaToml(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml": []byte("[build]\nplatform = \"any\"\n"),
		"main.bal":  []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected missing-manifest error, got success")
	}
	if !strings.Contains(stderr, "missing Ballerina.toml") {
		t.Errorf("expected missing-manifest error, got: %s", stderr)
	}

	// Identity must be read before any destination is created.
	repoRoot := filepath.Join(balaEnv, "repositories", "local", "bala")
	if entries, err := os.ReadDir(repoRoot); err == nil && len(entries) != 0 {
		t.Errorf("expected repo root untouched, found entries: %v", entries)
	}
}

func testBalPushMissingBalaToml(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Ballerina.toml": []byte("[package]\norg = \"mockorg\"\nname = \"foo\"\nversion = \"1.0.0\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected missing-Bala.toml error, got success")
	}
	if !strings.Contains(stderr, "missing Bala.toml") {
		t.Errorf("expected missing-Bala.toml error, got: %s", stderr)
	}

	repoRoot := filepath.Join(balaEnv, "repositories", "local", "bala")
	if entries, err := os.ReadDir(repoRoot); err == nil && len(entries) != 0 {
		t.Errorf("expected repo root untouched, found entries: %v", entries)
	}
}

func testBalPushMalformedBallerinaToml(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("this is = = not = valid toml ["),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected parse error, got success")
	}
	if !strings.Contains(stderr, "parse") && !strings.Contains(stderr, "Ballerina.toml") {
		t.Errorf("expected parse error referencing Ballerina.toml, got: %s", stderr)
	}
}

func testBalPushMissingOrgField(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\nname = \"foo\"\nversion = \"1.0.0\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected missing-field error, got success")
	}
	if !strings.Contains(stderr, "missing required field org") {
		t.Errorf("expected missing-org-field error, got: %s", stderr)
	}
}

func testBalPushMissingNameField(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"mockorg\"\nversion = \"1.0.0\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected missing-name-field error, got success")
	}
	if !strings.Contains(stderr, "missing required field name") {
		t.Errorf("expected missing-name-field error, got: %s", stderr)
	}
}

func testBalPushMissingVersionField(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"mockorg\"\nname = \"foo\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected missing-version-field error, got success")
	}
	if !strings.Contains(stderr, "missing required field version") {
		t.Errorf("expected missing-version-field error, got: %s", stderr)
	}
}

func testBalPushMalformedBalaToml(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		// Unterminated table header → parser fails.
		"Bala.toml":      []byte("[build\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"mockorg\"\nname = \"foo\"\nversion = \"1.0.0\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected parse error, got success")
	}
	if !strings.Contains(stderr, "parse") || !strings.Contains(stderr, "Bala.toml") {
		t.Errorf("expected parse error referencing Bala.toml, got: %s", stderr)
	}
}

func testBalPushMissingPlatformField(t *testing.T, cli *balCLI) {
	balaEnv := t.TempDir()

	entries := map[string][]byte{
		"Bala.toml":      []byte("[build]\nschema_version = \"4\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"mockorg\"\nname = \"foo\"\nversion = \"1.0.0\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
	balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
	if err == nil {
		t.Fatal("expected missing-platform-field error, got success")
	}
	if !strings.Contains(stderr, "missing required field platform") {
		t.Errorf("expected missing-platform-field error, got: %s", stderr)
	}
}

// Manifest fields flow straight into filepath.Join(...) for the destination
// and into os.RemoveAll before extraction even starts, so "." / ".." /
// embedded separators must be rejected rather than trusted.
func testBalPushMaliciousManifestFields(t *testing.T, cli *balCLI) {
	tests := []struct {
		name             string
		org, pkg, ver    string
		platform         string
		wantErrSubstring string
	}{
		{"org traversal", "../../../../tmp", "foo", "1.0.0", "any", `invalid org "../../../../tmp"`},
		{"name traversal", "mockorg", "..", "1.0.0", "any", `invalid name ".."`},
		{"version separator", "mockorg", "foo", "1.0/0", "any", `invalid version "1.0/0"`},
		{"platform separator", "mockorg", "foo", "1.0.0", "any/../evil", `invalid platform "any/../evil"`},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			balaEnv := t.TempDir()

			entries := map[string][]byte{
				"Bala.toml": []byte("[build]\nplatform = \"" + tt.platform + "\"\n"),
				"Ballerina.toml": []byte("[package]\norg = \"" + tt.org + "\"\nname = \"" +
					tt.pkg + "\"\nversion = \"" + tt.ver + "\"\n"),
				"main.bal": []byte("public function main() {}\n"),
			}
			balaPath := writePushBalaFixture(t, "mockorg-foo-any-1.0.0.bala", entries)

			_, stderr, err := executePushCLI(t, cli, t.TempDir(), balaEnv, balaPath, "--repository", "local")
			if err == nil {
				t.Fatal("expected rejection, got success")
			}
			if !strings.Contains(stderr, tt.wantErrSubstring) {
				t.Errorf("expected %q in stderr, got: %s", tt.wantErrSubstring, stderr)
			}

			repoRoot := filepath.Join(balaEnv, "repositories", "local", "bala")
			if entries, err := os.ReadDir(repoRoot); err == nil && len(entries) != 0 {
				t.Errorf("expected repo root untouched, found entries: %v", entries)
			}
		})
	}
}

func testBalPushMissingRepositoryFlag(t *testing.T, cli *balCLI) {
	balaPath := writePushBalaFixture(t, "acme-widgets-any-1.2.3.bala", validPushBalaEntries())

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), "", balaPath)
	if err == nil {
		t.Fatal("expected error when --repository is omitted, got success")
	}
	if !strings.Contains(stderr, `required flag(s) "repository" not set`) {
		t.Errorf("expected required-flag error, got stderr: %s", stderr)
	}
}

func testBalPushUnsupportedRepositoryValue(t *testing.T, cli *balCLI) {
	balaPath := writePushBalaFixture(t, "acme-widgets-any-1.2.3.bala", validPushBalaEntries())

	_, stderr, err := executePushCLI(t, cli, t.TempDir(), "", balaPath, "--repository", "central")
	if err == nil {
		t.Fatal("expected error for --repository=central, got success")
	}
	if !strings.Contains(stderr, `unsupported --repository value "central"`) {
		t.Errorf("expected unsupported-value error, got stderr: %s", stderr)
	}
}

func testBalPushHelp(t *testing.T, cli *balCLI) {
	stdout, stderr, err := executePushCLI(t, cli, t.TempDir(), "", "--help")
	if err != nil {
		t.Fatalf("--help returned error: %v\nstderr: %s", err, stderr)
	}
	if !strings.Contains(stdout, "Push a Ballerina archive") {
		t.Errorf("expected push help text, got: %s", stdout)
	}
	if !strings.Contains(stdout, "only 'local' is supported in this") {
		t.Errorf("expected current-scope note in help, got: %s", stdout)
	}
}

// runPushCLI runs `bal push <args...>` as a subprocess in dir, with BAL_ENV
// set to balaEnv (skipped if balaEnv is ""). Each push test gets its own
// balaEnv, unlike build/pack's shared cli.balEnv, since push writes
// into <BAL_ENV>/repositories/local/bala/...
func runPushCLI(t *testing.T, cli *balCLI, dir, balaEnv string, args ...string) (stdout, stderr string, exitCode int) {
	t.Helper()
	balBin, coverDir := cli.relBin, cli.coverDir
	env := os.Environ()
	if balaEnv != "" {
		env = append(env, "BAL_ENV="+balaEnv)
	}
	if coverDir != "" {
		commandCoverDir := t.TempDir()
		env = append(env, "GOCOVERDIR="+commandCoverDir)
		defer mergeCLICoverageDir(t, commandCoverDir, coverDir)
	}
	return runNativeCLICommandWithEnv(t, balBin, dir, append([]string{"push"}, args...), env)
}

func executePushCLI(t *testing.T, cli *balCLI, dir, balaEnv string, args ...string) (stdout, stderr string, err error) {
	t.Helper()
	stdout, stderr, exitCode := runPushCLI(t, cli, dir, balaEnv, args...)
	if exitCode != 0 {
		err = fmt.Errorf("push exited with code %d", exitCode)
	}
	return stdout, stderr, err
}

func validPushBalaEntries() map[string][]byte {
	return map[string][]byte{
		"Bala.toml":      []byte("[build]\nplatform = \"any\"\n"),
		"Ballerina.toml": []byte("[package]\norg = \"acme\"\nname = \"widgets\"\nversion = \"1.2.3\"\n"),
		"main.bal":       []byte("public function main() {}\n"),
	}
}

func writePushBalaFixture(t *testing.T, filename string, entries map[string][]byte) string {
	t.Helper()
	dir := t.TempDir()
	balaPath := filepath.Join(dir, filename)
	writePushBalaFile(t, balaPath, entries)
	return balaPath
}

// pushBalaEntry preserves order, unlike a map, for tests where entry order matters.
type pushBalaEntry struct {
	name    string
	content []byte
}

func writePushOrderedBalaFile(t *testing.T, balaPath string, entries []pushBalaEntry) {
	t.Helper()
	out, err := os.Create(balaPath)
	if err != nil {
		t.Fatalf("create %s: %v", balaPath, err)
	}
	zw := zip.NewWriter(out)
	for _, e := range entries {
		w, err := zw.Create(e.name)
		if err != nil {
			_ = zw.Close()
			_ = out.Close()
			t.Fatalf("create zip entry %s: %v", e.name, err)
		}
		if _, err := io.Copy(w, bytes.NewReader(e.content)); err != nil {
			_ = zw.Close()
			_ = out.Close()
			t.Fatalf("write zip entry %s: %v", e.name, err)
		}
	}
	if err := zw.Close(); err != nil {
		_ = out.Close()
		t.Fatalf("close zip writer: %v", err)
	}
	if err := out.Close(); err != nil {
		t.Fatalf("close %s: %v", balaPath, err)
	}
}

// Entries whose name ends with "/" are written as explicit directory entries.
func writePushBalaFileWithDirEntries(t *testing.T, balaPath string, entries []pushBalaEntry) {
	t.Helper()
	out, err := os.Create(balaPath)
	if err != nil {
		t.Fatalf("create %s: %v", balaPath, err)
	}
	zw := zip.NewWriter(out)
	for _, e := range entries {
		isDir := strings.HasSuffix(e.name, "/")
		h := &zip.FileHeader{Name: e.name, Method: zip.Deflate}
		if isDir {
			h.Method = zip.Store
			h.SetMode(0o755 | os.ModeDir)
		}
		w, err := zw.CreateHeader(h)
		if err != nil {
			_ = zw.Close()
			_ = out.Close()
			t.Fatalf("create zip entry %s: %v", e.name, err)
		}
		if !isDir {
			if _, err := io.Copy(w, bytes.NewReader(e.content)); err != nil {
				_ = zw.Close()
				_ = out.Close()
				t.Fatalf("write zip entry %s: %v", e.name, err)
			}
		}
	}
	if err := zw.Close(); err != nil {
		_ = out.Close()
		t.Fatalf("close zip writer: %v", err)
	}
	if err := out.Close(); err != nil {
		t.Fatalf("close %s: %v", balaPath, err)
	}
}

func writePushBalaFile(t *testing.T, balaPath string, entries map[string][]byte) {
	t.Helper()
	out, err := os.Create(balaPath)
	if err != nil {
		t.Fatalf("create %s: %v", balaPath, err)
	}
	zw := zip.NewWriter(out)
	for name, content := range entries {
		w, err := zw.Create(name)
		if err != nil {
			_ = zw.Close()
			_ = out.Close()
			t.Fatalf("create zip entry %s: %v", name, err)
		}
		if _, err := io.Copy(w, bytes.NewReader(content)); err != nil {
			_ = zw.Close()
			_ = out.Close()
			t.Fatalf("write zip entry %s: %v", name, err)
		}
	}
	if err := zw.Close(); err != nil {
		_ = out.Close()
		t.Fatalf("close zip writer: %v", err)
	}
	if err := out.Close(); err != nil {
		t.Fatalf("close %s: %v", balaPath, err)
	}
}

// testBalBuildLoadWarning covers a plain, non-workspace package with a
// repository = "local" dependency that's missing locally and falls back to
// central with a warning — the same mechanism testBalBuildWorkspace checks
// per-member, but here at the top-level result.Diagnostics() check in
// runBuild (before any workspace/member branching), which a workspace
// build never exercises since it always takes the member-loop path.
func testBalBuildLoadWarning(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "local-repo-miss-warning", "project")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "build")

	tempHome := t.TempDir()
	centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
	copyDir(t, filepath.Join(repoRoot, "projects", "testdata", "repo", "bala"), centralCache)

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + tempHome}, "build", projectDir)
	if exitCode != 0 {
		t.Fatalf("bal build failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}
	const wantWarning = "dependency mockorg/leafpkg:1.0.0 cannot be found in the 'local' repository. falling back to default repositories"
	if !strings.Contains(stderr, wantWarning) {
		t.Errorf("expected the local-repo-miss warning, got stderr:\n%s", stderr)
	}

	idx := strings.Index(stdout, "Created ")
	if idx == -1 {
		t.Fatalf("expected a 'Created' line, got stdout:\n%s", stdout)
	}
	rest := stdout[idx+len("Created "):]
	line, _, _ := strings.Cut(rest, "\n")
	binPath := strings.TrimSpace(line)

	runOut, runErr, runExit := runCLICommand(t, binPath, repoRoot, coverDir)
	runOut = test_util.NormalizeNewlines(runOut)
	runErr = test_util.NormalizeNewlines(runErr)
	expectedOut, expectedErr, expectedExit, err := test_util.LoadTxtarStdoutStderrExitcode(filepath.Join(outputsRoot, "local-repo-miss-warning.txtar"))
	if err != nil {
		t.Fatalf("failed to parse golden txtar: %v", err)
	}
	if runOut != expectedOut {
		t.Fatalf("unexpected stdout from built binary\n%s", test_util.FormatExpectedGot(expectedOut, runOut))
	}
	if runErr != expectedErr {
		t.Fatalf("unexpected stderr from built binary\n%s", test_util.FormatExpectedGot(expectedErr, runErr))
	}
	if strconv.Itoa(runExit) != expectedExit {
		t.Fatalf("unexpected exit code from built binary\n%s", test_util.FormatExpectedGot(expectedExit, strconv.Itoa(runExit)))
	}
}

// testBalBuildWorkspacePartialFailure covers a workspace where one member
// fails to compile: bal build must stop there, not attempt later members,
// while still exiting non-zero.
func testBalBuildWorkspacePartialFailure(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	workspaceDir := filepath.Join("corpus", "cli", "testdata", "build", "workspace-partial-failure", "project")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", workspaceDir)
	if exitCode == 0 {
		t.Fatalf("expected a non-zero exit code when one workspace member fails to compile, got 0\nstdout:\n%s\nstderr:\n%s", stdout, stderr)
	}
	if !strings.Contains(stderr, "compilation contains errors") {
		t.Errorf("expected pkga's compile failure to be reported, got stderr:\n%s", stderr)
	}
	if strings.Contains(stdout, "Created ") {
		t.Fatalf("expected no member to be built once pkga fails (bal build should stop, not continue to pkgb); stdout:\n%s", stdout)
	}
}

// testBalBuildWorkspaceMemberManifestError covers a workspace where one
// member's manifest fails to load (as opposed to
// testBalBuildWorkspacePartialFailure's compile error): the workspace-wide
// load itself already surfaces the member's error in result.Diagnostics()
// before runBuild ever reaches the per-member build loop, so the whole
// build must abort with none of the members — not even a healthy sibling —
// ever attempted.
func testBalBuildWorkspaceMemberManifestError(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	workspaceDir := filepath.Join("corpus", "cli", "testdata", "build", "workspace-member-manifest-error", "project")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", workspaceDir)
	if exitCode == 0 {
		t.Fatalf("expected a non-zero exit code when a workspace member's manifest fails to load, got 0\nstdout:\n%s\nstderr:\n%s", stdout, stderr)
	}
	if !strings.Contains(stderr, "invalid version") {
		t.Errorf("expected pkga's manifest error to be reported, got stderr:\n%s", stderr)
	}
	if !strings.Contains(stderr, "project loading contains errors") {
		t.Errorf("expected the load-phase error message, got stderr:\n%s", stderr)
	}
	if strings.Contains(stdout, "Created ") {
		t.Fatalf("expected no member to be built when a sibling's manifest fails to load; stdout:\n%s", stdout)
	}
}

// testBalBuildCustomOutputPath covers the -o flag, including creating
// parent directories for a path that doesn't exist yet — common in
// CI/deployment workflows targeting a specific output location rather than
// the default target/bin/<package-name>.
func testBalBuildCustomOutputPath(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")

	outPath := filepath.Join(t.TempDir(), "nested", "dir", "custom-name")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outPath)
	if exitCode != 0 {
		t.Fatalf("bal build -o failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}
	if !strings.Contains(stdout, "Created "+outPath) {
		t.Fatalf("expected bal build stdout to report the custom output path %q, got:\n%s", outPath, stdout)
	}
	if _, err := os.Stat(outPath); err != nil {
		t.Fatalf("expected built binary at custom output path %s: %v", outPath, err)
	}
}

// testBalBuildEmitBIR covers --emit-bir the way a Go program embedding
// Ballerina uses it: the emitted file decodes with codec.UnmarshalProgram,
// runs on the runtime API with a Go implementation of an external function,
// and no executable is built.
func testBalBuildEmitBIR(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := t.TempDir()
	copyDir(t, filepath.Join(repoRoot, "corpus", "cli", "testdata", "build", "emit-bir", "project"), projectDir)

	outPath := filepath.Join(t.TempDir(), "nested", "program.bir")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "--emit-bir", outPath)
	if exitCode != 0 {
		t.Fatalf("bal build --emit-bir failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}
	if !strings.Contains(stdout, "Created "+outPath) {
		t.Fatalf("expected bal build stdout to report %q, got:\n%s", outPath, stdout)
	}
	if _, err := os.Stat(filepath.Join(projectDir, "target", "bin")); !os.IsNotExist(err) {
		t.Fatalf("expected no target/bin directory with --emit-bir, got stat error %v", err)
	}

	data, err := os.ReadFile(outPath)
	if err != nil {
		t.Fatalf("reading emitted BIR: %v", err)
	}
	pkgs, tyEnv, err := bircodec.UnmarshalProgram(data)
	if err != nil {
		t.Fatalf("UnmarshalProgram: %v", err)
	}

	pal := testharness.NewTestPal()
	defer pal.Close()
	rt := balruntime.NewRuntime(pal.Platform(), tyEnv)
	balruntime.RegisterExternFunction(rt, "testorg", "emitbir", "scale",
		func(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
			return args[0].(int64) * 10, nil
		})
	for _, pkg := range pkgs {
		if err := rt.Init(*pkg); err != nil {
			t.Fatalf("Init %s: %v", pkg.PackageID.PkgName.Value(), err)
		}
	}
	rt.Listen()
	fn, ok := balruntime.LookupFunction(rt, "testorg", "emitbir", "calculate")
	if !ok {
		t.Fatal("calculate not found in the emitted program")
	}
	got, err := balruntime.InvokeFunction(rt, fn, []values.BalValue{int64(3), int64(4)})
	if err != nil {
		t.Fatalf("InvokeFunction: %v", err)
	}
	if got != int64(70) {
		t.Fatalf("calculate(3, 4) = %v, want 70", got)
	}
}

// testBalBuildOutputPathBlocked covers a regular file sitting where -o
// needs to create a parent directory: executable.Pack must fail, and
// buildOneProject must surface that as a clear "write executable" error
// rather than a bare/unwrapped one.
func testBalBuildOutputPathBlocked(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")

	blockingFile := filepath.Join(t.TempDir(), "blocker")
	if err := os.WriteFile(blockingFile, []byte("not a directory"), 0o644); err != nil {
		t.Fatalf("writing blocking file: %v", err)
	}
	outPath := filepath.Join(blockingFile, "bin", "program")

	_, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outPath)
	if exitCode == 0 {
		t.Fatal("expected a non-zero exit code when the output path is blocked, got 0")
	}
	if !strings.Contains(stderr, "write executable") {
		t.Errorf("expected a 'write executable' error, got stderr:\n%s", stderr)
	}
}

// testBalBuildOutputDirNotWritable covers an existing output directory
// that isn't writable — creating the packer's temp file must fail
// cleanly rather than partially writing over a previous executable.
func testBalBuildOutputDirNotWritable(t *testing.T, cli *balCLI) {
	if runtime.GOOS == "windows" {
		t.Skip("POSIX permission bits don't apply on windows")
	}
	if os.Geteuid() == 0 {
		t.Skip("root ignores POSIX permission bits, so the directory wouldn't actually be unwritable")
	}
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")

	outDir := t.TempDir()
	if err := os.Chmod(outDir, 0o500); err != nil {
		t.Fatalf("chmod outDir: %v", err)
	}
	defer func() { _ = os.Chmod(outDir, 0o700) }() // let t.TempDir() clean up
	outPath := filepath.Join(outDir, "program")

	_, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outPath)
	if exitCode == 0 {
		t.Fatal("expected a non-zero exit code when the output directory isn't writable")
	}
	if !strings.Contains(stderr, "write executable") {
		t.Errorf("expected a 'write executable' error, got stderr:\n%s", stderr)
	}
}

// testBalBuildNoHomeNoBalEnv covers getBallerinaEnvPath's fallback when
// BAL_ENV is unset: it resolves the user's home directory itself, which
// fails if neither is available — e.g. a minimal container environment.
// Uses runNativeCLICommandWithEnv (a full, explicit env rather than
// extraEnv appended on top of the inherited one) since this needs to
// remove variables, not just add one; a copied project dir keeps the
// build output out of the checked-in fixture.
func testBalBuildNoHomeNoBalEnv(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	srcProject := filepath.Join(repoRoot, "corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	projectDir := t.TempDir()
	copyDir(t, srcProject, projectDir)

	env := envWithoutVars(os.Environ(), "BAL_ENV", "HOME", "USERPROFILE", "HOMEDRIVE", "HOMEPATH")
	if coverDir != "" {
		env = append(env, "GOCOVERDIR="+coverDir)
	}

	_, stderr, exitCode := runNativeCLICommandWithEnv(t, balBin, repoRoot, []string{"build", projectDir}, env)
	if exitCode == 0 {
		t.Fatal("expected a non-zero exit code with neither BAL_ENV nor a resolvable home directory, got 0")
	}
	if !strings.Contains(stderr, "resolve ballerina env path") {
		t.Errorf("expected a 'resolve ballerina env path' error, got stderr:\n%s", stderr)
	}
}

// testBalBuildRuntimeStubPathOverride covers the RuntimeStubPath link-time
// override (set via -ldflags -X main.RuntimeStubPath=..., not a bal build
// flag): when it points at an existing file, that file is used as the
// runner stub as-is, skipping the default <dist>/rt/<os>-<arch> lookup
// entirely; when it's missing, bal build must fail with a clear error
// naming the override path.
func testBalBuildRuntimeStubPathOverride(t *testing.T, cli *balCLI) {
	repoRoot, coverDir := cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")

	t.Run("valid override is used as the stub", func(t *testing.T) {
		t.Parallel()
		// An arbitrary byte blob no longer works as a "stub" now that
		// every platform's packer requires a genuine format header to
		// splice a section into (raw-append never cared). Instead, prove
		// precedence unambiguously: the override is a real, structurally
		// valid stub for a DIFFERENT architecture than the host — if
		// ResolveStub's default <dist>/rt/<os>-<arch> lookup were used
		// instead of the override, packing would either fail (arch
		// mismatch with the default's own resolution) or, if it
		// succeeded, the output would carry the HOST's arch, not the
		// override's — so inspecting the produced binary's actual
		// architecture cleanly distinguishes the two cases.
		overrideArch := "amd64"
		if runtime.GOARCH == "amd64" {
			overrideArch = "arm64"
		}
		overridePath := buildCrossBalrtStub(t, repoRoot, t.TempDir(), runtime.GOOS, overrideArch)
		balBin := buildBalBinaryWithRuntimeStubOverride(t, repoRoot, coverDir, overridePath)

		stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
			[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir)
		if exitCode != 0 {
			t.Fatalf("bal build with a valid override failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
		}
		idx := strings.Index(stdout, "Created ")
		if idx == -1 {
			t.Fatalf("expected a 'Created' line, got stdout:\n%s", stdout)
		}
		rest := stdout[idx+len("Created "):]
		line, _, _ := strings.Cut(rest, "\n")
		binPath := strings.TrimSpace(line)

		gotArch, err := binaryArch(binPath)
		if err != nil {
			t.Fatalf("reading produced binary's architecture: %v", err)
		}
		if gotArch != overrideArch {
			t.Errorf("produced binary has arch %q, want %q (the override's) — ResolveStub must have used RuntimeStubPath rather than the default rt/ lookup", gotArch, overrideArch)
		}
	})

	t.Run("missing override reports a clear error", func(t *testing.T) {
		t.Parallel()
		overridePath := filepath.Join(t.TempDir(), "does-not-exist")
		balBin := buildBalBinaryWithRuntimeStubOverride(t, repoRoot, coverDir, overridePath)

		_, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
			[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir)
		if exitCode == 0 {
			t.Fatal("expected a non-zero exit code for a missing override stub")
		}
		wantMsg := "ballerina runtime binary not found at " + overridePath
		if !strings.Contains(stderr, wantMsg) {
			t.Errorf("expected stderr to contain %q, got:\n%s", wantMsg, stderr)
		}
	})

	t.Run("rejected when cross-compiling", func(t *testing.T) {
		t.Parallel()
		overridePath := filepath.Join(t.TempDir(), "custom-stub")
		if err := os.WriteFile(overridePath, []byte("custom-stub-bytes"), 0o755); err != nil {
			t.Fatalf("writing override stub: %v", err)
		}
		balBin := buildBalBinaryWithRuntimeStubOverride(t, repoRoot, coverDir, overridePath)

		nonHostTarget := "linux"
		if runtime.GOOS == "linux" {
			nonHostTarget = "darwin"
		}
		_, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
			[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
			"--target-os", nonHostTarget, "--target-arch", "amd64")
		if exitCode == 0 {
			t.Fatal("expected a non-zero exit code when overriding the stub while cross-compiling")
		}
		if !strings.Contains(stderr, "runtime stub override cannot be used when cross-compiling") {
			t.Errorf("expected a clear cross-compile rejection, got stderr:\n%s", stderr)
		}
	})
}

// testBalBuildAtomicWriteOnPackFailure covers splice.Embed's atomic-write
// guarantee: a failed rebuild (RuntimeStubPath pointing at a directory)
// must leave the previous output untouched, with no leftover temp file.
func testBalBuildAtomicWriteOnPackFailure(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	outBin := filepath.Join(t.TempDir(), hostExeSuffix("myprogram"))

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outBin)
	if exitCode != 0 {
		t.Fatalf("first build failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}
	before, err := os.ReadFile(outBin)
	if err != nil {
		t.Fatalf("reading first build output: %v", err)
	}

	badBalBin := buildBalBinaryWithRuntimeStubOverride(t, repoRoot, coverDir, t.TempDir()) // a directory, not a file
	_, _, exitCode = runCLICommandWithEnv(t, badBalBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outBin)
	if exitCode == 0 {
		t.Fatal("expected the rebuild to fail when the stub is a directory")
	}

	after, err := os.ReadFile(outBin)
	if err != nil {
		t.Fatalf("reading output after failed rebuild: %v", err)
	}
	if !bytes.Equal(before, after) {
		t.Fatal("expected the output to be untouched after a failed rebuild, but its contents changed")
	}
	entries, err := os.ReadDir(filepath.Dir(outBin))
	if err != nil {
		t.Fatalf("reading output dir: %v", err)
	}
	for _, e := range entries {
		if e.Name() != filepath.Base(outBin) {
			t.Errorf("expected no leftover temp file, found %q", e.Name())
		}
	}
}

// testBalBuildRebuildPreservesExecutableBit covers a regression risk
// shared by every platform's packer: O_TRUNC reuses the inode, so
// rebuilding into the same path could silently lose the executable bit.
func testBalBuildRebuildPreservesExecutableBit(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	outBin := filepath.Join(t.TempDir(), hostExeSuffix("myprogram"))

	for i := range 2 {
		if i == 1 {
			if err := os.Chmod(outBin, 0o644); err != nil { // simulate a stale non-executable file at that inode
				t.Fatalf("chmod: %v", err)
			}
		}
		_, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
			[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outBin)
		if exitCode != 0 {
			t.Fatalf("build #%d failed: exit=%d\nstderr:\n%s", i+1, exitCode, stderr)
		}
	}

	info, err := os.Stat(outBin)
	if err != nil {
		t.Fatalf("stat after rebuild: %v", err)
	}
	if runtime.GOOS != "windows" && info.Mode()&0o111 == 0 {
		t.Fatalf("expected output to still be executable after rebuild, got mode %v", info.Mode())
	}
}

// Mirror splice's section name constants — duplicated since cli/internal
// is unreachable from corpus. Keeps these tests black-box.
const (
	linuxPayloadSectionName   = ".balexe.payload"
	windowsPayloadSectionName = ".balexe"
	darwinPayloadSegmentName  = "__BALEXE"
	darwinPayloadSectionName  = "__payload"
)

// corruptPackedPayload corrupts a packed executable's payload so it's
// still recognized as "claims to be a compiled program" but fails to
// load — exercising the err != nil branch, distinct from a plain
// (non-packed) file's not-a-compiled-program branch.
func corruptPackedPayload(t *testing.T, path string) {
	t.Helper()
	switch runtime.GOOS {
	case "linux":
		corruptLinuxPayloadSection(t, path)
	case "windows":
		corruptWindowsPayloadSection(t, path)
	case "darwin":
		corruptDarwinPayloadSection(t, path)
	default:
		t.Fatalf("corruptPackedPayload: unsupported GOOS %q", runtime.GOOS)
	}
}

// corruptLinuxPayloadSection corrupts the leading package-count header of
// a linux-target build's embedded ELF payload section, so unmarshalPayload
// fails deterministically with "invalid package count".
func corruptLinuxPayloadSection(t *testing.T, path string) {
	t.Helper()
	f, err := elf.Open(path)
	if err != nil {
		t.Fatalf("opening %s as ELF: %v", path, err)
	}
	sec := f.Section(linuxPayloadSectionName)
	if sec == nil {
		_ = f.Close()
		t.Fatalf("%s has no %q section to corrupt", path, linuxPayloadSectionName)
	}
	off, size := sec.Offset, sec.Size
	_ = f.Close()
	if size < 4 {
		t.Fatalf("%s's payload section is too small to corrupt meaningfully", path)
	}

	data, err := os.ReadFile(path)
	if err != nil {
		t.Fatalf("reading %s: %v", path, err)
	}
	for i := range 4 {
		data[off+uint64(i)] = 0xFF
	}
	if err := os.WriteFile(path, data, 0o755); err != nil {
		t.Fatalf("writing corrupted %s: %v", path, err)
	}
}

// corruptWindowsPayloadSection is corruptLinuxPayloadSection's PE
// counterpart: the section's raw file offset (sec.Offset) is exactly
// where the true payload starts (VirtualSize-bounded, file-alignment
// padding follows it), so corrupting the leading 4 bytes there hits the
// same package-count header.
func corruptWindowsPayloadSection(t *testing.T, path string) {
	t.Helper()
	f, err := pe.Open(path)
	if err != nil {
		t.Fatalf("opening %s as PE: %v", path, err)
	}
	sec := f.Section(windowsPayloadSectionName)
	if sec == nil {
		_ = f.Close()
		t.Fatalf("%s has no %q section to corrupt", path, windowsPayloadSectionName)
	}
	off, virtualSize := sec.Offset, sec.VirtualSize
	_ = f.Close()
	if virtualSize < 4 {
		t.Fatalf("%s's payload section is too small to corrupt meaningfully", path)
	}

	data, err := os.ReadFile(path)
	if err != nil {
		t.Fatalf("reading %s: %v", path, err)
	}
	for i := range 4 {
		data[uint64(off)+uint64(i)] = 0xFF
	}
	if err := os.WriteFile(path, data, 0o755); err != nil {
		t.Fatalf("writing corrupted %s: %v", path, err)
	}
}

// corruptDarwinPayloadSection is corruptLinuxPayloadSection's Mach-O
// counterpart: corrupts the leading 4 bytes of the __BALEXE,__payload
// section's real content.
func corruptDarwinPayloadSection(t *testing.T, path string) {
	t.Helper()
	f, err := macho.Open(path)
	if err != nil {
		t.Fatalf("opening %s as Mach-O: %v", path, err)
	}
	var off, size uint64
	found := false
	for _, s := range f.Sections {
		if s.Name == darwinPayloadSectionName && s.Seg == darwinPayloadSegmentName {
			off, size = uint64(s.Offset), s.Size
			found = true
			break
		}
	}
	_ = f.Close()
	if !found {
		t.Fatalf("%s has no %s,%s section to corrupt", path, darwinPayloadSegmentName, darwinPayloadSectionName)
	}
	if size < 4 {
		t.Fatalf("%s's payload section is too small to corrupt meaningfully", path)
	}

	data, err := os.ReadFile(path)
	if err != nil {
		t.Fatalf("reading %s: %v", path, err)
	}
	for i := range 4 {
		data[off+uint64(i)] = 0xFF
	}
	if err := os.WriteFile(path, data, 0o755); err != nil {
		t.Fatalf("writing corrupted %s: %v", path, err)
	}
}

// expectedCorruptionErrorSubstring is corruptPackedPayload's counterpart
// error-message assertion: every platform's section reader reports
// whatever unmarshalPayload's own framing check found wrong with the
// section's bytes.
func expectedCorruptionErrorSubstring() string {
	return "corrupt embedded program"
}

// buildBalAsStubOutput builds a "packer" bal binary using the real bal
// binary itself as its own runner stub (via the RuntimeStubPath link-time
// override), then bal builds projectDir with it, returning the path to the
// resulting executable — bal's own machine code with a BIR payload appended.
// Running that output directly exercises bal.go's own main(), not balrt's.
func buildBalAsStubOutput(t *testing.T, cli *balCLI, projectDir string) string {
	t.Helper()
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	packerBal := buildBalBinaryWithRuntimeStubOverride(t, repoRoot, coverDir, balBin)
	stdout, stderr, exitCode := runCLICommandWithEnv(t, packerBal, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir)
	if exitCode != 0 {
		t.Fatalf("bal build with bal itself as the stub failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}
	idx := strings.Index(stdout, "Created ")
	if idx == -1 {
		t.Fatalf("expected a 'Created' line, got stdout:\n%s", stdout)
	}
	rest := stdout[idx+len("Created "):]
	line, _, _ := strings.Cut(rest, "\n")
	return strings.TrimSpace(line)
}

// testBalrtRejectsPlainExecution covers balrt's main() run against a plain,
// non-packed binary. balrt has no purpose other than running a bal
// build/pack output, so this is its expected failure mode, not merely a
// theoretical error path — a plain balrt build (no BIR ever embedded) must
// already reproduce it.
func testBalrtRejectsPlainExecution(t *testing.T, cli *balCLI) {
	repoRoot, coverDir := cli.repoRoot, cli.coverDir

	balrtName := "balrt"
	if runtime.GOOS == "windows" {
		balrtName += ".exe"
	}
	balrtBin := filepath.Join(t.TempDir(), balrtName)
	if err := buildBalrtBinaryTo(repoRoot, coverDir, balrtBin); err != nil {
		t.Fatalf("building balrt binary: %v", err)
	}

	_, stderr, exitCode := runCLICommand(t, balrtBin, repoRoot, coverDir)
	if exitCode == 0 {
		t.Fatal("expected balrt to fail when run without an embedded program")
	}
	wantMsg := "balrt only runs compiled Ballerina executables produced by bal build"
	if !strings.Contains(stderr, wantMsg) {
		t.Errorf("expected stderr to contain %q, got:\n%s", wantMsg, stderr)
	}
}

// testBalBuildCorruptedOutputReportsError covers running a bal build output
// (the common case: balrt as the runner stub) whose embedded payload has
// been corrupted after the fact — the file still declares itself a
// compiled program (magic trailer or payload section, depending on
// platform), but the payload itself is bad, so balrt's own main() must
// report a clear error rather than crash or silently do nothing.
func testBalBuildCorruptedOutputReportsError(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	outBin := filepath.Join(t.TempDir(), hostExeSuffix("myprogram"))

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outBin)
	if exitCode != 0 {
		t.Fatalf("bal build failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	corruptPackedPayload(t, outBin)

	_, runErr, runExit := runCLICommand(t, outBin, repoRoot, coverDir)
	if runExit == 0 {
		t.Fatal("expected a corrupted build output to fail rather than run")
	}
	wantSubstr := expectedCorruptionErrorSubstring()
	if !strings.Contains(runErr, "ballerina:") || !strings.Contains(runErr, wantSubstr) {
		t.Errorf("expected a clear 'ballerina: ...%s...' error, got:\n%s", wantSubstr, runErr)
	}
}

// testBalBinaryAsRuntimeStub covers bal's own main() detecting and running
// an embedded program. RuntimeStubPath lets bal build use the full bal
// binary as its own runner stub; running the produced executable directly
// must execute the embedded program instead of behaving as the bal CLI.
func testBalBinaryAsRuntimeStub(t *testing.T, cli *balCLI) {
	repoRoot, coverDir := cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	outputsRoot := filepath.Join(repoRoot, "corpus", "cli", "output", "build")

	producedBin := buildBalAsStubOutput(t, cli, projectDir)

	runOut, runErr, runExit := runCLICommand(t, producedBin, repoRoot, coverDir)
	runOut = test_util.NormalizeNewlines(runOut)
	runErr = test_util.NormalizeNewlines(runErr)
	expectedOut, expectedErr, expectedExit, err := test_util.LoadTxtarStdoutStderrExitcode(filepath.Join(outputsRoot, "pure-ballerina.txtar"))
	if err != nil {
		t.Fatalf("failed to parse golden txtar: %v", err)
	}
	if runOut != expectedOut {
		t.Fatalf("unexpected stdout running bal-as-stub output %s\n%s", producedBin, test_util.FormatExpectedGot(expectedOut, runOut))
	}
	if runErr != expectedErr {
		t.Fatalf("unexpected stderr running bal-as-stub output %s\n%s", producedBin, test_util.FormatExpectedGot(expectedErr, runErr))
	}
	if strconv.Itoa(runExit) != expectedExit {
		t.Fatalf("unexpected exit code running bal-as-stub output %s\n%s", producedBin, test_util.FormatExpectedGot(expectedExit, strconv.Itoa(runExit)))
	}
}

// testBalBinaryAsRuntimeStub_CorruptedOutputReportsError is
// testBalBuildCorruptedOutputReportsError's counterpart for bal.go's own
// main(): the produced executable here is bal's own machine code (not
// balrt's), so corrupting its embedded payload exercises bal.go's
// err != nil branch specifically.
func testBalBinaryAsRuntimeStub_CorruptedOutputReportsError(t *testing.T, cli *balCLI) {
	repoRoot, coverDir := cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")

	producedBin := buildBalAsStubOutput(t, cli, projectDir)
	corruptPackedPayload(t, producedBin)

	_, runErr, runExit := runCLICommand(t, producedBin, repoRoot, coverDir)
	if runExit == 0 {
		t.Fatal("expected a corrupted bal-as-stub output to fail rather than run")
	}
	wantSubstr := expectedCorruptionErrorSubstring()
	if !strings.Contains(runErr, "ballerina:") || !strings.Contains(runErr, wantSubstr) {
		t.Errorf("expected a clear 'ballerina: ...%s...' error, got:\n%s", wantSubstr, runErr)
	}
}

// testBalBuildFlatRuntimeStubDefault covers ResolveStub's flat-sibling
// fallback: a bal binary built alongside a plain "balrt" (no rt/<os>-<arch>
// subtree, no RuntimeStubPath override) must still find and use it as the
// runner stub — the layout a local dev build produces with no extra flags.
func testBalBuildFlatRuntimeStubDefault(t *testing.T, cli *balCLI) {
	repoRoot, coverDir := cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")

	dir := t.TempDir()
	balBin := filepath.Join(dir, cliIntegrationBalExecutableName(false))
	if err := buildBalBinaryTo(repoRoot, coverDir, balBin, false); err != nil {
		t.Fatalf("building bal binary: %v", err)
	}
	balrtName := "balrt"
	if runtime.GOOS == "windows" {
		balrtName += ".exe"
	}
	if err := buildBalrtBinaryTo(repoRoot, coverDir, filepath.Join(dir, balrtName)); err != nil {
		t.Fatalf("building balrt binary: %v", err)
	}

	_, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir)
	if exitCode != 0 {
		t.Fatalf("bal build with a flat sibling balrt (no rt/ layout, no override) failed: exit=%d\nstderr:\n%s", exitCode, stderr)
	}
}

// buildCrossBalrtStub cross-builds a balrt stub for goos/goarch (not
// necessarily the host's own) into rtDir/<goos>-<goarch>/balrt[.exe] — used
// to provision a second platform's stub in the shared test rt/ directory,
// alongside the host's own (already built by newBalCLI),
// so a cross-compile test can verify bal build picks the correct one. No
// -cover: this binary is never executed (a different-arch binary can't run
// on the host) — only its packed output's header is inspected.
func buildCrossBalrtStub(t *testing.T, repoRoot, rtDir, goos, goarch string) string {
	t.Helper()
	name := "balrt"
	if goos == "windows" {
		name += ".exe"
	}
	outputPath := filepath.Join(rtDir, goos+"-"+goarch, name)
	if goos == runtime.GOOS && goarch == runtime.GOARCH {
		// newBalCLI already built this exact path as
		// the shared, coverage-instrumented host stub — rebuilding here
		// (without -cover) would silently clobber it and lose coverage.
		return outputPath
	}
	if err := os.MkdirAll(filepath.Dir(outputPath), 0o755); err != nil {
		t.Fatalf("creating rt dir for %s/%s: %v", goos, goarch, err)
	}

	base := os.Environ()
	env := make([]string, 0, len(base)+3)
	for _, e := range base {
		if strings.HasPrefix(e, "GOOS=") || strings.HasPrefix(e, "GOARCH=") || strings.HasPrefix(e, "CGO_ENABLED=") {
			continue
		}
		env = append(env, e)
	}
	env = append(env, "GOOS="+goos, "GOARCH="+goarch, "CGO_ENABLED=0")

	cmd := exec.Command("go", "build", "-o", outputPath, "./cli/internal/balrt")
	cmd.Dir = repoRoot
	cmd.Env = env
	if out, err := cmd.CombinedOutput(); err != nil {
		t.Fatalf("cross-building balrt for %s/%s: %v\n%s", goos, goarch, err, out)
	}
	return outputPath
}

// testBalBuildCrossCompile covers `bal build --target-os/--target-arch` for
// a package with no native Go dependencies — the executable.ResolveStub
// path. The shared test bal binary only has its own host platform's balrt
// provisioned by default, so this provisions a second platform's stub
// itself and verifies bal build picks the correct one — not the host's
// own — by inspecting the produced binary's actual format (Pack copies the
// stub's bytes verbatim, so the packed output's header is exactly the
// stub's). Targets windows/amd64 specifically (unless the host itself is
// windows/amd64) so the target-platform-follows-.exe-suffix behavior is
// exercised deterministically, not left to chance.
func testBalBuildCrossCompile(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	targetOS, targetArch := "windows", "amd64"
	if runtime.GOOS == "windows" && runtime.GOARCH == "amd64" {
		targetOS, targetArch = "linux", "amd64"
	}
	buildCrossBalrtStub(t, repoRoot, filepath.Join(filepath.Dir(balBin), "rt"), targetOS, targetArch)

	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
		"--target-os", targetOS, "--target-arch", targetArch)
	if exitCode != 0 {
		t.Fatalf("cross-compiled bal build failed (exit %d)\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}

	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])
	if targetOS == "windows" && !strings.HasSuffix(binPath, ".exe") {
		t.Fatalf("expected a .exe suffix for a windows cross-compile target, got %q", binPath)
	}

	gotFormat, err := binaryFormat(binPath)
	if err != nil {
		t.Fatalf("reading binary format of %s: %v", binPath, err)
	}
	if wantFormat := expectedBinaryFormat(targetOS); gotFormat != wantFormat {
		t.Fatalf("cross-compiled binary %s has format %q, want %q for target OS %q — the wrong platform's stub was likely used",
			binPath, gotFormat, wantFormat, targetOS)
	}
}

// testBalBuildLinuxTargetPayloadRoundTrips covers bal build
// --target-os=linux end to end: the output must be a real ELF64 binary
// with the payload in a genuine section (splice.EmbedELF), never raw
// trailing bytes. Runs on any host — inspects structure, doesn't execute.
func testBalBuildLinuxTargetPayloadRoundTrips(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	buildCrossBalrtStub(t, repoRoot, filepath.Join(filepath.Dir(balBin), "rt"), "linux", "amd64")

	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
		"--target-os", "linux", "--target-arch", "amd64")
	if exitCode != 0 {
		t.Fatalf("linux-target bal build failed (exit %d)\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}
	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])

	f, err := elf.Open(binPath)
	if err != nil {
		t.Fatalf("opening %s as ELF: %v", binPath, err)
	}
	defer func() { _ = f.Close() }()

	sec := f.Section(linuxPayloadSectionName)
	if sec == nil {
		t.Fatalf("expected a %q section in the linux-target build output", linuxPayloadSectionName)
	}
	if sec.Size == 0 {
		t.Fatalf("expected a non-empty %q section", linuxPayloadSectionName)
	}
	if sec.Flags&elf.SHF_ALLOC != 0 {
		t.Fatalf("expected the payload section to omit SHF_ALLOC (inert to the loader), got flags %v", sec.Flags)
	}
}

// testBalBuildLinuxTargetRunsOnHost covers actually executing a
// linux/amd64 bal build output — gated to a matching host since only
// there can the produced binary run directly.
func testBalBuildLinuxTargetRunsOnHost(t *testing.T, cli *balCLI) {
	if runtime.GOOS != "linux" || runtime.GOARCH != "amd64" {
		t.Skip("requires a linux/amd64 host to execute the produced binary directly")
	}
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	outBin := filepath.Join(t.TempDir(), "myprogram")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outBin)
	if exitCode != 0 {
		t.Fatalf("bal build failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	runOut, runErr, runExit := runCLICommand(t, outBin, repoRoot, coverDir)
	if runExit != 0 {
		t.Fatalf("expected the packed linux binary to run successfully, got exit=%d\nstdout:\n%s\nstderr:\n%s", runExit, runOut, runErr)
	}
}

// testBalBuildWindowsTargetPayloadRoundTrips covers bal build
// --target-os=windows end to end: the output must be a real PE64 binary
// with the payload in a genuine section (splice.EmbedPE), never raw
// trailing bytes. Runs on any host — inspects structure, doesn't execute.
func testBalBuildWindowsTargetPayloadRoundTrips(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	buildCrossBalrtStub(t, repoRoot, filepath.Join(filepath.Dir(balBin), "rt"), "windows", "amd64")

	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
		"--target-os", "windows", "--target-arch", "amd64")
	if exitCode != 0 {
		t.Fatalf("windows-target bal build failed (exit %d)\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}
	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])

	f, err := pe.Open(binPath)
	if err != nil {
		t.Fatalf("opening %s as PE: %v", binPath, err)
	}
	defer func() { _ = f.Close() }()

	sec := f.Section(windowsPayloadSectionName)
	if sec == nil {
		t.Fatalf("expected a %q section in the windows-target build output", windowsPayloadSectionName)
	}
	if sec.VirtualSize == 0 {
		t.Fatalf("expected a non-empty %q section", windowsPayloadSectionName)
	}
	if sec.Characteristics&uint32(pe.IMAGE_SCN_MEM_EXECUTE) != 0 || sec.Characteristics&uint32(pe.IMAGE_SCN_MEM_WRITE) != 0 {
		t.Fatalf("expected the payload section to be non-executable and non-writable, got characteristics %#x", sec.Characteristics)
	}
}

// testBalBuildWindowsArm64TargetPayloadRoundTrips is
// testBalBuildWindowsTargetPayloadRoundTrips for windows/arm64 — the PE
// splicer doesn't branch on machine type, but this confirms the produced
// binary is genuinely arm64, not just structurally a valid PE.
func testBalBuildWindowsArm64TargetPayloadRoundTrips(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	buildCrossBalrtStub(t, repoRoot, filepath.Join(filepath.Dir(balBin), "rt"), "windows", "arm64")

	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
		"--target-os", "windows", "--target-arch", "arm64")
	if exitCode != 0 {
		t.Fatalf("windows/arm64-target bal build failed (exit %d)\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}
	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])

	arch, err := binaryArch(binPath)
	if err != nil {
		t.Fatalf("detecting architecture of %s: %v", binPath, err)
	}
	if arch != "arm64" {
		t.Fatalf("expected an arm64 binary, got %s", arch)
	}

	f, err := pe.Open(binPath)
	if err != nil {
		t.Fatalf("opening %s as PE: %v", binPath, err)
	}
	defer func() { _ = f.Close() }()

	sec := f.Section(windowsPayloadSectionName)
	if sec == nil {
		t.Fatalf("expected a %q section in the windows-target build output", windowsPayloadSectionName)
	}
	if sec.VirtualSize == 0 {
		t.Fatalf("expected a non-empty %q section", windowsPayloadSectionName)
	}
}

// testBalBuildWindowsTargetExecutes covers actually executing a
// windows bal build output (host's own arch) — gated to a windows host
// since only there can the produced binary run directly.
func testBalBuildWindowsTargetExecutes(t *testing.T, cli *balCLI) {
	if runtime.GOOS != "windows" || (runtime.GOARCH != "amd64" && runtime.GOARCH != "arm64") {
		t.Skip("requires a windows/amd64 or windows/arm64 host to execute the produced binary directly")
	}
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	outBin := filepath.Join(t.TempDir(), "myprogram.exe")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outBin)
	if exitCode != 0 {
		t.Fatalf("bal build failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	runOut, runErr, runExit := runCLICommand(t, outBin, repoRoot, coverDir)
	if runExit != 0 {
		t.Fatalf("expected the packed windows binary to run successfully, got exit=%d\nstdout:\n%s\nstderr:\n%s", runExit, runOut, runErr)
	}
}

// testBalBuildDarwinTargetPayloadRoundTrips covers bal build
// --target-os=darwin end to end: the output must be a real Mach-O64
// binary with the payload in a genuine section (splice.EmbedMachO),
// never raw trailing bytes. Runs on any host — inspects structure only;
// see testBalBuildDarwinTargetPassesCodesignStrict for signature/execution.
func testBalBuildDarwinTargetPayloadRoundTrips(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	buildCrossBalrtStub(t, repoRoot, filepath.Join(filepath.Dir(balBin), "rt"), "darwin", "arm64")

	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
		"--target-os", "darwin", "--target-arch", "arm64")
	if exitCode != 0 {
		t.Fatalf("darwin-target bal build failed (exit %d)\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}
	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])

	f, err := macho.Open(binPath)
	if err != nil {
		t.Fatalf("opening %s as Mach-O: %v", binPath, err)
	}
	defer func() { _ = f.Close() }()

	var sec *macho.Section
	for _, s := range f.Sections {
		if s.Name == darwinPayloadSectionName && s.Seg == darwinPayloadSegmentName {
			sec = s
			break
		}
	}
	if sec == nil {
		t.Fatalf("expected a %s,%s section in the darwin-target build output", darwinPayloadSegmentName, darwinPayloadSectionName)
	}
	if sec.Size == 0 {
		t.Fatalf("expected a non-empty %s,%s section", darwinPayloadSegmentName, darwinPayloadSectionName)
	}
}

// testBalBuildDarwinTargetPassesCodesignStrict covers the exact bug this
// packing migration fixes: a host-built (no cross-compile involved) bal
// build output must pass `codesign --verify --strict` — which raw-append
// output never could on arm64 — and must actually execute correctly.
// Gated to darwin with the codesign tool available.
func testBalBuildDarwinTargetPassesCodesignStrict(t *testing.T, cli *balCLI) {
	if runtime.GOOS != "darwin" {
		t.Skip("requires a darwin host with the codesign tool")
	}
	if _, err := exec.LookPath("codesign"); err != nil {
		t.Skip("codesign not found on PATH")
	}
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	outBin := filepath.Join(t.TempDir(), "myprogram")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir, "-o", outBin)
	if exitCode != 0 {
		t.Fatalf("bal build failed: exit=%d\nstdout:\n%s\nstderr:\n%s", exitCode, stdout, stderr)
	}

	verify := exec.Command("codesign", "--verify", "--strict", "-v", outBin)
	if out, err := verify.CombinedOutput(); err != nil {
		t.Fatalf("codesign --verify --strict failed: %v\n%s", err, out)
	}

	runOut, runErr, runExit := runCLICommand(t, outBin, repoRoot, coverDir)
	if runExit != 0 {
		t.Fatalf("expected the packed darwin binary to run successfully, got exit=%d\nstdout:\n%s\nstderr:\n%s", runExit, runOut, runErr)
	}
}

// testBalBuildDarwinCrossCompileAmd64PassesCodesignStrict covers the
// from-scratch signing path: darwin/amd64 stubs are never signed by
// Go's linker, unlike arm64 which testBalBuildDarwinTargetPassesCodesignStrict
// re-signs. Cross-compiled, so no amd64 host needed — verifies the
// signature only, doesn't execute the binary.
func testBalBuildDarwinCrossCompileAmd64PassesCodesignStrict(t *testing.T, cli *balCLI) {
	if runtime.GOOS != "darwin" {
		t.Skip("requires a darwin host with the codesign tool")
	}
	if _, err := exec.LookPath("codesign"); err != nil {
		t.Skip("codesign not found on PATH")
	}
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	buildCrossBalrtStub(t, repoRoot, filepath.Join(filepath.Dir(balBin), "rt"), "darwin", "amd64")

	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")
	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
		"--target-os", "darwin", "--target-arch", "amd64")
	if exitCode != 0 {
		t.Fatalf("darwin/amd64 cross-compile build failed (exit %d)\nstdout: %s\nstderr: %s", exitCode, stdout, stderr)
	}
	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("expected bal build stdout to report a %q line, got:\n%s", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])

	verify := exec.Command("codesign", "--verify", "--strict", "-v", binPath)
	if out, err := verify.CombinedOutput(); err != nil {
		t.Fatalf("codesign --verify --strict failed: %v\n%s", err, out)
	}
}

// testBalBuildUnsupportedTargetPlatform covers a --target-os/--target-arch
// combination bal build doesn't support for a package with no native Go
// dependencies (executable.ResolveStub's platform-support check) — must
// fail clearly, naming the supported list, rather than silently looking for
// a stub that will never exist.
func testBalBuildUnsupportedTargetPlatform(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir
	projectDir := filepath.Join("corpus", "cli", "testdata", "build", "pure-ballerina", "project")

	stdout, stderr, exitCode := runCLICommandWithEnv(t, balBin, repoRoot, coverDir,
		[]string{"BAL_ENV=" + cli.balEnv}, "build", projectDir,
		"--target-os", "plan9", "--target-arch", "amd64")
	if exitCode == 0 {
		t.Fatalf("expected a non-zero exit code for an unsupported target platform, got 0\nstdout: %s\nstderr: %s", stdout, stderr)
	}
	if !strings.Contains(stderr, "unsupported target platform plan9/amd64") {
		t.Errorf("expected stderr to name the unsupported platform, got:\n%s", stderr)
	}
}

// testBalBuildNativeDependency exercises `bal build` end-to-end on a package
// with a native Go dependency: it must build a native-woven standalone stub
// (targeting cli/internal/balrt, not the full CLI) instead of looking up the
// predefined installed stub, and the produced binary must be genuinely
// standalone — runnable with no bal/Go toolchain involved. Mirrors
// testNativeRunner_ColdBuildAndCacheHit's cold/cache-hit pattern for bal run
// (native_runner_test.go) and this file's own stub-size/run-and-compare
// pattern for bal build (testBalBuildCorpus); reuses the same
// native-multi-org-v fixture + golden output as TestNativeMultiOrgPackages
// (native_runner_test.go).
func testBalBuildNativeDependency(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	// Build a temp Ballerina home whose central cache contains the testdata
	// native packages so bal build can resolve them.
	tempHome := t.TempDir()
	centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
	srcRepo := filepath.Join(repoRoot, "projects", "testdata", "repo", "bala")
	copyDir(t, srcRepo, centralCache)

	// Copy the project to a temp dir so the output binary and native-build
	// cache go to a fresh location each run.
	srcProject := filepath.Join(repoRoot, "corpus", "extern", "testdata", "native-multi-org-v")
	projectDir := t.TempDir()
	copyDir(t, srcProject, projectDir)

	proxyURL := localDistributionProxy(t, repoRoot)
	moduleCache := isolatedGoModuleCache(t, tempHome)
	extraEnv := []string{
		"BAL_ENV=" + tempHome,
		"BALLERINA_SRC=",
		"GOPROXY=" + proxyURL + ",https://proxy.golang.org,direct",
		"GONOSUMDB=github.com/ballerina-nutcracker/ballerina*",
		"GOMODCACHE=" + moduleCache,
	}
	runBuild := func() (stdout, stderr string, code int) {
		return runCLICommandWithEnv(t, balBin, repoRoot, coverDir, extraEnv, "build", projectDir)
	}

	// First build: cold — must build a native-woven stub.
	stdout1, stderr1, code1 := runBuild()
	if code1 != 0 {
		t.Fatalf("first bal build failed (exit %d)\nstdout: %s\nstderr: %s", code1, stdout1, stderr1)
	}
	if !strings.Contains(stderr1, "info: building native interpreter") {
		t.Errorf("first build: expected 'info: building native interpreter' in stderr\nstderr: %s", stderr1)
	}

	binPath := filepath.Join(projectDir, "target", "bin", hostExeSuffix("nativemultiorg"))
	wantMessage := "Created " + binPath
	if !strings.Contains(stdout1, wantMessage) {
		t.Fatalf("expected bal build stdout to report %q, got:\n%s", wantMessage, stdout1)
	}

	builtInfo, err := os.Stat(binPath)
	if err != nil {
		t.Fatalf("expected built binary at %s: %v", binPath, err)
	}
	balInfo, err := os.Stat(balBin)
	if err != nil {
		t.Fatalf("failed to stat bal binary %s: %v", balBin, err)
	}
	if builtInfo.Size() >= balInfo.Size()/2 {
		t.Fatalf("built binary %s (%d bytes) is not meaningfully smaller than bal (%d bytes); expected the slim cli/internal/balrt-targeted stub, not the full CLI",
			binPath, builtInfo.Size(), balInfo.Size())
	}

	// Second build: must hit the fingerprint cache and skip rebuilding.
	stdout2, stderr2, code2 := runBuild()
	if code2 != 0 {
		t.Fatalf("second bal build failed (exit %d)\nstdout: %s\nstderr: %s", code2, stdout2, stderr2)
	}
	if strings.Contains(stderr2, "info: building native interpreter") {
		t.Errorf("second build: unexpected native interpreter rebuild (cache miss)\nstderr: %s", stderr2)
	}

	// The produced binary must be genuinely standalone — run it directly,
	// with no bal/Go toolchain involved, and compare against the same golden
	// output TestNativeMultiOrgPackages already verifies for this fixture.
	runOut, runErr, runExit := runCLICommand(t, binPath, repoRoot, coverDir)
	runOut = test_util.NormalizeNewlines(runOut)
	runErr = test_util.NormalizeNewlines(runErr)

	expectedOut, expectedErr, err := test_util.LoadTxtarStdoutStderr(filepath.Join(repoRoot, "corpus", "extern", "output", "native-multi-org-v.txtar"))
	if err != nil {
		t.Fatalf("failed to parse golden txtar: %v", err)
	}
	expectedOut = test_util.NormalizeNewlines(expectedOut)
	expectedErr = test_util.NormalizeNewlines(expectedErr)
	if runOut != expectedOut {
		t.Fatalf("unexpected stdout from built binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedOut, runOut))
	}
	if runErr != expectedErr {
		t.Fatalf("unexpected stderr from built binary %s\n%s", binPath, test_util.FormatExpectedGot(expectedErr, runErr))
	}
	if runExit != 0 {
		t.Fatalf("expected exit code 0 from built binary, got %d", runExit)
	}
}

// testBalBuildNativeDependencyCrossCompile exercises `bal build
// --target-os/--target-arch` on a package with a native Go dependency:
// cross-compilation must actually cross-compile (LocalExecutor sets
// GOOS/GOARCH on the go build subprocess) rather than silently producing a
// host binary mislabeled as the requested target. Each target is chosen to
// never equal the host's own platform, so a regression back to the old
// host-only behavior would be caught by a format mismatch, not just a
// missing file. The windows/amd64 case also covers buildNativeStub's own
// ".exe" suffix on the intermediate native-woven stub it builds — distinct
// from buildOneProject's suffix on the final packed output, which the
// non-windows case alone wouldn't reach.
func testBalBuildNativeDependencyCrossCompile(t *testing.T, cli *balCLI) {
	nonHostTarget := "linux"
	if runtime.GOOS == "linux" {
		nonHostTarget = "darwin"
	}

	targets := []struct{ os, arch string }{
		{nonHostTarget, "amd64"},
		{"windows", "amd64"},
	}

	for _, target := range targets {
		targetOS, targetArch := target.os, target.arch
		t.Run(targetOS+"-"+targetArch, func(t *testing.T) {
			t.Parallel()
			balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

			tempHome := t.TempDir()
			centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
			srcRepo := filepath.Join(repoRoot, "projects", "testdata", "repo", "bala")
			copyDir(t, srcRepo, centralCache)

			srcProject := filepath.Join(repoRoot, "corpus", "extern", "testdata", "native-multi-org-v")
			projectDir := t.TempDir()
			copyDir(t, srcProject, projectDir)

			extraEnv := []string{"BAL_ENV=" + tempHome, "BALLERINA_SRC=" + repoRoot}
			stdout, stderr, code := runCLICommandWithEnv(t, balBin, repoRoot, coverDir, extraEnv,
				"build", projectDir, "--target-os", targetOS, "--target-arch", targetArch)
			if code != 0 {
				t.Fatalf("cross-compiled bal build failed (exit %d)\nstdout: %s\nstderr: %s", code, stdout, stderr)
			}
			if !strings.Contains(stderr, "info: building native interpreter") {
				t.Errorf("expected 'info: building native interpreter' in stderr\nstderr: %s", stderr)
			}

			binName := "nativemultiorg"
			if targetOS == "windows" {
				binName += ".exe"
			}
			binPath := filepath.Join(projectDir, "target", "bin", binName)
			if _, err := os.Stat(binPath); err != nil {
				t.Fatalf("expected cross-compiled binary at %s: %v", binPath, err)
			}

			gotFormat, err := binaryFormat(binPath)
			if err != nil {
				t.Fatalf("reading binary format of %s: %v", binPath, err)
			}
			wantFormat := expectedBinaryFormat(targetOS)
			if gotFormat != wantFormat {
				t.Fatalf("cross-compiled binary %s has format %q, want %q for target OS %q — cross-compilation likely silently produced a host binary instead",
					binPath, gotFormat, wantFormat, targetOS)
			}
		})
	}
}

// binaryFormat identifies an executable's format by its magic bytes,
// without depending on an external "file" command being present in CI.
func binaryFormat(path string) (string, error) {
	f, err := os.Open(path)
	if err != nil {
		return "", err
	}
	defer func() { _ = f.Close() }()

	magic := make([]byte, 4)
	if _, err := io.ReadFull(f, magic); err != nil {
		return "", err
	}
	switch {
	case magic[0] == 0x7f && magic[1] == 'E' && magic[2] == 'L' && magic[3] == 'F':
		return "elf", nil
	case magic[0] == 0xcf && magic[1] == 0xfa && magic[2] == 0xed && magic[3] == 0xfe:
		return "macho", nil
	case magic[0] == 'M' && magic[1] == 'Z':
		return "pe", nil
	default:
		return "unknown", nil
	}
}

// expectedBinaryFormat maps a GOOS value to the executable format Go
// produces for it.
func expectedBinaryFormat(goos string) string {
	switch goos {
	case "linux":
		return "elf"
	case "darwin":
		return "macho"
	case "windows":
		return "pe"
	default:
		return "unknown"
	}
}

// testBalBuildNativeDependencyInvalidTarget covers a bogus --target-os/
// --target-arch combined with a native Go dependency. The native path
// validates against the same curated supportedPlatforms list as the
// no-native-dep path (executable.ResolveStub) via executable.ValidatePlatform,
// so this is rejected before ever touching the Go toolchain, not left to
// go build's own (less clear) validation.
func testBalBuildNativeDependencyInvalidTarget(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	tempHome := t.TempDir()
	centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
	srcRepo := filepath.Join(repoRoot, "projects", "testdata", "repo", "bala")
	copyDir(t, srcRepo, centralCache)

	srcProject := filepath.Join(repoRoot, "corpus", "extern", "testdata", "native-multi-org-v")
	projectDir := t.TempDir()
	copyDir(t, srcProject, projectDir)

	extraEnv := []string{"BAL_ENV=" + tempHome, "BALLERINA_SRC=" + repoRoot}
	stdout, stderr, code := runCLICommandWithEnv(t, balBin, repoRoot, coverDir, extraEnv,
		"build", projectDir, "--target-os", "bogus", "--target-arch", "amd64")

	if code == 0 {
		t.Fatalf("expected a non-zero exit code for an invalid target platform, got 0\nstdout: %s\nstderr: %s", stdout, stderr)
	}
	if !strings.Contains(stderr, "unsupported target platform bogus/amd64") {
		t.Errorf("expected bal's own curated-platform-list error, got:\n%s", stderr)
	}
	if !strings.Contains(stderr, "building native interpreter stub") {
		t.Errorf("expected stderr to show bal's own wrapping context, got:\n%s", stderr)
	}

	binPath := filepath.Join(projectDir, "target", "bin", hostExeSuffix("nativemultiorg"))
	if _, err := os.Stat(binPath); err == nil {
		t.Errorf("expected no output binary to be produced for a failed build, found one at %s", binPath)
	}
}

// testBalBuildNativeDependencyUnsupportedButBuildable covers a target that
// Go itself can genuinely cross-compile to (linux/386 is a real, universally
// supported GOOS/GOARCH pair) but that isn't in bal's curated
// supportedPlatforms list. The native-dependency path must still reject it —
// compiling the stub from source rather than looking up a prebuilt one isn't
// license to support extra platforms bal doesn't otherwise ship for.
func testBalBuildNativeDependencyUnsupportedButBuildable(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	tempHome := t.TempDir()
	centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
	srcRepo := filepath.Join(repoRoot, "projects", "testdata", "repo", "bala")
	copyDir(t, srcRepo, centralCache)

	srcProject := filepath.Join(repoRoot, "corpus", "extern", "testdata", "native-multi-org-v")
	projectDir := t.TempDir()
	copyDir(t, srcProject, projectDir)

	extraEnv := []string{"BAL_ENV=" + tempHome, "BALLERINA_SRC=" + repoRoot}
	stdout, stderr, code := runCLICommandWithEnv(t, balBin, repoRoot, coverDir, extraEnv,
		"build", projectDir, "--target-os", "linux", "--target-arch", "386")

	if code == 0 {
		t.Fatalf("expected a non-zero exit code for linux/386 (buildable but not curated), got 0\nstdout: %s\nstderr: %s", stdout, stderr)
	}
	if !strings.Contains(stderr, "unsupported target platform linux/386") {
		t.Errorf("expected bal's own curated-platform-list error, got:\n%s", stderr)
	}

	binPath := filepath.Join(projectDir, "target", "bin", "native", "linux-386", "balrt-native")
	if _, err := os.Stat(binPath); err == nil {
		t.Errorf("expected no native stub to be produced for an unsupported target, found one at %s", binPath)
	}
}

// twoNonHostNativeTargets returns two GOOS/GOARCH pairs, both different from
// the host platform and from each other, so cache/cross-compile tests
// aren't sensitive to which platform they happen to run on.
func twoNonHostNativeTargets(t *testing.T) (osA, archA, osB, archB string) {
	t.Helper()
	candidates := [][2]string{
		{"linux", "amd64"},
		{"linux", "arm64"},
		{"darwin", "amd64"},
		{"darwin", "arm64"},
		{"windows", "amd64"},
		{"windows", "arm64"},
	}
	var picked [][2]string
	for _, c := range candidates {
		if c[0] == runtime.GOOS && c[1] == runtime.GOARCH {
			continue
		}
		picked = append(picked, c)
		if len(picked) == 2 {
			break
		}
	}
	if len(picked) < 2 {
		t.Fatalf("could not find two non-host target platforms (host: %s/%s)", runtime.GOOS, runtime.GOARCH)
	}
	return picked[0][0], picked[0][1], picked[1][0], picked[1][1]
}

func mustReadFileBytes(t *testing.T, path string) []byte {
	t.Helper()
	data, err := os.ReadFile(path)
	if err != nil {
		t.Fatalf("reading %s: %v", path, err)
	}
	return data
}

// testBalBuildNativeDependencyCacheByTarget covers cache correctness across
// alternating cross-compile targets: building for target A, then target B,
// then target A again must cache-hit the third time (not needlessly
// rebuild) and must reuse target A's own cached stub — not target B's, nor
// a stale/incorrect one. Directly exercises buildNativeStub's
// platform-segmented cache path (target/bin/native/<os>-<arch>/).
func testBalBuildNativeDependencyCacheByTarget(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	tempHome := t.TempDir()
	centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
	srcRepo := filepath.Join(repoRoot, "projects", "testdata", "repo", "bala")
	copyDir(t, srcRepo, centralCache)

	srcProject := filepath.Join(repoRoot, "corpus", "extern", "testdata", "native-multi-org-v")
	projectDir := t.TempDir()
	copyDir(t, srcProject, projectDir)

	targetAOS, targetAArch, targetBOS, targetBArch := twoNonHostNativeTargets(t)

	extraEnv := []string{"BAL_ENV=" + tempHome, "BALLERINA_SRC=" + repoRoot}
	build := func(targetOS, targetArch string) (stdout, stderr string, code int) {
		return runCLICommandWithEnv(t, balBin, repoRoot, coverDir, extraEnv,
			"build", projectDir, "--target-os", targetOS, "--target-arch", targetArch)
	}
	stubPathFor := func(targetOS, targetArch string) string {
		name := "balrt-native"
		if targetOS == "windows" {
			name += ".exe"
		}
		return filepath.Join(projectDir, "target", "bin", "native", targetOS+"-"+targetArch, name)
	}

	// Build A (cold).
	_, stderrA1, codeA1 := build(targetAOS, targetAArch)
	if codeA1 != 0 {
		t.Fatalf("build A (cold) failed: %s", stderrA1)
	}
	if !strings.Contains(stderrA1, "info: building native interpreter") {
		t.Fatalf("expected a cold build for target A, got:\n%s", stderrA1)
	}
	stubABytes1 := mustReadFileBytes(t, stubPathFor(targetAOS, targetAArch))

	// Build B (cold — a different target must not reuse A's cache).
	_, stderrB, codeB := build(targetBOS, targetBArch)
	if codeB != 0 {
		t.Fatalf("build B (cold) failed: %s", stderrB)
	}
	if !strings.Contains(stderrB, "info: building native interpreter") {
		t.Fatalf("expected a cold build for target B (different from A), got:\n%s", stderrB)
	}

	// Build A again: must cache-hit (no rebuild message) and reuse the exact
	// same stub bytes as the first A build, not B's.
	_, stderrA2, codeA2 := build(targetAOS, targetAArch)
	if codeA2 != 0 {
		t.Fatalf("build A (second) failed: %s", stderrA2)
	}
	if strings.Contains(stderrA2, "info: building native interpreter") {
		t.Errorf("expected a cache hit rebuilding target A after building B in between, got a rebuild:\n%s", stderrA2)
	}
	stubABytes2 := mustReadFileBytes(t, stubPathFor(targetAOS, targetAArch))
	if !bytes.Equal(stubABytes1, stubABytes2) {
		t.Error("expected target A's cached stub to be byte-identical across builds; got different bytes")
	}

	// Both targets' stubs must still coexist on disk — a shared cache path
	// would have one silently overwrite the other.
	if _, err := os.Stat(stubPathFor(targetBOS, targetBArch)); err != nil {
		t.Errorf("expected target B's stub to still exist at %s: %v", stubPathFor(targetBOS, targetBArch), err)
	}
}

// testBalBuildNativeDependencyPartialTargetOverride covers --target-arch
// given alone (no --target-os) combined with a native dependency: the
// unset OS dimension must default to the host's own, matching Go's own
// GOOS/GOARCH convention. That defaulting is already unit-tested generically
// (TestResolveTargetPlatform), but this exercises it actually threading
// through build.go's native path into buildNativeStub's cache path and
// LocalExecutor's cross-compile env — not just the flag-parsing layer.
func testBalBuildNativeDependencyPartialTargetOverride(t *testing.T, cli *balCLI) {
	balBin, repoRoot, coverDir := cli.relBin, cli.repoRoot, cli.coverDir

	tempHome := t.TempDir()
	centralCache := filepath.Join(tempHome, "repositories", "central.ballerina.io", "bala")
	srcRepo := filepath.Join(repoRoot, "projects", "testdata", "repo", "bala")
	copyDir(t, srcRepo, centralCache)

	srcProject := filepath.Join(repoRoot, "corpus", "extern", "testdata", "native-multi-org-v")
	projectDir := t.TempDir()
	copyDir(t, srcProject, projectDir)

	overrideArch := "amd64"
	if runtime.GOARCH == "amd64" {
		overrideArch = "arm64"
	}

	extraEnv := []string{"BAL_ENV=" + tempHome, "BALLERINA_SRC=" + repoRoot}
	stdout, stderr, code := runCLICommandWithEnv(t, balBin, repoRoot, coverDir, extraEnv,
		"build", projectDir, "--target-arch", overrideArch)
	if code != 0 {
		t.Fatalf("bal build --target-arch %s failed (exit %d)\nstdout: %s\nstderr: %s", overrideArch, code, stdout, stderr)
	}
	if !strings.Contains(stderr, "info: building native interpreter") {
		t.Fatalf("expected a cold build, got:\n%s", stderr)
	}

	binName := "nativemultiorg"
	if runtime.GOOS == "windows" {
		binName += ".exe"
	}
	binPath := filepath.Join(projectDir, "target", "bin", binName)
	if _, err := os.Stat(binPath); err != nil {
		t.Fatalf("expected built binary at %s: %v", binPath, err)
	}

	// The stub cache path must reflect host OS + overridden arch, not the
	// host's own arch — confirms the host-defaulted targetPlatform was
	// actually threaded through to buildNativeStub's cache path, not
	// silently ignored.
	stubName := "balrt-native"
	if runtime.GOOS == "windows" {
		stubName += ".exe"
	}
	expectedStubPath := filepath.Join(projectDir, "target", "bin", "native", runtime.GOOS+"-"+overrideArch, stubName)
	if _, err := os.Stat(expectedStubPath); err != nil {
		t.Fatalf("expected native stub cached at %s (host OS %q + overridden arch %q): %v", expectedStubPath, runtime.GOOS, overrideArch, err)
	}

	gotArch, err := binaryArch(binPath)
	if err != nil {
		t.Fatalf("reading architecture of %s: %v", binPath, err)
	}
	if gotArch != overrideArch {
		t.Fatalf("built binary %s has architecture %q, want %q — --target-arch alone was not correctly threaded through the native build path",
			binPath, gotArch, overrideArch)
	}
}

// binaryArch identifies an executable's target architecture by parsing its
// format-specific header (ELF/Mach-O/PE), returning a GOARCH-style string
// ("amd64", "arm64"). More precise than binaryFormat: it verifies the
// architecture actually threaded through, not just the OS-level format
// (which alone can't distinguish amd64 from arm64 on the same OS).
func binaryArch(path string) (string, error) {
	f, err := os.Open(path)
	if err != nil {
		return "", err
	}
	defer func() { _ = f.Close() }()

	if ef, err := elf.NewFile(f); err == nil {
		switch ef.Machine {
		case elf.EM_X86_64:
			return "amd64", nil
		case elf.EM_AARCH64:
			return "arm64", nil
		default:
			return "", fmt.Errorf("unrecognized ELF machine %v", ef.Machine)
		}
	}
	if _, err := f.Seek(0, io.SeekStart); err != nil {
		return "", err
	}
	if mf, err := macho.NewFile(f); err == nil {
		switch mf.Cpu {
		case macho.CpuAmd64:
			return "amd64", nil
		case macho.CpuArm64:
			return "arm64", nil
		default:
			return "", fmt.Errorf("unrecognized Mach-O cpu %v", mf.Cpu)
		}
	}
	if _, err := f.Seek(0, io.SeekStart); err != nil {
		return "", err
	}
	if pf, err := pe.NewFile(f); err == nil {
		switch pf.Machine {
		case pe.IMAGE_FILE_MACHINE_AMD64:
			return "amd64", nil
		case pe.IMAGE_FILE_MACHINE_ARM64:
			return "arm64", nil
		default:
			return "", fmt.Errorf("unrecognized PE machine %v", pf.Machine)
		}
	}
	return "", fmt.Errorf("unrecognized binary format at %s", path)
}

func assertBalCommandMatchesTxtarFragments(t *testing.T, cli *balCLI, args []string, txtarPathParts ...string) {
	t.Helper()
	assertBalCommandMatchesTxtarFragmentsForBinary(t, cli.relBin, cli.repoRoot, cli.coverDir, args, txtarPathParts...)
}

func newBalCLI(t *testing.T) *balCLI {
	t.Helper()
	repoRoot, err := filepath.Abs("..")
	if err != nil {
		t.Fatalf("resolving repo root: %v", err)
	}
	coverDir, err := resolveCLICoverageDir()
	if err != nil {
		t.Fatal(err)
	}
	dir := t.TempDir()

	// bal build looks up its runner stub at
	// <dist>/rt/<GOOS>-<GOARCH>/balrt (executable.ResolveStub,
	// executable.DistributionDir), relative to wherever the running bal
	// binary itself lives — dir plays that role here, so rt/ is a
	// sibling of the bal/bal-debug binaries built into it below.
	//
	// balEnv is a separate, unrelated isolated BAL_ENV used
	// only for BallerinaEnvFs (stdlib bala cache) resolution, keeping
	// tests from touching the real ~/.ballerina. Confirmed empty (no
	// pre-populated stdlib bala cache) works fine for these fixtures'
	// ballerina/time and ballerina/io imports, since core stdlib modules
	// resolve from lib/stdlibs source, not a bala cache lookup.
	cli := &balCLI{
		relBin:   filepath.Join(dir, cliIntegrationBalExecutableName(false)),
		debugBin: filepath.Join(dir, cliIntegrationBalExecutableName(true)),
		repoRoot: repoRoot,
		coverDir: coverDir,
		balEnv:   filepath.Join(dir, "bal-env"),
	}
	if err := os.MkdirAll(cli.balEnv, 0o755); err != nil {
		t.Fatalf("creating BAL_ENV: %v", err)
	}
	balrtName := "balrt"
	if runtime.GOOS == "windows" {
		balrtName += ".exe"
	}
	balrtPath := filepath.Join(dir, "rt", runtime.GOOS+"-"+runtime.GOARCH, balrtName)
	if err := os.MkdirAll(filepath.Dir(balrtPath), 0o755); err != nil {
		t.Fatalf("creating rt dir: %v", err)
	}
	if err := buildBalrtBinaryTo(repoRoot, coverDir, balrtPath); err != nil {
		t.Fatal(err)
	}
	if err := buildBalBinaryTo(repoRoot, coverDir, cli.relBin, false); err != nil {
		t.Fatal(err)
	}
	if err := buildLanguageServerBinaryTo(repoRoot, coverDir, filepath.Join(dir, hostExeSuffix("bal-language-server"))); err != nil {
		t.Fatal(err)
	}
	if err := buildBalBinaryTo(repoRoot, coverDir, cli.debugBin, true); err != nil {
		t.Fatal(err)
	}
	return cli
}

func resolveCLICoverageDir() (string, error) {
	coverDir := os.Getenv(cliCoverDirEnv)
	if coverDir == "" {
		return "", nil
	}
	if err := os.MkdirAll(coverDir, 0o755); err != nil {
		return "", fmt.Errorf("failed to create %s %q: %w", cliCoverDirEnv, coverDir, err)
	}
	return coverDir, nil
}

// hostExeSuffix appends ".exe" to name on windows, matching bal build's own
// default output-path suffixing (see build.go) for a host (non-cross-compile)
// build.
func hostExeSuffix(name string) string {
	if runtime.GOOS == "windows" {
		return name + ".exe"
	}
	return name
}

func cliIntegrationBalExecutableName(debugBuild bool) string {
	base := "bal"
	if debugBuild {
		base = "bal-debug"
	}
	if runtime.GOOS == "windows" {
		return base + ".exe"
	}
	return base
}

func buildBalBinaryTo(repoRoot, coverDir, outputPath string, debugBuild bool) error {
	args := []string{"build"}
	if debugBuild {
		args = append(args, "-tags", "debug")
	}
	args = append(args, "-o", outputPath)
	if coverDir != "" {
		args = append(args, "-cover", "-coverpkg="+cliCoverPackages)
	}
	args = append(args, "./cli/cmd")

	cmd := exec.Command("go", args...)
	cmd.Dir = repoRoot
	if out, err := cmd.CombinedOutput(); err != nil {
		return fmt.Errorf("failed to build bal binary: %w\n%s", err, string(out))
	}
	return nil
}

func buildLanguageServerBinaryTo(repoRoot, coverDir, outputPath string) error {
	args := []string{"build", "-o", outputPath}
	if coverDir != "" {
		args = append(args, "-cover", "-coverpkg="+cliCoverPackages)
	}
	args = append(args, "./ls/cmd")
	cmd := exec.Command("go", args...)
	cmd.Dir = repoRoot
	if out, err := cmd.CombinedOutput(); err != nil {
		return fmt.Errorf("failed to build language server binary: %w\n%s", err, out)
	}
	return nil
}

// balBinaryWithoutRuntimeStub builds a standalone bal binary into its own
// temp directory with no rt/ sibling, so executable.ResolveStub can't find a
// runner stub next to it — exercising the "stub not found" error path now
// that resolution is relative to the running bal binary's own directory
// (executable.DistributionDir) rather than $BAL_ENV.
func balBinaryWithoutRuntimeStub(t *testing.T, repoRoot, coverDir string) string {
	t.Helper()
	balBin := filepath.Join(t.TempDir(), cliIntegrationBalExecutableName(false))
	if err := buildBalBinaryTo(repoRoot, coverDir, balBin, false); err != nil {
		t.Fatalf("building bal binary without runtime stub: %v", err)
	}
	return balBin
}

// buildBalBinaryWithRuntimeStubOverride builds a fresh bal binary with
// RuntimeStubPath baked in via -ldflags — the same link-time mechanism
// production packaging uses (see main.RuntimeStubPath) — so
// executable.ResolveStub's override branch can be exercised without a real
// rt/ distribution layout. Each override path needs its own build.
func buildBalBinaryWithRuntimeStubOverride(t *testing.T, repoRoot, coverDir, overridePath string) string {
	t.Helper()
	dir := t.TempDir()
	balBin := filepath.Join(dir, cliIntegrationBalExecutableName(false))

	args := []string{"build", "-ldflags", "-X main.RuntimeStubPath=" + overridePath, "-o", balBin}
	if coverDir != "" {
		args = append(args, "-cover", "-coverpkg=./...")
	}
	args = append(args, "./cli/cmd")

	cmd := exec.Command("go", args...)
	cmd.Dir = repoRoot
	if out, err := cmd.CombinedOutput(); err != nil {
		t.Fatalf("building bal binary with RuntimeStubPath override: %v\n%s", err, string(out))
	}
	return balBin
}

// buildBalrtBinaryTo builds the slim runtime-only balrt stub that
// executable.ResolveStub looks up alongside bal's own distribution
// (<dist>/rt/<GOOS>-<GOARCH>/balrt). Built with the same -cover/-coverpkg
// instrumentation as bal/bal-debug when coverDir is set — balrt IS CLI code
// under test (executable.Run executes inside it, for every program bal
// build produces), and without this, that coverage is invisible even though
// testBalBuildCorpus genuinely exercises it on every run: it only shows up
// once the produced binary is instrumented and BAL_GOCOVERDIR is set when
// running it (already threaded through in testBalBuildCorpus's own
// runCLICommand call for the produced binary).
func buildBalrtBinaryTo(repoRoot, coverDir, outputPath string) error {
	args := []string{"build", "-o", outputPath}
	if coverDir != "" {
		args = append(args, "-cover", "-coverpkg=./...")
	}
	args = append(args, "./cli/internal/balrt")

	cmd := exec.Command("go", args...)
	cmd.Dir = repoRoot
	if out, err := cmd.CombinedOutput(); err != nil {
		return fmt.Errorf("failed to build balrt binary: %w\n%s", err, string(out))
	}
	return nil
}

func assertBalCommandMatchesTxtarFragmentsForBinary(t *testing.T, balBin, repoRoot, coverDir string, args []string, txtarPathParts ...string) {
	t.Helper()

	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, args...)

	stdout = normalizePaths(test_util.NormalizeNewlines(stdout), repoRoot)
	stderr = normalizePaths(test_util.NormalizeNewlines(stderr), repoRoot)
	expectedPath := filepath.Join(append([]string{repoRoot, "corpus", "cli", "output"}, txtarPathParts...)...)

	expectedStdoutFragments, expectedStderr, expectedExitCode, err := test_util.LoadTxtarStdoutStderrExitcode(expectedPath)
	if err != nil {
		t.Fatalf("failed to parse txtar file %s: %v", expectedPath, err)
	}

	if stderr != expectedStderr {
		t.Fatalf("unexpected stderr for command %q with expected file %s\n%s", strings.Join(args, " "), expectedPath, test_util.FormatExpectedGot(expectedStderr, stderr))
	}
	if strconv.Itoa(exitCode) != expectedExitCode {
		t.Fatalf("unexpected exit code for command %q with expected file %s\n%s\nstdout:\n%s\nstderr:\n%s",
			strings.Join(args, " "), expectedPath,
			test_util.FormatExpectedGot(expectedExitCode, strconv.Itoa(exitCode)), stdout, stderr)
	}
	combinedOut := stdout + "\n" + stderr
	for _, fragment := range strings.Split(expectedStdoutFragments, "\n") {
		if strings.TrimSpace(fragment) == "" {
			continue
		}
		if !strings.Contains(combinedOut, fragment) {
			t.Fatalf("output missing expected fragment %q for command %q with expected file %s\nstdout:\n%s\nstderr:\n%s", fragment, strings.Join(args, " "), expectedPath, stdout, stderr)
		}
	}
}

func runCLICommand(t *testing.T, balBin, repoRoot, coverDir string, args ...string) (stdout, stderr string, exitCode int) {
	t.Helper()
	return runCLICommandWithEnv(t, balBin, repoRoot, coverDir, nil, args...)
}

// runCLICommandWithEnv is like runCLICommand but appends extraEnv on top of
// the process environment — needed for build scenarios that require a
// specific BAL_ENV (e.g. one with no runner stub installed, to exercise the
// missing-stub error path). Per os/exec, a later duplicate key wins, so
// extraEnv entries override any existing variable of the same name.
func runCLICommandWithEnv(t *testing.T, balBin, repoRoot, coverDir string, extraEnv []string, args ...string) (stdout, stderr string, exitCode int) {
	t.Helper()
	args = sandboxCLICommandArgs(t, repoRoot, args)

	cmd := exec.Command(balBin, args...)
	cmd.Dir = repoRoot
	commandTempDir := t.TempDir()
	env := append(os.Environ(), "TMPDIR="+commandTempDir, "TMP="+commandTempDir, "TEMP="+commandTempDir)
	if coverDir != "" {
		commandCoverDir := t.TempDir()
		env = append(env, "GOCOVERDIR="+commandCoverDir)
		defer mergeCLICoverageDir(t, commandCoverDir, coverDir)
	}
	env = append(env, extraEnv...)
	cmd.Env = env

	var stdoutBuf, stderrBuf bytes.Buffer
	cmd.Stdout = &stdoutBuf
	cmd.Stderr = &stderrBuf

	err := cmd.Run()
	stdoutStr := stdoutBuf.String()
	stderrStr := stderrBuf.String()
	if err == nil {
		return stdoutStr, stderrStr, 0
	}
	var exitErr *exec.ExitError
	if errors.As(err, &exitErr) {
		return stdoutStr, stderrStr, exitErr.ExitCode()
	}
	t.Fatalf(
		"failed to execute command %q (repo: %s): %v\nstdout:\n%s\nstderr:\n%s",
		strings.Join(args, " "),
		repoRoot,
		err,
		stdoutStr,
		stderrStr,
	)
	return "", "", 0
}

func mergeCLICoverageDir(t *testing.T, fromDir, toDir string) {
	t.Helper()
	entries, err := os.ReadDir(fromDir)
	if err != nil {
		t.Fatalf("failed to read CLI coverage dir %q: %v", fromDir, err)
	}
	cliIntegrationCoverMerge.Lock()
	defer cliIntegrationCoverMerge.Unlock()
	if err := os.MkdirAll(toDir, 0o755); err != nil {
		t.Fatalf("failed to create CLI coverage dir %q: %v", toDir, err)
	}
	for _, entry := range entries {
		if entry.IsDir() {
			continue
		}
		src := filepath.Join(fromDir, entry.Name())
		dst := filepath.Join(toDir, entry.Name())
		if _, err := os.Stat(dst); err == nil {
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			t.Fatalf("failed to stat CLI coverage file %q: %v", dst, err)
		}
		info, err := entry.Info()
		if err != nil {
			t.Fatalf("failed to stat CLI coverage file %q: %v", src, err)
		}
		copyFile(t, src, dst, info.Mode())
	}
}

func sandboxCLICommandArgs(t *testing.T, repoRoot string, args []string) []string {
	t.Helper()

	const relTestdataRoot = "corpus/cli/testdata"
	absTestdataRoot := filepath.Join(repoRoot, filepath.FromSlash(relTestdataRoot))
	var sandboxTestdataRoot string
	rewritten := make([]string, len(args))
	copy(rewritten, args)

	for i, arg := range rewritten {
		if newArg, ok := rewriteCLIArgToSandbox(t, arg, relTestdataRoot, absTestdataRoot, &sandboxTestdataRoot); ok {
			rewritten[i] = newArg
		}
	}
	return rewritten
}

func rewriteCLIArgToSandbox(t *testing.T, arg, relTestdataRoot, absTestdataRoot string, sandboxTestdataRoot *string) (string, bool) {
	t.Helper()

	if strings.HasPrefix(arg, "--") {
		name, value, ok := strings.Cut(arg, "=")
		if !ok {
			return arg, false
		}
		if rewritten, changed := rewriteCLIPathToSandbox(t, value, relTestdataRoot, absTestdataRoot, sandboxTestdataRoot); changed {
			return name + "=" + rewritten, true
		}
		return arg, false
	}
	return rewriteCLIPathToSandbox(t, arg, relTestdataRoot, absTestdataRoot, sandboxTestdataRoot)
}

func rewriteCLIPathToSandbox(t *testing.T, value, relTestdataRoot, absTestdataRoot string, sandboxTestdataRoot *string) (string, bool) {
	t.Helper()

	if value == "" {
		return value, false
	}
	if filepath.IsAbs(value) {
		if rel, err := filepath.Rel(absTestdataRoot, value); err == nil && rel != ".." && !strings.HasPrefix(rel, ".."+string(filepath.Separator)) {
			return filepath.Join(ensureCLITestdataSandbox(t, absTestdataRoot, sandboxTestdataRoot), rel), true
		}
		return value, false
	}

	nativeRelRoot := filepath.FromSlash(relTestdataRoot)
	if value == nativeRelRoot {
		return ensureCLITestdataSandbox(t, absTestdataRoot, sandboxTestdataRoot), true
	}
	if strings.HasPrefix(value, nativeRelRoot+string(filepath.Separator)) {
		rel := strings.TrimPrefix(value, nativeRelRoot+string(filepath.Separator))
		return filepath.Join(ensureCLITestdataSandbox(t, absTestdataRoot, sandboxTestdataRoot), rel), true
	}
	if strings.HasPrefix(value, relTestdataRoot+"/") {
		rel := strings.TrimPrefix(value, relTestdataRoot+"/")
		return filepath.Join(ensureCLITestdataSandbox(t, absTestdataRoot, sandboxTestdataRoot), filepath.FromSlash(rel)), true
	}
	return value, false
}

func ensureCLITestdataSandbox(t *testing.T, absTestdataRoot string, sandboxTestdataRoot *string) string {
	t.Helper()
	if *sandboxTestdataRoot != "" {
		return *sandboxTestdataRoot
	}
	root := filepath.Join(t.TempDir(), "corpus", "cli", "testdata")
	copyDir(t, absTestdataRoot, root)
	*sandboxTestdataRoot = root
	return root
}

func copyDir(t *testing.T, src, dst string) {
	t.Helper()
	entries, err := os.ReadDir(src)
	if err != nil {
		t.Fatalf("failed to read directory %s: %v", src, err)
	}
	if err := os.MkdirAll(dst, 0o755); err != nil {
		t.Fatalf("failed to create directory %s: %v", dst, err)
	}
	for _, entry := range entries {
		srcPath := filepath.Join(src, entry.Name())
		dstPath := filepath.Join(dst, entry.Name())
		info, err := entry.Info()
		if err != nil {
			t.Fatalf("failed to stat %s: %v", srcPath, err)
		}
		if info.IsDir() {
			copyDir(t, srcPath, dstPath)
			continue
		}
		copyFile(t, srcPath, dstPath, info.Mode())
	}
}

func copyFile(t *testing.T, src, dst string, mode os.FileMode) {
	t.Helper()
	in, err := os.Open(src)
	if err != nil {
		t.Fatalf("failed to open %s: %v", src, err)
	}
	defer func() { _ = in.Close() }()

	out, err := os.OpenFile(dst, os.O_CREATE|os.O_WRONLY|os.O_TRUNC, mode.Perm())
	if err != nil {
		t.Fatalf("failed to create %s: %v", dst, err)
	}
	if _, err := io.Copy(out, in); err != nil {
		_ = out.Close()
		t.Fatalf("failed to copy %s to %s: %v", src, dst, err)
	}
	if err := out.Close(); err != nil {
		t.Fatalf("failed to close %s: %v", dst, err)
	}
}

func listBalRunCorpusPaths(t *testing.T, dir string, balFilesOnly bool) []string {
	t.Helper()
	entries, err := os.ReadDir(dir)
	if err != nil {
		t.Fatalf("failed to read directory %s: %v", dir, err)
	}
	paths := make([]string, 0)
	for _, entry := range entries {
		if balFilesOnly {
			if entry.IsDir() || !strings.HasSuffix(entry.Name(), ".bal") {
				continue
			}
		} else if !entry.IsDir() {
			continue
		}
		paths = append(paths, filepath.Join(dir, entry.Name()))
	}
	sort.Strings(paths)
	return paths
}

func runBalRunCorpusCase(t *testing.T, balBin, repoRoot, coverDir, outputsRoot, runPath, outputKey string) {
	t.Helper()
	t.Run(strings.ReplaceAll(outputKey, string(filepath.Separator), "_"), func(t *testing.T) {
		t.Parallel()
		assertBalRunMatchesTxtar(t, balBin, repoRoot, coverDir, runPath, filepath.Join(outputsRoot, outputKey+".txtar"))
	})
}

// assertBalRunMatchesTxtar runs `bal run runPath` and requires its stdout,
// stderr and exit code to equal those of the txtar at expectedPath.
func assertBalRunMatchesTxtar(t *testing.T, balBin, repoRoot, coverDir, runPath, expectedPath string) {
	t.Helper()
	stdout, stderr, exitCode := runCLICommand(t, balBin, repoRoot, coverDir, "run", runPath)
	actualOutput := normalizePaths(test_util.NormalizeNewlines(stdout), repoRoot)
	actualError := normalizePaths(test_util.NormalizeNewlines(stderr), repoRoot)
	actualExitCode := strconv.Itoa(exitCode)

	expectedOutput, expectedError, expectedExitCode, err := test_util.LoadTxtarStdoutStderrExitcode(expectedPath)
	if err != nil {
		t.Fatalf("failed to parse txtar file %s: %v", expectedPath, err)
	}
	if expectedOutput != actualOutput || expectedError != actualError || expectedExitCode != actualExitCode {
		t.Fatalf(
			"unexpected output for %s\nexpected stdout:\n%s\nactual stdout:\n%s\nexpected stderr:\n%s\nactual stderr:\n%s\nexpected exitcode: %s\nactual exitcode: %s",
			runPath,
			expectedOutput,
			actualOutput,
			expectedError,
			actualError,
			expectedExitCode,
			actualExitCode,
		)
	}
}
