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

isolated function g() returns int|error {
    return error("boom");
}

type F isolated function (int|error x = check g()) returns int; // @error check in a default expression is unimplemented (#1219)

isolated function f(int|error x) returns int {
    return x is int ? x : -1;
}

public function main() {
    F fn = f;
    io:println(fn());
}
