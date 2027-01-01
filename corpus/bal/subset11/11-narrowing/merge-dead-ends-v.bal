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

// Both branches of the first block end at points no run reaches, so only the
// else block contributes to the type of y after the if.
public function main() {
    int|string x = first();
    int|string|boolean y = 2;
    boolean c = flag();
    if c {
        if c {
            if x is string {
                return;
            } else if x is int {
                return;
            }
        } else {
            if x is string {
                return;
            } else if x is int {
                return;
            }
        }
    } else {
        if y is boolean {
            return;
        }
    }
    int|string z = y;
    io:println(z); // @output 2
}

function first() returns int|string => 1;

function flag() returns boolean => false;
