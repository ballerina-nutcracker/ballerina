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

//go:build debug

package cst

import "fmt"

// assertType panics when an accessor of node type typ is called on a present node of another
// node type. An accessor on an absent node returns the zero Node, as in release builds.
func assertType(n Node, typ NodeType) {
	if n.IsPresent() && TypeOf(n.kind) != typ {
		panic(fmt.Sprintf("cst: accessor of node type %d called on a %s", typ, n.kind)) //nolint:forbidigo // a debug-build assertion of the spec: a kind used with the wrong node type is a parser defect
	}
}

// assertKind panics when a constructor of node type typ is called with a kind of another type.
func assertKind(kind SyntaxKind, typ NodeType) {
	if TypeOf(kind) != typ {
		panic(fmt.Sprintf("cst: constructor of node type %d called with kind %s", typ, kind)) //nolint:forbidigo // a debug-build assertion of the spec: a kind used with the wrong node type is a parser defect
	}
}

// assertBuilderType panics when a Builder getter of node type typ is called on a present node of
// another node type. A getter on an absent node returns the zero TransientNode, as in release builds.
func assertBuilderType(n TransientNode, typ NodeType) {
	if n.IsPresent() && TypeOf(n.kind) != typ {
		panic(fmt.Sprintf("cst: Builder getter of node type %d called on a %s", typ, n.kind)) //nolint:forbidigo // a debug-build assertion of the spec: a kind used with the wrong node type is a parser defect
	}
}
