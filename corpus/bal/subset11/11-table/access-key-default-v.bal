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
    readonly record {| int a = 1; |} k;
    string name;
|};

// A key expression takes the key constraint as its expected type, so a mapping
// constructor key that leaves out a field of an inline record key constraint
// gets the field's default value (spec 6.11, 6.7.4).
public function main() {
    table<R> key(k) t = table [{k: {a: 1}, name: "x"}];
    table<R> key<record {| int a = 1; |}> u = t;
    R? r = u[{}];
    io:println(r); // @output {"k":{"a":1},"name":"x"}
}
