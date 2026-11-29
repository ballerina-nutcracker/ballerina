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

import ballerina/http;
import ballerina/io;

public function main() returns error? {
    http:Listener named = check new (19890, host = "127.0.0.1", timeout = 5);
    check named.gracefulStop();
    io:println("named"); // @output named

    http:Listener|error tls = new (19893, secureSocket = {key: {certFile: "missing-cert.pem", keyFile: "missing-key.pem"}});
    io:println(tls is error); // @output true

    http:Listener positional = check new (19891, {host: "127.0.0.1"});
    check positional.gracefulStop();
    io:println("positional"); // @output positional

    http:Listener defaults = check new (19892);
    check defaults.gracefulStop();
    io:println("defaults"); // @output defaults
}
