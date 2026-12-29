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

const N = 2;

// A `[` after `is T?` is an array dimension when no conditional expression can start there.
public function main() {
    any x = [1, ()];
    int?[] y = [1, ()];
    int?[2] fixed = [1, ()];
    any z = fixed;
    int?[][] nested = [[1], [()]];
    any w = nested;
    boolean c = true;

    io:println(x is int?[]); // @output false
    io:println(<any>y is int?[]); // @output true
    io:println(z is int?[2]); // @output true
    io:println(z is int?[3]); // @output false
    io:println(z is int?[N]); // @output true
    io:println(w is int?[][]); // @output true
    io:println(z is int?[]|string); // @output true
    io:println(z is int?[].toString()); // @output true

    int a = z is int?[] ? 1 : 2;
    io:println(a); // @output 1
    int[] b = z is int?[] ? [1] : [2];
    io:println(b); // @output [1]
    if z is int?[] {
        io:println("if"); // @output if
    }

    // The colon belongs to the outer conditional expression.
    boolean d = c ? z is int?[] : false;
    io:println(d); // @output true
    boolean e = c ? z is int?[2] : false;
    io:println(e); // @output true
    string f = c ? z is int?[2].toString() : "";
    io:println(f); // @output true
    boolean g = c ? c ? z is int?[] : false : false;
    io:println(g); // @output true
    boolean[] h = c ? from int i in [1, 2] select i > 1 && z is int?[] : [];
    io:println(h); // @output [false,true]
}
