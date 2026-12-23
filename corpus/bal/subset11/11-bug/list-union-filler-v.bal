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

public function main() {
    [int, int, int]|[string, string] filled = [1, 2];
    io:println(filled); // @output [1,2,0]

    int[3]|string[] array = [1];
    io:println(array); // @output [1,0,0]

    // An error has no filler value, so only the first member type fits.
    [int]|[int, error] single = [1];
    io:println(single); // @output [1]
}
