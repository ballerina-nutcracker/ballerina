// Copyright (c) 2025, WSO2 LLC. (http://www.wso2.com).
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

package main

import (
	"encoding/json"
	"flag"
	"fmt"
	"go/format"
	"os"
	"path/filepath"
	"strings"
	"text/template"
)

type Attribute struct {
	Name        string `json:"name"`
	Type        string `json:"type"`
	Occurrences string `json:"occurrences,omitempty"`
	IsOptional  bool   `json:"isOptional,omitempty"`
}

type NodeDef struct {
	Name        string      `json:"name"`
	Base        string      `json:"base"`
	Kind        string      `json:"kind"`
	Kinds       []string    `json:"kinds,omitempty"`       // every kind of a node whose kind is a constructor argument
	Constructor string      `json:"constructor,omitempty"` // constructor name when it is not "Create" + name
	IsAbstract  bool        `json:"isAbstract,omitempty"`
	ParserOnly  bool        `json:"parserOnly,omitempty"` // a node the parser builds that never reaches a finished tree
	Attributes  []Attribute `json:"attributes"`
}

func main() {
	var (
		configPath   = flag.String("config", "", "Path to JSON configuration file")
		templatePath = flag.String("template", "", "Path to Go template file")
		outputPath   = flag.String("output", "", "Output file path")
	)
	flag.Parse()

	if *configPath == "" || *templatePath == "" || *outputPath == "" {
		fmt.Fprintln(os.Stderr, "Error: all flags required (config, template, output)")
		flag.Usage()
		os.Exit(1)
	}

	configData, err := os.ReadFile(*configPath)
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error reading config file: %v\n", err)
		os.Exit(1)
	}

	var nodes []NodeDef
	if err := json.Unmarshal(configData, &nodes); err != nil {
		fmt.Fprintf(os.Stderr, "Error parsing config JSON: %v\n", err)
		os.Exit(1)
	}

	cst, err := cstNodes(nodes)
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error: %v\n", err)
		os.Exit(1)
	}
	data := map[string]interface{}{"CSTNodes": cst}

	if err := generateFile(*templatePath, *outputPath, data); err != nil {
		fmt.Fprintf(os.Stderr, "Error generating file: %v\n", err)
		os.Exit(1)
	}
	fmt.Printf("Successfully generated: %s\n", *outputPath)
}

// generateFile executes the template at templatePath on data and writes the gofmt-formatted
// result to outputPath.
func generateFile(templatePath, outputPath string, data map[string]interface{}) error {
	tmpl, err := template.New(filepath.Base(templatePath)).ParseFiles(templatePath)
	if err != nil {
		return fmt.Errorf("loading template: %w", err)
	}

	var output strings.Builder
	if err := tmpl.Execute(&output, data); err != nil {
		return fmt.Errorf("executing template: %w", err)
	}

	content, err := format.Source([]byte(output.String()))
	if err != nil {
		return fmt.Errorf("formatting output: %w", err)
	}

	outputDir := filepath.Dir(outputPath)
	if err := os.MkdirAll(outputDir, 0755); err != nil {
		return fmt.Errorf("creating output directory: %w", err)
	}

	if err := os.WriteFile(outputPath, content, 0644); err != nil {
		return fmt.Errorf("writing output file: %w", err)
	}

	return nil
}
