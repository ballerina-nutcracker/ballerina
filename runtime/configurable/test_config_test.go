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

package configurable

import (
	"os"
	"path/filepath"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// sourceRoot is absolute on every host, like the project directory bal test passes; "/pkg" is
// not absolute on Windows, so it would be read relative to the working directory.
var sourceRoot = filepath.Join(os.TempDir(), "pkg")

func newTestGet(f fakePlatform, root RootModule) getFunc {
	return NewTestGet(f.fs(), f.os(), root, sourceRoot)
}

// NewTestGet reads the TOML document only from the tested module's tests/Config.toml, and still
// reads BAL_CONFIG_VAR_ environment variables.
func TestTestConfig(t *testing.T) {
	testsConfig := filepath.Join(sourceRoot, "tests", "Config.toml")
	withTests := fakePlatform{
		files: map[string]string{
			testsConfig:              "port = 8\n",
			inWorkDir("Config.toml"): "port = 1\nx = 1\n",
			inWorkDir("a.toml"):      "port = 2\n",
		},
		env: map[string]string{"BAL_CONFIG_FILES": "a.toml", "BAL_CONFIG_DATA": "x = 3\n"},
	}
	wantValue(t, newTestGet(withTests, appRoot), semtypes.Int, "port", int64(8))
	wantNotFound(t, newTestGet(withTests, appRoot), semtypes.Int, "x")

	noTests := fakePlatform{files: map[string]string{inWorkDir("Config.toml"): "port = 1\n"}}
	wantNotFound(t, newTestGet(noTests, appRoot), semtypes.Int, "port")

	env := fakePlatform{
		files: map[string]string{testsConfig: "port = 8\n"},
		env:   map[string]string{"BAL_CONFIG_VAR_PORT": "9"},
	}
	wantValue(t, newTestGet(env, appRoot), semtypes.Int, "port", int64(9))

	invalid := fakePlatform{files: map[string]string{testsConfig: "port = \n"}}
	wantError(t, newTestGet(invalid, appRoot), semtypes.Int, "port", "failed to parse configuration file '"+testsConfig+"': TOML parse error: expected value but got \"\\n\"")

	sub := RootModule{Org: "testorg", Package: "app", Module: "app.sub"}
	inSub := fakePlatform{files: map[string]string{
		testsConfig: "level = 1\n",
		filepath.Join(sourceRoot, "modules", "sub", "tests", "Config.toml"): "level = 3\n",
	}}
	got, found, err := newTestGet(inSub, sub)(typeCtx(), semtypes.Intersect(semtypes.Int, semtypes.ValReadonly), "testorg", "app", "app.sub", "level")
	if err != nil || !found || got != int64(3) {
		t.Fatalf("level: got %v found=%v err=%v, want 3", got, found, err)
	}
}
