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

const boolean ALWAYS = true;

// Only the literals true and false rule a branch out.
function constantCondition() {
    int x;
    if ALWAYS {
        x = 1;
    }
    io:println(x); // @error
}

function groupedCondition() {
    int x;
    if (true) {
        x = 1;
    }
    io:println(x); // @error
}

function whileCondition(boolean c) {
    int x;
    while c {
        x = 1;
    }
    io:println(x); // @error
}

function earlyBreak(boolean c) {
    int x;
    while true {
        if c {
            break;
        }
        x = 1;
        io:println(x);
        break;
    }
    io:println(x); // @error
}

function foreachBody(int[] nums) {
    int x;
    foreach int n in nums {
        x = n;
    }
    io:println(x); // @error
}

function nonExhaustiveMatch(int n) {
    int x;
    match n {
        1 => {
            x = 1;
        }
    }
    io:println(x); // @error
}

function clauseMissesAssignment(int n) {
    int x;
    match n {
        1 => {
            x = 1;
        }
        _ => {
        }
    }
    io:println(x); // @error
}

// The declaration takes the value of the last iteration away.
function redeclared() {
    foreach int i in 0 ..< 2 {
        int x;
        if i == 0 {
            x = i;
        }
        io:println(x); // @error
    }
}

function compound() {
    int x;
    x += 1; // @error
    io:println(x);
}

function memberAssignment() {
    int[] list;
    list[0] = 1; // @error
    map<int> m;
    m["a"] = 1; // @error
}

public function main() {
    constantCondition();
    groupedCondition();
    whileCondition(true);
    earlyBreak(true);
    foreachBody([1]);
    nonExhaustiveMatch(1);
    clauseMissesAssignment(1);
    redeclared();
    compound();
    memberAssignment();
}
