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

type E error<record {| int code; string reason; |}>;

isolated int counter = 0;

function mapping() {
    int a = 0;
    int b = 0;
    lock {
        counter += 1;
        {a, b} = {a: 1, b: 2}; // @error mapping pattern to variables outside the lock
    }
    io:println(a, b);
}

function mappingRest() {
    int a = 0;
    map<int> rest = {};
    lock {
        counter += 1;
        {a, ...rest} = {a: 1, b: 2}; // @error rest pattern to a variable outside the lock
    }
    io:println(a, rest);
}

function errorPattern() {
    string m = "";
    int c = 0;
    E e = error("m", code = 1, reason = "r");
    lock {
        counter += 1;
        error(m, code = c) = e; // @error error pattern to variables outside the lock
    }
    io:println(m, c);
}

function mixed() {
    int x = 0;
    lock {
        counter += 1;
        int y = 0;
        [y, x] = [1, 2]; // @error one capture refers to a variable outside the lock
        io:println(y);
    }
    io:println(x);
}

public function main() {
    mapping();
    mappingRest();
    errorPattern();
    mixed();
}
