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
    readonly string code;
    string name;
|};

// A table is shown as table key(k) [R1,R2] in expression style and [R1,R2] in
// informal style (spec 5.9.5).
public function main() {
    table<map<int>> keyless = table [{a: 1}];
    io:println(keyless.toBalString()); // @output table key() [{"a":1}]
    io:println(keyless.toString()); // @output [{"a":1}]

    table<R> key(id, code) t = table [{id: 1, code: "x", name: "n"}];
    io:println(t.toBalString()); // @output table key(id,code) [{"id":1,"code":"x","name":"n"}]
    io:println(t.toString()); // @output [{"id":1,"code":"x","name":"n"}]

    table<R> key(id) empty = table [];
    io:println(empty.toBalString()); // @output table key(id) []

    table<R> key(id, code)[] list = [t];
    io:println(list.toBalString()); // @output [table key(id,code) [{"id":1,"code":"x","name":"n"}]]
    io:println(list); // @output [[{"id":1,"code":"x","name":"n"}]]
}
