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

import testorg/service_on_listener_registered_twice.listeners;

listener listeners:L ll = new ("ll");

function get() returns listeners:L {
    return ll;
}

// Registering the same object more than once is the same as registering it
// once, whether it comes from a listener declaration, a call or a group.
service on get(), (ll) { // @output attach ll
    // @output attach ll
}

service on ll, get() { // @output attach ll
    // @output attach ll
}

public function main() {
    io:println("main"); // @output main
    // @output start ll
    // @output gracefulStop ll
}
