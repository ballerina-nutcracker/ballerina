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

int late;
int before = early + 1;
int early = 5;
int after = early + 2;
function () returns int readEarly = function () returns int => early;
function () returns int readLate = getLate;

function init() {
    late = 7;
}

function getLate() returns int => late;

public function main() {
    io:println(before); // @output 6
    io:println(after); // @output 7
    io:println(readEarly()); // @output 5
    io:println(readLate()); // @output 7
}
