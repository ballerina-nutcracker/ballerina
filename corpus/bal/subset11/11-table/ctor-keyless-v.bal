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

// Without a key-specifier in either the constructor or the expected type the
// key sequence is empty, so rows need not have distinct keys (spec 5.4.3, 6.7.3).
public function main() {
    table<map<int>> a = table [{x: 1}, {x: 1}, {y: 2}];
    io:println(a); // @output [{"x":1},{"x":1},{"y":2}]

    table<R> key<int> b = table [{id: 1, name: "a"}, {id: 1, name: "a"}];
    io:println(b); // @output [{"id":1,"name":"a"},{"id":1,"name":"a"}]

    anydata c = table [{k: "v"}];
    io:println(c); // @output [{"k":"v"}]

    table<R>|int d = table [{id: 5, name: "e"}];
    io:println(d); // @output [{"id":5,"name":"e"}]
}
