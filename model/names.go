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

package model

import (
	"fmt"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/common/constants"
)

// ResourceMethodName returns the internal storage key for a resource declaration.
//
//shallow:allow shared naming keeps resource declaration and definition keys consistent
func ResourceMethodName(accessor string, index int) string {
	return fmt.Sprintf("%s%s$%d", constants.ResourceMethodFunctionPrefix, accessor, index)
}

// IsResourceMethodName reports whether name is the storage key of a resource declaration.
//
//shallow:allow keeps the resource declaration key format private to this file
func IsResourceMethodName(name string) bool {
	return strings.HasPrefix(name, constants.ResourceMethodFunctionPrefix)
}

// DisplayMemberName removes compiler-generated method naming from diagnostics.
func DisplayMemberName(name string) string {
	if IsResourceMethodName(name) {
		return name[len(constants.ResourceMethodFunctionPrefix):strings.LastIndex(name, "$")]
	}
	return StripRemotePrefix(name)
}

func RemoteMethodName(name string) string {
	return constants.RemoteMethodFunctionPrefix + name
}

//shallow:allow public naming API keeps the remote-method prefix private
func StripRemotePrefix(name string) string {
	return strings.TrimPrefix(name, constants.RemoteMethodFunctionPrefix)
}
