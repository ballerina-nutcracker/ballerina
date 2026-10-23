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

package array

import (
	"encoding/base64"
	"encoding/hex"
	"fmt"
	"sort"

	"github.com/ballerina-nutcracker/ballerina/runtime"
	"github.com/ballerina-nutcracker/ballerina/runtime/extern"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

const (
	orgName    = "ballerina"
	moduleName = "lang.array"
)

func arrayLength(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	return int64(list.Len()), nil
}

func arrayToBase64(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	data := list.ToByteSlice()
	return base64.StdEncoding.EncodeToString(data), nil
}

func arrayToBase16(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	data := list.ToByteSlice()
	return hex.EncodeToString(data), nil
}

func arrayFromBase64(byteArrTy semtypes.SemType) extern.NativeFunc {
	return func(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
		s := args[0].(string)
		data, err := base64.StdEncoding.DecodeString(s)
		if err != nil {
			return values.NewError(semtypes.Error, "failed to decode base64 string", nil, "", nil), nil
		}
		return values.ByteSliceToList(byteArrTy, ctx.TypeEnv(), data), nil
	}
}

func arrayFromBase16(byteArrTy semtypes.SemType) extern.NativeFunc {
	return func(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
		s := args[0].(string)
		data, err := hex.DecodeString(s)
		if err != nil {
			return values.NewError(semtypes.Error, "failed to decode base16 string", nil, "", nil), nil
		}
		return values.ByteSliceToList(byteArrTy, ctx.TypeEnv(), data), nil
	}
}

func arrayPush(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	list.Append(ctx.TypeCtx(), args[1:]...)
	return nil, nil
}

func arrayMap(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	source := args[0].(*values.List)
	callback := args[1].(*values.Function)
	memberTy := semtypes.ListProj(ctx.TypeCtx(), source.Type, semtypes.Int)
	argListDef := semtypes.NewListDefinition()
	argListTy := argListDef.Define(ctx.TypeEnv(), []semtypes.SemType{memberTy},
		semtypes.ListMutability(semtypes.CellMutabilityNone))
	var resultMemberTy semtypes.SemType
	if semtypes.IsNever(memberTy) {
		resultMemberTy = semtypes.FunctionReturnType(ctx.TypeCtx(), callback.Type, semtypes.FunctionParamListType(ctx.TypeCtx(), callback.Type))
	} else {
		resultMemberTy = semtypes.FunctionReturnType(ctx.TypeCtx(), callback.Type, argListTy)
	}

	items := make([]values.BalValue, source.Len())
	callbackArgs := make([]values.BalValue, 1)
	for i := range source.Len() {
		callbackArgs[0] = source.Get(i)
		result, err := ctx.InvokeFunctionValue(callback, callbackArgs)
		if err != nil {
			return nil, err
		}
		items[i] = result
	}

	return newArrayOf(ctx, resultMemberTy, items), nil
}

// newArrayOf returns a new mutable array of memberTy holding items.
func newArrayOf(ctx *extern.Context, memberTy semtypes.SemType, items []values.BalValue) *values.List {
	resultDef := semtypes.NewListDefinition()
	resultTy := resultDef.Define(ctx.TypeEnv(), nil, semtypes.ListRest(memberTy))
	atomic := semtypes.ToListAtomicType(ctx.TypeEnv(), resultTy)
	filler, _ := values.FillerFactoryFor(ctx.TypeCtx(), memberTy)
	return values.NewList(resultTy, atomic, false, filler, 0, items)
}

// arrayIndexOf returns nil (no match) once startIndex reaches the list's
// length, before the loop below ever indexes into it.
func arrayIndexOf(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	val := args[1]
	startIndex := args[2].(int64)
	if startIndex < 0 {
		message := fmt.Sprintf("invalid array index: %d", startIndex)
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	if startIndex >= int64(list.Len()) {
		return nil, nil
	}
	for i := int(startIndex); i < list.Len(); i++ {
		if values.DeepEquals(list.Get(i), val) {
			return int64(i), nil
		}
	}
	return nil, nil
}

func arrayRemove(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	index := args[1].(int64)
	if index < 0 || index >= int64(list.Len()) {
		message := fmt.Sprintf("invalid array index: %d", index)
		panic(values.NewError(semtypes.Error, message, nil, "", nil))
	}
	return list.RemoveAt(ctx.TypeCtx(), int(index)), nil
}

func arrayRemoveAll(_ *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	list.Clear()
	return nil, nil
}

func arrayPop(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	return removeEnd(ctx, list, list.Len()-1), nil
}

func arrayShift(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	return removeEnd(ctx, args[0].(*values.List), 0), nil
}

func removeEnd(ctx *extern.Context, list *values.List, index int) values.BalValue {
	if list.Len() == 0 {
		// Report a readonly or fixed-length list as such, not as an index error.
		list.CheckResizable()
		panic(values.NewError(semtypes.Error, fmt.Sprintf("array index out of range: index: %d, size: 0", index), nil, "", nil))
	}
	return list.RemoveAt(ctx.TypeCtx(), index)
}

func arrayUnshift(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	list := args[0].(*values.List)
	list.Prepend(ctx.TypeCtx(), args[1:]...)
	return nil, nil
}

func arrayReduce(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	source := args[0].(*values.List)
	callback := args[1].(*values.Function)
	acc := args[2]
	callbackArgs := make([]values.BalValue, 2)
	for i := range source.Len() {
		callbackArgs[0] = acc
		// The callback may have shrunk the list while it is being iterated.
		if i >= source.Len() {
			panic(values.NewError(semtypes.Error,
				fmt.Sprintf("array index out of range: index: %d, size: %d", i, source.Len()), nil, "", nil))
		}
		callbackArgs[1] = source.Get(i)
		result, err := ctx.InvokeFunctionValue(callback, callbackArgs)
		if err != nil {
			return nil, err
		}
		acc = result
	}
	return acc, nil
}

func arraySort(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	source := args[0].(*values.List)
	ascending := args[1].(string) == "ascending"
	items := make([]values.BalValue, source.Len())
	for i := range source.Len() {
		items[i] = source.Get(i)
	}
	keys := items
	if keyFn, ok := args[2].(*values.Function); ok {
		keys = make([]values.BalValue, len(items))
		keyArgs := make([]values.BalValue, 1)
		for i, item := range items {
			keyArgs[0] = item
			result, err := ctx.InvokeFunctionValue(keyFn, keyArgs)
			if err != nil {
				return nil, err
			}
			keys[i] = result
		}
	}
	order := make([]int, len(items))
	for i := range order {
		order[i] = i
	}
	sort.SliceStable(order, func(i, j int) bool {
		return values.CompareK(keys[order[i]], keys[order[j]], ascending) == values.CmpLT
	})
	sorted := make([]values.BalValue, len(items))
	for i, idx := range order {
		sorted[i] = items[idx]
	}

	memberTy := semtypes.ListProj(ctx.TypeCtx(), source.Type, semtypes.Int)
	return newArrayOf(ctx, memberTy, sorted), nil
}

func arrayToStream(ctx *extern.Context, args []values.BalValue) (values.BalValue, error) {
	source := args[0].(*values.List)
	memberTy := semtypes.ListProj(ctx.TypeCtx(), source.Type, semtypes.Int)
	streamDef := semtypes.NewStreamDefinition()
	streamTy := streamDef.Define(ctx.TypeEnv(), memberTy, semtypes.Nil)
	nextRecordDef := semtypes.NewMappingDefinition()
	nextRecordTy := nextRecordDef.Define(ctx.TypeEnv(),
		[]semtypes.Field{semtypes.FieldFrom("value", memberTy, false, false)}, semtypes.Never)
	nextRecordAtomic := semtypes.ToMappingAtomicType(ctx.TypeCtx(), nextRecordTy)

	cursor := 0
	limit := 0
	limitSet := false
	terminal := false
	next := func() values.BalValue {
		if terminal {
			return nil
		}
		if !limitSet {
			limit = source.Len()
			limitSet = true
		}
		if cursor >= limit {
			terminal = true
			return nil
		}
		if cursor >= source.Len() {
			message := fmt.Sprintf("array index out of range: index: %d, size: %d", cursor, source.Len())
			panic(values.NewError(semtypes.Error, message, nil, "", nil))
		}
		value := source.Get(cursor)
		cursor++
		return values.NewMap(nextRecordTy, nextRecordAtomic, false, []values.MapEntry{{
			Key:   "value",
			Value: value,
		}})
	}
	close := func() values.BalValue {
		terminal = true
		return nil
	}
	return values.NewStream(streamTy, next, close), nil
}

func initArrayModule(rt *runtime.Runtime) {
	env := rt.GetTypeEnv()
	ld := semtypes.NewListDefinition()
	byteArrTy := ld.Define(env, nil, semtypes.ListRest(semtypes.Byte))

	runtime.RegisterExternFunction(rt, orgName, moduleName, "length", arrayLength)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "toBase64", arrayToBase64)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "toBase16", arrayToBase16)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "fromBase64", arrayFromBase64(byteArrTy))
	runtime.RegisterExternFunction(rt, orgName, moduleName, "fromBase16", arrayFromBase16(byteArrTy))
	runtime.RegisterExternFunction(rt, orgName, moduleName, "push", arrayPush)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "map", arrayMap)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "indexOf", arrayIndexOf)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "remove", arrayRemove)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "removeAll", arrayRemoveAll)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "toStream", arrayToStream)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "pop", arrayPop)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "shift", arrayShift)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "unshift", arrayUnshift)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "reduce", arrayReduce)
	runtime.RegisterExternFunction(rt, orgName, moduleName, "sort", arraySort)
}

func init() {
	runtime.RegisterModuleInitializer(initArrayModule)
}
