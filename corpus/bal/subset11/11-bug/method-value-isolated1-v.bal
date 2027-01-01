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

class A {
    int x = 1;

    isolated function get() returns int {
        return 1;
    }
}

isolated class B {
    isolated function get() returns int {
        return 2;
    }
}

class C {
    final isolated function () returns int get = isolated function () returns int {
        return 3;
    };
}

function run(isolated function () returns int f) returns int {
    return f();
}

function isIsolated(any f) returns boolean {
    return f is isolated function () returns int;
}

public function main() {
    A a = new;
    io:println(isIsolated(a.get)); // @output false
    B b = new;
    io:println(isIsolated(b.get)); // @output true
    isolated function () returns int f = b.get;
    io:println(f()); // @output 2
    B|C bc = new C();
    io:println(run(bc.get)); // @output 3
    bc = new B();
    io:println(run(bc.get)); // @output 2
}
