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

int value;

final (function ())[] fns = [show]; // @error
final record {| function () f; |} holder = {f: show}; // @error
final map<function ()> named = {s: show}; // @error
final any anyValue = show; // @error
final error<record {| function () f; |}> detailErr = error("m", f = show); // @error
final error openErr = error("m", f = show); // @error

class Holder {
    function () f = show;
}

final Holder objHolder = new; // @error

function init() {
    function () a = fns[0];
    a(); // @error
    function () b = holder.f;
    b(); // @error
    function ()? c = named["s"];
    if c is function () {
        c(); // @error
    }
    io:println(anyValue is function (), detailErr, openErr);
    function () d = objHolder.f;
    d(); // @error
    value = 5;
}

function show() {
    io:println(value);
}

public function main() {
    io:println(value);
}
