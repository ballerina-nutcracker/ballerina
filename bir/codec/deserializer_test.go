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
	"bytes"
	"encoding/binary"
	"fmt"
	"math"
	"strings"
	"testing"

	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

func TestUnmarshal_RejectsLengthPrefixPastEnd(t *testing.T) {
	t.Parallel()
	emptyTypePool := func(env semtypes.Env) []byte {
		pool := semtypes.MarshalTypePool(semtypes.NewTypePool(), env).Bytes()
		b := binary.BigEndian.AppendUint64(nil, uint64(len(pool)))
		return append(b, pool...)
	}
	tests := []struct {
		name  string
		build func(env semtypes.Env) []byte
	}{
		{"type pool size", func(semtypes.Env) []byte {
			return binary.BigEndian.AppendUint64(nil, 1<<40)
		}},
		{"constant pool count", func(env semtypes.Env) []byte {
			return binary.BigEndian.AppendUint64(emptyTypePool(env), 1<<40)
		}},
		{"negative constant pool count", func(env semtypes.Env) []byte {
			return binary.BigEndian.AppendUint64(emptyTypePool(env), math.MaxUint64)
		}},
		{"constant pool string length", func(env semtypes.Env) []byte {
			b := binary.BigEndian.AppendUint64(emptyTypePool(env), 1)
			b = append(b, 1)
			return binary.BigEndian.AppendUint64(b, 1<<40)
		}},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			env := semtypes.CreateTypeEnv()
			ctx := context.NewCompilerContext(context.NewCompilerEnvironment(env, context.TraceOff))
			data := append([]byte(BIR_MAGIC), tt.build(env)...)
			_, err := Unmarshal(ctx, data)
			if err == nil || !strings.Contains(err.Error(), "exceeds remaining") {
				t.Fatalf("expected length prefix error, got %v", err)
			}
		})
	}
}

func TestReadConstValue_RejectsCountPastEnd(t *testing.T) {
	t.Parallel()
	for name, tag := range map[string]typeTag{"map": typeTagMap, "list": typeTagList} {
		t.Run(name, func(t *testing.T) {
			t.Parallel()
			b := []byte{byte(tag)}
			b = binary.BigEndian.AppendUint32(b, math.MaxUint32) // type index -1
			b = append(b, 0)                                     // not readonly
			b = binary.BigEndian.AppendUint64(b, 1<<40)
			br := &birReader{r: bytes.NewReader(b)}
			defer func() {
				if msg := fmt.Sprint(recover()); !strings.Contains(msg, "exceeds remaining") {
					t.Fatalf("expected length prefix error, got %q", msg)
				}
			}()
			br.readConstValue()
		})
	}
}
