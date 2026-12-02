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

// Grouping keys are compared with DeepEquals (spec 6.35.8), so two frames whose
// table keys have different members, or different key sequences, are in different
// groups, and equal tables are in the same group.
type Row record {|
    readonly int a;
|};

type E record {|
    table<Row> t;
    int n;
|};

public function main() {
    table<Row> key(a) keyed = table [{a: 1}];
    E[] es = [
        {t: table [{a: 1}], n: 1},
        {t: table [{a: 2}], n: 2},
        {t: table [{a: 1}], n: 3},
        {t: keyed, n: 4}
    ];
    var groups = from var e in es
        let table<Row> t = e.t, int n = e.n
        group by t
        select [n];
    io:println(groups); // @output [[1,3],[2],[4]]
}
