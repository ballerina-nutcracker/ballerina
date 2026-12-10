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
	"strings"
	"testing"
)

// BAL_CONFIG_VAR_ environment variables give scalar values and take precedence over -C arguments.
func TestEnvVariables(t *testing.T) {
	env := fakePlatform{env: map[string]string{"BAL_CONFIG_VAR_PORT": "8"}}
	wantValue(t, newGet(env, "-Cport=7"), semtypes.Int, "port", int64(8))

	sub := fakePlatform{env: map[string]string{"BAL_CONFIG_VAR_APP_SUB_X": "1"}}
	got, found, err := newGet(sub)(typeCtx(), semtypes.Int, "testorg", "app", "app.sub", "x")
	if err != nil || !found || got != int64(1) {
		t.Fatalf("submodule env variable: got %v found=%v err=%v, want 1", got, found, err)
	}

	clash := fakePlatform{env: map[string]string{"BAL_CONFIG_VAR_PORT": "1", "BAL_CONFIG_VAR_APP_PORT": "2"}}
	wantError(t, newGet(clash), semtypes.Int, "port",
		"configurable variable 'port' is given more than once in environment variables: 'BAL_CONFIG_VAR_PORT', 'BAL_CONFIG_VAR_APP_PORT'")

	record := fakePlatform{env: map[string]string{"BAL_CONFIG_VAR_FOOD": "x"}}
	_, _, err = getRoot(t, newGet(record), semtypes.Mapping, "food")
	if err == nil || !strings.HasSuffix(err.Error(), "' is not supported as an environment variable") {
		t.Fatalf("mapping in an environment variable: got %v", err)
	}
}
