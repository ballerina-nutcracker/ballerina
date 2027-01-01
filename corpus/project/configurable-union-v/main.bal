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

// The kind of the TOML value selects the union member. Enums, finite types,
// int subtypes, string:Char and nilable types accept values that belong to them.

import ballerina/io;

enum Country {
    LK = "Sri Lanka",
    US
}

type Port 80|443;

configurable int|string a = ?;
configurable int|string b = ?;
configurable Country c = ?;
configurable Port p = ?;
configurable int:Signed8 s = ?;
configurable byte bt = ?;
configurable string:Char ch = ?;
configurable int|decimal d = ?;
configurable int? n = ?;

public function main() {
    io:println(a is int, " ", b is string); // @output true true
    io:println(c, " ", p, " ", s, " ", bt, " ", ch); // @output Sri Lanka 443 -5 200 a
    io:println(d is decimal, " ", d, " ", n); // @output true 5.5 5
}
