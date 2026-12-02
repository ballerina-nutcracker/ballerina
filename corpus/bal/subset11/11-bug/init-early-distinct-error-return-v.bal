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

type NegError distinct error;

class B {
    int v;

    function init(int v) returns NegError? {
        match v {
            -1 => {
                return error NegError("neg");
            }
        }
        self.v = v;
    }
}

public function main() {
    B|NegError b = new (3);
    io:println(b is B); // @output true
    B|NegError b2 = new (-1);
    if b2 is NegError {
        io:println(b2.message()); // @output neg
    }
}
