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
    string name;
    string[] tags;
|};

// A mutable table does not belong to readonly & table<R>, and the rows of a
// readonly table are constructed as immutable (spec 5.4.3, 6.7.3).
function mutableToReadonly(table<R> key(id) m) returns readonly & table<R> key(id) {
    return m; // @error
}

function mutableMember(string[] tags) returns readonly & table<R> key(id) {
    return table [{id: 2, name: "b", tags: tags}]; // @error
}

public function main() {
}
