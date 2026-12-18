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
    int a;
    string b;
|};

type E error<record {|
    int code;
    string reason;
|}>;

public function main() {
    R r = {a: 1, b: "s"};
    var {a: x, a: y, ...m} = r;
    io:println(x + y, m.length(), m["b"]); // @output 21s
    int p = 0;
    int q = 0;
    record {| string b; |} n = {b: ""};
    {a: p, a: q, ...n} = r;
    io:println(p + q, n.b); // @output 2s
    E e = error("m", code = 3, reason = "r");
    var error(_, code = c, code = d, ...detail) = e;
    io:println(c + d, detail["reason"]); // @output 6r
}
