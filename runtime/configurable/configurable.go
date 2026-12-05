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

// Package configurable reads the values of configurable module variables from the
// program's configuration.
package configurable

import (
	"errors"
	iofs "io/fs"
	"path/filepath"
	"strings"
	"sync"

	"github.com/ballerina-nutcracker/ballerina/common/tomlparser"
	"github.com/ballerina-nutcracker/ballerina/platform/pal"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

// RootModule identifies the program's root module. Hosts take it from the last BIR package,
// which is the root module unless ballerina-nutcracker/ballerina#1976 applies.
type RootModule struct {
	Org     string
	Package string
	Module  string
}

// NewGet returns a pal.Config.Get that reads configuration through fs and os and from args,
// the program arguments (only -Ckey=value arguments are used). This version reads only TOML
// documents: os supplies BAL_CONFIG_FILES and BAL_CONFIG_DATA; args is not read yet.
func NewGet(fs pal.FS, os pal.OS, args []string, root RootModule) func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
	return getFrom(root, func() ([]tomlDocument, error) { return readTOMLDocuments(fs, os) })
}

// NewTestGet returns the pal.Config.Get for running the tests of root, a module of the package
// at sourceRoot. Its only TOML document is the module's tests/Config.toml
// (modules/<name>/tests/Config.toml for a module other than the default module) if that file
// exists.
func NewTestGet(fs pal.FS, os pal.OS, root RootModule, sourceRoot string) func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
	dir := sourceRoot
	if sub, ok := strings.CutPrefix(root.Module, root.Package+"."); ok {
		dir = filepath.Join(sourceRoot, "modules", sub)
	}
	path := filepath.Join(dir, "tests", "Config.toml")
	return getFrom(root, func() ([]tomlDocument, error) {
		document, err := readTOMLFile(fs, path)
		if errors.Is(err, iofs.ErrNotExist) {
			return nil, nil
		}
		if err != nil {
			return nil, err
		}
		return []tomlDocument{document}, nil
	})
}

// getFrom returns a pal.Config.Get over the TOML documents readDocuments returns.
func getFrom(root RootModule, readDocuments func() ([]tomlDocument, error)) func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
	var once sync.Once
	var documents []tomlDocument
	var documentsErr error
	return func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
		once.Do(func() { documents, documentsErr = readDocuments() })
		if documentsErr != nil {
			return nil, false, documentsErr
		}
		spellings := spellingsFor(root, org, pkg, module, name)
		for _, document := range documents {
			var found []string
			var value tomlparser.Value
			for _, spelling := range spellings {
				if v, ok := lookup(document.root, spelling); ok {
					found = append(found, strings.Join(spelling, "."))
					value = v
				}
			}
			switch len(found) {
			case 0:
				continue
			case 1:
				v, err := parseTOML(tc, ty, name, value)
				if err != nil {
					return nil, false, err
				}
				return v, true, nil
			default:
				return nil, false, clashError(name, document.name, found)
			}
		}
		return nil, false, nil
	}
}
