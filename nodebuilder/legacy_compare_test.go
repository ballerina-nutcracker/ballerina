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
	"encoding/json"
	"io/fs"
	"os"
	"path/filepath"
	"reflect"
	"regexp"
	"strings"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/cst"
	"github.com/ballerina-nutcracker/ballerina/nodebuilder"
	"github.com/ballerina-nutcracker/ballerina/nodebuilder/legacy"
	"github.com/ballerina-nutcracker/ballerina/parser"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/st"
	"github.com/ballerina-nutcracker/ballerina/test_util"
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

// changedFromLegacy lists the inputs, by path suffix, on which the flat-tree parser is meant to
// differ from the legacy one: the legacy parser gave a builtin type name in a conditional expression
// the keyword's kind, which the legacy node builder rejected with an internal error; the flat-tree
// parser gives it its type descriptor kind.
var changedFromLegacy = []string{
	"corpus/bal/subset11/11-bug/builtin-type-name-operand-v.bal",
}

// isChangedFromLegacy reports whether name is in changedFromLegacy.
func isChangedFromLegacy(name string) bool {
	for _, suffix := range changedFromLegacy {
		if strings.HasSuffix(filepath.ToSlash(name), suffix) {
			return true
		}
	}
	return false
}

// printedPosition matches a position the AST printer prints.
var printedPosition = regexp.MustCompile(` \(position [^()]*\)`)

// TestLegacyAndFlatTreesBuildTheSameAST builds every corpus program and recovery fixture with the
// legacy parser and node builder and with the flat-tree parser and node builder, and requires
// deeply equal compilation units and equal diagnostics, for both the strict and the recovered
// builder. An input whose legacy positions are unreliable (see legacyPositionsUnreliable) is
// compared by its printed ASTs without positions and by its diagnostics without location; the
// reviewed goldens cover its positions. It is a Go test because a corpus test runs one parser and
// node builder, and this comparison needs both on the same input in one process.
func TestLegacyAndFlatTreesBuildTheSameAST(t *testing.T) {
	t.Parallel()
	inputs := compareInputs(t)
	if len(inputs) == 0 {
		t.Fatal("no inputs to compare")
	}
	for _, input := range inputs {
		t.Run(input.name, func(t *testing.T) {
			t.Parallel()
			if isChangedFromLegacy(input.name) {
				t.Skip("the flat-tree parser differs from the legacy one on this input by design")
			}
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
	old, oldTree := buildLegacy(t, input, recovered)
	flat := buildFlat(t, input, recovered)
	large := legacyPositionsUnreliable(oldTree, input.content)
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
	t.Errorf("%s builder: the ASTs differ (legacy -, flat +):\n%s", builder, lineDiff(oldText, flatText))
}

// lineDiff returns the lines that differ between oldText and newText, prefixed with - and +.
func lineDiff(oldText, newText string) string {
	dmp := diffmatchpatch.New()
	oldChars, newChars, lines := dmp.DiffLinesToChars(oldText, newText)
	diffs := dmp.DiffCharsToLines(dmp.DiffMain(oldChars, newChars, false), lines)
	var sb strings.Builder
	for _, d := range diffs {
		prefix := ""
		switch d.Type {
		case diffmatchpatch.DiffDelete:
			prefix = "- "
		case diffmatchpatch.DiffInsert:
			prefix = "+ "
		default:
			continue
		}
		for line := range strings.SplitSeq(strings.TrimSuffix(d.Text, "\n"), "\n") {
			sb.WriteString(prefix + line + "\n")
		}
	}
	return sb.String()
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

func buildLegacy(t *testing.T, input compareInput, recovered bool) (builtUnit, *st.SyntaxTree) {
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
	return builtUnit{cx: cx, unit: build(cx, cx.GetDefaultPackage(), tree)}, tree
}

// legacyPositionsUnreliable reports whether the positions of a legacy tree can differ from true
// source offsets: the file is largeInputSize or larger, where 16-bit widths wrap, or the summed
// widths of its tokens and minutiae do not reproduce every token's text from the source.
func legacyPositionsUnreliable(tree *st.SyntaxTree, content string) bool {
	if len(content) >= largeInputSize {
		return true
	}
	pos := 0
	return !legacyWidthsReproduceText(tree.RootNode.InternalNode(), content, &pos)
}

func legacyWidthsReproduceText(node st.STNode, content string, pos *int) bool {
	if node == nil {
		return true
	}
	if token, ok := node.(st.STToken); ok {
		*pos += int(token.WidthWithLeadingMinutiae()) - int(token.Width())
		end := *pos + int(token.Width())
		if !token.IsMissing() && (end > len(content) || content[*pos:end] != token.Text()) {
			return false
		}
		*pos += int(token.WidthWithMinutiae()) - int(token.WidthWithLeadingMinutiae()) + int(token.Width())
		return true
	}
	for i := range node.BucketCount() {
		if !legacyWidthsReproduceText(node.ChildInBucket(i), content, pos) {
			return false
		}
	}
	return true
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

// TestLegacyAndFlatParsersBuildTheSameTree parses every corpus program and every parser test input,
// except those that hang the legacy parser, with both parsers and requires the same tree: the
// dump-st JSON of the legacy tree equals that of the flat tree once each minutiae array is reduced
// to the concatenation of its texts, with skipped tokens kept in place. It is a Go test because it
// compares the two parsers' trees, which no corpus test observes.
func TestLegacyAndFlatParsersBuildTheSameTree(t *testing.T) {
	t.Parallel()
	var paths []string
	for _, root := range []string{"../corpus/bal", "../parser/testdata/bal"} {
		err := filepath.WalkDir(root, func(path string, entry fs.DirEntry, err error) error {
			if err != nil || entry.IsDir() || !strings.HasSuffix(path, ".bal") {
				return err
			}
			for _, ignored := range test_util.RegexParserIgnoreList {
				if strings.HasSuffix(filepath.ToSlash(path), ignored) {
					return nil
				}
			}
			paths = append(paths, path)
			return nil
		})
		if err != nil {
			t.Fatal(err)
		}
	}
	for _, path := range paths {
		t.Run(filepath.ToSlash(path), func(t *testing.T) {
			t.Parallel()
			if isChangedFromLegacy(path) {
				t.Skip("the flat-tree parser differs from the legacy one on this input by design")
			}
			content, err := os.ReadFile(path)
			if err != nil {
				t.Fatal(err)
			}
			tree, err := parser.GetLegacySyntaxTree(newCompareContext(), path, string(content))
			if err != nil {
				t.Fatal(err)
			}
			unit, err := parser.GetSyntaxTree(newCompareContext(), path, string(content))
			if err != nil {
				t.Fatal(err)
			}
			oldJSON := normalizedTreeJSON(t, st.GenerateJSON(tree.RootNode.InternalNode(), treeKindName))
			flat, err := cst.GenerateJSON(unit, treeKindName)
			if err != nil {
				t.Fatal(err)
			}
			flatJSON := normalizedTreeJSON(t, flat)
			if oldJSON != flatJSON {
				t.Errorf("the trees differ (legacy -, flat +):\n%s", lineDiff(oldJSON, flatJSON))
			}
		})
	}
}

func treeKindName(kind cst.SyntaxKind) string {
	return kind.String()
}

// normalizedTreeJSON reduces each minutiae array of a dump-st JSON to the concatenation of the
// texts of its runs of whitespace, ends of line and comments, keeping skipped tokens in place.
func normalizedTreeJSON(t *testing.T, text string) string {
	t.Helper()
	var tree any
	if err := json.Unmarshal([]byte(text), &tree); err != nil {
		t.Fatal(err)
	}
	normalizeMinutiae(tree)
	out, err := json.MarshalIndent(tree, "", " ")
	if err != nil {
		t.Fatal(err)
	}
	return string(out)
}

func normalizeMinutiae(node any) {
	switch node := node.(type) {
	case map[string]any:
		for key, value := range node {
			if key == "leadingMinutiae" || key == "trailingMinutiae" {
				node[key] = concatMinutiae(value.([]any))
				continue
			}
			normalizeMinutiae(value)
		}
	case []any:
		for _, element := range node {
			normalizeMinutiae(element)
		}
	}
}

func concatMinutiae(minutiae []any) []any {
	var out []any
	var text strings.Builder
	for _, m := range minutiae {
		object := m.(map[string]any)
		if value, ok := object["value"].(string); ok {
			text.WriteString(value)
			continue
		}
		if text.Len() > 0 {
			out = append(out, text.String())
			text.Reset()
		}
		out = append(out, object)
	}
	if text.Len() > 0 {
		out = append(out, text.String())
	}
	return out
}
