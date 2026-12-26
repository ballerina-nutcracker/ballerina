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

int first; // @error the return in the foreach body leaves it unassigned

class C {
    int value; // @error the return in the while body leaves it unassigned

    function init(int bound) {
        int n = bound;
        while n < 3 {
            n += 1;
            if n > 1 {
                return;
            }
        }
        self.value = n;
    }
}

function init() {
    foreach int i in 0 ..< 3 {
        if i > 0 {
            return;
        }
    }
    first = 1;
}

function breakInMatch(int n) {
    int x;
    while true {
        match n {
            1 => {
                break;
            }
        }
        x = n;
        break;
    }
    io:println(x); // @error
}

public function main() {
    C c = new (1);
    io:println(first, c.value);
    breakInMatch(1);
}
