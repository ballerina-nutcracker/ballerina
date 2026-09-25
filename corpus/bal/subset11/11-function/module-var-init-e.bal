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

// A module-level variable initializer is checked against the variable's type.
int a = "s"; // @error a string is not an int

// A lambda nested in an initializer is analyzed once, so its error is reported once.
(function () returns int)[] fs = [
    function () returns int {
        int x = "s"; // @error a string is not an int
        return x;
    }
];

int calls = 0;

function next() returns int {
    calls += 1;
    return calls;
}

// The type descriptor of a module-level variable is analyzed too.
record {| int v = next(); |} r = {}; // @error a record field default must be isolated

// The default is checked even when the initializer supplies the field.
record {| int v = next(); |} r2 = {v: 1}; // @error a record field default must be isolated

function makeR() returns record {| int v; |} {
    return {v: 1};
}

// The default is checked when the initializer is not a record constructor.
record {| int v = next(); |} r3 = makeR(); // @error a record field default must be isolated

public function main() {
    io:println(a, fs.length(), r.v, r2.v, r3.v);
}
