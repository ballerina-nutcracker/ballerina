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

// The filler value of a table type is an empty table (spec 5.9.1).
public function main() {
    table<R> key(id) t = table [{id: 1, name: "a"}];

    table<R> key(id)[] a = [];
    a[1] = t;
    io:println(a); // @output [[],[{"id":1,"name":"a"}]]
    any a0 = a[0];
    io:println(a0 is table<R> key(id)); // @output true

    table<R> key<int>[] b = [];
    b[1] = t;
    any b0 = b[0];
    io:println(b0 is table<R> key(id)); // @output false
    io:println(b0 is table<R> key<int>); // @output true

    table<map<int>>[2] c = [];
    io:println(c); // @output [[],[]]

    (readonly & table<R> key(id))[] d = [];
    d[1] = table [{id: 2, name: "b"}];
    any d0 = d[0];
    io:println(d0 is readonly); // @output true

    [table<map<int>>, int] e = [];
    io:println(e); // @output [[],0]
}
