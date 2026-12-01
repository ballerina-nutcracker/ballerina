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

package cst

import (
	"iter"

	"github.com/ballerina-nutcracker/ballerina/cst/internal/raw"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// Diagnostic is a syntax diagnostic the parser attached to a node, token or skipped token.
type Diagnostic struct {
	code diagnostics.DiagnosticCode
	// rng is the text range of the token the parser discarded, when the diagnostic names one.
	// Otherwise both offsets are raw.NoRange, which no source offset can be.
	rng TextRange
}

// Code returns the diagnostic's code.
func (d Diagnostic) Code() diagnostics.DiagnosticCode {
	return d.code
}

// HasRange reports whether the diagnostic names a token the parser discarded.
func (d Diagnostic) HasRange() bool {
	return d.rng.StartOffset >= 0
}

// Range returns the text range of the token the parser discarded. It is valid only when HasRange
// reports true.
func (d Diagnostic) Range() TextRange {
	return d.rng
}

// Diagnostics returns the node's own diagnostics.
func (u *Unit) Diagnostics(n Node) []Diagnostic {
	if n.bits&raw.BitOwnDiag == 0 || !n.IsPresent() {
		return nil
	}
	return u.diagSpan(u.diagRuns[n.id])
}

func (u *Unit) diagSpan(s raw.Span) []Diagnostic {
	return u.diags[s.Start : s.Start+s.Len : s.Start+s.Len]
}

func (u *Unit) skippedOf(token Node) []raw.SkippedToken {
	if token.bits&raw.BitSkipped == 0 {
		return nil
	}
	s := u.skippedRuns[token.id]
	return u.skipped[s.Start : s.Start+s.Len]
}

// DiagnosticSite is a node, token or skipped token that has its own diagnostics.
type DiagnosticSite struct {
	Kind        SyntaxKind
	Range       TextRange // strict range of the site
	Diagnostics []Diagnostic
}

// DiagnosticSites yields the sites under n, n included, in tree order: a node before its
// children and a token before its skipped tokens, leading ones first.
func (u *Unit) DiagnosticSites(n Node) iter.Seq[DiagnosticSite] {
	return func(yield func(DiagnosticSite) bool) {
		u.visitDiagnosticSites(n, yield)
	}
}

func (u *Unit) visitDiagnosticSites(n Node, yield func(DiagnosticSite) bool) bool {
	if !n.IsPresent() || !n.HasDiagnostics() {
		return true
	}
	if n.bits&raw.BitOwnDiag != 0 && !yield(u.site(n)) {
		return false
	}
	if raw.IsTokenKind(n.kind) {
		for _, skipped := range u.skippedOf(n) {
			if skipped.Diags.Len != 0 && !yield(u.skippedSite(skipped)) {
				return false
			}
		}
		return true
	}
	first, count := n.a, u.childCount(n)
	for id := first; id < first+count; id++ {
		if !u.visitDiagnosticSites(u.node(id), yield) {
			return false
		}
	}
	return true
}

// DeepestDiagnosticSite returns the first site under n, n included, in an order that visits
// children before their parent and skipped tokens before the token they are attached to.
func (u *Unit) DeepestDiagnosticSite(n Node) (DiagnosticSite, bool) {
	if !n.IsPresent() || !n.HasDiagnostics() {
		return DiagnosticSite{}, false
	}
	if raw.IsTokenKind(n.kind) {
		for _, skipped := range u.skippedOf(n) {
			if skipped.Diags.Len != 0 {
				return u.skippedSite(skipped), true
			}
		}
	} else {
		first, count := n.a, u.childCount(n)
		for id := first; id < first+count; id++ {
			if site, ok := u.DeepestDiagnosticSite(u.node(id)); ok {
				return site, true
			}
		}
	}
	if n.bits&raw.BitOwnDiag != 0 {
		return u.site(n), true
	}
	return DiagnosticSite{}, false
}

func (u *Unit) site(n Node) DiagnosticSite {
	return DiagnosticSite{Kind: n.kind, Range: u.TextRange(n), Diagnostics: u.Diagnostics(n)}
}

func (u *Unit) skippedSite(skipped raw.SkippedToken) DiagnosticSite {
	return DiagnosticSite{
		Kind:        SyntaxKind(skipped.Kind),
		Range:       TextRange{StartOffset: int(skipped.Start), EndOffset: int(skipped.End)},
		Diagnostics: u.diagSpan(skipped.Diags),
	}
}
