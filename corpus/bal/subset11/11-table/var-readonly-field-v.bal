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

// A field that every row declares readonly stays readonly in the inferred row type,
// the smallest record type covering the rows (spec 6.7.3); a field readonly in only
// some rows is not.
public function main() {
    var t = table [{readonly a: 1, b: 2}];
    table<record {| readonly int a; int b; |}> u = t;
    io:println(u); // @output [{"a":1,"b":2}]

    var m = table [{readonly a: 1, b: 2}, {a: 3, b: 4}];
    foreach var r in m {
        if r.a == 3 {
            r.a = 5;
        }
    }
    io:println(m); // @output [{"a":1,"b":2},{"a":5,"b":4}]
}
