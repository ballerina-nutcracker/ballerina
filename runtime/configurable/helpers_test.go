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
	"io/fs"
	"path/filepath"
	"reflect"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/decimal"
	"github.com/ballerina-nutcracker/ballerina/platform/pal"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

const workDir = "/w"

type fakePlatform struct {
	files map[string]string
	env   map[string]string
}

func (f fakePlatform) fs() pal.FS {
	return pal.FS{
		Getwd: func() (string, error) { return workDir, nil },
		ReadFile: func(path string) ([]byte, error) {
			content, ok := f.files[path]
			if !ok {
				return nil, fs.ErrNotExist
			}
			return []byte(content), nil
		},
	}
}

func (f fakePlatform) os() pal.OS {
	return pal.OS{
		GetEnv:  func(name string) string { return f.env[name] },
		ListEnv: func() map[string]string { return f.env },
	}
}

func inWorkDir(name string) string {
	return filepath.Join(workDir, name)
}

var appRoot = RootModule{Org: "testorg", Package: "app", Module: "app"}

type getFunc = func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error)

func newGet(f fakePlatform, args ...string) getFunc {
	return NewGet(f.fs(), f.os(), args, appRoot)
}

func typeCtx() semtypes.Context {
	return semtypes.ContextFrom(semtypes.CreateTypeEnv())
}

// getRoot reads root-module variable name of testorg/app as ty.
func getRoot(t *testing.T, get getFunc, ty semtypes.SemType, name string) (values.BalValue, bool, error) {
	t.Helper()
	return get(typeCtx(), semtypes.Intersect(ty, semtypes.ValReadonly), "testorg", "app", "app", name)
}

func wantValue(t *testing.T, get getFunc, ty semtypes.SemType, name string, want values.BalValue) {
	t.Helper()
	got, found, err := getRoot(t, get, ty, name)
	if err != nil || !found {
		t.Fatalf("%s: got found=%v err=%v, want value %v", name, found, err, want)
	}
	if d, ok := want.(*decimal.Decimal); ok {
		gd, ok := got.(*decimal.Decimal)
		if !ok || gd.String() != d.String() {
			t.Fatalf("%s: got %#v, want decimal %s", name, got, d.String())
		}
		return
	}
	if !reflect.DeepEqual(got, want) {
		t.Fatalf("%s: got %#v, want %#v", name, got, want)
	}
}

func wantError(t *testing.T, get getFunc, ty semtypes.SemType, name, want string) {
	t.Helper()
	_, _, err := getRoot(t, get, ty, name)
	if err == nil || err.Error() != want {
		t.Fatalf("%s: got error %v, want %q", name, err, want)
	}
}

func wantNotFound(t *testing.T, get getFunc, ty semtypes.SemType, name string) {
	t.Helper()
	got, found, err := getRoot(t, get, ty, name)
	if err != nil || found {
		t.Fatalf("%s: got %v found=%v err=%v, want not found", name, got, found, err)
	}
}

func mustDecimal(t *testing.T, s string) *decimal.Decimal {
	t.Helper()
	d, err := decimal.FromLiteral(s)
	if err != nil {
		t.Fatalf("decimal %s: %v", s, err)
	}
	return d
}
