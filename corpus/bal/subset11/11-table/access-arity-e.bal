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

type C record {|
    readonly int id;
    readonly string code;
|};

// A multi-key access E1, ..., En is equivalent to the list constructor [E1, ..., En], whose
// expected type is the key constraint K (spec 6.11); here K is [int, string].
function tooManyKeys(table<C> key(id, code) t) returns C? {
    return t[1, "a", 2]; // @error
}

public function main() {
}
