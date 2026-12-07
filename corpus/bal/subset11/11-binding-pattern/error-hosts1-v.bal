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

type E error<record {| int a; int b; |}>;

type F distinct E;

public function main() {
    E e = error E("x", a = 1, b = 2);
    var error(a = x, a = y) = e;
    io:println(x, y); // @output 11
    int p = 0;
    error(b = p) = e;
    io:println(p); // @output 2
    F f = error F("f", a = 3, b = 4);
    E error(fm, a = fa) = f;
    io:println(fm, fa); // @output f3
    var error E(_, b = fb) = f;
    io:println(fb); // @output 4
    error? c = ();
    error(_, c) = error("o", e);
    io:println(c is E); // @output true
    E[] es = [error E("x", a = 1, b = 0), error E("y", a = 2, b = 0)];
    string[] r = from var error(m, a = i) in es
        join var error(n, a = j) in es on i equals j
        let var error(_, a = k) = es[0]
        select m + n + (i + j + k).toString();
    io:println(r); // @output ["xx3","yy5"]
}
