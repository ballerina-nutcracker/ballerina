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

import testorg/service_late_module_var.listeners;

int late;
final int early = 1;

// The service is created and attached before the init function runs, so only its remote and resource methods, which
// run for a request, may read a variable that the init function initializes.
service on new listeners:Listener() {
    private int base = early;

    remote function answer() returns int => late + self.base;

    resource function get answer() returns int => late + self.base;
}

function init() {
    late = 41;
}

public function main() {
    io:println(early, " ", late); // @output 1 41
}
