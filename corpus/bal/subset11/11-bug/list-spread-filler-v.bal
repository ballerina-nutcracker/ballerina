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

const int[2] BASE = [1, 2];
const int[4] FILLED = [...BASE];

function pair() returns [int, string] {
    io:println("pair");
    return [1, "a"];
}

function last() returns boolean {
    io:println("last");
    return true;
}

type Pair readonly & ([int, int]|[string, int, int]);

function fillNarrowed(Pair pair) {
    if pair !is [string, int, int] {
        [int, int, int] x = [...pair];
        io:println(x); // @output [1,2,0]
    }
}

public function main() {
    fillNarrowed([1, 2]);

    [int, int] t = [1, 2];
    [int, int, int] tuple = [...t];
    io:println(tuple); // @output [1,2,0]

    int[5] array = [...t, 3];
    io:println(array); // @output [1,2,3,0,0]

    int[5] several = [...t, ...t];
    io:println(several); // @output [1,2,1,2,0]

    [int, int, string, int...] open = [...t];
    io:println(open); // @output [1,2,""]
    open.push(7);
    io:println(open); // @output [1,2,"",7]

    [int, string, boolean, float?] ordered = [...pair(), last()]; // @output pair
    // @output last
    io:println(ordered); // @output [1,"a",true,null]

    [string, int, string, boolean] middle = ["x", ...pair()]; // @output pair
    io:println(middle); // @output ["x",1,"a",false]

    [int, int, int] literal = [...[4]];
    io:println(literal); // @output [4,0,0]

    byte[] inner = [...[1, 2], 3];
    io:println(inner); // @output [1,2,3]

    [int, int]|[string, string] sameLength = t;
    [int|string, int|string, int] fromUnion = [...sameLength];
    io:println(fromUnion); // @output [1,2,0]

    [int, int, int[], int[], map<int>] structured = [...t];
    structured[2].push(5);
    structured[4]["k"] = 6;
    io:println(structured); // @output [1,2,[5],[],{"k":6}]

    [int, int, int] exact = [...t, 3];
    io:println(exact); // @output [1,2,3]

    [int, string] p = [1, "a"];
    [int, string...] rest = [...p, "b"];
    io:println(rest); // @output [1,"a","b"]

    [int, int...] atLeastOne = [8, 9];
    [int, int, int...] enough = [7, ...atLeastOne];
    io:println(enough); // @output [7,8,9]

    [string]|[int, int, int] selected = [...t, 3];
    io:println(selected); // @output [1,2,3]

    [int, string]|[int, int, int, int...] selectedOpen = [...t, ...t];
    io:println(selectedOpen); // @output [1,2,1,2]

    [int, int, int]|[string, string] selectedFilled = [...t];
    io:println(selectedFilled); // @output [1,2,0]

    io:println(FILLED); // @output [1,2,0,0]
}
