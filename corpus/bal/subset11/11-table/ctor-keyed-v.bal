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
    string name;
|};

// A table constructor takes its row type and key sequence from the contextually
// expected table type (spec 6.7.3); members keep constructor order (spec 5.4.3).
public function main() {
    table<R> key(id) a = table [{id: 2, name: "b"}, {id: 1, name: "a"}];
    io:println(a); // @output [{"id":2,"name":"b"},{"id":1,"name":"a"}]

    table<R> b = table key(id) [{id: 1, name: "a"}];
    io:println(b); // @output [{"id":1,"name":"a"}]

    table<R> key(id) c = table key(id) [{id: 3, name: "c"}];
    io:println(c); // @output [{"id":3,"name":"c"}]

    table<C> key(id, code) d = table [{id: 1, code: "x", name: "p"}, {id: 1, code: "y", name: "q"}];
    io:println(d); // @output [{"id":1,"code":"x","name":"p"},{"id":1,"code":"y","name":"q"}]

    table<R> key(id) e = table [];
    io:println(e); // @output []
}
