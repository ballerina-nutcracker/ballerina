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

import testorg/service_on_mixed_listener_order.listeners;

function makeListener(string n) returns listeners:L {
    listeners:addEvent("make " + n);
    return new listeners:L(n);
}

listener listeners:L declared = new ("declared");

service on new listeners:L("inline"), declared, makeListener("call") {
    function init() {
        listeners:addEvent("service init");
    }
}

public function main() {
    string[] trace = listeners:recorded();
    io:println(trace[0]); // @output listener init declared
    io:println(trace[1]); // @output service init
    io:println(trace[2]); // @output listener init inline
    io:println(trace[3]); // @output attach inline
    io:println(trace[4]); // @output attach declared
    io:println(trace[5]); // @output make call
    io:println(trace[6]); // @output listener init call
    io:println(trace[7]); // @output attach call
    io:println(trace.length()); // @output 8
}
