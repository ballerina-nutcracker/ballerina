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
import class_init_qualified_self_v.m;

// m:'self names the module variable, not the receiver, so it can be read before every field is initialized
class C {
    int a;
    int b;

    function init() {
        self.a = m:'self;
        self.b = 2;
    }
}

public function main() {
    C c = new;
    io:println(c.a, " ", c.b); // @output 5 2
}
