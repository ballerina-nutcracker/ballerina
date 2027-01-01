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

// The key type of a table whose key sequence has a single field is that field's
// type, not a one-member tuple, so key<[int]> does not contain a key(id) table
// (spec 5.4.3).
type R record {|
    readonly int id;
    readonly string code;
|};

function oneMemberTuple() {
    table<R> key<[int]> u = table key(id) [{id: 1, code: "a"}]; // @error
    _ = u;
}

public function main() {
}
