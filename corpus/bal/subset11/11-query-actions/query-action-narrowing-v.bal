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
    int|string y = 5;
    if y is int {
        from int i in [1] do {
            _ = i;
        };
        io:println(y + 1); // @output 6
    }

    io:println(assignThenReturn()); // @output a
    io:println(assignThenBreak()); // @output b

    int|string z = 1;
    from int i in [1, 2] where z is int do {
        io:println(z + i); // @output 2
        z = "c";
    };
    io:println(z); // @output c

    int|string w = 1;
    from int i in [1, 2] from int j in [1, 2] where w is int let int k = w limit 3 do {
        io:println(k + i + j); // @output 3
        w = "d";
    };
    io:println(w); // @output d
}

function assignThenReturn() returns int|string {
    int|string x = 1;
    if x is int {
        from int i in [1, 2] do {
            _ = i;
            x = "a";
            return x;
        };
    }
    return x;
}

function assignThenBreak() returns int|string {
    int|string x = 1;
    foreach int n in [1, 2] {
        if x is int {
            from int i in [n] do {
                _ = i;
                x = "b";
                break;
            };
        }
    }
    return x;
}
