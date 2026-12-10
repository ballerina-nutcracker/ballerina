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
// @productions byte-array-literal module-const-decl type-test-expr
import ballerina/io;

const byte[] C = base16 `4869`;
const D = base64 `SGk=`;
const byte[][] E = [base16 `AB`, base64 `AQ==`];

function isReadonly(any v) returns boolean {
    return v is readonly;
}

function isByteArray2(any v) returns boolean {
    return v is byte[2];
}

public function main() {
    io:println(C, " ", isReadonly(C), " ", isByteArray2(C)); // @output [72,105] true true
    readonly & [72, 105] exact = D;
    io:println(exact, " ", isReadonly(D)); // @output [72,105] true
    io:println(E, " ", isReadonly(E[1])); // @output [[171],[1]] true
}
