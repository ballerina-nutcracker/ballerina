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

type Adder object {
    function add(int n) returns int;
};

class Counter {
    int total;

    function init(int total) {
        self.total = total;
    }

    function add(int n) returns int {
        self.total += n;
        return self.total;
    }
}

type Holder record {|
    function (int) returns int fn;
|};

function apply(function (int) returns int fn, int n) returns int {
    return fn(n);
}

public function main() {
    Adder c = new Counter(10);
    function (int) returns int f = c.add;
    io:println(f(1)); // @output 11
    io:println(apply(c.add, 2)); // @output 13
    Holder h = {fn: c.add};
    function (int) returns int g = h.fn;
    io:println(g(3)); // @output 16
    int[] totals = [1, 2].map(c.add);
    io:println(totals); // @output [17,19]
    future<int> fut = start f(4);
    int|error last = wait fut;
    io:println(last); // @output 23
}
