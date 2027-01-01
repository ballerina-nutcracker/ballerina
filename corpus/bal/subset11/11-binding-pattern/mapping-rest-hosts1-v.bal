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
    int b;
    string c;
|};

R g = {a: 10, b: 20, c: "g"};
var {a: ga, ...grest} = g;

public function main() {
    io:println(ga, " ", grest); // @output 10 {"b":20,"c":"g"}
    R[] rs = [{a: 1, b: 2, c: "x"}, {a: 3, b: 4, c: "y"}];
    foreach var {a, ...r} in rs {
        io:println(a, " ", r); // @output 1 {"b":2,"c":"x"}
                               // @output 3 {"b":4,"c":"y"}
    }
    var q1 = from var {b, ...r} in rs select [b, r];
    io:println(q1); // @output [[2,{"a":1,"c":"x"}],[4,{"a":3,"c":"y"}]]
    var q2 = from R x in rs let var {c, ...r} = x select [c, r];
    io:println(q2); // @output [["x",{"a":1,"b":2}],["y",{"a":3,"b":4}]]
    var {a: n, b: {...inner}} = {a: 1, b: {x: 1, y: "s"}};
    io:println(n, " ", inner); // @output 1 {"x":1,"y":"s"}
    var {a: x1, b: x2, c: x3, ...none} = g;
    io:println(x1, x2, x3, " ", none); // @output 1020g {}
}
