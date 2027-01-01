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

function cond() returns boolean {
    return true;
}

public function main() {
    int a;
    int b;
    // The type the pattern implies is not a record type descriptor, so a key it does not name may be an identifier
    {a, b} = {a: 1, b: 2, c: 3};
    io:println(a, " ", b); // @output 1 2
    int x;
    [x, {a}] = [3, {a: 4, b: 5}];
    io:println(x, " ", a); // @output 3 4
    {a, b} = cond() ? ({a: 6, b: 7, c: 8}) : {a: 9, b: 10};
    io:println(a, " ", b); // @output 6 7
}
