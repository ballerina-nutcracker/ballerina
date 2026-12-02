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

type R record {|
    readonly int id;
    string v;
|};

// The second member of each row type is empty, so the row type is R and the key type is int, also in a recursive
// type definition and when the member is empty only because of a nested type.
type Group record {|
    Group[] children;
    table<R|record {| readonly string id; [never] v; |}> key(id) members;
|};

public function main() {
    table<R|record {| readonly string id; never v; |}> key(id) t = table [{id: 1, v: "a"}];
    _ = t["x"]; // @error
    Group g = {children: [], members: table [{id: 1, v: "a"}]};
    _ = g.members["x"]; // @error
}
