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

type Config readonly & record {|
    string host;
|};

// cloneReadOnly does not copy immutable values (spec 5.9.2.2).
public function main() {
    int[] & readonly ids = [1, 2];
    io:println(ids.cloneReadOnly() === ids); // @output true

    Config cfg = {host: "h"};
    io:println(cfg.cloneReadOnly() === cfg); // @output true

    // A read-only value reached from a mutable one is shared, not copied.
    map<anydata> holder = {"ids": ids, "xs": [3]};
    map<anydata> & readonly holderRo = holder.cloneReadOnly();
    io:println(holderRo === holder); // @output false
    io:println(holderRo["ids"] === ids); // @output true
    io:println(holderRo["xs"] === holder["xs"]); // @output false

    // Read-only at runtime is enough; the static type need not say so.
    anydata widened = ids;
    io:println(widened.cloneReadOnly() === ids); // @output true

    // Simple values are inherently immutable.
    int n = 5;
    io:println(n.cloneReadOnly()); // @output 5
    string s = "str";
    io:println(s.cloneReadOnly() === s); // @output true
}
