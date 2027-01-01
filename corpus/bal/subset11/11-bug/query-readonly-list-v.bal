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

type Row record {|
    int a;
|};

function block() returns int[] & readonly {
    return from int x in [1, 2] select x;
}

function show(int[] & readonly a) {
    io:println(isReadonly(a), a);
}

function isReadonly(any value) returns boolean {
    return value is readonly;
}

public function main() {
    int[] & readonly plain = from int x in [1, 2] select x;
    io:println(isReadonly(plain), plain); // @output true[1,2]

    int[] & readonly empty = from int x in [1, 2] where x > 2 select x;
    io:println(isReadonly(empty), empty); // @output true[]

    int[] & readonly ordered = from int x in [1, 2, 3] order by x descending limit 2 select x;
    io:println(isReadonly(ordered), ordered); // @output true[3,2]

    int[] & readonly joined = from int x in [1, 2] join int y in [2, 3] on x equals y select x;
    io:println(isReadonly(joined), joined); // @output true[2]

    Row[] & readonly rows = from int x in [1, 2] select {a: x};
    io:println(isReadonly(rows), isReadonly(rows[0]), rows); // @output truetrue[{"a":1},{"a":2}]

    int[][] & readonly nested = from int x in [1, 2] select from int y in [x] select y;
    io:println(isReadonly(nested), isReadonly(nested[0]), nested); // @output truetrue[[1],[2]]

    int[][] & readonly grouped = from int x in [1, 2, 1] let int k = x group by k select [x];
    io:println(isReadonly(grouped), isReadonly(grouped[0]), grouped); // @output truetrue[[1,1],[2]]

    (int[] & readonly)|string union = from int x in [1, 2] select x;
    io:println(isReadonly(union), union); // @output true[1,2]

    readonly top = from int x in [1, 2] select x;
    io:println(top is int[], top); // @output true[1,2]

    show(block()); // @output true[1,2]
    show(from int x in [1, 2] select x); // @output true[1,2]

    int[] mutable = from int x in [1, 2] select x;
    mutable.push(3);
    io:println(isReadonly(mutable), mutable); // @output false[1,2,3]

    int[0] noMembers = [];
    var mutableEmpty = from var x in noMembers select x;
    io:println(isReadonly(mutableEmpty), mutableEmpty); // @output false[]
}
