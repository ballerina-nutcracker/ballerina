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

type R record {|
    int a;
    [int, string] b;
|};

public function main() {
    R r = {a: 1, b: [2, "s"]};
    var {a: x, a: y} = r;
    io:println(x + y); // @output 2
    int|string p = "";
    int q = 0;
    {a: p, a: q, b: _} = r;
    io:println(p, q); // @output 11
    int a = 0;
    int i = 0;
    string s = "";
    {a, b: [i, s]} = r;
    io:println(a, i, s); // @output 12s
}
