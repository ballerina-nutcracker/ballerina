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

// A union of table types, none containing the others, with a key specifier or key constraint has no
// filler value. The spec does not settle which empty table would fill it, even when the key
// sequences agree; Nutcracker follows the stricter reading (spec 5.9.1).
public function main() {
    (table<A> key(a)|table<B> key(b))[2] y = []; // @error
    io:println(y);

    (table<A> key(a)|table<C> key(a))[2] w = []; // @error
    io:println(w);

    (table<A> key<int>|table<B>)[1] z = []; // @error
    io:println(z);
}
