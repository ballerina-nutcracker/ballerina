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

type Circle record {|
    readonly int id;
    record {| "circle" kind; |} shape;
|};

type Square record {|
    readonly string id;
    record {| "square" kind; |} shape;
|};

type IsCircle record {|
    readonly int|string id;
    record {| "circle" kind; |} shape;
|};

// The table type in the recursive type definition and the same table type outside it are the same type.
type Group record {|
    Group[] children;
    table<(Circle|Square) & IsCircle> key(id) members;
|};

function show(table<(Circle|Square) & IsCircle> key(id) t) {
    io:println(t);
}

public function main() {
    Group g = {children: [], members: table [{id: 1, shape: {kind: "circle"}}]};
    show(g.members); // @output [{"id":1,"shape":{"kind":"circle"}}]
    table<(Circle|Square) & IsCircle> key(id) current = g.members;
    io:println(current[1]); // @output {"id":1,"shape":{"kind":"circle"}}
    g.members = current;
}
