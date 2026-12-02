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

import ballerina/io;

type R record {|
    readonly int id;
    string v;
|};

// The table type in the recursive type definition and the same table type outside it are the same type.
type Group record {|
    Group[] children;
    table<R|record {| readonly string id; [never] v; |}> key(id) t;
    table<R|record {| readonly string id; [int, never] v; |}> key(id) u;
|};

function showT(table<R|record {| readonly string id; [never] v; |}> key(id) t) {
    io:println(t);
}

function showU(table<R|record {| readonly string id; [int, never] v; |}> key(id) u) {
    io:println(u);
}

public function main() {
    Group g = {children: [], t: table [{id: 1, v: "a"}], u: table [{id: 2, v: "b"}]};
    showT(g.t); // @output [{"id":1,"v":"a"}]
    showU(g.u); // @output [{"id":2,"v":"b"}]
}
