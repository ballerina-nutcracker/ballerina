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

// A key(id) table and a keyless table are distinct, a key(id) table does not
// belong to key<K> unless the key type belongs to K, and key<K> and table<R> are
// not subtypes of key(id) or key<K> (spec 5.4.3).
type R record {|
    readonly int id;
    string name;
|};

function keylessToKeyed(table<R> key() t) {
    table<R> key(id) u = t; // @error
    _ = u;
}

function keyedToKeyless(table<R> key(id) t) {
    table<R> key() u = t; // @error
    _ = u;
}

function keyedToStringKey(table<R> key(id) t) {
    table<R> key<string> u = t; // @error
    _ = u;
}

function keyedToNeverKey(table<R> key(id) t) {
    table<R> key<never> u = t; // @error
    _ = u;
}

function constraintToKeyed(table<R> key<int> t) {
    table<R> key(id) u = t; // @error
    _ = u;
}

function plainToConstraint(table<R> t) {
    table<R> key<int> u = t; // @error
    _ = u;
}

public function main() {
}
