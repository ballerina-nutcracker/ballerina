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
    readonly string code;
    string name;
|};

type Q record {|
    readonly string name;
|};

// The applicable contextually expected type must be a single table type
// descriptor, and its key sequence must agree with the constructor's (spec 6.7.3).
function notTable() returns int {
    return table []; // @error
}

function twoTables() returns table<R> key(id)|table<Q> key(name) {
    return table []; // @error
}

function differentSpecifier() returns table<R> key(id) {
    return table key(code) [{id: 1, code: "x", name: "a"}]; // @error
}

function keyTypeMismatch() returns table<R> key<string> {
    return table key(id) [{id: 1, code: "x", name: "a"}]; // @error
}

function keyNotReadonly() returns table<R> {
    return table key(name) [{id: 1, code: "x", name: "a"}]; // @error
}

function keyNotInRow() returns table<R> {
    return table key(missing) [{id: 1, code: "x", name: "a"}]; // @error
}

public function main() {
}
