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

// A table with no key specifier or key constraint has no member access; the spec does not settle whether its
// key constraint is anydata or never, and Nutcracker follows the stricter reading (spec 5.4.3, 6.11).
function lookup(table<R> t, anydata k) returns R? {
    return t[k]; // @error
}

function lookupReadonly(readonly & table<R> t) returns R? {
    return t[1]; // @error
}

// A union with a keyless table has no key constraint either.
function lookupUnion(table<R> key(id)|table<R> t) returns R? {
    return t[1]; // @error
}

public function main() {
    table<R> direct = table [{id: 1, name: "a"}];
    R? r = direct[1]; // @error
    _ = r;
}
