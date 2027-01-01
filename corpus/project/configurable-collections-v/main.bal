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

// TOML arrays, tables and arrays of tables convert to lists, tuples, maps,
// anydata and arrays of records. Map members keep the order of the file.

import ballerina/io;

type User record {|
    string name;
|};

configurable int[] ports = ?;
configurable [string, int] pair = ?;
configurable string[][] grid = ?;
configurable anydata data = ?;
configurable map<int> limits = ?;
configurable User[] users = ?;

public function main() {
    io:println(ports); // @output [80,443]
    io:println(pair); // @output ["a",1]
    io:println(grid); // @output [["x"],["y","z"]]
    io:println(data); // @output [1,"x",{"k":true}]
    io:println(limits); // @output {"b":2,"a":1}
    io:println(users); // @output [{"name":"ann"},{"name":"bob"}]
    io:println(ports is readonly); // @output true
}
