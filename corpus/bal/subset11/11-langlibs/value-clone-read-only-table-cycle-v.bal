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

type R record {|
    anydata next;
    readonly int id;
|};

// cloneReadOnly of a row that reaches its own keyed table preserves the cycle
// (spec 5.9.2.2), and the cloned table finds the cloned row by its key, which
// the row copy only gets after its table has been copied.
public function main() {
    table<R> key(id) t = table [{next: (), id: 1}];
    R? r = t[1];
    if r is R {
        r.next = t;
        R ro = r.cloneReadOnly();
        anydata next = ro.next;
        if next is table<R> key(id) {
            io:println(next[1] === ro); // @output true
        }
    }
}
