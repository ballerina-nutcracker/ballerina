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

package semtypes

import "testing"

// XML assignability currently cannot distinguish sequence-only BDDs from
// singleton types. Check the projected primitives and sequence directly.
func TestXMLMemberType(t *testing.T) {
	t.Parallel()

	empty := xmlSingleton(xmlPrimitiveNever)
	readonlyElement := xmlSingleton(xmlPrimitiveElementReadonly)
	elementSequence := XMLSequence(readonlyElement)
	commentSequence := XMLSequence(XMLComment)
	elementOrComment := XMLSequence(Union(readonlyElement, XMLComment))
	commentKinds := xmlPrimitiveCommentReadonly | xmlPrimitiveCommentRw
	textOnlySequence := Diff(XMLText, xmlSingleton(xmlPrimitiveText|xmlPrimitiveNever))

	tests := []struct {
		name     string
		receiver SemType
		want     int
	}{
		{"never", Never, 0},
		{"empty XML", empty, xmlPrimitiveNever},
		{"unconstrained XML", XML, xmlPrimitiveAllMask},
		{"readonly singleton", readonlyElement, xmlPrimitiveElementReadonly | xmlPrimitiveNever},
		{"readonly multi-item sequence", Diff(elementSequence, Union(readonlyElement, empty)), xmlPrimitiveElementReadonly | xmlPrimitiveNever},
		{"union of multi-item sequences", Diff(Union(elementSequence, commentSequence), xmlSingleton(xmlPrimitiveAllMask)), xmlPrimitiveElementReadonly | commentKinds | xmlPrimitiveNever},
		{"sequence with a required comment", Diff(elementOrComment, elementSequence), xmlPrimitiveElementReadonly | commentKinds | xmlPrimitiveNever},
		{"uninhabited text-only sequence", textOnlySequence, 0},
	}
	for _, test := range tests {
		t.Run(test.name, func(t *testing.T) {
			t.Parallel()

			result := XMLMemberType(test.receiver)
			if test.want == 0 {
				if !IsNever(result) {
					t.Fatalf("expected never, got %v", result)
				}
				return
			}
			projected, ok := getComplexSubtypeData(result, btXML).(*xmlSubtype)
			if !ok || !isNothing(projected.Sequence) || projected.Primitives != test.want {
				t.Fatalf("expected XML primitives %#x with an empty sequence BDD, got %v", test.want, result)
			}
		})
	}
}
