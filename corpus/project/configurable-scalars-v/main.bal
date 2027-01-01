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

// Values in ./Config.toml replace the initializers of root-module configurable
// variables. A TOML integer converts to float or decimal when the target admits
// no int; a decimal keeps every digit of the TOML literal.

import ballerina/io;

configurable int port = ?;
configurable float ratio = ?;
configurable float rate = ?;
configurable decimal price = ?;
configurable decimal amount = ?;
configurable string name = ?;
configurable boolean enabled = ?;
configurable int timeout = 30;

public function main() {
    io:println(port); // @output 8080
    io:println(ratio); // @output 3.0
    io:println(rate); // @output 2.5
    io:println(price); // @output 1.2345678901234567890123456789
    io:println(amount); // @output 7
    io:println(name); // @output svc
    io:println(enabled); // @output true
    io:println(timeout); // @output 30
}
