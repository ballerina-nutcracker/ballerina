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

type A record {|
    readonly int a;
|};

type B record {|
    readonly string b;
|};

type C record {|
    readonly string a;
|};

// A union of table types has a filler value when the empty keyless table belongs to it (spec 5.9.1).
public function main() {
    (table<A>|table<B>)[2] x = [];
    io:println(x); // @output [[],[]]
    any x0 = x[0];
    io:println(x0 is table<A>|table<B>); // @output true

    (table<A>|table<A> key(a))[2] y = [];
    io:println(y); // @output [[],[]]
    any y0 = y[0];
    io:println(y0 is table<A>); // @output true
    io:println(y0 is table<A> key(a)); // @output false

    (table<A> key(a)|table<A> key<int>)[] z = [];
    table<A> key(a) t = table [{a: 1}];
    z[1] = t;
    io:println(z); // @output [[],[{"a":1}]]
    any z0 = z[0];
    io:println(z0 is table<A> key<int>); // @output true

    // Tables with the same key sequence give a filler with that key sequence.
    (table<A> key(a)|table<C> key(a))[2] w = [];
    io:println(w); // @output [[],[]]
    any w0 = w[0];
    io:println(w0 is table<A> key(a)|table<C> key(a)); // @output true
    io:println(w0 is table<A>|table<C>); // @output true
}
