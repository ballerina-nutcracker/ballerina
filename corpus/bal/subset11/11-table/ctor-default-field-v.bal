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

type Outer record {|
    table<record {| readonly int id; int next = 7; |}> key(id) t;
|};

table<record {| readonly int id; string s = "m"; |}> key(id) modTable = table [{id: 3}];

function withDefault(table<record {| readonly int id; int n = 9; |}> p = table [{id: 4}]) {
    io:println(p);
}

// A row that leaves out a field of an inline row record gets the field's
// default value (spec 6.7.3, 6.7.4).
public function main() {
    table<record {| readonly int id; int next = 5; |}> key(id) t = table [{id: 1}, {id: 2, next: 6}];
    io:println(t); // @output [{"id":1,"next":5},{"id":2,"next":6}]

    Outer o = {t: table [{id: 1}]};
    io:println(o); // @output {"t":[{"id":1,"next":7}]}

    io:println(modTable); // @output [{"id":3,"s":"m"}]
    withDefault(); // @output [{"id":4,"n":9}]
}
