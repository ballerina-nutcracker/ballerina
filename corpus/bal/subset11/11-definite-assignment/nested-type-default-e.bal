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

type Reader isolated function () returns int;

isolated function call(Reader read) returns int => read();

const record {|
    int a = call(isolated function () returns int {
        int x;
        return x; // @error
    });
|} CONSTANT = {a: 1};

public function main() {
    final int x;
    record {| int a = x; |}[] inArray = []; // @error
    map<record {| int a = x; |}> inMap = {}; // @error
    table<record {| int a = x; |}> inTable = table []; // @error
    stream<record {| int a = x; |}>? inStream = (); // @error
    error<record {| int a = x; |}>? inError = (); // @error
    io:println(inArray, inMap, inTable, inStream is (), inError is (), CONSTANT);
    x = 1;
}
