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

package compile

import (
	"reflect"
	"testing"
)

func TestPackageDriver_RecoversFromSymbolErrors(t *testing.T) {
	t.Parallel()
	for _, tc := range []struct {
		name, source string
	}{
		{"variable-reference", `function f() { int x = missing; }`},
		{"type-name", `function f() { Missing x = 1; }`},
		{"type-name-with-unnamed-function-type-parameter", "type F function (int) returns int;\nfunction f() { Missing x = 1; }"},
		{"unknown-prefix", `function f() { foo:Bar x = 1; }`},
		{"langlib-type-name", `function f() { string:Nope x = 1; }`},
		{"imported-type-in-union", "import ballerina/io;\nfunction f() { io:Foo|int x = 1; }"},
		{"function-as-type", `function f(f a) {}`},
		{"variable-as-type", "int value = 1;\nfunction f(value a) { break; }"},
		{"undefined-call", `function f() { foo(); int x = 1; }`},
		{"duplicate-variable", "int x = 1;\nint x = 2;"},
		{"duplicate-constant", "const X = 1;\nconst X = 2;"},
		{"duplicate-parameter", `function f(int p, int p) {}`},
		{"duplicate-dependent-parameter", `function conv(typedesc<anydata> td, int p, int p) returns td {}`},
		{"duplicate-function-type-parameter", `type F function (Missing p, int p) returns int;`},
		{"duplicate-function", duplicateTopLevelSource},
		{"duplicate-type", "type T int;\ntype T string;"},
		{"duplicate-xmlns", `xmlns "https://example.com/one" as prefix; xmlns "https://example.com/two" as prefix;`},
	} {
		t.Run(tc.name, func(t *testing.T) {
			t.Parallel()
			ps := newDriverOnlyProjectService(t)
			u := tempFileURI(t, "main.bal")
			applyOpen(t, ps, u, tc.source)
			_, pkg := currentPackage(t, ps, u)
			module := pkg.DefaultModule()
			pd := newPackageDriver(pkg, ps.OpenText, nil, nil)
			pd.loadImplicitLangLibs()
			pd.loadResolvedDependencySymbols()
			d := pd.driverFor(module)
			d.advanceTo(stageSymbolResolved, module, pd.resolutionInputFor(module))
			before := d.publishableDiagnostics()
			if len(before) == 0 || d.symbolResolutionUsable {
				t.Fatalf("expected symbol errors, got %v", before)
			}

			pd.advanceAll(stageCFGAnalyzed)
			if got := d.currentStage(); got != stageLocalTypeResolved {
				t.Errorf("reached stage %v, want stageLocalTypeResolved", got)
			}
			if _, published := pd.publicSymbols[packageIdentifierFor(module)]; published {
				t.Error("published exports from a module with symbol errors")
			}
			if after := d.publishableDiagnostics(); !reflect.DeepEqual(before, after) {
				t.Errorf("publishable diagnostics changed after symbol resolution: before %v; after %v", before, after)
			}
		})
	}
}

func TestModuleDriver_RecordsClassesWithUndefinedTypes(t *testing.T) {
	t.Parallel()
	const source = `
class Field { Missing f = 1; }
class MethodParameter { function put(Missing a) {} }
class MethodReturn { function get() returns Missing { panic error("x"); } }
class Init { function init(Missing a) {} }
client class Remote { remote function send(Missing a) {} }
client class ResourceParameter { resource function get items(Missing id) {} }
client class ResourcePath { resource function get items/[Missing id]() {} }
class Referrer { Field? held = (); }
class Plain { int g = 1; function put(int a) {} }
`
	ps := newDriverOnlyProjectService(t)
	u := tempFileURI(t, "main.bal")
	applyOpen(t, ps, u, source)
	_, pkg := currentPackage(t, ps, u)
	module := pkg.DefaultModule()
	pd := newPackageDriver(pkg, ps.OpenText, nil, nil)
	pd.loadImplicitLangLibs()
	pd.loadResolvedDependencySymbols()
	d := pd.driverFor(module)
	d.advanceTo(stageSymbolResolved, module, pd.resolutionInputFor(module))

	recorded := make(map[string]bool)
	for _, class := range d.pkgNode.ClassDefinitions {
		recorded[class.Name.GetValue()] = d.undefinedTypes[class.Symbol()]
	}
	want := map[string]bool{
		"Field": true, "MethodParameter": true, "MethodReturn": true, "Init": true, "Remote": true,
		"ResourceParameter": true, "ResourcePath": true, "Referrer": true, "Plain": false,
	}
	if !reflect.DeepEqual(recorded, want) {
		t.Errorf("recorded classes = %v, want %v", recorded, want)
	}
}
