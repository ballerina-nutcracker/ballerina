/*
 * Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
 *
 * WSO2 LLC. licenses this file to you under the Apache License,
 * Version 2.0 (the "License"); you may not use this file except
 * in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 */

package ast

import "github.com/ballerina-nutcracker/ballerina/tools/diagnostics"

// IntValueNode holds an integer value (decimal, hex, octal, or binary).
type IntValueNode struct {
	scalarValueNode[int64]
	lexeme string
}

// NewIntValueNode creates an integer node; lexeme is the literal as written.
func NewIntValueNode(value int64, lexeme string, loc diagnostics.Location) *IntValueNode {
	return &IntValueNode{scalarValueNode[int64]{value: value, loc: loc}, lexeme}
}

func (n *IntValueNode) Kind() TomlType { return TypeInteger }

// Lexeme returns the literal as written, including any sign and underscores.
func (n *IntValueNode) Lexeme() string { return n.lexeme }
