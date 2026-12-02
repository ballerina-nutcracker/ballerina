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

// A row type can refer to itself through a table type when the table has no key
// specifier (spec 5.4.3).
type Node record {|
    readonly int id;
    table<Node> children;
|};

type Tree record {|
    readonly int id;
    table<Tree> key<int> kids;
|};

public function main() {
    Node n = {id: 1, children: table [{id: 2, children: table []}]};
    io:println(n); // @output {"id":1,"children":[{"id":2,"children":[]}]}
    Tree t = {id: 1, kids: table []};
    io:println(t); // @output {"id":1,"kids":[]}
}
