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
    string name;
|};

type C record {|
    readonly int id;
    readonly string code;
    string name;
|};

// A member access on a table with key constraint K looks the member up by key and
// evaluates to () when there is none; its static type is R? (spec 6.11 member access).
public function main() {
    table<R> key(id) a = table [{id: 1, name: "a"}, {id: 2, name: "b"}];
    R? r1 = a[1];
    io:println(r1); // @output {"id":1,"name":"a"}
    io:println(a[3] is ()); // @output true
    int k = 1;
    io:println(a[k + 1]); // @output {"id":2,"name":"b"}

    table<R> key<int> b = a;
    io:println(b[2]); // @output {"id":2,"name":"b"}

    table<C> key(id, code) c = table [{id: 1, code: "x", name: "p"}, {id: 1, code: "y", name: "q"}];
    io:println(c[1, "y"]); // @output {"id":1,"code":"y","name":"q"}
    io:println(c[1, "z"] is ()); // @output true
    [int, string] pair = [1, "x"];
    io:println(c[pair]); // @output {"id":1,"code":"x","name":"p"}

    // The member is the row itself, not a copy.
    R? r2 = a[2];
    if r2 is R {
        r2.name = "changed";
    }
    io:println(a); // @output [{"id":1,"name":"a"},{"id":2,"name":"changed"}]
}
