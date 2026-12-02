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

type C record {|
    readonly int id;
    readonly string code;
|};

type A record {|
    readonly int id;
|};

type B record {|
    readonly decimal id;
    string s;
|};

const TWO = 2;

// Key values are compared with DeepEquals (spec 5.4.3); key fields may be written
// as string-literal or constant keys as long as the value is a const-expr (spec 6.7.3).
public function main() {
    table<R> key(id) a = table [{id: 1, name: "a"}, {id: TWO, name: "b"}, {"id": 3, name: "c"}];
    io:println(a); // @output [{"id":1,"name":"a"},{"id":2,"name":"b"},{"id":3,"name":"c"}]

    table<C> key(id, code) b = table [{id: 1, code: "a"}, {id: 1, code: "b"}, {id: 2, code: "a"}];
    io:println(b); // @output [{"id":1,"code":"a"},{"id":1,"code":"b"},{"id":2,"code":"a"}]

    // int 1 and decimal 1 are different key values.
    table<A|B> key(id) c = table [{id: 1}, {id: 1, s: "x"}];
    io:println(c); // @output [{"id":1},{"id":1,"s":"x"}]

    table<R> key(id) d = table [{id: -1, name: "n"}, {id: 1, name: "p"}];
    io:println(d); // @output [{"id":-1,"name":"n"},{"id":1,"name":"p"}]
}
