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

type Node record {
    int id;
    Node? next = ();
};

// cloneReadOnly preserves the graph structure of its source, including
// cycles and shared references (spec 5.9.2.2).
public function main() {
    Node a = {id: 1};
    Node b = {id: 2, next: a};
    a.next = b;
    Node & readonly aRo = a.cloneReadOnly();
    Node? next = aRo.next;
    if next is Node {
        io:println(next.id); // @output 2
        io:println(next.next === aRo); // @output true
        io:println(next is Node & readonly); // @output true
    }
    io:println(aRo === a); // @output false

    int[] shared = [1];
    int[][] pair = [shared, shared];
    int[][] & readonly pairRo = pair.cloneReadOnly();
    io:println(pairRo[0] === pairRo[1]); // @output true
    io:println(pairRo[0] === shared); // @output false
}
