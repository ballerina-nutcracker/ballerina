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
	"reflect"
	"strings"
	"testing"
)

// A variable may be named without its module only in the root module, and without its org only in the root package.
func TestSpellings(t *testing.T) {
	tests := []struct {
		root                RootModule
		org, pkg, mod, name string
		want                []string
	}{
		{appRoot, "testorg", "app", "app", "port", []string{"port", "app.port", "testorg.app.port"}},
		{appRoot, "testorg", "app", "app.sub", "x", []string{"app.sub.x", "testorg.app.sub.x"}},
		{appRoot, "deporg", "lib", "lib", "y", []string{"deporg.lib.y"}},
		{RootModule{Org: "$anon", Package: "p1", Module: "p1"}, "$anon", "p1", "p1", "port", []string{"port", "p1.port", "$anon.p1.port"}},
	}
	for _, tt := range tests {
		var got []string
		for _, spelling := range spellingsFor(tt.root, tt.org, tt.pkg, tt.mod, tt.name) {
			got = append(got, strings.Join(spelling, "."))
		}
		if !reflect.DeepEqual(got, tt.want) {
			t.Errorf("spellings of %s/%s:%s: got %v, want %v", tt.org, tt.mod, tt.name, got, tt.want)
		}
	}

	dep := fakePlatform{files: map[string]string{inWorkDir("Config.toml"): "[deporg.lib]\ny = 3\n"}}
	got, found, err := newGet(dep)(typeCtx(), semtypes.Int, "deporg", "lib", "lib", "y")
	if err != nil || !found || got != int64(3) {
		t.Fatalf("dependency variable: got %v found=%v err=%v, want 3", got, found, err)
	}
}
