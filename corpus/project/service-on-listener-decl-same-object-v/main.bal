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

import testorg/service_on_listener_decl_same_object.listeners;

listener listeners:L la = new ("la");
listener listeners:L lb = la;

// A listener declaration whose value is already registered by another
// listener declaration does not register it again.
service on lb { // @output attach la
}

public function main() {
    io:println("main"); // @output main
    // @output start la
    // @output gracefulStop la
}
