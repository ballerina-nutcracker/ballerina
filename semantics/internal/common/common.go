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

package common

import (
	"fmt"
	"maps"
	"slices"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// AnnotationVarPrefix starts the name of each module variable that holds an annotation value that is not constant.
const AnnotationVarPrefix = "$annotation$"

// ClassFieldDescriptor returns the descriptor of a field declared in a class
// or service body, whose type is ty.
func ClassFieldDescriptor(field *ast.BLangVariable, ty semtypes.SemType) model.FieldDescriptor {
	var flags model.FieldDescriptorFlag
	if field.IsFinal() {
		flags |= model.FieldDescriptorFinal
	}
	if field.Expr != nil {
		flags |= model.FieldDescriptorHasDefault
	}
	fd := model.NewFieldDescriptor(field.Name.GetValue(), flags, field.IsPublic())
	fd.SetMemberType(ty)
	return fd
}

func IsSelfFieldAccess(n *ast.BLangFieldBaseAccess) bool {
	varRef, ok := n.Expr.(*ast.BLangVarRef)
	return ok && n.PkgAlias == nil && varRef.VariableName.GetValue() == "self"
}

// AssignmentTargetError returns the reason a symbol of the given kind cannot be assigned to, if any.
func AssignmentTargetError(kind model.SymbolKind) (string, bool) {
	switch kind {
	case model.SymbolKindConstant:
		return "cannot assign to constant", true
	case model.SymbolKindParemeter:
		return "cannot assign to parameter", true
	case model.SymbolKindFunction:
		return "cannot assign to function", true
	case model.SymbolKindType:
		return "cannot assign to type", true
	case model.SymbolKindWorker:
		return "cannot assign to worker", true
	default:
		return "", false
	}
}

// IterableType returns object:Iterable. lang.object exports it as an alias of
// the distinct type that lang.__internal defines.
func IterableType(ctx *context.CompilerContext) (semtypes.SemType, bool) {
	ref, ok := ctx.LangLibDistinctTypeSymbol("lang.__internal", "Iterable")
	if !ok {
		return semtypes.SemType{}, false
	}
	return ctx.SymbolType(ref), true
}

// DeclaredNodes returns the nodes that declare a symbol. A declaration with a bad name declares none, so it has
// no type.
func DeclaredNodes[N ast.NodeWithSymbol](nodes []N) []N {
	return slices.DeleteFunc(slices.Clone(nodes), func(node N) bool { return !ast.SymbolIsSet(node) })
}

// DeclaredVariables returns the variables of the definitions that declare a symbol.
func DeclaredVariables(defs []*ast.BLangVariableDef) []*ast.BLangVariable {
	vars := make([]*ast.BLangVariable, 0, len(defs))
	for _, def := range defs {
		if ast.SymbolIsSet(def.Var) {
			vars = append(vars, def.Var)
		}
	}
	return vars
}

type NamedClassMethod struct {
	Name   string
	Method *ast.BLangFunction
}

func MethodsInResolutionOrder(methods map[string]*ast.BLangFunction) []NamedClassMethod {
	names := slices.Sorted(maps.Keys(methods))
	result := make([]NamedClassMethod, len(names))
	for i, name := range names {
		result[i] = NamedClassMethod{Name: name, Method: methods[name]}
	}
	return result
}

// TableMemberKeyType is the type K a member access key must have on a table of static type containerTy: the key
// constraint, which is never for a keyless table, limited to plain data (spec §5.4.3, §6.11).
func TableMemberKeyType(ctx semtypes.Context, containerTy semtypes.SemType) semtypes.SemType {
	keyTy := nonEmptyRowKeyType(ctx, containerTy)
	// Intersecting a K that is already anydata gives the same type, but one that prints as an intersection.
	if anydata := semtypes.CreateAnydata(ctx); !semtypes.IsSubtype(ctx, keyTy, anydata) {
		return semtypes.Intersect(keyTy, anydata)
	}
	return keyTy
}

// nonEmptyRowKeyType is the key constraint of containerTy without the key field types that only empty members of its
// row type have. The table type itself keeps them, since it is built before emptiness can be checked.
func nonEmptyRowKeyType(ctx semtypes.Context, containerTy semtypes.SemType) semtypes.SemType {
	keyTy := semtypes.TableKeyConstraint(ctx, containerTy)
	keyFields, ok := semtypes.TableKeySequence(ctx, containerTy)
	if !ok {
		return keyTy
	}
	members := semtypes.MappingAlternatives(ctx, semtypes.TableRowType(ctx, containerTy))
	rowTy := semtypes.Never
	pruned := false
	for _, member := range members {
		if semtypes.IsEmpty(ctx, member.Type()) {
			pruned = true
			continue
		}
		rowTy = semtypes.Union(rowTy, member.Type())
	}
	if !pruned || semtypes.IsNever(rowTy) {
		return keyTy
	}
	rowKeyTy := semtypes.TableKeyConstraint(ctx, semtypes.TableContainingKeySpecifier(ctx, rowTy, keyFields))
	if semtypes.IsSubtype(ctx, rowKeyTy, keyTy) {
		return rowKeyTy
	}
	return semtypes.Intersect(keyTy, rowKeyTy)
}

//shallow:allow shared semantic predicate keeps the definition of numeric types consistent across stages
func IsNumericType(ctx semtypes.Context, ty semtypes.SemType) bool {
	return semtypes.IsSubtype(ctx, ty, semtypes.Number)
}

func MapQuerySelectExpectedType(env semtypes.Env) semtypes.SemType {
	return mapQuerySelectExpectedTypeWithValue(env, semtypes.Union(semtypes.Any, semtypes.Error))
}

func QuerySelectExpectedType(ctx semtypes.Context, env semtypes.Env, queryConstructType ast.TypeKind, expectedType semtypes.SemType) semtypes.SemType {
	switch queryConstructType {
	case ast.TypeKindNone:
		return listQuerySelectExpectedType(ctx, expectedType)
	case ast.TypeKindMap:
		return mapQuerySelectExpectedTypeFromQueryExpectedType(ctx, env, expectedType)
	default:
		return semtypes.SemType{}
	}
}

func listQuerySelectExpectedType(ctx semtypes.Context, expectedType semtypes.SemType) semtypes.SemType {
	if semtypes.IsZero(expectedType) {
		return semtypes.SemType{}
	}
	listTy := semtypes.Intersect(expectedType, semtypes.List)
	if semtypes.IsEmpty(ctx, listTy) {
		return semtypes.SemType{}
	}
	memberTypes := semtypes.ListAllMemberTypesInner(ctx, listTy)
	result := semtypes.Never
	for _, memberTy := range memberTypes.Types {
		result = semtypes.Union(result, memberTy)
	}
	if semtypes.IsEmpty(ctx, result) {
		return semtypes.SemType{}
	}
	return result
}

func mapQuerySelectExpectedTypeFromQueryExpectedType(ctx semtypes.Context, env semtypes.Env, expectedType semtypes.SemType) semtypes.SemType {
	if semtypes.IsZero(expectedType) {
		return semtypes.SemType{}
	}
	mappingTy := semtypes.Intersect(expectedType, semtypes.Mapping)
	if semtypes.IsEmpty(ctx, mappingTy) {
		return semtypes.SemType{}
	}
	valueTy := semtypes.MappingMemberTypeInnerValProj(ctx, mappingTy, semtypes.String)
	if semtypes.IsSubtype(ctx, semtypes.CreateAnydata(ctx), valueTy) {
		return semtypes.SemType{}
	}
	return mapQuerySelectExpectedTypeWithValue(env, valueTy)
}

func mapQuerySelectExpectedTypeWithValue(env semtypes.Env, valueTy semtypes.SemType) semtypes.SemType {
	ld := semtypes.NewListDefinition()
	return ld.Define(env, []semtypes.SemType{semtypes.String, valueTy})
}

// StaticMappingKeyName reads a mapping key that is known without evaluation,
// reporting no diagnostic for a key of any other shape.
func StaticMappingKeyName(key *ast.BLangMappingKey) (string, bool) {
	if key.Kind == ast.MappingKeyComputed {
		return "", false
	}
	switch expr := key.Expr.(type) {
	case *ast.BLangLiteral:
		name, ok := expr.Value.(string)
		return name, ok
	case *ast.BLangVarRef:
		return expr.VariableName.GetValue(), true
	default:
		return "", false
	}
}

// MappingKeyName returns the field name of a literal or identifier key. A
// computed key has no static name; its value is only known at runtime.
func MappingKeyName(ctx *context.CompilerContext, key *ast.BLangMappingKey) (string, bool) {
	if key.Kind == ast.MappingKeyComputed {
		ctx.InternalError("computed mapping key has no static name", key.GetPosition())
		return "", false
	}
	if name, ok := StaticMappingKeyName(key); ok {
		return name, true
	}
	ctx.InternalError(fmt.Sprintf("unexpected record key expression type: %T", key.Expr), key.GetPosition())
	return "", false
}

// ComputedMappingFieldType returns the type inherentType requires for the value of a computed name
// field whose key has type keyTy. A key that is not a string is an error reported on the key; the
// value is then resolved as if the key were any string so that no follow-on error is reported.
func ComputedMappingFieldType(cx semtypes.Context, inherentType, keyTy semtypes.SemType) semtypes.SemType {
	if !semtypes.IsSubtype(cx, keyTy, semtypes.String) {
		keyTy = semtypes.String
	}
	return semtypes.MappingMemberTypeInnerValProj(cx, inherentType, keyTy)
}

func FormatIncompatibleTypeMessage(ctx semtypes.Context, expectedType, actualType semtypes.SemType) string {
	return fmt.Sprintf("incompatible type: expected %s, got %s", semtypes.ToString(ctx, expectedType), semtypes.ToString(ctx, actualType))
}

func FormatMissingFillerMessage(ctx semtypes.Context, index int, memberType semtypes.SemType) string {
	return fmt.Sprintf("missing required member at index %d: type '%s' has no filler value", index, semtypes.ToString(ctx, memberType))
}

var TemplateInsertionAllowedTypes = semtypes.Diff(semtypes.SimpleOrString, semtypes.Nil)

func XMLTemplateInsertionAllowedTypes(kind ast.XMLTemplateInsertionKind) semtypes.SemType {
	if kind == ast.XMLTemplateInsertionKindContent {
		return semtypes.Union(TemplateInsertionAllowedTypes, semtypes.XML)
	}
	return TemplateInsertionAllowedTypes
}
