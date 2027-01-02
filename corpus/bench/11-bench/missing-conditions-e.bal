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


function missingCondition0(int x) returns int {
    if x > {
        return x; // @error
    }
    return 0;
}

function run0() returns int => missingCondition0(1);

function missingCondition1(int x) returns int {
    if x > {
        return x; // @error
    }
    return 0;
}

function run1() returns int => missingCondition1(1);

function missingCondition2(int x) returns int {
    if x > {
        return x; // @error
    }
    return 0;
}

function run2() returns int => missingCondition2(1);

function chunk0() returns int {
    int total = 0;
    total += run0();
    total += run1();
    total += run2();
    return total;
}

public function main() {
    int total = 0;
    total += chunk0();
    io:println(total);
}
