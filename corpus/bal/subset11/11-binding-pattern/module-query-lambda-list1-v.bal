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

// The anonymous function reads the pattern variables of the module-level query that encloses it
int[] sums = from var [a, b] in [[1, 2], [3, 4]]
    select call(function() returns int {
        return a + b;
    });

function call(function () returns int f) returns int {
    return f();
}

public function main() {
    io:println(sums); // @output [3,7]
}
