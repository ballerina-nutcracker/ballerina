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

package text

import "testing"

func TestLinePositionFromTextPositionCountsUTF16CodeUnits(t *testing.T) {
	t.Parallel()
	doc := NewStringTextDocument("a\r\nü x\n€😀 y\nlast ü")
	// Build the lazy line map before the parallel subtests share doc.
	if _, _, err := doc.LinePositionFromTextPosition(0); err != nil {
		t.Fatal(err)
	}
	tests := []struct {
		name              string
		offset            int
		wantLine, wantCol int
	}{
		{"start of document", 0, 0, 0},
		{"end of ASCII line before CRLF", 1, 0, 1},
		{"start of line after CRLF", 3, 1, 0},
		{"after two-byte character", 5, 1, 1},
		{"after two-byte character and space", 6, 1, 2},
		{"end of line with two-byte character", 7, 1, 3},
		{"after three-byte character", 11, 2, 1},
		{"after four-byte character", 15, 2, 3},
		{"end of line with three- and four-byte characters", 17, 2, 5},
		{"end of document", 25, 3, 6},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			line, col, err := doc.LinePositionFromTextPosition(tt.offset)
			if err != nil {
				t.Fatalf("offset %d: unexpected error: %v", tt.offset, err)
			}
			if line != tt.wantLine || col != tt.wantCol {
				t.Errorf("offset %d: got %d:%d, want %d:%d", tt.offset, line, col, tt.wantLine, tt.wantCol)
			}
		})
	}
}

func TestLinePositionFromTextPositionRejectsOutOfRange(t *testing.T) {
	t.Parallel()
	doc := NewStringTextDocument("ü")
	for _, offset := range []int{-1, 3} {
		if _, _, err := doc.LinePositionFromTextPosition(offset); err == nil {
			t.Errorf("offset %d: expected an error", offset)
		}
	}
}
