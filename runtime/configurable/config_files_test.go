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
	"path/filepath"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// These cases are Go tests rather than corpus tests because the corpus harness cannot set
// environment variables such as BAL_CONFIG_FILES.

func TestConfigFilesErrors(t *testing.T) {
	sep := string(filepath.ListSeparator)
	badFile := fakePlatform{
		files: map[string]string{inWorkDir("a.toml"): "port = 1\n", inWorkDir("bad.toml"): "port ="},
		env:   map[string]string{"BAL_CONFIG_FILES": "a.toml" + sep + "bad.toml"},
	}
	wantError(t, newGet(badFile), semtypes.Int, "port", "failed to parse configuration file 'bad.toml': TOML parse error: expected value but got \"\"")

	abs := filepath.Join(t.TempDir(), "b.toml")
	clash := fakePlatform{
		files: map[string]string{
			inWorkDir("a.toml"): "port = 1\n",
			abs:                 "x = 2\n[testorg.app]\nx = 3\n",
		},
		env: map[string]string{"BAL_CONFIG_FILES": sep + "a.toml" + sep + sep + abs + sep},
	}
	wantError(t, newGet(clash), semtypes.Int, "x", "configurable variable 'x' is given more than once in "+abs+": 'x', 'testorg.app.x'")
}
