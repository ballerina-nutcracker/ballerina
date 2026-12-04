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

package completion

import (
	"strings"

	"github.com/ballerina-nutcracker/ballerina/ls/core/compile"
	"github.com/ballerina-nutcracker/ballerina/model"
)

func importedModuleProjection(c *cursor, alias string) (compile.ExternalModuleProjection, bool) {
	for _, imported := range moduleImports(c) {
		if imported.alias != alias {
			continue
		}
		if projection, ok := c.sm.ImportedModuleProjection(imported.organization, imported.name); ok {
			return projection, true
		}
	}
	return compile.ExternalModuleProjection{}, false
}

type moduleImport struct {
	organization string
	name         string
	alias        string
}

func moduleImports(c *cursor) []moduleImport {
	name, ok := c.sm.NameOf(c.req.URI)
	if !ok {
		return nil
	}
	fileIndex := c.sm.Context().DiagnosticEnv().FileIndex(name)
	imports := make([]moduleImport, 0)
	for _, node := range c.sm.Imports() {
		position := node.GetPosition()
		if position.FileIndex() != fileIndex {
			continue
		}
		parts := make([]string, len(node.PkgNameComps))
		for index, part := range node.PkgNameComps {
			parts[index] = part.GetValue()
		}
		alias := parts[len(parts)-1]
		if node.Alias != nil {
			if node.Alias.OriginalValue == string(model.IGNORE) {
				continue
			}
			alias = node.Alias.GetValue()
		}
		organization := c.sm.PackageNode().PackageID.OrgName.Value()
		if node.OrgName != nil && node.OrgName.GetValue() != "" {
			organization = node.OrgName.GetValue()
		}
		imports = append(imports, moduleImport{organization: organization, name: strings.Join(parts, "."), alias: alias})
	}
	return imports
}
