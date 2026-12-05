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
	"github.com/ballerina-nutcracker/ballerina/values"
	"strings"
	"testing"
)

// -Ckey=value arguments give scalar and xml values and take precedence over TOML.
func TestCommandLine(t *testing.T) {
	none := fakePlatform{}
	wantValue(t, newGet(none, "-Cport=42"), semtypes.Int, "port", int64(42))
	wantValue(t, newGet(none, "-Cflag=TRUE"), semtypes.Boolean, "flag", true)
	wantValue(t, newGet(none, "-Cd=1.10"), semtypes.Decimal, "d", mustDecimal(t, "1.10"))
	wantValue(t, newGet(none, "-Cs=a=b"), semtypes.String, "s", "a=b")
	wantValue(t, newGet(none, "-Cport=1", "-Cport=2"), semtypes.Int, "port", int64(2))
	wantValue(t, newGet(none, "other", "-Cport=3", "--flag"), semtypes.Int, "port", int64(3))

	x, found, err := getRoot(t, newGet(none, "-Cx=<a/>"), semtypes.XML, "x")
	if err != nil || !found {
		t.Fatalf("xml: found=%v err=%v", found, err)
	}
	if !semtypes.IsSubtype(typeCtx(), values.SemTypeForValue(x), semtypes.ValReadonly) {
		t.Fatalf("xml value %v is not readonly", x)
	}

	wantError(t, newGet(none, "-Cport=1", "-Capp.port=2"), semtypes.Int, "port",
		"configurable variable 'port' is given more than once in command line arguments: 'port', 'app.port'")
	wantError(t, newGet(none, "-Cport=abc"), semtypes.Int, "port",
		"configurable variable 'port' is expected to be of type 'int', but found 'abc'")
	wantError(t, newGet(none, "-Cu=5"), semtypes.Union(semtypes.Int, semtypes.String), "u",
		"configurable variable 'u' is expected to be of type 'int|string', but found '5': ambiguous target types")
	wantError(t, newGet(none, "-Cport"), semtypes.Int, "port",
		"invalid command line argument '-Cport': expected -Ckey=value")

	_, _, err = getRoot(t, newGet(none, "-Cfood=x"), semtypes.Mapping, "food")
	if err == nil || !strings.HasPrefix(err.Error(), "value for configurable variable 'food' with type '") ||
		!strings.HasSuffix(err.Error(), "' is not supported as a command line argument") {
		t.Fatalf("mapping on the command line: got %v", err)
	}

	toml := fakePlatform{files: map[string]string{inWorkDir("Config.toml"): "port = 1\n"}}
	wantValue(t, newGet(toml, "-Cport=7"), semtypes.Int, "port", int64(7))
}
