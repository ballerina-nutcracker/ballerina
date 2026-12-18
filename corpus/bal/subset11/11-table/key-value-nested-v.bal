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

type F record {|
    readonly float id;
|};

type A record {|
    readonly int id;
|};

type B record {|
    readonly decimal id;
    string s;
|};

type W1 record {|
    table<A|B> key(id) t;
|};

type W2 record {|
    table<A|B> key(id) t;
    int x;
|};

// Key values of a table constructor nested in a list or mapping constructor with several
// candidate types take the type of their row's field (spec 5.4.3, 6.7.3).
public function main() {
    [table<F> key(id), int]|[table<F> key(id), string] x = [table [{id: -1.5}, {id: 1.5 + 1.0}], 1];
    io:println(x); // @output [[{"id":-1.5},{"id":2.5}],1]

    [table<A|B> key(id), int]|[table<A|B> key(id), string] y = [table [{id: 1}, {id: 1, s: "x"}], 1];
    io:println(y); // @output [[{"id":1},{"id":1,"s":"x"}],1]

    W1|W2 w = {t: table [{id: 1}, {id: 1, s: "x"}]};
    io:println(w); // @output {"t":[{"id":1},{"id":1,"s":"x"}]}
}
