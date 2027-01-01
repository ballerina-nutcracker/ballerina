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

type T client object {
    resource function get a() returns int;
    resource function get b() returns string;
};

// Declaration order does not matter (#1671).
type U client object {
    resource function get b() returns string;
    resource function get a() returns int;
};

function uToT(U u) returns T {
    return u;
}

function tToU(T t) returns U {
    return t;
}

type PathId int;

type Spelled1 client object {
    resource function get [byte b]/[PathId id]/[int|string u]/[-0.0 z]/[1.0d d]/[string:Char c]() returns int;
    resource function post items/[int... ids]() returns int;
};

// Equal path types give the same resource however they are written.
type Spelled2 client object {
    resource function get [int:Unsigned8 x]/[int y]/[string|int v]/[0.0 w]/[1.00d e]/[string:Char k]() returns int;
    resource function post items/[int... others]() returns int;
};

function spelled1To2(Spelled1 s) returns Spelled2 {
    return s;
}

function spelled2To1(Spelled2 s) returns Spelled1 {
    return s;
}

type OnlyA client object {
    resource function get a() returns int;
};

type Covariant client object {
    resource function get a() returns byte;
};

// Return types are covariant for the same path.
function covariantReturn(Covariant c) returns OnlyA {
    return c;
}

type Mixed client object {
    resource function get a() returns int;
    resource function post a() returns int;
    function get() returns int;
};

type GetOnly client object {
    resource function get a() returns int;
    function get() returns int;
};

// Different method names and plain methods are independent.
function mixedToGetOnly(Mixed m) returns GetOnly {
    return m;
}

public function main() {
    io:println("ok"); // @output ok
}
