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

type T object {
    int n;
};

class A {
    int n = 1;
}

class B {
    int n = 2;
    string s = "b";
}

distinct class D {
    int n = 3;
}

readonly class RO {
    int n = 4;
}

class P {
    int n = 5;
    int p = 0;
}

class Q {
    int n = 6;
    int q = 7;
}

function readonlyN(T & readonly t) returns int {
    return t.n;
}

public function main() {
    T t = new A();
    io:println(t.n); // @output 1
    A|B x = new B();
    io:println(x.n); // @output 2
    B b = new;
    b.s = "c";
    b.n += 5;
    io:println(b.s, b.n); // @output c7
    D d = new;
    io:println(d.n); // @output 3
    RO ro = new;
    io:println(ro.n); // @output 4
    D|RO u = new D();
    io:println(u.n); // @output 3
    P|Q v = new Q();
    if v is P {
        io:println(v.p);
    } else {
        io:println(v.n); // @output 6
    }
}
