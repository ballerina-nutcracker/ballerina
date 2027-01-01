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

type Quoted client object {
    resource function get 'foo/a\-b/\u{61}() returns int;
};

// Quoted and escaped identifiers name the same path segments as plain ones.
type Plain client object {
    resource function get foo/'a\-b/a() returns int;
};

function quotedToPlain(Quoted q) returns Plain {
    return q;
}

function plainToQuoted(Plain p) returns Quoted {
    return p;
}

// An own declaration spelled differently overrides the included one.
type Override client object {
    *Quoted;
    resource function 'get 'foo/'a\-b/a() returns byte;
};

function overrideToPlain(Override o) returns Plain {
    return o;
}

client class Client {
    resource function get 'foo() returns int => 1;

    resource function get a\-b/[int x]() returns int => x;
}

public function main() {
    Client c = new;
    int a = c->/foo;
    io:println(a); // @output 1
    int b = c->/'foo;
    io:println(b); // @output 1
    int d = c->/'a\-b/[2];
    io:println(d); // @output 2
    int e = c->/a\-b/[3];
    io:println(e); // @output 3
}
