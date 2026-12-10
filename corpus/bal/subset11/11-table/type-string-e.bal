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

// Diagnostics print table types, including a negated table type, a readonly table
// and a recursive row type (spec 5.4.3).
type R record {| readonly int id; |};

type Node record {|
    int id;
    table<Node> kids;
|};

function negated(table<R>|int x) {
    if x is table<R> key(id) {
        return;
    }
    string s = x; // @error
    _ = s;
}

function readonlyTable(readonly r) {
    if r is table<R> {
        string s = r; // @error
        _ = s;
    }
}

function recursiveRow(Node n) {
    string s = n.kids; // @error
    _ = s;
}

public function main() {
}
