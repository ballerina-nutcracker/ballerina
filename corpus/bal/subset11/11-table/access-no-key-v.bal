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

type R record {|
    readonly int id;
    string name;
|};

function lookup(table<R> t, anydata k) returns R? {
    return t[k];
}

// table<R> has no key constraint, so every key value shape belongs to K = anydata;
// a lookup that finds no member, including on a keyless table, is () (spec 5.4.3, 6.11).
public function main() {
    table<R> key(id) keyed = table [{id: 1, name: "a"}];
    io:println(lookup(keyed, 1)); // @output {"id":1,"name":"a"}
    io:println(lookup(keyed, "1") is ()); // @output true

    table<R> keyless = table [{id: 1, name: "a"}];
    io:println(lookup(keyless, 1) is ()); // @output true

    table<R> direct = keyed;
    io:println(direct[1]); // @output {"id":1,"name":"a"}
}
