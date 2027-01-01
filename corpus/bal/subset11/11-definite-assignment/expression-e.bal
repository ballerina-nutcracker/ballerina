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

function use(int n, int m = 0) returns int => n + m;

function operands(boolean c) returns error? {
    int x;
    boolean b;
    int? opt;
    io:println(c && b); // @error
    io:println(c || b); // @error
    io:println(opt ?: 1); // @error
    io:println(c ? x : 1); // @error
    io:println(c ? 1 : x); // @error
    io:println(trap x); // @error
    io:println(use(x)); // @error
    io:println(use(1, m = x)); // @error
    io:println([1, x]); // @error
    io:println({[x.toString()]: 1}); // @error
    io:println(string `${x}`); // @error
    io:println(<float>x); // @error
    io:println(opt is int); // @error
    io:println(error("m", code = x)); // @error
    io:println([1, 2][x]); // @error
    io:println(-x); // @error
}

// A body that runs later sees only what is assigned where it is written.
function laterBodies() {
    int x;
    function () returns int f = function () returns int => x; // @error
    worker w returns int {
        return x; // @error
    }
    x = 1;
    int|error got = wait w;
    io:println(f(), got);
}

function query(int[] nums) {
    int x;
    int[] a = from int n in nums
        where n > x // @error
        select n;
    int[] b = from int n in nums
        let int k = n + x // @error
        order by x // @error
        limit x // @error
        select k;
    int[] c = from int n in nums
        join int m in [x] on n equals m // @error
        select n + m + x; // @error
    io:println(a, b, c);
}

function typeDescriptor() {
    final int x;
    record {| int f = x; |} r = {f: 1}; // @error
    io:println(r);
}

function parameterDefault(int a = b, int b = 1) returns int => a + b; // @error

public function main() returns error? {
    check operands(true);
    laterBodies();
    query([1]);
    typeDescriptor();
    io:println(parameterDefault());
}
