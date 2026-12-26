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

type N record {|
    readonly int id;
    anydata next = ();
|};

// A table reachable from one of its own members clones to a table reachable
// from the cloned member, and compares equal to its clone (spec 5.9.2.1, 5.9.3).
public function main() {
    table<N> key(id) t = table [{id: 1}];
    N? n = t[1];
    if n is N {
        n.next = t;
    }
    table<N> key(id) c = t.clone();
    N? cn = c[1];
    if cn is N {
        io:println(cn.next === c); // @output true
        io:println(cn.next === t); // @output false
    }
    io:println(c == t); // @output true
}
