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

// FloatValueNode holds a floating-point value.
type FloatValueNode struct {
	scalarValueNode[float64]
	lexeme string
}

// NewFloatValueNode creates a float node; lexeme is the literal as written.
func NewFloatValueNode(value float64, lexeme string, loc diagnostics.Location) *FloatValueNode {
	return &FloatValueNode{scalarValueNode[float64]{value: value, loc: loc}, lexeme}
}

func (n *FloatValueNode) Kind() TomlType { return TypeFloat }

// Lexeme returns the literal as written, including any sign and underscores.
func (n *FloatValueNode) Lexeme() string { return n.lexeme }
