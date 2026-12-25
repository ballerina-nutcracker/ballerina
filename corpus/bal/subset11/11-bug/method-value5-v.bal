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

type Narrow object {
    function get(int x) returns int;
};

type Wide object {
    function get(int|string x) returns int|string;
};

class C {
    function get(int|string x) returns int {
        return x is int ? x : 5;
    }
}

public function main() {
    Narrow & Wide c = new C();
    function (int) returns int narrow = c.get;
    function (int|string) returns int|string wide = c.get;
    io:println(narrow(1)); // @output 1
    io:println(wide("s")); // @output 5
}
