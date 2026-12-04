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
    string[] tags;
|};

// A table constructor whose applicable expected type is a subtype of readonly
// constructs an immutable table with immutable rows (spec 6.7.3, 5.4.3).
public function main() {
    readonly & table<R> key(id) t = table [{id: 1, name: "a", tags: ["x"]}];
    any v = t;
    io:println(v is readonly); // @output true
    io:println(t); // @output [{"id":1,"name":"a","tags":["x"]}]

    table<R> key(id) m = table [{id: 2, name: "b", tags: []}];
    any w = m;
    io:println(w is readonly); // @output false
}
