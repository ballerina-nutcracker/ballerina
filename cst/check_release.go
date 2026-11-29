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

//go:build !debug

package cst

// assertType checks, in debug builds, that an accessor is called on a node of its node type. An
// accessor on an absent node returns the zero Node in both build modes.
func assertType(Node, NodeType) {}

// assertKind checks, in debug builds, that a constructor is called with a kind of its node type.
func assertKind(SyntaxKind, NodeType) {}

// assertBuilderType checks, in debug builds, that a Builder getter is called on a node of its
// node type. A getter on an absent node returns the zero TransientNode in both build modes.
func assertBuilderType(TransientNode, NodeType) {}
