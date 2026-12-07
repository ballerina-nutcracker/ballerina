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
    int[] xs = [1, 2];
    [int, int][] ys = [[1, 10], [2, 20], [2, 21]];
    // A let clause after a join binds its pattern for each joined row
    int[][] joined = from var x in xs
        join var [a, b] in ys on x equals a
        let var [c, ...r] = [b, x]
        select [c, ...r];
    io:println(joined); // @output [[10,1],[20,2],[21,2]]
    // A let clause after a group by binds its pattern for each group
    int[][] grouped = from var [k, v] in ys
        group by k
        let var [s, t] = [k, [v].length()]
        select [s, t];
    io:println(grouped); // @output [[1,1],[2,2]]
}
