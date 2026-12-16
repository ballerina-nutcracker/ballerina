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

function inMatchTarget() returns int {
    match from int x in [1] do {
        return x;
        io:println("unreachable"); // @error unreachable code
    } {
        () => {
        }
    }
    return 0;
}

function inSelect() returns int {
    ()[] r = from int x in [1] select from int z in [x] do {
        return z;
        io:println("unreachable"); // @error unreachable code
    };
    return r.length();
}

public function main() {
    io:println(inMatchTarget());
    io:println(inSelect());
}
