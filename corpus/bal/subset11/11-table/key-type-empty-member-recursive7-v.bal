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

type Tree record {|
    Tree[] children;
|};

// The empty member of the row type refers to Tree, a recursive type that is already defined.
type Group record {|
    Group[] children;
    table<R|record {| readonly string id; string v; Tree tree; [never] n; |}> key(id) t;
|};

function show(table<R|record {| readonly string id; string v; Tree tree; [never] n; |}> key(id) t) {
    io:println(t);
}

public function main() {
    Group g = {children: [], t: table [{id: 1, v: "a"}]};
    show(g.t); // @output [{"id":1,"v":"a"}]
    io:println(g.t[1]); // @output {"id":1,"v":"a"}
}
