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

type E error<record {| int code; boolean again; string note; |}>;

type Rest record {| boolean again; string note; |};

type Open error<record { int code; }>;

E me = error E("m", code = 1, again = false, note = "x");

var error(_, code = mc, ...mrest) = me;

public function main() {
    io:println(mc, mrest); // @output 1{"again":false,"note":"x"}
    E e = error E("e", code = 2, again = true, note = "y");
    var error(code = c, ...r) = e;
    Rest typed = r;
    r["again"] = false;
    io:println(c, typed, r); // @output 2{"again":false,"note":"y"}{"again":false,"note":"y"}
    var error(...all) = e;
    io:println(all); // @output {"code":2,"again":true,"note":"y"}
    error plain = error("p", a = 1);
    var error(_, ...pr) = plain;
    pr["b"] = "s";
    io:println(pr); // @output {"a":1,"b":"s"}
    Open o = error Open("o", code = 3);
    var error Open(code = oc, ...orest) = o;
    io:println(oc, orest); // @output 3{}
    [E, record {| E inner; |}] nested = [e, {inner: me}];
    var [error(_, ...lr), {inner: error(code = ic, ...ir)}] = nested;
    io:println(lr, ic, ir); // @output {"code":2,"again":true,"note":"y"}1{"again":false,"note":"x"}
    foreach var error(_, code = fc, ...fr) in [e, me] {
        io:println(fc, fr); // @output 2{"again":true,"note":"y"}
                            // @output 1{"again":false,"note":"x"}
    }
    var q = from var error(_, ...qr) in [e, me]
        let var error(code = lc, ...lr2) = e
        select [qr["note"], lc, lr2["note"]];
    io:println(q); // @output [["y",2,"y"],["x",2,"y"]]
}
