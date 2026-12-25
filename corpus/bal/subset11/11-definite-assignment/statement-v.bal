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

isolated int shared = 9;

type Color "red"|"green";

function literalCondition() returns int {
    int x;
    if true {
        x = 1;
    }
    return x;
}

function loopBreak(int bound) returns int {
    int x;
    int i = 0;
    while true {
        i += 1;
        if i < bound {
            continue;
        }
        x = i;
        break;
    }
    return x;
}

function exhaustiveMatch(Color color) returns int {
    int x;
    match color {
        "red" => {
            x = 1;
        }
        "green" => {
            x = 2;
        }
    }
    return x;
}

function exitingBranches(int n) returns int {
    int x;
    if n == 0 {
        return -1;
    } else if n == 1 {
        panic error("one");
    } else {
        x = n;
    }
    return x;
}

function destructure() returns int {
    int a;
    int b;
    [a, b] = [3, 4];
    b += a;
    return b;
}

function assignedInLock() returns int {
    int x;
    lock {
        x = shared;
    }
    return x;
}

public function main() {
    io:println(literalCondition()); // @output 1
    io:println(loopBreak(3)); // @output 3
    io:println(exhaustiveMatch("green")); // @output 2
    io:println(exitingBranches(5)); // @output 5
    io:println(destructure()); // @output 7
    io:println(assignedInLock()); // @output 9
}
