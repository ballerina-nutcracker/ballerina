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
package parser

import "sort"

// offsetMap maps the offsets of a sub-lexer's input, a string the parser built, to offsets in
// the source. The zero offsetMap maps every offset to itself, for the main lexer.
type offsetMap struct {
	// segments are sorted by reader offset. An offset maps to the source offset of the last
	// segment that starts at or before it, plus its distance from that segment's start, but not
	// past the segment's end in the source.
	segments []offsetSegment
}

// offsetSegment is a run of a sub-lexer's input that starts at offset reader and covers the
// source range [source, end). A run the parser substituted, such as the placeholder of an XML
// interpolation, can be longer than its range in the source.
type offsetSegment struct{ reader, source, end int }

func (m offsetMap) source(offset int) int {
	if len(m.segments) == 0 {
		return offset
	}
	i := max(sort.Search(len(m.segments), func(i int) bool { return m.segments[i].reader > offset })-1, 0)
	segment := m.segments[i]
	return min(segment.source+offset-segment.reader, segment.end)
}
