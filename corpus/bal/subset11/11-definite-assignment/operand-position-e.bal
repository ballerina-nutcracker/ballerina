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

function assignedOnlyInElse(boolean c) {
    int x;
    if c {
        io:println("no value");
    } else {
        x = 1;
    }
    io:println(x); // @error
}

function clauses(int[] nums) {
    int x;
    error? e;
    int[] joined = from int n in nums
        join int m in nums on n + x equals m // @error
        select n + m;
    int[] joinedEquals = from int n in nums
        join int m in nums on n equals m + x // @error
        select n + m;
    int[] grouped = from int n in nums
        group by int key = n + x // @error
        select key;
    int[] groupedByVariable = from int n in nums
        group by x // @error
        select [n].length();
    [int, int[]] collected = from int n in nums
        collect [x, [n]]; // @error
    map<int>|error keyed = map from int n in nums
        select ["a", n]
        on conflict e; // @error
    io:println(joined, joinedEquals, grouped, groupedByVariable, collected, keyed is error);
}

function assignedMember(int[] nums) {
    int i;
    nums[i] = 1; // @error
}

public function main() {
    assignedOnlyInElse(false);
    clauses([1]);
    assignedMember([1]);
}
