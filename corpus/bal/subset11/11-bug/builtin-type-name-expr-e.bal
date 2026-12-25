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

function id(typedesc<anydata> t) returns typedesc<anydata> {
    return t;
}

function returned() returns typedesc<anydata> {
    return int; // @error
}

// A builtin type keyword is not an expression (spec 6.9, 4) in any expression position,
// including a typedesc argument.
public function main() returns error? {
    typedesc<anydata> a = int; // @error
    typedesc<anydata> b = (string); // @error
    any l = [json, byte]; // @error
    map<typedesc<anydata>> m = {k: decimal}; // @error
    typedesc<anydata> c = id(float); // @error
    typedesc<anydata> d = id(t = boolean); // @error
    anydata v = 1;
    int i = check v.cloneWithType(int); // @error
    json j = 1;
    int k = check j.fromJsonWithType(int); // @error
    io:println(a, b, l, m, c, d, i, k, returned());
}
