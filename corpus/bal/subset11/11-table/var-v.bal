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

type Inferred record {|
    readonly int id;
    string name?;
    float x?;
|};

// Without a contextually expected type the row type is the smallest record type
// that is a supertype of the rows' static types (spec 6.7.3); key fields are made
// read-only, matching jBallerina.
public function main() {
    var t = table key(id) [{id: 1, name: "a"}, {id: 2, x: 1.5}];
    io:println(t); // @output [{"id":1,"name":"a"},{"id":2,"x":1.5}]
    table<Inferred> key(id) u = t;
    io:println(u[2]); // @output {"id":2,"x":1.5}

    var k = table [{a: 1}, {a: 2, b: "x"}];
    table<record {| int a; string b?; |}> v = k;
    io:println(v); // @output [{"a":1},{"a":2,"b":"x"}]

    var m = table key(id, code) [{id: 1, code: "p"}];
    table<record {| readonly int id; readonly string code; |}> key(id, code) w = m;
    io:println(w); // @output [{"id":1,"code":"p"}]
}
