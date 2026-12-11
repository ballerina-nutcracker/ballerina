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

import (
	"encoding/binary"
	"fmt"
	"strings"
	"testing"
)

func TestUnmarshalTypePool_RejectsCountPastEnd(t *testing.T) {
	t.Parallel()
	defer func() {
		if msg := fmt.Sprint(recover()); !strings.Contains(msg, "exceeds remaining") {
			t.Fatalf("expected length prefix error, got %q", msg)
		}
	}()
	UnmarshalTypePool(binary.BigEndian.AppendUint32(nil, 1<<31), CreateTypeEnv())
}
