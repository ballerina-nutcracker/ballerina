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

// Diagnostics name each resource by its accessor, literal segments and path parameter types,
// with equal path types named the same however they are written.

const float NAN = float:NaN;
const float NEG_INF = -float:Infinity;

type AllBasic client object {
    resource function get [string|int|boolean|float|decimal x]() returns int;
};

function allBasic(AllBasic a) returns client object { resource function get [string:Char|"a" x]() returns int; } {
    return a; // @error
}

function booleans(client object { resource function get [true x]() returns int; } t)
        returns client object { resource function get [false x]() returns int; } {
    return t; // @error
}

function ints(client object { resource function get [12|-3|10|5|11 x]() returns int; } t)
        returns client object { resource function get [int x]() returns int; } {
    return t; // @error
}

function nonFiniteFloats(client object { resource function get [NAN|1.5|NEG_INF x]() returns int; } t)
        returns client object { resource function get [0.0 x]() returns int; } {
    return t; // @error
}

function nanIsNotZero(client object { resource function get [NAN x]() returns int; } t)
        returns client object { resource function get [0.0 x]() returns int; } {
    return t; // @error
}

function floatForms(client object { resource function get [1e20|100.0|0.001|1.25e-4 x]() returns int; } t)
        returns client object { resource function get [float x]() returns int; } {
    return t; // @error
}

function decimals(client object { resource function get [100.00d|1.50d x]() returns int; } t)
        returns client object { resource function get [1d x]() returns int; } {
    return t; // @error
}

function strings(client object { resource function get ["b\"\\"|"a" x]() returns int; } t)
        returns client object { resource function get ["b" x]() returns int; } {
    return t; // @error
}

function charsAndStrings(client object { resource function get [string:Char|"ab" x]() returns int; } t)
        returns client object { resource function get ["a\nb\t\u{1}" x]() returns int; } {
    return t; // @error
}

function rootAndRest(client object { resource function get .() returns int; } t)
        returns client object { resource function get items/[byte x]/[string... rest]() returns int; } {
    return t; // @error
}

// Escaped literal segments are named so that they differ from parameters and from other splits.
function escapedBracket(client object { resource function get \[int\]() returns int; } t)
        returns client object { resource function get [int x]() returns int; } {
    return t; // @error
}

function escapedDollar(client object { resource function post a\$b() returns int; } t)
        returns client object { resource function post a/b() returns int; } {
    return t; // @error
}

function escapedSegments(client object { resource function post a\\b/y\[z() returns int; } t)
        returns client object { resource function put ["$\\" x]/a\-b/_x1() returns int; } {
    return t; // @error
}

function escapedAccessor(client object { resource function 'a\$b foo() returns int; } t)
        returns client object { resource function 'a\\b .() returns int; } {
    return t; // @error
}
