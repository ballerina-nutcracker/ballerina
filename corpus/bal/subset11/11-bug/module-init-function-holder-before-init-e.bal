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

final (function ())[] fns = [show];
final record {| function () f; |} holder = {f: show};
final map<function ()> named = {s: show};
final any anyValue = show;
final readonly roValue = 1;
final error<record {| function () f; |}> detailErr = error("m", f = show);
final error openErr = error("m", f = show);
final error<record {| int code; |}> causeErr = error("m", openErr, code = 1);

class Holder {
    function () f = show;
}

final Holder objHolder = new;

function init() {
    function () a = fns[0]; // @error
    a();
    function () b = holder.f; // @error
    b();
    function ()? c = named["s"]; // @error
    if c is function () {
        c();
    }
    io:println(anyValue is function ()); // @error
    io:println(roValue); // @error
    io:println(detailErr); // @error
    io:println(openErr.message()); // @error
    io:println(causeErr.cause()); // @error
    function () d = objHolder.f; // @error
    d();
    value = 5;
}

function show() {
    io:println(value);
}

public function main() {
    io:println(value);
}
