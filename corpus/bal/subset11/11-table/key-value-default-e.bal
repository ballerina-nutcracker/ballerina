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

// A key value is a constant expression, so it is folded to check that key values
// are distinct (spec 6.7.3). A key value that omits a defaulted field holds the
// default, so `{}` and `{a: 1}` are the same key.
type K record {|
    int a = 1;
|};

type R record {|
    readonly K k;
    string name;
|};

public function main() {
    table<R> key(k) t = table [{k: {}, name: "x"}, {k: {a: 1}, name: "y"}]; // @error
    io:println(t);
}
