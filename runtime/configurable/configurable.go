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
// the program arguments (only -Ckey=value arguments are used). A variable's value comes from the
// first of these sources that gives it: BAL_CONFIG_VAR_ environment variables, -C arguments, then
// the TOML documents (the files listed in BAL_CONFIG_FILES, else the content of BAL_CONFIG_DATA,
// else ./Config.toml). A variable given by more than one of its spellings in the environment
// variables, in the -C arguments, or in one TOML document is an error, and a variable no source
// gives is not found.
func NewGet(fs pal.FS, os pal.OS, args []string, root RootModule) func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
	return getFrom(os, args, root, func() ([]tomlDocument, error) { return readTOMLDocuments(fs, os) })
}

// NewTestGet returns the pal.Config.Get for running the tests of root, a module of the package
// at sourceRoot. It reads BAL_CONFIG_VAR_ environment variables like NewGet, but its only TOML
// document is the module's tests/Config.toml (modules/<name>/tests/Config.toml for a module other
// than the default module) if that file exists.
func NewTestGet(fs pal.FS, os pal.OS, root RootModule, sourceRoot string) func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
	dir := sourceRoot
	if sub, ok := strings.CutPrefix(root.Module, root.Package+"."); ok {
		dir = filepath.Join(sourceRoot, "modules", sub)
	}
	path := filepath.Join(dir, "tests", "Config.toml")
	return getFrom(os, nil, root, func() ([]tomlDocument, error) {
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

// getFrom returns a pal.Config.Get over BAL_CONFIG_VAR_ environment variables read through os, the
// -C arguments in args and the TOML documents readDocuments returns, in that order.
func getFrom(os pal.OS, args []string, root RootModule, readDocuments func() ([]tomlDocument, error)) func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
	var once sync.Once
	var commandLine map[string]string
	var commandLineErr error
	var documents []tomlDocument
	var documentsErr error
	return func(tc semtypes.Context, ty semtypes.SemType, org, pkg, module, name string) (values.BalValue, bool, error) {
		once.Do(func() {
			commandLine, commandLineErr = readCommandLine(args)
			documents, documentsErr = readDocuments()
		})
		if commandLineErr != nil {
			return nil, false, commandLineErr
		}
		spellings := spellingsFor(root, org, pkg, module, name)
		if v, found, err := getFromEnv(tc, ty, name, spellings, os); found || err != nil {
			return v, found, err
		}
		if v, found, err := getFromCommandLine(tc, ty, name, spellings, commandLine); found || err != nil {
			return v, found, err
		}
		if documentsErr != nil {
			return nil, false, documentsErr
		}
		return getFromTOML(tc, ty, name, spellings, documents)
	}
}

// getFromEnv returns the value of variable name given by one of spellings in a BAL_CONFIG_VAR_
// environment variable read through os, converted to ty. A variable that is set but empty gives
// the empty string.
func getFromEnv(tc semtypes.Context, ty semtypes.SemType, name string, spellings [][]string, os pal.OS) (values.BalValue, bool, error) {
	env := os.ListEnv()
	var found []string
	var text string
	for _, spelling := range spellings {
		envName := "BAL_CONFIG_VAR_" + strings.ToUpper(strings.Join(spelling, "_"))
		if t, ok := env[envName]; ok {
			found = append(found, envName)
			text = t
		}
	}
	return getFromText(tc, ty, name, sourceEnv, found, text)
}

// getFromCommandLine returns the value of variable name given by one of spellings among the
// -C arguments commandLine, converted to ty.
func getFromCommandLine(tc semtypes.Context, ty semtypes.SemType, name string, spellings [][]string, commandLine map[string]string) (values.BalValue, bool, error) {
	var found []string
	var text string
	for _, spelling := range spellings {
		key := strings.Join(spelling, ".")
		if t, ok := commandLine[key]; ok {
			found = append(found, key)
			text = t
		}
	}
	return getFromText(tc, ty, name, sourceCommandLine, found, text)
}

// getFromText returns the value of variable name from source, where found names the entries of
// source that give it and text is the value of the last of them, converted to ty.
func getFromText(tc semtypes.Context, ty semtypes.SemType, name string, source textSource, found []string, text string) (values.BalValue, bool, error) {
	switch len(found) {
	case 0:
		return nil, false, nil
	case 1:
		v, err := parseText(tc, ty, name, source, text)
		if err != nil {
			return nil, false, err
		}
		return v, true, nil
	default:
		return nil, false, clashError(name, source.entries, found)
	}
}

// getFromTOML returns the value of variable name given by one of spellings in the first of
// documents that gives it, converted to ty.
func getFromTOML(tc semtypes.Context, ty semtypes.SemType, name string, spellings [][]string, documents []tomlDocument) (values.BalValue, bool, error) {
	for _, document := range documents {
		var found []string
		var value tomlparser.Value
		for _, spelling := range spellings {
			// A table under a module-qualified spelling may be a module's section rather than
			// the variable's value, so it gives a value only if ty admits a mapping.
			if v, ok := lookup(document.root, spelling); ok && (len(spelling) == 1 || v.Kind() != tomlparser.KindTable || semtypes.ContainsBasicType(ty, semtypes.Mapping)) {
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
