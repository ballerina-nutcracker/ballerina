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

// DeepEquals compares the shape of a table: the members in order and the key
// sequence, ignoring read-only bits and inherent types (spec 5.4.3, 5.9.3).
public function main() {
    table<R> key(id) a = table [{id: 1, name: "x"}, {id: 2, name: "y"}];
    table<R> key(id) b = table [{id: 1, name: "x"}, {id: 2, name: "y"}];
    table<R> key(id) c = table [{id: 2, name: "y"}, {id: 1, name: "x"}];
    table<R> d = table [{id: 1, name: "x"}, {id: 2, name: "y"}];
    readonly & table<R> key(id) e = table [{id: 1, name: "x"}, {id: 2, name: "y"}];
    table<map<anydata>> f = table [{id: 1, name: "x"}, {id: 2, name: "y"}];
    anydata[] g = [{id: 1, name: "x"}, {id: 2, name: "y"}];

    io:println(a == b); // @output true
    io:println(a != b); // @output false
    io:println(a == c); // @output false
    io:println(a == d); // @output false
    io:println(a == e); // @output true
    io:println(d == f); // @output true
    io:println(<anydata>a == g); // @output false
    io:println(a === b); // @output false
    io:println(a === a); // @output true

    table<R> key(id) empty1 = table [];
    table<R> key(id) empty2 = table [];
    table<R> empty3 = table [];
    io:println(empty1 == empty2); // @output true
    io:println(empty1 == empty3); // @output false
}
