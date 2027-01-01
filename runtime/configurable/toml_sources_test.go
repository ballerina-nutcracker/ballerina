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
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"path/filepath"
	"testing"
)

// BAL_CONFIG_FILES takes precedence over BAL_CONFIG_DATA, which takes precedence over ./Config.toml.
func TestTomlSources(t *testing.T) {
	sep := string(filepath.ListSeparator)
	files := fakePlatform{
		files: map[string]string{
			inWorkDir("a.toml"):      "port = 1\n",
			inWorkDir("b.toml"):      "port = 2\nx = 3\n",
			inWorkDir("Config.toml"): "port = 9\n",
		},
		env: map[string]string{"BAL_CONFIG_FILES": "a.toml" + sep + "b.toml"},
	}
	wantValue(t, newGet(files), semtypes.Int, "port", int64(1))
	wantValue(t, newGet(files), semtypes.Int, "x", int64(3))

	missing := fakePlatform{env: map[string]string{"BAL_CONFIG_FILES": "missing.toml"}}
	wantError(t, newGet(missing), semtypes.Int, "port", "configuration file 'missing.toml' not found")

	data := fakePlatform{
		files: map[string]string{inWorkDir("Config.toml"): "port = 9\n"},
		env:   map[string]string{"BAL_CONFIG_DATA": "port = 5\n"},
	}
	wantValue(t, newGet(data), semtypes.Int, "port", int64(5))

	both := fakePlatform{
		files: map[string]string{inWorkDir("a.toml"): "port = 1\n"},
		env:   map[string]string{"BAL_CONFIG_FILES": "a.toml", "BAL_CONFIG_DATA": "port = 5\nx = 4\n"},
	}
	wantValue(t, newGet(both), semtypes.Int, "port", int64(1))
	wantNotFound(t, newGet(both), semtypes.Int, "x")

	badData := fakePlatform{env: map[string]string{"BAL_CONFIG_DATA": "port ="}}
	wantError(t, newGet(badData), semtypes.Int, "port", "failed to parse BAL_CONFIG_DATA: TOML parse error: expected value but got \"\"")
}
