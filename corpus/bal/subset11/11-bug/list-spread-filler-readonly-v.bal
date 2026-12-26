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

const int[2] BASE = [1, 2];

function replaceFirst([int, int] items) returns int {
    items[0] = 99;
    return 3;
}

public function main() {
    [int, int] t = [1, 2];
    readonly & [int, int, int] filled = [...t];
    io:println(filled); // @output [1,2,0]
    any value = filled;
    io:println(value is readonly); // @output true

    readonly & [int, int] exact = [...t];
    io:println(exact); // @output [1,2]

    int[] & readonly open = [0, ...t, ...BASE];
    io:println(open); // @output [0,1,2,1,2]

    readonly & int[5] ordered = [...t, replaceFirst(t), ...t];
    io:println(ordered); // @output [1,2,3,99,2]

    t[1] = 50;
    io:println(filled); // @output [1,2,0]
}
