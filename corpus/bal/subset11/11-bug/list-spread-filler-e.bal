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

public function main() {
    [int, int] t = [1, 2];
    int[] open = [1, 2];
    [int, int...] atLeastOne = [1];

    [int, int, 1|2] _ = [...t]; // @error
    [int] _ = [...t]; // @error
    [int, string, int] _ = [...t]; // @error
    int[4] _ = [...open]; // @error
    [int, int, int...] _ = [...open]; // @error
    [int, int, int...] _ = [5, ...open]; // @error
    [int, int, int...] _ = [...atLeastOne]; // @error
    [int, int] _ = [...atLeastOne]; // @error
    [int, int...] _ = [...[], 2]; // @error
    [int, int, int...] _ = [...[1], 2]; // @error
}
