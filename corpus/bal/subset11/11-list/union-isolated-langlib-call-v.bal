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

// The lang library function materialized while each list member of the union
// is tried keeps its signature for the isolation check.
isolated function f() returns [int]|[string] {
    int[] xs = [5, 6];
    [int]|[string] a = [xs.remove(0)];
    return a;
}

public function main() {
    io:println(f()); // @output [5]
}
