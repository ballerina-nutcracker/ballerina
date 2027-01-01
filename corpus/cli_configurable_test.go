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
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"testing"
)

// -C program arguments reach configurable variables under bal run and in a
// built executable.
func TestBalCLIConfigurableArgs(t *testing.T) {
	if runtime.GOOS == "js" || runtime.GOARCH == "wasm" {
		t.Skip("skipping CLI integration test on WASM (js/wasm)")
	}
	cli := newBalCLI(t)
	dir := t.TempDir()
	src := filepath.Join(dir, "cfg.bal")
	program := "import ballerina/io;\n\nconfigurable int port = ?;\n\npublic function main() {\n    io:println(port);\n}\n"
	if err := os.WriteFile(src, []byte(program), 0o644); err != nil {
		t.Fatal(err)
	}
	env := []string{"BAL_ENV=" + cli.balEnv}

	stdout, stderr, exit := runCLICommandWithEnv(t, cli.relBin, cli.repoRoot, cli.coverDir, env, "run", src, "--", "-Cport=5")
	if stdout != "5\n" || exit != 0 {
		t.Fatalf("bal run -- -Cport=5: exit=%d stdout=%q stderr=%q, want 5", exit, stdout, stderr)
	}

	stdout, stderr, exit = runCLICommandWithEnv(t, cli.relBin, cli.repoRoot, cli.coverDir, env, "build", src)
	if exit != 0 {
		t.Fatalf("bal build: exit=%d stdout=%q stderr=%q", exit, stdout, stderr)
	}
	const createdPrefix = "Created "
	idx := strings.Index(stdout, createdPrefix)
	if idx == -1 {
		t.Fatalf("bal build stdout has no %q line: %q", createdPrefix, stdout)
	}
	binPath := strings.TrimSpace(strings.SplitN(stdout[idx+len(createdPrefix):], "\n", 2)[0])
	stdout, stderr, exit = runCLICommand(t, binPath, cli.repoRoot, cli.coverDir, "-Cport=6")
	if stdout != "6\n" || exit != 0 {
		t.Fatalf("built binary -Cport=6: exit=%d stdout=%q stderr=%q, want 6", exit, stdout, stderr)
	}
}
