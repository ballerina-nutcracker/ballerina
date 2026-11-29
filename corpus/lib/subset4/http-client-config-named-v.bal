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
    http:Client named = check new ("https://example.com", httpVersion = http:HTTP_1_1, timeout = 5);
    http:Response r1 = check named->get("/path");
    io:println(r1.statusCode); // @output 200

    http:Client positional = check new ("https://example.com", {httpVersion: http:HTTP_1_1});
    http:Response r2 = check positional->get("/path");
    io:println(r2.statusCode); // @output 200

    http:Client defaults = check new ("https://example.com");
    http:Response r3 = check defaults->get("/path");
    io:println(r3.statusCode); // @output 200
}
