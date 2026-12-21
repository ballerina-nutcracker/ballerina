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

type Color "RED"|"GREEN";

public function main() {
    int[] values = [1, 2, 3];

    // An empty initial value takes the call's context type as the accumulator.
    int[] doubled = values.reduce((acc, v) => [...acc, v * 2], []);
    io:println(doubled); // @output [2,4,6]
    map<int> byName = values.reduce((acc, v) => {...acc, [v.toString()]: v}, {});
    io:println(byName); // @output {"1":1,"2":2,"3":3}
    int? total = values.reduce((acc, v) => acc is () ? v : acc + v, ());
    io:println(total); // @output 6

    // A widened initial value that no longer fits the context keeps the context.
    Color[] colors = ["RED", "GREEN"];
    Color last = colors.reduce((acc, v) => acc == "RED" ? v : acc, "RED");
    io:println(last); // @output GREEN

    // Otherwise the initial value's basic type is the accumulator.
    byte zero = 0;
    int sum = values.reduce((acc, v) => acc + v, zero);
    io:println(sum); // @output 6
    json asJson = values.reduce((acc, v) => acc + v, 0);
    io:println(asJson); // @output 6
    var inferred = values.reduce((acc, v) => acc + v, 0);
    io:println(inferred); // @output 6
    io:println(values.reduce((acc, v) => acc + v, 0)); // @output 6
}
