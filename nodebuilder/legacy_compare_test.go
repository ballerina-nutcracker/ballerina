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

package nodebuilder_test

import (
	"io/fs"
	"os"
	"path/filepath"
	"reflect"
	"regexp"
	"strings"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/nodebuilder"
	"github.com/ballerina-nutcracker/ballerina/nodebuilder/legacy"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"

	"github.com/sergi/go-diff/diffmatchpatch"
	"golang.org/x/tools/txtar"
)

// compareInput is a source file built through both the legacy and the flat syntax tree.
type compareInput struct {
	name    string
	content string
}

// largeInputSize is the size from which legacy positions are unreliable: the legacy tree's 16-bit
// widths wrap, while the flat tree's offsets do not.
const largeInputSize = 64 * 1024

// printedPosition matches a position the AST printer prints.
var printedPosition = regexp.MustCompile(` \(position [^()]*\)`)

// TestLegacyAndFlatTreesBuildTheSameAST builds every corpus program and recovery fixture from the
// pointer-based syntax tree with the legacy node builder and from the flat syntax tree with the
// node builder, and requires deeply equal compilation units and equal diagnostics, for both the
// strict and the recovered builder. An input of largeInputSize or more is compared without
// positions. It is a Go test because a corpus test runs one node builder, and this comparison needs
// both builders on the same input in one process.
func TestLegacyAndFlatTreesBuildTheSameAST(t *testing.T) {
	t.Parallel()
	inputs := compareInputs(t)
	if len(inputs) == 0 {
		t.Fatal("no inputs to compare")
	}
	for _, input := range inputs {
		t.Run(input.name, func(t *testing.T) {
			t.Parallel()
			for _, recovered := range []bool{false, true} {
				compareBuilds(t, input, recovered)
			}
		})
	}
}

func compareInputs(t *testing.T) []compareInput {
	t.Helper()
	var inputs []compareInput
	walk := func(root, suffix string, read func(path string) (string, error)) {
		err := filepath.WalkDir(root, func(path string, entry fs.DirEntry, err error) error {
			if err != nil || entry.IsDir() || !strings.HasSuffix(path, suffix) {
				return err
			}
			content, err := read(path)
			if err != nil {
				return err
			}
			inputs = append(inputs, compareInput{name: filepath.ToSlash(path), content: content})
			return nil
		})
		if err != nil {
			t.Fatal(err)
		}
	}
	walk("../corpus/bal", ".bal", func(path string) (string, error) {
		content, err := os.ReadFile(path)
		return string(content), err
	})
	walk("../corpus/recovery", ".txtar", func(path string) (string, error) {
		archive, err := txtar.ParseFile(path)
		if err != nil || len(archive.Files) == 0 {
			return "", err
		}
		return string(archive.Files[0].Data), nil
	})
	return inputs
}

type builtUnit struct {
	cx   *context.CompilerContext
	unit *ast.BLangCompilationUnit
}

func compareBuilds(t *testing.T, input compareInput, recovered bool) {
	t.Helper()
	builder := "strict"
	if recovered {
		builder = "recovered"
	}
	old := buildLegacy(t, input, recovered)
	flat := buildFlat(t, input, recovered)
	large := len(input.content) >= largeInputSize
	oldPrinter := ast.PrettyPrinter{DiagnosticEnv: old.cx.DiagnosticEnv()}
	flatPrinter := ast.PrettyPrinter{DiagnosticEnv: flat.cx.DiagnosticEnv()}
	if large {
		oldText := printedPosition.ReplaceAllString(oldPrinter.Print(old.unit), "")
		flatText := printedPosition.ReplaceAllString(flatPrinter.Print(flat.unit), "")
		if oldText != flatText {
			reportASTDiff(t, builder, oldText, flatText)
		}
	} else if !reflect.DeepEqual(old.unit, flat.unit) {
		reportASTDiff(t, builder, oldPrinter.Print(old.unit), flatPrinter.Print(flat.unit))
	}
	oldDiagnostics, flatDiagnostics := old.cx.Diagnostics(), flat.cx.Diagnostics()
	if len(oldDiagnostics) != len(flatDiagnostics) {
		t.Errorf("%s builder: %d legacy diagnostics, %d flat:\n%v\n%v", builder,
			len(oldDiagnostics), len(flatDiagnostics), oldDiagnostics, flatDiagnostics)
		return
	}
	for i := range oldDiagnostics {
		if !sameDiagnostic(oldDiagnostics[i], flatDiagnostics[i], !large) {
			t.Errorf("%s builder: diagnostic %d differs:\nlegacy %s\nflat   %s", builder, i,
				oldDiagnostics[i].String(), flatDiagnostics[i].String())
		}
	}
}

func reportASTDiff(t *testing.T, builder, oldText, flatText string) {
	t.Helper()
	dmp := diffmatchpatch.New()
	t.Errorf("%s builder: the ASTs differ (legacy -, flat +):\n%s", builder,
		dmp.DiffPrettyText(dmp.DiffMain(oldText, flatText, false)))
}

// sameDiagnostic compares code, severity and message, and the location when withLocation is set.
func sameDiagnostic(a, b diagnostics.Diagnostic, withLocation bool) bool {
	return a.DiagnosticInfo().Code() == b.DiagnosticInfo().Code() &&
		a.DiagnosticInfo().Severity() == b.DiagnosticInfo().Severity() &&
		a.Message() == b.Message() &&
		(!withLocation || a.Location() == b.Location())
}

func newCompareContext() *context.CompilerContext {
	return context.NewCompilerContext(context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff))
}

func buildLegacy(t *testing.T, input compareInput, recovered bool) builtUnit {
	t.Helper()
	cx := newCompareContext()
	tree, err := parser.GetLegacySyntaxTree(cx, input.name, input.content)
	if err != nil {
		t.Fatal(err)
	}
	build := legacy.GetCompilationUnit
	if recovered {
		build = legacy.GetRecoveredCompilationUnit
	}
	return builtUnit{cx: cx, unit: build(cx, cx.GetDefaultPackage(), tree)}
}

func buildFlat(t *testing.T, input compareInput, recovered bool) builtUnit {
	t.Helper()
	cx := newCompareContext()
	unit, err := parser.GetSyntaxTree(cx, input.name, input.content)
	if err != nil {
		t.Fatal(err)
	}
	build := nodebuilder.GetCompilationUnit
	if recovered {
		build = nodebuilder.GetRecoveredCompilationUnit
	}
	return builtUnit{cx: cx, unit: build(cx, cx.GetDefaultPackage(), unit)}
}
