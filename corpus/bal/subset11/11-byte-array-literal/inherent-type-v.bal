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
// @productions byte-array-literal local-var-decl-stmt type-test-expr
import ballerina/io;

function isByteArray2(any v) returns boolean {
    return v is byte[2];
}

function isReadonly(any v) returns boolean {
    return v is readonly;
}

function isSingleton171(any v) returns boolean {
    return v is [171];
}

public function main() {
    var inferred = base16 `4869`;
    io:println(isByteArray2(inferred), " ", isReadonly(inferred)); // @output true false
    byte[] open = base64 `SGk=`;
    io:println(isByteArray2(open), " ", isReadonly(open)); // @output true false
    int[] wider = base16 `4869`;
    io:println(isByteArray2(wider)); // @output true
    any top = base16 `4869`;
    io:println(isByteArray2(top), " ", isReadonly(top)); // @output true false
    any single = base16 `AB`;
    io:println(isSingleton171(single)); // @output false
    open[0] = 1;
    io:println(open); // @output [1,105]
}
