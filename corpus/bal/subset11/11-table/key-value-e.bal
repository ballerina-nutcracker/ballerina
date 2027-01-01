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

type R record {|
    readonly int id;
    string name;
|};

type C record {|
    readonly int id;
    readonly string code;
|};

const ONE = 1;

// Each key field of each row must be a specific-field whose value is a
// const-expr, and no two rows may have the same key value (spec 6.7.3).
function notConst(int n) returns table<R> key(id) {
    return table [{id: n, name: "a"}]; // @error
}

function spreadKey(R r) returns table<R> key(id) {
    return table [{...r}]; // @error
}

function duplicateLiteral() returns table<R> key(id) {
    return table [{id: 1, name: "a"}, {id: 1, name: "b"}]; // @error
}

function duplicateConstRef() returns table<R> key(id) {
    return table [{id: 1, name: "a"}, {id: ONE, name: "b"}]; // @error
}

function duplicateFolded() returns table<R> key(id) {
    return table [{id: 1, name: "a"}, {id: 0 + 1, name: "b"}]; // @error
}

function duplicateTuple() returns table<C> key(id, code) {
    return table [{id: 1, code: "a"}, {id: 2, code: "a"}, {id: 1, code: "a"}]; // @error
}

public function main() {
}
