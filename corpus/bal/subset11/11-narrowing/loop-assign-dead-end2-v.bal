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

// Every path from the assignment ends in a return inside one of two branches,
// so none reaches the next iteration.
public function main() {
    int|string x = 1;
    if x is int {
        foreach int i in 0 ..< 2 {
            int y = x + i;
            x = next(y);
            if i == 0 {
                if x is string {
                    io:println("s");
                    return;
                } else if x is int {
                    io:println(x); // @output 1
                    return;
                }
            } else {
                if x is string {
                    io:println("t");
                    return;
                } else if x is int {
                    io:println(x + 1);
                    return;
                }
            }
        }
    }
}

function next(int c) returns int|string {
    return c > 5 ? "s" : c;
}
