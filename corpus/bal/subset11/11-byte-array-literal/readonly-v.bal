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
// @productions byte-array-literal intersection-type-descriptor type-test-expr
import ballerina/io;

function isReadonly(any|error v) returns boolean {
    return v is readonly;
}

function isByteArray1(any|error v) returns boolean {
    return v is byte[1];
}

function isSingleton171(any|error v) returns boolean {
    return v is [171];
}

public function main() {
    readonly r = base16 `AB`;
    io:println(isReadonly(r), " ", isByteArray1(r), " ", isSingleton171(r)); // @output true true true
    readonly & byte[] rb = base64 `SGk=`;
    io:println(rb, " ", isReadonly(rb)); // @output [72,105] true
    byte[1] & readonly fixed = base64 `qw==`;
    io:println(fixed, " ", isSingleton171(fixed)); // @output [171] true
    readonly & [171] exact = base16 `AB`;
    io:println(exact); // @output [171]
}
