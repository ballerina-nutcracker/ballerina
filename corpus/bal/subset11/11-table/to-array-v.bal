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

// table:toArray returns a new list of the members of a table in order (lang.table), typed as an array of the row
// type; the members are the table's own rows, not copies.
public function main() {
    table<R> key(id) t = table [{id: 2, name: "b"}, {id: 1, name: "a"}];
    R[] rows = t.toArray();
    io:println(rows); // @output [{"id":2,"name":"b"},{"id":1,"name":"a"}]
    rows[0].name = "B";
    io:println(t); // @output [{"id":2,"name":"B"},{"id":1,"name":"a"}]

    R[] viaModule = table:toArray(t);
    io:println(viaModule.length()); // @output 2
    viaModule[1].name = "A";
    io:println(t); // @output [{"id":2,"name":"B"},{"id":1,"name":"A"}]

    // The list is new: changing it does not change the table.
    rows.push({id: 3, name: "c"});
    io:println(t.toArray().length()); // @output 2

    // The list's inherent type is an array of the row type.
    any members = t.toArray();
    io:println(members is R[]); // @output true

    table<R> key(id) empty = table [];
    io:println(empty.toArray()); // @output []

    table<map<int>> keyless = table [{x: 1}, {x: 1}, {x: 2}];
    map<int>[] keylessRows = keyless.toArray();
    io:println(keylessRows); // @output [{"x":1},{"x":1},{"x":2}]
    keylessRows[2]["x"] = 3;
    io:println(keyless); // @output [{"x":1},{"x":1},{"x":3}]

    readonly & table<R> key(id) ro = table [{id: 4, name: "d"}];
    (readonly & R)[] roRows = ro.toArray();
    io:println(roRows); // @output [{"id":4,"name":"d"}]
}
