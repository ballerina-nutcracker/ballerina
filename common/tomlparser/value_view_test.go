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

package tomlparser

import (
	"reflect"
	"testing"
)

// The Value view keeps table keys in document order and number lexemes as written.
func TestValueView(t *testing.T) {
	doc, err := ReadString("b = 2\na = 1.50\n[[t]]\nx = \"s\"\n[[t]]\nx = \"u\"\n")
	if err != nil {
		t.Fatal(err)
	}
	root := doc.Root()
	if root.Kind() != KindTable {
		t.Fatalf("root kind: got %v, want KindTable", root.Kind())
	}
	if got := root.Keys(); !reflect.DeepEqual(got, []string{"b", "a", "t"}) {
		t.Fatalf("root keys: got %v, want [b a t]", got)
	}
	b, _ := root.Get("b")
	if b.Kind() != KindInteger || b.Int() != 2 || b.Lexeme() != "2" {
		t.Fatalf("b: got kind %v int %d lexeme %q", b.Kind(), b.Int(), b.Lexeme())
	}
	a, _ := root.Get("a")
	if a.Kind() != KindFloat || a.Lexeme() != "1.50" || a.Float() != 1.5 {
		t.Fatalf("a: got kind %v lexeme %q float %v", a.Kind(), a.Lexeme(), a.Float())
	}
	tables, _ := root.Get("t")
	if tables.Kind() != KindArray || len(tables.Elements()) != 2 {
		t.Fatalf("t: got kind %v with %d elements, want an array of 2", tables.Kind(), len(tables.Elements()))
	}
	for i, want := range []string{"s", "u"} {
		row := tables.Elements()[i]
		x, ok := row.Get("x")
		if row.Kind() != KindTable || !ok || x.Kind() != KindString || x.String() != want {
			t.Fatalf("t[%d]: got kind %v, x %v (%v)", i, row.Kind(), x.String(), ok)
		}
	}
	if _, ok := root.Get("missing"); ok {
		t.Fatal("missing key reported present")
	}
}
