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

package codec

import (
	"encoding/binary"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

func TestMarshalProgram_RejectsEmptyPackages(t *testing.T) {
	t.Parallel()
	if _, err := MarshalProgram(semtypes.CreateTypeEnv(), nil); err == nil {
		t.Fatal("expected an error when marshaling zero BIR packages")
	}
}

func TestUnmarshalProgram_RejectsMalformedFraming(t *testing.T) {
	t.Parallel()
	countExceedingSize := make([]byte, 8)
	binary.BigEndian.PutUint32(countExceedingSize[:4], 1000)
	truncatedPackage := make([]byte, 8)
	binary.BigEndian.PutUint32(truncatedPackage[:4], 1)
	binary.BigEndian.PutUint32(truncatedPackage[4:], 100)

	tests := []struct {
		name string
		data []byte
	}{
		{name: "shorter than the count header", data: []byte{1, 2, 3}},
		{name: "zero package count", data: make([]byte, 4)},
		{name: "count too large for the payload size", data: countExceedingSize},
		{name: "package length past the end", data: truncatedPackage},
		{name: "invalid BIR bytes", data: []byte{0, 0, 0, 1, 0, 0, 0, 4, 1, 2, 3, 4}},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			if _, _, err := UnmarshalProgram(tt.data); err == nil {
				t.Fatal("expected an error")
			}
		})
	}
}
