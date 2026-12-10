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

isolated int[] data = [1, 2];

// A call to cloneReadOnly is an isolated expression (spec 6.15), so it can
// carry a restricted variable's value out of a lock.
isolated function snapshot() returns int[] & readonly {
    lock {
        return data.cloneReadOnly();
    }
}

isolated function add(int x) {
    lock {
        data.push(x);
    }
}

public function main() {
    int[] & readonly before = snapshot();
    add(3);
    io:println(before); // @output [1,2]
    io:println(snapshot()); // @output [1,2,3]
}
