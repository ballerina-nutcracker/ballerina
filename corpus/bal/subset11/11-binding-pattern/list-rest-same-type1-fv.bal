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

function cond() returns boolean {
    return true;
}

public function main() {
    // The type of the conditional expression is a union of two list types written separately
    var [a, ...r] = cond() ? [1, 2] : [3, 4]; // @error rest binding pattern on a non-atomic type is not supported
    io:println(a); // @output 1
    io:println(r); // @output [2]
}
