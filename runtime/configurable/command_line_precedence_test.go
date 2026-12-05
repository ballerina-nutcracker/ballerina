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

// These cases are Go tests rather than corpus tests because the corpus harness
// (testharness.Run) calls NewGet with nil args, so a corpus test cannot pass -C arguments.

// The TOML documents are consulted only when no -C argument gives the variable, so a TOML
// error is reported only for variables the command line does not give.
func TestCommandLineBeforeTOMLError(t *testing.T) {
	t.Parallel()
	badToml := fakePlatform{files: map[string]string{inWorkDir("Config.toml"): "port ="}}
	get := newGet(badToml, "-Cport=7")
	wantValue(t, get, semtypes.Int, "port", int64(7))
	wantError(t, get, semtypes.Int, "x", "failed to parse configuration file 'Config.toml': TOML parse error: expected value but got \"\"")
}

// Nil in the variable's type does not make a -C argument ambiguous or unsupported.
func TestCommandLineNilable(t *testing.T) {
	t.Parallel()
	wantValue(t, newGet(fakePlatform{}, "-Cf=1.5"), semtypes.Union(semtypes.Float, semtypes.Nil), "f", 1.5)
}

// Text with decimal syntax whose value a decimal cannot represent is not a decimal.
func TestCommandLineDecimalOutOfRange(t *testing.T) {
	t.Parallel()
	wantError(t, newGet(fakePlatform{}, "-Cd=1E10000"), semtypes.Decimal, "d",
		"configurable variable 'd' is expected to be of type 'decimal', but found '1E10000'")
}
