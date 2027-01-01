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

int first = 1;
final int[] nums = [1, 2];
final map<string> names = {a: "x"};
int value;
int later;

type Pair record {
    int a;
};

function init() returns error? {
    io:println("start"); // @output start
    io:println(nums.length(), names["a"]); // @output 2x
    map<int> m = {a: 1};
    Pair p = check m.cloneWithType();
    int sum = 0;
    foreach int i in [1, 2] {
        sum += i;
    }
    foreach int i in 0 ..< 1 {
        sum += i;
    }
    foreach int i in ((0 ..< 1)) {
        sum += i;
    }
    int[] doubled = from int x in [sum] select x * 2;
    int n = "abc".length() + p.a + doubled[0] - 7;
    if n > 2 {
        value = n;
    } else {
        value = 0;
    }
    later = value + first;
    show(); // @output 3 4
    function () f = show;
    f(); // @output 3 4
    Reader r = new;
    io:println(r.read()); // @output 4
}

class Reader {
    function read() returns int {
        return later;
    }
}

function show() {
    io:println(value, " ", later);
}

public function main() {
    show(); // @output 3 4
}
