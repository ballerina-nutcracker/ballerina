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

package main

import (
	"fmt"
	"io"
	"io/fs"
	"os"
	"path/filepath"
	"strings"
	"unicode/utf16"

	"github.com/ballerina-nutcracker/ballerina/projects"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"

	"github.com/spf13/cobra"
	"golang.org/x/term"
)

// findWorkspaceRoot searches for a workspace root starting from the given
// path. Returns the workspace root path if found, or empty string if not
// inside a workspace. Shared by new, run, build, and pack so that all four
// resolve "am I inside a workspace member?" the same way.
func findWorkspaceRoot(startPath string) string {
	current := startPath
	for {
		tomlPath := filepath.Join(current, projects.BallerinaTomlFile)
		if _, err := os.Stat(tomlPath); err == nil {
			if isWorkspaceToml(tomlPath) {
				return current
			}
		}

		parent := filepath.Dir(current)
		if parent == current {
			// Reached root
			return ""
		}
		current = parent
	}
}

// usageError wraps an error with a USAGE block and a pointer to the
// relevant command's --help, adapting Java's
// CommandUtil#printError(stream, error, usage, help=true) format — Java's
// own hint is the generic "For more information try --help", but ours names
// the specific command (derived from usage's own leading token, e.g. "build"
// out of "build [<package-dir>]") since a bare --help outside any subcommand
// context would print the root command's help, not the failing command's.
// Cobra prefixes the result with "ballerina:" when printing:
//
//	ballerina: <error>
//
//	USAGE:
//	    <usage>
//
//	For more information try 'bal <command> --help'
func usageError(usage, format string, args ...any) error {
	inner := fmt.Errorf(format, args...)
	cmdName, _, _ := strings.Cut(usage, " ")
	return fmt.Errorf("%w\n\nUSAGE:\n    %s\n\nFor more information try 'bal %s --help'", inner, usage, cmdName)
}

// requireAtMostOneArg reports a "too many arguments" error via errFn when
// more than one positional argument is given. Shared by commands whose own
// <cmd>Error wrapper already matches this signature (add, clean); new's
// newErrorFor doesn't (it also takes a workspace bool), so it keeps its own
// inline check instead of wrapping this in a closure.
func requireAtMostOneArg(errFn func(format string, args ...any) error, args []string) error {
	if len(args) > 1 {
		return errFn("too many arguments")
	}
	return nil
}

// validateSourceFile validates the source file argument for the 'run' command.
// Allows zero arguments (defaults to current directory in runBallerina).
func validateSourceFile(cmd *cobra.Command, args []string) error {
	// Allow zero arguments - will default to current directory "."
	// Path validation happens in directory.Load
	return nil
}

func isTerminal() bool {
	return term.IsTerminal(int(os.Stdout.Fd()))
}

type outputStyle struct {
	reset, red, yellow, cyan, bold string
}

func (s outputStyle) severityColor(severity diagnostics.DiagnosticSeverity) string {
	if severity == diagnostics.Warning {
		return s.yellow
	}
	return s.red
}

func outputStyleFor(noColors bool) outputStyle {
	s := outputStyle{}
	if !noColors {
		s.reset = "\033[0m"
		s.red = "\033[31m"
		s.yellow = "\033[33m"
		s.cyan = "\033[36m"
		s.bold = "\033[1m"
	}
	return s
}

type diagnosticLocation struct {
	filePath            string
	startLine, startCol int
	endLine, endCol     int
	numWidth            int
}

func buildDiagnosticLocation(filePath string, startLine, startCol, endLine, endCol int) diagnosticLocation {
	startLineNumStr := fmt.Sprintf("%d", startLine+1)
	endLineNumStr := fmt.Sprintf("%d", endLine+1)
	numWidth := len(startLineNumStr)
	if w := len(endLineNumStr); w > numWidth {
		numWidth = w
	}
	return diagnosticLocation{
		filePath:  filePath,
		startLine: startLine,
		startCol:  startCol,
		endLine:   endLine,
		endCol:    endCol,
		numWidth:  numWidth,
	}
}

func printDiagnostics(fsys fs.FS, w io.Writer, diagResult projects.DiagnosticResult, noColors bool, de *diagnostics.DiagnosticEnv) {
	for _, d := range diagResult.Diagnostics() {
		printDiagnostic(fsys, w, d, noColors, de)
	}
}

func printDiagnostic(fsys fs.FS, w io.Writer, d diagnostics.Diagnostic, noColors bool, de *diagnostics.DiagnosticEnv) {
	s := outputStyleFor(noColors)
	printDiagnosticHeader(w, s, d)

	location := d.Location()
	if diagnostics.IsLocationEmpty(location) {
		_, _ = fmt.Fprintln(w)
		return
	}
	if !diagnostics.LocationHasSource(location) {
		_, _ = fmt.Fprintf(w, "  %s-->%s %s\n\n", s.cyan, s.reset, de.FileName(location))
		return
	}

	loc := buildDiagnosticLocation(
		de.FileName(location),
		de.StartLine(location), de.StartColumn(location),
		de.EndLine(location), de.EndColumn(location),
	)
	printDiagnosticLocation(w, s, loc)
	printSourceSnippet(w, s, loc, fsys, s.severityColor(d.DiagnosticInfo().Severity()))
	_, _ = fmt.Fprintln(w)
}

func printDiagnosticHeader(w io.Writer, s outputStyle, d diagnostics.Diagnostic) {
	info := d.DiagnosticInfo()
	codeStr := ""
	if c := info.Code(); c != "" {
		codeStr = fmt.Sprintf("[%s]", c)
	}
	_, _ = fmt.Fprintf(w, "%s%s%s%s%s: %s%s%s\n",
		s.bold, s.severityColor(info.Severity()), strings.ToLower(info.Severity().String()), codeStr, s.reset,
		s.bold, d.Message(), s.reset,
	)
}

func printDiagnosticLocation(w io.Writer, s outputStyle, loc diagnosticLocation) {
	_, _ = fmt.Fprintf(w, "%*s%s-->%s %s:%d:%d\n",
		loc.numWidth, "", s.cyan, s.reset, loc.filePath, loc.startLine+1, loc.startCol+1,
	)
	if loc.filePath != "" {
		_, _ = fmt.Fprintf(w, "%*s %s|%s\n", loc.numWidth, "", s.cyan, s.reset)
	}
}

func printSourceSnippet(w io.Writer, s outputStyle, loc diagnosticLocation, fsys fs.FS, severityColor string) {
	content, err := fs.ReadFile(fsys, loc.filePath)
	if err != nil {
		return
	}
	lines := strings.Split(string(content), "\n")
	if loc.startLine >= len(lines) {
		return
	}

	for line := loc.startLine; line <= loc.endLine && line < len(lines); line++ {
		lineContent := strings.TrimSuffix(lines[line], "\r")
		lineUnits := utf16.Encode([]rune(lineContent))
		lineNumStr := fmt.Sprintf("%d", line+1)

		startCol := 0
		var endCol int

		switch {
		case loc.startLine == loc.endLine:
			startCol = loc.startCol
			endCol = loc.endCol
		case line == loc.startLine:
			startCol = loc.startCol
			endCol = len(lineUnits)
		case line == loc.endLine:
			startCol = 0
			endCol = loc.endCol
		default:
			startCol = 0
			endCol = len(lineUnits)
		}

		var highlightLen int
		startCol, _, highlightLen = computeTrimmedCaretSpan(lineUnits, startCol, endCol)

		_, _ = fmt.Fprintf(w, "%s%*s | %s%s\n", s.cyan, loc.numWidth, lineNumStr, s.reset, lineContent)
		pointer := buildPointer(lineUnits, startCol, highlightLen)
		_, _ = fmt.Fprintf(w, "%*s %s| %s%s%s\n", loc.numWidth, "", s.cyan, severityColor, pointer, s.reset)
	}
}

func computeTrimmedCaretSpan(lineContent []uint16, startCol, endCol int) (trimStartCol, trimEndCol, highlightLen int) {
	firstNonWS := -1
	for i := 0; i < len(lineContent); i++ {
		if lineContent[i] != ' ' && lineContent[i] != '\t' {
			firstNonWS = i
			break
		}
	}
	lastNonWS := len(lineContent)
	hasNonWS := firstNonWS != -1
	if hasNonWS {
		for lastNonWS > firstNonWS && (lineContent[lastNonWS-1] == ' ' || lineContent[lastNonWS-1] == '\t') {
			lastNonWS--
		}
	}
	if !hasNonWS {
		return startCol, startCol, 0
	}
	if startCol < firstNonWS {
		startCol = firstNonWS
	}
	highlightLen = endCol - startCol
	return startCol, endCol, highlightLen
}

func buildPointer(lineContent []uint16, startCol, highlightLen int) string {
	var b strings.Builder
	for i := 0; i < startCol && i < len(lineContent); i++ {
		if lineContent[i] == '\t' {
			b.WriteByte('\t')
		} else {
			b.WriteByte(' ')
		}
	}
	for range highlightLen {
		b.WriteByte('^')
	}
	return b.String()
}
