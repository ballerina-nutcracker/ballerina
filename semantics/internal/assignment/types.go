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

package assignment

import "github.com/ballerina-nutcracker/ballerina/ast"

// typeDescriptor checks the defaults written in a type descriptor (deferred, typeDescriptorDefault). A default runs
// later, when a value is built or a function is called without it, so a type descriptor assigns nothing.
func (c *checker) typeDescriptor(before varSet, ty ast.BType) {
	switch ty := ty.(type) {
	case *ast.BLangReturnTypeDescriptor:
		c.typeDescriptor(before, ty.TypeDescriptor)
	case *ast.BLangRecordType:
		for _, field := range ty.FieldPtrs() {
			c.typeDescriptor(before, field.Type)
			if field.Default != nil {
				c.expression(before, field.Default.Expr)
			}
		}
		if ty.RestType != nil {
			c.typeDescriptor(before, ty.RestType)
		}
	case *ast.BLangFunctionType:
		c.signature(before, ty)
	case *ast.BLangObjectType:
		for member := range ty.Members() {
			switch member := member.(type) {
			case *ast.BObjectField:
				c.typeDescriptor(before, member.Ty)
			case *ast.BMethodDecl:
				c.signature(before, &member.BLangFunctionType)
			default:
				c.ctx.InternalError("unexpected object member", ty.GetPosition())
			}
		}
	case *ast.BLangArrayType:
		c.nestedType(before, ty.Elemtype)
	case *ast.BLangTupleTypeNode:
		for i := range ty.Members {
			if member, ok := ty.Members[i].TypeDesc.(ast.BType); ok {
				c.typeDescriptor(before, member)
			}
		}
		if ty.Rest != nil {
			c.typeDescriptor(before, ty.Rest)
		}
	case *ast.BLangUnionTypeNode:
		c.nestedType(before, *ty.Lhs())
		c.nestedType(before, *ty.Rhs())
	case *ast.BLangIntersectionTypeNode:
		c.nestedType(before, *ty.Lhs())
		c.nestedType(before, *ty.Rhs())
	case *ast.BLangErrorTypeNode:
		c.nestedType(before, ty.DetailType)
	case *ast.BLangConstrainedType:
		c.nestedType(before, ty.Constraint)
	case *ast.BLangStreamType:
		c.nestedType(before, ty.ValueType)
		c.nestedType(before, ty.CompletionType)
	case *ast.BLangTableType:
		c.nestedType(before, ty.Row)
		c.nestedType(before, ty.KeyConstraint)
	case *ast.BLangValueType, *ast.BLangBuiltInRefTypeNode, *ast.BLangUserDefinedType, *ast.BLangFiniteTypeNode:
		// These hold no defaults: the defaults of a type that a name refers to are checked where it is defined.
	default:
		c.ctx.InternalError("unexpected type descriptor", ty.GetPosition())
	}
}

func (c *checker) nestedType(before varSet, data ast.TypeData) {
	if ty, ok := data.TypeDescriptor.(ast.BType); ok {
		c.typeDescriptor(before, ty)
	}
}
