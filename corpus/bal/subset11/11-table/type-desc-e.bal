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
    readonly int? opt?;
    readonly function () f;
|};

// A table row type must be a subtype of map<any|error>, and each key field must be
// a required, read-only field of the row type whose type is a subtype of anydata
// (spec 5.4.3).
type T1 table<int>; // @error

type T2 table<R> key(name); // @error

type T3 table<R> key(opt); // @error

type T4 table<R> key(missing); // @error

type T5 table<R> key(f); // @error

type T6 table<R> key(id, name); // @error

public function main() {
}
