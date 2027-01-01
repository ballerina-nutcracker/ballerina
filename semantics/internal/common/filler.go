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

	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// FillerAvailable reports whether every object filler within f can be built by
// `new T()` (§5.9.1): ClassInitFunctionType is ok, its parameter list accepts the
// empty argument list, and its return type for that list contains no error.
// It recurses through ListFiller.Members; other fillers are available.
func FillerAvailable(ctx *context.CompilerContext, tyCtx semtypes.Context, f semtypes.Filler) bool {
	switch f := f.(type) {
	case semtypes.ObjectFiller:
		initFnTy, ok := ctx.ClassInitFunctionType(tyCtx, f.Type)
		return ok && initAcceptsNoArgs(tyCtx, ctx.GetTypeEnv(), initFnTy)
	case semtypes.ListFiller:
		for _, member := range f.Members {
			if !FillerAvailable(ctx, tyCtx, member) {
				return false
			}
		}
		return true
	case semtypes.SingleValueFiller, semtypes.MappingFiller, semtypes.TableFiller, semtypes.StreamFiller, semtypes.XMLFiller:
		return true
	default:
		ctx.InternalError(fmt.Sprintf("unexpected filler kind %T", f), diagnostics.Location{})
		return false
	}
}

// initAcceptsNoArgs reports whether an init method of type initFnTy accepts the
// empty argument list and its return type for that list contains no error.
func initAcceptsNoArgs(tyCtx semtypes.Context, env semtypes.Env, initFnTy semtypes.SemType) bool {
	ld := semtypes.NewListDefinition()
	emptyArgList := ld.Define(env, nil)
	paramListTy := semtypes.FunctionParamListType(tyCtx, initFnTy)
	if semtypes.IsZero(paramListTy) || !semtypes.IsSubtype(tyCtx, emptyArgList, paramListTy) {
		return false
	}
	retTy := semtypes.FunctionReturnType(tyCtx, initFnTy, emptyArgList)
	if semtypes.IsZero(retTy) {
		return false
	}
	return !semtypes.ContainsBasicType(retTy, semtypes.Error)
}
