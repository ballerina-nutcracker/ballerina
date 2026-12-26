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

function stop() returns never {
    panic error("stop");
}

function xmlStep(xml items) {
    int x;
    xml selected = items/*.get(stop());
    io:println(selected, x); // @error
}

function querySelect(int[] nums) {
    int x;
    var pairs = from int i in nums
        select [i, stop()];
    io:println(pairs, x); // @error
}

function collectAfterWhere(int[] nums) {
    int x;
    int[][] all = from int i in nums
        where stop() is int
        collect [[i], [x]]; // @error
    io:println(all);
}

function limitAfterWhere(int[] nums) {
    int x;
    int[] first = from int i in nums
        where stop() is int
        limit x // @error
        select i;
    io:println(first);
}

function memberAssignment(int[] nums) {
    int x;
    // The value is evaluated before the index.
    nums[stop() is int ? 0 : 1] = x; // @error
}

public function main() {
    xmlStep(xml ``);
    querySelect([]);
    collectAfterWhere([]);
    limitAfterWhere([]);
    memberAssignment([1]);
}
