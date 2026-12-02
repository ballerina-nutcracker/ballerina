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

// The inherent type of a table constructor is table<T> key(ks) (spec 6.7.3); with a
// key constraint key<K> as the expected type it must be a subtype of it, so every
// key value of the row type must belong to K (spec 5.4.3).
type R record {|
    readonly int id;
    readonly string code;
|};

function singleKey() {
    table<R> key<1|2> t = table key(id) [{id: 1, code: "a"}]; // @error
    _ = t;
}

function multiKey() {
    table<R> key<[1, string]> t = table key(id, code) [{id: 1, code: "a"}]; // @error
    _ = t;
}

public function main() {
}
