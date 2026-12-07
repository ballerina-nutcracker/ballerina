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

type Open record {
    string name;
    int age;
};

type Closed record {|
    string name;
    int age;
|};

type Outer record {|
    int a;
    record {| int b; int d; |} c;
|};

public function main() {
    Open r = {name: "Ann", age: 30, "city": "Paris"};
    string name = "";
    int age = 0;
    {name, age} = r;
    io:println(name, age); // @output Ann30
    Closed p = {name: "Bob", age: 20};
    string n = "";
    {name: n} = p;
    io:println(n); // @output Bob
    Outer ro = {a: 1, c: {b: 2, d: 3}};
    int x = 0;
    int y = 0;
    [{a: x}, {c: {b: y}}] = [ro, ro];
    io:println(x, y); // @output 12
}
