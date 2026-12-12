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
    int y = 10;
    match from int x in [1] do {
        io:println(y + x); // @output 11
    } {
        () => {
            io:println("nil"); // @output nil
        }
    }
    ()[] inSelect = from int x in [1, 2] select from int z in [x] do {
        io:println(y + z); // @output 11
                           // @output 12
    };
    io:println(inSelect.length()); // @output 2
    error? cast = <error?>from int x in [3] do {
        io:println(y + x); // @output 13
    };
    io:println(cast is ()); // @output true
    foreach var _ in from int x in [4] select from int z in [x] do {
        io:println(y + z); // @output 14
    } {
        io:println("item"); // @output item
    }
    from var _ in from int x in [5] select from int z in [x] do {
        io:println(y + z); // @output 15
    } do {
        io:println("frame"); // @output frame
    };
    io:println(returnFromMatchTarget()); // @output 6
}

function returnFromMatchTarget() returns int {
    match from int x in [6] do {
        return x;
    } {
        () => {
        }
    }
    return 0;
}
