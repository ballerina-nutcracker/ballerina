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

package tablert

import (
	"github.com/ballerina-nutcracker/ballerina/runtime"
	"github.com/ballerina-nutcracker/ballerina/runtime/extern"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

const (
	orgName    = "ballerina"
	moduleName = "lang.table"
)

// tableToArray returns a native that lists a table's members in order, typed as an array of the table's row type.
// The list holds the table's own rows, so updating a member through it updates the table.
func tableToArray() extern.NativeFunc {
	membersTypes := semtypes.NewSemTypeCache()
	return func(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
		t := args[0].(values.Table)
		members := make([]values.BalValue, t.Len())
		for i := range members {
			members[i] = t.Member(i)
		}
		membersTy := membersTypes.GetOrBuild(t.SemType(), func() semtypes.SemType {
			ld := semtypes.NewListDefinition()
			return ld.Define(ctx.TypeEnv(), nil, semtypes.ListRest(semtypes.TableRowType(ctx.TypeCtx(), t.SemType())))
		})
		atomic := semtypes.ToListAtomicType(ctx.TypeEnv(), membersTy)
		return values.NewList(membersTy, atomic, false, nil, 0, members), nil
	}
}

func initTableModule(rt *runtime.Runtime) {
	runtime.RegisterExternFunction(rt, orgName, moduleName, "toArray", tableToArray())
}

func init() {
	runtime.RegisterModuleInitializer(initTableModule)
}
