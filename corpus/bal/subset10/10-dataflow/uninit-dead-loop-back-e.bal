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

// The unreachable code is not reported here, because that check runs only if this one finds no error (see
// unreachable-dead-branch-e).
function f(boolean c) {
    int x;
    x = 0;
    int y;
    boolean d = c;
    while d {
        if false {
            x = 1;
            y = 1;
            continue;
        }
        d = false;
    }
    io:println(x, y); // @error
}

public function main() {
    f(true);
}
