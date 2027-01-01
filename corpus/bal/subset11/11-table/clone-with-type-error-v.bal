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

type N record {|
    readonly int id;
    anydata next = ();
|};

// A table conversion fails with an error when a member does not convert to the
// row type, when converted members have equal keys, or when the value is cyclic
// (lang.value cloneWithType).
public function main() {
    table<map<anydata>> dup = table [{id: 1, name: "a"}, {id: 1, name: "b"}];
    table<R> key(id)|error e1 = dup.cloneWithType();
    io:println(e1 is error ? e1.message() : "converted"); // @output 'table<{| anydata... |}> key()' value cannot be converted to 'table<{| id: int, name: string, never... |}> key(id)': duplicate key value '1'

    table<map<anydata>> bad = table [{id: 1, name: 2}];
    table<R> key(id)|error e2 = bad.cloneWithType();
    io:println(e2 is error ? e2.message() : "converted"); // @output '2' value cannot be converted to 'string'

    table<map<anydata>> missing = table [{name: "a"}];
    table<R> key(id)|error e3 = missing.cloneWithType();
    io:println(e3 is error ? e3.message() : "converted"); // @output '{| anydata... |}' value cannot be converted to '{| id: int, name: string, never... |}': field 'id' not present in value

    // Only fromJsonWithType converts a list to a table.
    anydata list = [{id: 1, name: "a"}];
    table<R> key(id)|error e4 = list.cloneWithType();
    io:println(e4 is error); // @output true

    table<N> key(id) cyclic = table [{id: 1}];
    N? n = cyclic[1];
    if n is N {
        n.next = cyclic;
    }
    anydata|error e5 = cyclic.cloneWithType();
    io:println(e5 is error ? e5.message() : "converted"); // @output 'table<{| id: int, next: anydata, never... |}> key(id)' value has cyclic reference
}
