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

public function main() {
    // Each candidate type of the list is tried on the inferred function, which binds the pattern of its query
    [function (int) returns int[], int]|[function (string) returns int[], int] l = [x => from var [a, b] in [[x, x + 1]] select a + b, 1];
    if l is [function (int) returns int[], int] {
        var f = l[0];
        io:println(f(1)); // @output [3]
    }
}
