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

// A table filler has the type's definite key sequence, and is readonly when the type is (spec 5.9.1).
// Fixed-length lists are filled at compile time; growing lists are filled at runtime.
public function main() {
    table<R> key(id)[2] a = [];
    io:println(a[0].toBalString()); // @output table key(id) []
    table<R> key(id)[] b = [];
    b[1] = table [];
    io:println(b[0].toBalString()); // @output table key(id) []

    table<R>[2] c = [];
    io:println(c[0].toBalString()); // @output table key() []

    (readonly & table<R> key(id))[2] d = [];
    io:println(d[0] === d[0].clone()); // @output true
    (readonly & table<R> key(id))[] e = [];
    e[1] = table [];
    io:println(e[0] === e[0].clone()); // @output true

    io:println(a[0] === a[0].clone()); // @output false
    io:println(b[0] === b[0].clone()); // @output false
}
