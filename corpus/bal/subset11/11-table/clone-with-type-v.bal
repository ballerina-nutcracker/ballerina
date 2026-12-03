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

type F record {|
    readonly float id;
    string name;
|};

type M record {|
    readonly int id;
    float score;
|};

type Holder record {|
    table<M> key(id) t;
|};

// cloneWithType converts each member of a table to the target's row type, and
// the clone's inherent type comes from the target table type (lang.value).
public function main() returns error? {
    table<R> key(id) t = table [{id: 1, name: "a"}, {id: 2, name: "b"}];

    table<R> key(id) same = check t.cloneWithType();
    io:println(same == t, " ", same === t); // @output true false
    io:println(same.toBalString()); // @output table key(id) [{"id":1,"name":"a"},{"id":2,"name":"b"}]

    // Key values are converted with their rows.
    table<F> key(id) floats = check t.cloneWithType();
    io:println(floats.toBalString()); // @output table key(id) [{"id":1.0,"name":"a"},{"id":2.0,"name":"b"}]
    io:println(floats[2.0]); // @output {"id":2.0,"name":"b"}

    // A keyless table converts to a keyed table type when its keys are distinct.
    table<map<int>> scores = table [{id: 1, score: 10}, {id: 2, score: 20}];
    table<M> key(id) keyed = check scores.cloneWithType();
    io:println(keyed.toBalString()); // @output table key(id) [{"id":1,"score":10.0},{"id":2,"score":20.0}]
    anydata a = keyed;
    io:println(a is table<M> key(id)); // @output true

    // The key sequence comes from the target too: with no key specifier in the
    // target, the table is keyless.
    table<R> unkeyed = check t.cloneWithType();
    io:println(unkeyed.toBalString()); // @output table key() [{"id":1,"name":"a"},{"id":2,"name":"b"}]
    table<map<anydata>> loose = check t.cloneWithType();
    io:println(loose.toBalString()); // @output table key() [{"id":1,"name":"a"},{"id":2,"name":"b"}]

    // A union target offers its table alternative.
    int|table<F> key(id) u = check t.cloneWithType();
    io:println(u is table<F> key(id)); // @output true

    // A readonly target gives a readonly table with readonly members.
    readonly & table<R> key(id) ro = check t.cloneWithType();
    anydata roValue = ro;
    io:println(roValue is readonly, " ", ro == t); // @output true true

    // Tables nested in other structures convert too.
    map<anydata> m = {t: scores};
    Holder h = check m.cloneWithType();
    io:println(h.t.toBalString()); // @output table key(id) [{"id":1,"score":10.0},{"id":2,"score":20.0}]
}
