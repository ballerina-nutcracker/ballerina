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

package value

import (
	"github.com/ballerina-nutcracker/ballerina/runtime"
	"github.com/ballerina-nutcracker/ballerina/runtime/extern"
	"github.com/ballerina-nutcracker/ballerina/values"
)

const (
	orgName    = "ballerina"
	moduleName = "lang.value"
)

func init() {
	runtime.RegisterModuleInitializer(initValueModule)
}

func initValueModule(rt *runtime.Runtime) {
	runtime.RegisterExternFunction(rt, orgName, moduleName, "clone", clone)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "cloneReadOnly", cloneReadOnly)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "cloneWithType", cloneWithType)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "fromJsonWithType", fromJSONWithType)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "toString", func(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
		return values.String(args[0], make(map[uintptr]bool)), nil
	})
	runtime.RegisterExternFunction(rt, orgName, moduleName, "toBalString", toBalString)
}

func clone(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	return values.Clone(args[0]), nil
}

func cloneReadOnly(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	return values.CloneReadOnly(args[0]), nil
}

func cloneWithType(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	td := args[1].(*values.TypeDesc)
	result, convErr := values.CloneWithType(ctx.TypeCtx(), args[0], td.Constraint())
	if convErr != nil {
		return convErr, nil
	}
	return result, nil
}

func fromJSONWithType(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	td := args[1].(*values.TypeDesc)
	result, convErr := values.FromJSONWithType(ctx.TypeCtx(), args[0], td.Constraint())
	if convErr != nil {
		return convErr, nil
	}
	return result, nil
}

func toBalString(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	return values.BalString(args[0], make(map[uintptr]bool)), nil
}
