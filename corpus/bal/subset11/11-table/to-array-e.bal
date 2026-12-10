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
|};

type S record {|
    string name;
|};

// toArray on a table<R> returns R[] (lang.table), which is not a subtype of S[] or int[].
function methodCall(table<R> key(id) t) {
    S[] rows = t.toArray(); // @error
    _ = rows;
}

function moduleCall(table<R> key(id) t) {
    int[] rows = table:toArray(t); // @error
    _ = rows;
}

public function main() {
}
