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

// Clone deep-copies a table keeping its inherent type; an immutable table is
// returned as is (spec 5.9.2.1).
public function main() {
    table<R> key(id) t = table [{id: 1, name: "a"}];
    table<R> key(id) c = t.clone();
    io:println(c == t); // @output true
    io:println(c === t); // @output false
    any v = c;
    io:println(v is table<R> key(id)); // @output true

    foreach R r in c {
        r.name = "changed";
    }
    io:println(t); // @output [{"id":1,"name":"a"}]
    io:println(c); // @output [{"id":1,"name":"changed"}]

    readonly & table<R> key(id) ro = table [{id: 2, name: "b"}];
    readonly & table<R> key(id) roc = ro.clone();
    io:println(roc === ro); // @output true

    map<table<R> key(id)> holder = {x: t, y: t};
    map<table<R> key(id)> holderClone = holder.clone();
    io:println(holderClone["x"] === holderClone["y"]); // @output true
    io:println(holderClone["x"] === t); // @output false
}
