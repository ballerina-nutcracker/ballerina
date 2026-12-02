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

// A type test on a table checks its inherent type, as for lists and mappings
// (spec 5.4.3, 6.28).
public function main() {
    table<R> key(id) a = table [{id: 1, name: "x"}];
    anydata x = a;
    io:println(x is table<R> key(id)); // @output true
    io:println(x is table<R> key<int>); // @output true
    io:println(x is table<R>); // @output true
    io:println(x is table<R> key<string>); // @output false
    io:println(x is table<map<anydata>>); // @output true
    io:println(x is map<anydata>); // @output false
    io:println(x is anydata[]); // @output false

    table<R> k = table [];
    anydata y = k;
    io:println(y is table<R> key(id)); // @output false
    io:println(y is table<R> key<int>); // @output true

    if x is table<R> key(id) {
        R? r = x[1];
        io:println(r); // @output {"id":1,"name":"x"}
    }

    table<R> key<int> c = <table<R> key<int>>x;
    io:println(c); // @output [{"id":1,"name":"x"}]
}
