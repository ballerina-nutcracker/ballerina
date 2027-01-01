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

import testorg/imported_defaults_v.m;

type Local record {|
    *m:Options;
|};

int late;
// The default that runs belongs to another module, whose code can't read `late`.
m:Options options = {};
m:Failure failure = error("failed");
Local included = {};

function init() {
    m:Options inInit = {name: "init"};
    io:println(inInit); // @output {"name":"init","size":7}
    late = 1;
}

public function main() {
    io:println(options, failure.message(), included, late); // @output {"size":7,"name":"n"}failed{"size":7,"name":"n"}1
}
