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

isolated function sum(int[] xs) returns int {
    int total = 0;
    foreach int x in xs {
        total += x;
    }
    return total;
}

// A call to cloneReadOnly is an isolated expression (spec 6.15), so an
// isolated function can pass it to a start action.
isolated function startSum(int[] xs) returns int {
    future<int> f = start sum(xs.cloneReadOnly());
    return checkpanic wait f;
}

public function main() {
    io:println(startSum([1, 2, 3])); // @output 6
}
