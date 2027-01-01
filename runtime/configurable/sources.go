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

import (
	"errors"
	"fmt"
	iofs "io/fs"
	"path/filepath"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/common/tomlparser"
	"github.com/ballerina-nutcracker/ballerina/platform/pal"
)

// tomlDocument is a TOML configuration document; name identifies it in error messages.
type tomlDocument struct {
	name string
	root tomlparser.Value
}

// readTOMLDocuments returns the TOML configuration documents, in the order they are searched:
// the files listed in BAL_CONFIG_FILES if it is non-empty, else the content of BAL_CONFIG_DATA if
// it is non-empty, else ./Config.toml if it exists, else none.
func readTOMLDocuments(fs pal.FS, os pal.OS) ([]tomlDocument, error) {
	if files := os.GetEnv("BAL_CONFIG_FILES"); files != "" {
		var documents []tomlDocument
		for entry := range strings.SplitSeq(files, string(filepath.ListSeparator)) {
			if entry == "" {
				continue
			}
			document, err := readTOMLFile(fs, entry)
			if errors.Is(err, iofs.ErrNotExist) {
				return nil, fmt.Errorf("configuration file '%s' not found", entry)
			}
			if err != nil {
				return nil, err
			}
			documents = append(documents, document)
		}
		return documents, nil
	}
	if data := os.GetEnv("BAL_CONFIG_DATA"); data != "" {
		doc, err := tomlparser.ReadString(data)
		if err != nil {
			return nil, fmt.Errorf("failed to parse BAL_CONFIG_DATA: %w", err)
		}
		return []tomlDocument{{name: "BAL_CONFIG_DATA", root: doc.Root()}}, nil
	}
	document, err := readTOMLFile(fs, "Config.toml")
	if errors.Is(err, iofs.ErrNotExist) {
		return nil, nil
	}
	if err != nil {
		return nil, err
	}
	return []tomlDocument{document}, nil
}

// readTOMLFile reads and parses the configuration file at path, relative to the working
// directory unless absolute. The document is named by path as given.
func readTOMLFile(fs pal.FS, path string) (tomlDocument, error) {
	fullPath := path
	if !filepath.IsAbs(path) {
		wd, err := fs.Getwd()
		if err != nil {
			return tomlDocument{}, err
		}
		fullPath = filepath.Join(wd, path)
	}
	content, err := fs.ReadFile(fullPath)
	if err != nil {
		return tomlDocument{}, err
	}
	doc, err := tomlparser.ReadString(string(content))
	if err != nil {
		return tomlDocument{}, fmt.Errorf("failed to parse configuration file '%s': %w", path, err)
	}
	return tomlDocument{name: path, root: doc.Root()}, nil
}

// lookup returns the value at path in the document whose root table is root. Every part but
// the last must name a table.
func lookup(root tomlparser.Value, path []string) (tomlparser.Value, bool) {
	value := root
	for _, key := range path {
		if value.Kind() != tomlparser.KindTable {
			return tomlparser.Value{}, false
		}
		var ok bool
		if value, ok = value.Get(key); !ok {
			return tomlparser.Value{}, false
		}
	}
	return value, true
}

// readCommandLine returns the values of the -Ckey=value arguments in args by key. A later
// argument for a key replaces an earlier one, and arguments that do not start with -C are
// ignored.
func readCommandLine(args []string) (map[string]string, error) {
	commandLine := make(map[string]string)
	for _, arg := range args {
		keyValue, ok := strings.CutPrefix(arg, "-C")
		if !ok {
			continue
		}
		key, value, ok := strings.Cut(keyValue, "=")
		if !ok {
			return nil, fmt.Errorf("invalid command line argument '%s': expected -Ckey=value", arg)
		}
		commandLine[key] = value
	}
	return commandLine, nil
}
