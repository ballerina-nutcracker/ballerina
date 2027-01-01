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
import ballerina/lang.value;

type Point record {|
    int x;
    int[] tags;
|};

// cloneReadOnly makes a deep copy whose new values are all read-only
// (spec 5.9.2.2), keeping the source's inherent type intersected with readonly.
public function main() {
    int[][] nested = [[1, 2], [3]];
    int[][] & readonly nestedRo = nested.cloneReadOnly();
    io:println(nestedRo); // @output [[1,2],[3]]
    io:println(nestedRo == nested); // @output true
    io:println(nestedRo === nested); // @output false
    io:println(nestedRo[0] === nested[0]); // @output false
    any a = nestedRo;
    io:println(a is int[][] & readonly); // @output true
    any inner = nestedRo[1];
    io:println(inner is int[] & readonly); // @output true

    // The source stays mutable and is independent of the copy.
    nested[0].push(9);
    io:println(nestedRo); // @output [[1,2],[3]]
    io:println(nested is readonly); // @output false

    map<string[]> m = {"k": ["v"]};
    map<string[]> & readonly mRo = value:cloneReadOnly(m);
    any am = mRo;
    io:println(am is map<string[]> & readonly); // @output true
    io:println(mRo["k"] is string[] & readonly); // @output true

    Point p = {x: 1, tags: [7]};
    Point & readonly pRo = p.cloneReadOnly();
    any ap = pRo;
    io:println(ap is Point & readonly); // @output true
    io:println(pRo.tags is int[] & readonly); // @output true

    [int, string[]] tup = [1, ["s"]];
    [int, string[]] & readonly tupRo = tup.cloneReadOnly();
    any at = tupRo;
    io:println(at is [int, string[]] & readonly); // @output true
    io:println(tupRo); // @output [1,["s"]]
}
