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

// The key expression must be a subtype of the key constraint K of the container's
// static type table<R> key<K>; a keyless table has key<never> (spec 5.4.3, 6.11).
function wrongKeyType(table<R> key(id) t) returns R? {
    return t["1"]; // @error
}

function tooFewKeys(table<C> key(id, code) t) returns C? {
    return t[1]; // @error
}

function keyless(table<R> key() t) returns R? {
    return t[1]; // @error
}

function notOptional(table<R> key(id) t) returns R {
    return t[1]; // @error
}

public function main() {
}
