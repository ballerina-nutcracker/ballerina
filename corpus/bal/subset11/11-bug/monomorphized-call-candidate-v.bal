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
import ballerina/lang.value;

type One record {|
    int a;
|};

type Two record {|
    int a;
    int b;
|};

class Holder {
    int val;

    function init(int val) {
        self.val = val;
    }
}

One|Two moduleVar = {a: value:clone(1)};

public function main() returns error? {
    io:println(moduleVar); // @output {"a":1}

    One|Two m1 = {a: value:clone(2)};
    io:println(m1); // @output {"a":2}
    One|Two m2 = {a: check value:cloneWithType(3)};
    io:println(m2); // @output {"a":3}

    [int]|[int, int] l1 = [value:clone(4)];
    io:println(l1); // @output [4]
    [int]|[int, int] l2 = [check value:cloneWithType(5)];
    io:println(l2); // @output [5]

    Holder h1 = new (value:clone(6));
    io:println(h1.val); // @output 6
    Holder h2 = new (check value:cloneWithType(7));
    io:println(h2.val); // @output 7
}
