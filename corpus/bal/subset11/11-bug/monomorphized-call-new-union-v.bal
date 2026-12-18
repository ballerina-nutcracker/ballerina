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


// Calls to dependently-typed functions, nested too, are arguments of an
// implicit new whose expected type is a union of classes.

import ballerina/io;
import ballerina/lang.value;

type I int;

function id(int i) returns int => i;

class A {
    int v;

    function init(int v) {
        self.v = v;
    }
}

class B {
    string s;

    function init(string s) {
        self.s = s;
    }
}

public function main() returns error? {
    A|B x = new (value:clone(1));
    io:println(x is A); // @output true
    A|B y = new (check value:cloneWithType(check value:cloneWithType(2, I), I));
    io:println(y is A); // @output true
    A|B z = new (id(value:clone(3)));
    io:println(z is A); // @output true
}
