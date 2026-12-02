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

function validate(int v) returns error? {
    if v < 0 {
        return error("neg");
    }
}

class B {
    int v;

    function init(int v) returns error? {
        error? e = validate(v);
        if e is error {
            return e;
        }
        self.v = v;
    }
}

public function main() {
    B|error b = new (3);
    io:println(b is B); // @output true
    B|error b2 = new (-1);
    if b2 is error {
        io:println(b2.message()); // @output neg
    }
}
