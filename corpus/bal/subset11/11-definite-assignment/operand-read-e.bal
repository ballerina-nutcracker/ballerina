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

type Point record {|
    int x = 0;
    int y = 0;
|};

client class Remote {
    remote function call(int n) returns int => n;

    resource function get items/[int id](int n) returns int => id + n;
}

function targets() {
    Point p;
    p.x = 1; // @error
    Point q = {};
    int n;
    q.x = n; // @error
    int[] list = [0];
    list[0] = n; // @error
    int first;
    int second;
    [first, second] = [n, 1]; // @error
    io:println(q, list, first, second);
}

function panicking() {
    error e;
    panic e; // @error
}

function actions() returns error? {
    Remote r;
    Remote s = new;
    int n;
    int a = r->call(1); // @error
    int b = s->call(n); // @error
    int c = r->/items/[1].get(1); // @error
    int d = s->/items/[n].get(1); // @error
    int e = s->/items/[1].get(n); // @error
    io:println(a, b, c, d, e);
}

function waits() {
    future<int> f;
    int|error a = wait f; // @error
    int|error b = wait f | f; // @error
    map<int|error> c = wait {f}; // @error
    io:println(a, b, c);
}

function xmlOperands() {
    int n;
    string s;
    xml x;
    io:println(xml `${n}`); // @error
    io:println(xml `<a>${n}</a>`); // @error
    io:println(xml `<a b="${s}"/>`); // @error
    io:println(xml `<a/>${n}`); // @error
    io:println(x.<a>); // @error
    io:println(x/<a>); // @error
}

function operands() returns error? {
    int|error r;
    int n;
    boolean b;
    int[] list;
    map<int> m;
    string s;
    io:println(check r); // @error
    io:println((n)); // @error
    io:println(b ? 1 : 2); // @error
    io:println({...m}); // @error
    io:println(list[0]); // @error
    io:println(error(s)); // @error
    table<Point> t = table [{x: n}]; // @error
    typedesc<any> d;
    io:println(d.@unknown is ()); // @error
    io:println(t);
}

annotation unknown on type;

public function main() {
}
