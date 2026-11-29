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

//go:build ignore

// addlicense copies the license header at the top of this file to the start of each file named
// after "--" on the command line that does not already begin with it. go generate runs it after
// stringer, which writes syntaxkind_string.go without the header. The "--" keeps go run from
// taking the named .go files as sources of this program.
package main

import (
	"bytes"
	"fmt"
	"os"
)

func main() {
	src, err := os.ReadFile("addlicense.go")
	if err != nil {
		fail(err)
	}
	header := src[:bytes.Index(src, []byte("\n\n"))+2]
	for _, path := range os.Args[1:] {
		if path == "--" {
			continue
		}
		content, err := os.ReadFile(path)
		if err != nil {
			fail(err)
		}
		if bytes.HasPrefix(content, header) {
			continue
		}
		if err := os.WriteFile(path, append(bytes.Clone(header), content...), 0o644); err != nil {
			fail(err)
		}
	}
}

func fail(err error) {
	fmt.Fprintln(os.Stderr, "addlicense:", err)
	os.Exit(1)
}
