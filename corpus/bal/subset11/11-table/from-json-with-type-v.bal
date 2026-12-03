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

// fromJsonWithType does the inverse of toJson, which turns a table into the
// list of its members: a json array of mappings converts to a table type
// (lang.value).
public function main() returns error? {
    json j = [{id: 1, name: "a"}, {id: 2, name: "b"}];
    table<R> key(id) t = check j.fromJsonWithType();
    io:println(t.toBalString()); // @output table key(id) [{"id":1,"name":"a"},{"id":2,"name":"b"}]
    io:println(t[2]); // @output {"id":2,"name":"b"}

    readonly & table<R> key(id) ro = check j.fromJsonWithType();
    anydata roValue = ro;
    io:println(roValue is readonly); // @output true

    // A list alternative is preferred to a table one.
    R[]|table<R> key(id) u = check j.fromJsonWithType();
    io:println(u is R[]); // @output true
    int|table<R> key(id) v = check j.fromJsonWithType();
    io:println(v is table<R> key(id)); // @output true

    json nested = {rows: [{id: 3, name: "c"}]};
    record {|table<R> key(id) rows;|} n = check nested.fromJsonWithType();
    io:println(n.rows.toBalString()); // @output table key(id) [{"id":3,"name":"c"}]
}
