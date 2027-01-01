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

import testorg/service_called_by_listener.listeners;

listener listeners:MyListener l = new ();

service on l {
    public function onAttach(string message) {
        io:println("listener-> ", message); // @output listener-> attached
    }

    public function onDetach(string message) {
        io:println("listener-> ", message);
    }

    public function trigger(string message) {
        io:println("trigger-> ", message);
    }
}

public function main() {
    l.trigger("foo"); // @output trigger-> foo
}

// Lifecycle hooks fire after main:
// @output listener start
// @output graceful stop
