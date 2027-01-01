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

// A root-module variable can be named by its bare name, by [module] and by
// [org.module]. A table for an unknown module is ignored.

import ballerina/io;

configurable int a = ?;
configurable int b = ?;
configurable int c = ?;
configurable int d = 0;

public function main() {
    io:println(a, " ", b, " ", c, " ", d); // @output 1 2 3 0
}
