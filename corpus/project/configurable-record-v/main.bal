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

// TOML tables convert to records: closed and open records, an absent optional
// field, and a defaulted variable. Configurable values are readonly.

import ballerina/io;

type Food record {|
    string name;
    decimal price;
    string[] tags?;
|};

type Server record {
    string host;
    int port;
};

configurable Food food = ?;
configurable Server server = ?;
configurable Food snack = {name: "chips", price: 2};

public function main() {
    io:println(food); // @output {"name":"rice","price":1.5}
    io:println(food.tags is ()); // @output true
    io:println(food is readonly); // @output true
    io:println(server); // @output {"host":"localhost","port":9090,"region":"eu"}
    io:println(snack); // @output {"name":"chips","price":2}
}
