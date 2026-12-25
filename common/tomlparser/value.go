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

import "github.com/ballerina-nutcracker/ballerina/common/tomlparser/internal/ast"

// Kind is the kind of a TOML value.
type Kind int

const (
	KindString Kind = iota
	KindInteger
	KindFloat
	KindBoolean
	KindArray
	KindTable
)

// Value is a read-only view of a parsed TOML value. Tables, inline tables and the
// document root are KindTable; arrays and arrays of tables are KindArray.
type Value struct {
	// node is never a *ast.KeyValueNode: Get unwraps it to its value.
	node ast.Node
}

// Root returns the document's root table.
func (t *Toml) Root() Value {
	return Value{t.root}
}

// Kind returns the kind of the value.
func (v Value) Kind() Kind {
	switch v.node.(type) {
	case *ast.StringValueNode:
		return KindString
	case *ast.IntValueNode:
		return KindInteger
	case *ast.FloatValueNode:
		return KindFloat
	case *ast.BoolValueNode:
		return KindBoolean
	case *ast.ArrayValueNode, *ast.TableArrayNode:
		return KindArray
	case *ast.TableNode, *ast.InlineTableValueNode:
		return KindTable
	default:
		panic("unexpected TOML node")
	}
}

// Lexeme returns the literal as written for KindInteger and KindFloat, and "" otherwise.
func (v Value) Lexeme() string {
	switch n := v.node.(type) {
	case *ast.IntValueNode:
		return n.Lexeme()
	case *ast.FloatValueNode:
		return n.Lexeme()
	default:
		return ""
	}
}

// String returns the decoded string of a KindString value.
func (v Value) String() string {
	return v.node.(*ast.StringValueNode).Value()
}

// Int returns the value of a KindInteger value.
func (v Value) Int() int64 {
	return v.node.(*ast.IntValueNode).Value()
}

// Float returns the value of a KindFloat value.
func (v Value) Float() float64 {
	return v.node.(*ast.FloatValueNode).Value()
}

// Bool returns the value of a KindBoolean value.
func (v Value) Bool() bool {
	return v.node.(*ast.BoolValueNode).Value()
}

// Elements returns the elements of a KindArray value, in order.
func (v Value) Elements() []Value {
	switch n := v.node.(type) {
	case *ast.ArrayValueNode:
		elements := make([]Value, len(n.Elements()))
		for i, e := range n.Elements() {
			elements[i] = Value{e}
		}
		return elements
	case *ast.TableArrayNode:
		elements := make([]Value, len(n.Children()))
		for i, child := range n.Children() {
			elements[i] = Value{child}
		}
		return elements
	default:
		panic("Elements called on a non-array TOML value")
	}
}

// Keys returns the keys of a KindTable value, in insertion order.
func (v Value) Keys() []string {
	switch n := v.node.(type) {
	case *ast.TableNode:
		return n.Keys()
	case *ast.InlineTableValueNode:
		return n.Keys()
	default:
		panic("Keys called on a non-table TOML value")
	}
}

// Get returns the entry for key of a KindTable value, and whether it exists.
func (v Value) Get(key string) (Value, bool) {
	var entry ast.TopLevelNode
	var ok bool
	switch n := v.node.(type) {
	case *ast.TableNode:
		entry, ok = n.Entries()[key]
	case *ast.InlineTableValueNode:
		entry, ok = n.Entries()[key]
	default:
		panic("Get called on a non-table TOML value")
	}
	if !ok {
		return Value{}, false
	}
	if kv, isKeyValue := entry.(*ast.KeyValueNode); isKeyValue {
		return Value{kv.Value()}, true
	}
	return Value{entry}, true
}
