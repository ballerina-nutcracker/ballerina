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

// A keyless table belongs to every table<R> key<K>, including key<never>, and to
// table<R>; a key(id) table belongs to key<int> and table<R> (spec 5.4.3).
type R record {|
    readonly int id;
    string name;
|};

public function main() {
    table<R> key() keyless = table [];
    table<R> key<int> a = keyless;
    table<R> key<never> b = keyless;
    table<R> c = keyless;
    anydata d = keyless;
    readonly & table<R> key() ro = table [];
    io:println(a, b, c, d, ro); // @output [][][][][]

    table<R> key(id) keyId = table [{id: 1, name: "a"}];
    table<R> key<int> e = keyId;
    table<R> f = e;
    io:println(f); // @output [{"id":1,"name":"a"}]
}
