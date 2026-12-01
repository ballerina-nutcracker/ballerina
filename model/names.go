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
)

const remoteMethodPrefix = "$remote$"

// ResourceMethodName returns the internal AST and scope key of a resource method. It never reaches a
// semtype, a diagnostic or the name or lookup key of the resource method's BIR function; object
// members and those functions are named by semtypes.ResourceMemberName.
//
//shallow:allow shared naming keeps resource declaration and definition keys consistent
func ResourceMethodName(accessor string, index int) string {
	return fmt.Sprintf("$resource$%s$%d", accessor, index)
}

func RemoteMethodName(name string) string {
	return remoteMethodPrefix + name
}

//shallow:allow public naming API keeps the remote-method prefix private
func StripRemotePrefix(name string) string {
	return strings.TrimPrefix(name, remoteMethodPrefix)
}
