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

package configurable

import "strings"

// spellingsFor returns the key paths that may name configurable variable name of module
// (org, pkg, module), in the order they are tried and reported.
func spellingsFor(root RootModule, org, pkg, module, name string) [][]string {
	mod := strings.Split(module, ".")
	qualified := append(append([]string{org}, mod...), name)
	switch {
	case org == root.Org && module == root.Module:
		return [][]string{{name}, append(mod, name), qualified}
	case org == root.Org && pkg == root.Package:
		return [][]string{append(mod, name), qualified}
	default:
		return [][]string{qualified}
	}
}
