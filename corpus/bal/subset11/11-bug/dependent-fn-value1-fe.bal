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
import ballerina/lang.value;

function inferred(int val, typedesc<anydata> retTy = <>) returns retTy = external;

function required(int val, typedesc<anydata> retTy) returns retTy = external;

function isFunction(any val) returns boolean {
    return val is function;
}

function get() returns any {
    return inferred; // @error dependently-typed function used as a value
}

public function main() {
    any a = inferred; // @error dependently-typed function used as a value
    io:println(a is function);
    function (int, typedesc<anydata>) returns anydata b = inferred; // @error dependently-typed function used as a value
    io:println(b is function);
    var c = inferred; // @error dependently-typed function used as a value
    io:println(c is function);
    io:println(isFunction(inferred)); // @error dependently-typed function used as a value
    any d = required; // @error dependently-typed function used as a value
    io:println(d is function);
    any e = value:cloneWithType; // @error dependently-typed langlib function used as a value
    io:println(e is function);
    io:println(get() is function);
}
