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
    [string, int][] xs = [["a", 1], ["b", 2]];
    [string, [int, int...]][] ys = [["a", [10, 11, 12]]];
    var r = from var [k1, v1] in xs
        outer join var [k2, [v2, ...more]] in ys on k1 equals k2
        select [k1, v1, k2, v2, more];
    io:println(r); // @output [["a",1,"a",10,[11,12]],["b",2,null,null,null]]
    string?[] keys = from var [k1, _] in xs
        outer join var [k2, _] in ys on k1 equals k2
        select k2;
    io:println(keys); // @output ["a",null]
}
