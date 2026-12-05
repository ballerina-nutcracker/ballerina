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
	"testing"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// These cases are Go tests rather than corpus tests because the corpus harness cannot set
// environment variables.

// An environment variable whose text is not a value of the variable's type is an error, even
// when a -C argument gives a valid value.
func TestEnvVariableNotOfType(t *testing.T) {
	t.Parallel()
	env := fakePlatform{env: map[string]string{"BAL_CONFIG_VAR_PORT": "abc"}}
	wantError(t, newGet(env, "-Cport=7"), semtypes.Int, "port",
		"configurable variable 'port' is expected to be of type 'int', but found 'abc'")
}

// An environment variable that is set but empty gives the empty string, like an empty -C
// argument, so the next source is not consulted.
func TestEmptyEnvVariable(t *testing.T) {
	t.Parallel()
	env := fakePlatform{env: map[string]string{"BAL_CONFIG_VAR_NAME": "", "BAL_CONFIG_VAR_PORT": ""}}
	wantValue(t, newGet(env, "-Cname=x"), semtypes.String, "name", "")
	wantError(t, newGet(env, "-Cport=7"), semtypes.Int, "port",
		"configurable variable 'port' is expected to be of type 'int', but found ''")
}
