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

import testorg/listener_lifecycle.listeners;

public listener listeners:LifecycleListener l = new ();

public function main() {
    io:println("main");
}

// $start (lifecycle hook) runs after main, before the harness invokes
// testMain on the parked runtime.

// testMain is invoked by the test harness after Listen() returns, while the
// runtime is parked in StateListening. This validates that the harness's
// post-listen hook fires between $start and $gracefulStop.
public function testMain() {
    io:println("testMain");
}

// $gracefulStop runs once the harness pushes a graceful stop signal.

// @output listener init
// @output main
// @output listener start
// @output testMain
// @output listener graceful stop
