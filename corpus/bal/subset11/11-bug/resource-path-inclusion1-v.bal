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

type A client object {
    resource function get foo() returns string;
};

type E client object {
    resource function get bar() returns int;
};

// An own declaration with a different path is added, not an override (#1673).
type B client object {
    *A;
    resource function get bar() returns int;
};

// Declarations with different paths from two inclusions are combined (#1671).
type AE client object {
    *A;
    *E;
};

type EA client object {
    *E;
    *A;
};

type A2 client object {
    resource function get foo() returns string;
};

// Identical declarations from two inclusions need no override.
type AA client object {
    *A;
    *A2;
};

type N client object {
    resource function get [byte b]() returns int;
};

// An own declaration with the same path type overrides the included one.
// Parameter names and the spelling of the type do not matter.
type NB client object {
    *N;
    resource function get [int:Unsigned8 other]() returns byte;
};

function bToA(B b) returns A {
    return b;
}

function bToE(B b) returns E {
    return b;
}

function aeToA(AE ae) returns A {
    return ae;
}

function aeToE(AE ae) returns E {
    return ae;
}

function eaToA(EA ea) returns A {
    return ea;
}

function aeToB(AE ae) returns B {
    return ae;
}

function bToAE(B b) returns AE {
    return b;
}

function aaToA(AA aa) returns A2 {
    return aa;
}

function nbToN(NB nb) returns N {
    return nb;
}

public function main() {
    io:println("ok"); // @output ok
}
