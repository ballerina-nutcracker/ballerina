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

package text

import (
	"sort"
	"unicode/utf16"
	"unicode/utf8"
)

// TextLine represents a single line in the TextDocument.
type TextLine interface {
	LineNo() int
	Text() string
	StartOffset() int
	EndOffset() int
	EndOffsetWithNewLines() int
	Length() int
	// Column returns the UTF-16 code-unit column of byteOffset within the line.
	Column(byteOffset int) int
}

type textLineImpl struct {
	lineNo               int
	text                 string
	startOffset          int
	endOffset            int
	lengthOfNewLineChars int
	// multiByteEnds holds the end byte offset of each multi-byte character.
	multiByteEnds []int
	// extraBytes holds the bytes beyond one per UTF-16 code unit, up to the matching end in multiByteEnds.
	extraBytes []int
}

func NewTextLine(lineNo int, text string, startOffset, endOffset, lengthOfNewLineChars int) TextLine {
	tl := &textLineImpl{
		lineNo:               lineNo,
		text:                 text,
		startOffset:          startOffset,
		endOffset:            endOffset,
		lengthOfNewLineChars: lengthOfNewLineChars,
	}
	extra := 0
	for i := 0; i < len(text); {
		if text[i] < utf8.RuneSelf {
			i++
			continue
		}
		r, size := utf8.DecodeRuneInString(text[i:])
		i += size
		extra += size - utf16.RuneLen(r)
		tl.multiByteEnds = append(tl.multiByteEnds, i)
		tl.extraBytes = append(tl.extraBytes, extra)
	}
	return tl
}

func (tl textLineImpl) LineNo() int {
	return tl.lineNo
}

func (tl textLineImpl) Text() string {
	return tl.text
}

func (tl textLineImpl) StartOffset() int {
	return tl.startOffset
}

func (tl textLineImpl) EndOffset() int {
	return tl.endOffset
}

func (tl textLineImpl) EndOffsetWithNewLines() int {
	return tl.endOffset + tl.lengthOfNewLineChars
}

func (tl textLineImpl) Length() int {
	return tl.endOffset - tl.startOffset
}

func (tl textLineImpl) Column(byteOffset int) int {
	n := sort.SearchInts(tl.multiByteEnds, byteOffset+1)
	if n == 0 {
		return byteOffset
	}
	return byteOffset - tl.extraBytes[n-1]
}
