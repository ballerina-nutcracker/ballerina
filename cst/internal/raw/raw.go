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

// Package raw is the storage format of a cst.Unit: the entry layout, its bits and the side
// tables. Package cst reads it and package cst/build writes it; the internal rule keeps every
// other package from naming it, so no package outside cst can fill the tables that cst.NewUnit
// takes.
//
// raw cannot import cst, which imports it, so a kind is stored as the uint16 value of a
// cst.SyntaxKind.
package raw

import (
	"math"
	"math/bits"

	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// Entry is one token, node or list of a unit. Its fields mean, by class:
//
//	token: A holds the leading minutiae width in the high 20 bits and the trailing width in the
//	       low 12; Start and End are its text range.
//	list:  A is the index of the first element; Start is the strict start, End the element count.
//	node:  A is the index of the first present child; Start and End are the strict range.
//
// The present children of a node, and the elements of a list, are adjacent entries in slot
// order. They precede their parent, unless the builder replaced the parent in place with a node
// built later. The root is always the last entry.
type Entry struct {
	Kind uint16 // a cst.SyntaxKind
	Bits uint16
	// A is, for a token, the leading minutiae width in the high 20 bits and the trailing width
	// in the low 12; for a list, the index of its first element; for a node, the index of its
	// first present child.
	A     uint32
	Start uint32
	End   uint32
}

// Bits of Entry.Bits. Bits 0 to 10 depend on the class:
//
//	node:  the child-presence mask: bit i is set when slot i is present. It has 11 bits because
//	       the widest node, the service declaration, has 11 slots.
//	token: only bits 0 to 2 are used, for the three token flags below; bits 3 to 10 are spare.
//	list:  bits 0 to 10 are spare.
//
// Bits 11, 12, 13 and 15 apply to every class; bit 14 is free.
const (
	BitMissing  uint16 = 1 << 0 // token: inserted by the parser
	BitOverflow uint16 = 1 << 1 // token: a minutiae width does not fit A; see Tables.Widths
	BitSkipped  uint16 = 1 << 2 // token: has skipped-token records
	// SlotMask selects bits 0 to 10, the child-presence mask of a node.
	SlotMask       uint16 = 1<<11 - 1
	BitZeroFull    uint16 = 1 << 11 // covers no source byte, minutiae included
	BitOwnDiag     uint16 = 1 << 12 // has diagnostics of its own
	BitSubtreeDiag uint16 = 1 << 13 // it or a descendant, skipped tokens included, has diagnostics
	BitValid       uint16 = 1 << 15 // set on every stored entry
)

// The split of a token's Entry.A between its minutiae widths.
const (
	TrailingBits = 12
	MaxTrailing  = 1<<TrailingBits - 1
	MaxLeading   = 1<<(32-TrailingBits) - 1
)

// InvalidTokenKind and EOFTokenKind are the values of cst.INVALID_TOKEN and cst.EOF_TOKEN, the
// bounds of the token kinds. Package cst fails to compile when they differ from its kinds.
const (
	InvalidTokenKind uint16 = 193
	EOFTokenKind     uint16 = 490
)

// IsTokenKind reports whether kind, a cst.SyntaxKind, is a token kind: a kind up to
// INVALID_TOKEN, or EOF_TOKEN.
func IsTokenKind[K ~uint16](kind K) bool {
	return uint16(kind) <= InvalidTokenKind || uint16(kind) == EOFTokenKind
}

// TokenWidths are the minutiae widths of a token whose widths do not fit Entry.A.
type TokenWidths struct{ Leading, Trailing uint32 }

// Span is a run of a side table.
type Span struct{ Start, Len uint32 }

// SkippedToken is a token the parser skipped, recorded on the token it was attached to.
type SkippedToken struct {
	Kind       uint16 // a cst.SyntaxKind
	Trailing   bool   // in the host's trailing minutiae; leading otherwise
	Start, End uint32
	// FullStart and FullEnd extend the text range by the token's own minutiae, which the host's
	// minutiae hold around it.
	FullStart, FullEnd uint32
	// Flagged is set when the token had diagnostics before it was skipped.
	Flagged bool
	Diags   Span
}

// NoRange is both offsets of a Diagnostic that names no discarded token, which no source offset
// can be.
const NoRange = -1

// Diagnostic is a syntax diagnostic as the builder records it. cst.NewUnit converts each into a
// cst.Diagnostic.
type Diagnostic struct {
	Code diagnostics.DiagnosticCode
	// Start and End are the text range of the token the parser discarded, when the diagnostic
	// names one; otherwise both are NoRange.
	Start, End int
}

// Tables are the arrays a unit is made of. cst/build fills them and cst.NewUnit takes them over.
type Tables struct {
	FileName string
	Source   string
	Entries  []Entry
	// Widths holds the minutiae widths of tokens whose widths do not fit Entry.A, by entry index.
	Widths map[uint32]TokenWidths
	// Diags holds the diagnostics of every entry and skipped token, each one's as one run.
	Diags []Diagnostic
	// DiagRuns maps an entry with its own diagnostics to its run of Diags.
	DiagRuns map[uint32]Span
	// Skipped holds the skipped tokens of every token, each token's as one run.
	Skipped []SkippedToken
	// SkippedRuns maps a token with skipped tokens to its run of Skipped.
	SkippedRuns map[uint32]Span
}

// SlotCount returns the number of bits set in mask: at most 16, so the conversion cannot overflow.
func SlotCount(mask uint16) uint32 {
	return uint32(bits.OnesCount16(mask)) //nolint:gosec // OnesCount16 returns at most 16
}

// TableIndex converts the length of, or an index into, one of the tables of a builder or a unit. A
// table cannot reach 2^32 records: each record stands for a token, a node or an edit of the
// parser over a source below 4 GiB, and the records would need far more memory than the process has.
func TableIndex(i int) uint32 {
	if i < 0 || i > math.MaxUint32 {
		panic("cst: table index out of the 32-bit range") //nolint:forbidigo // unreachable: see the comment above
	}
	return uint32(i)
}
