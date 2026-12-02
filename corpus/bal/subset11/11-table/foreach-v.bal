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

// A table is iterable: the iteration sequence is its members in order
// (spec 5.4.3), and each member is the row itself.
public function main() {
    table<R> key(id) t = table [{id: 2, name: "b"}, {id: 1, name: "a"}];
    foreach R r in t {
        io:println(r.id, " ", r.name);
    }
    // @output 2 b
    // @output 1 a
    foreach var r in t {
        r.name = r.name + "!";
    }
    io:println(t); // @output [{"id":2,"name":"b!"},{"id":1,"name":"a!"}]

    table<map<int>> keyless = table [{x: 1}, {x: 1}];
    int sum = 0;
    foreach map<int> m in keyless {
        sum += m.get("x");
    }
    io:println(sum); // @output 2

    table<R> key(id) empty = table [];
    foreach R r in empty {
        io:println(r);
    }
    io:println("done"); // @output done

    readonly & table<R> key(id) ro = table [{id: 3, name: "c"}];
    foreach R r in ro {
        io:println(r.name); // @output c
    }
}
