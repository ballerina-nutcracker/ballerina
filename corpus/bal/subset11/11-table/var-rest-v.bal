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

// A computed key gives a row a rest type. The inferred row type's rest type is the
// union of the rows' rest types, and a row that lacks a field contributes its rest
// type to that field (spec 6.7.3).
public function main() {
    string k = "q";
    var t = table [{a: "s", [k]: 7}, {b: "x"}];
    table<record {| string a?; string|int b?; int...; |}> u = t;
    io:println(u); // @output [{"a":"s","q":7},{"b":"x"}]
}
