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

type T client object {
    resource function get foo() returns int;
    resource function get [byte id]() returns int;
};

// A class implements included resource declarations (#1800).
client class Implementing {
    *T;

    resource function get foo() returns int {
        return 1;
    }

    resource function get [int:Unsigned8 n]() returns int {
        return n;
    }
}

// A class without the inclusion has the same resources (#1673).
client class Structural {
    resource function get [byte id]() returns byte {
        return 2;
    }

    resource function get foo() returns int {
        return 3;
    }
}

client class OtherPath {
    resource function get bar() returns int {
        return 4;
    }

    resource function get [byte id]() returns int {
        return 5;
    }
}

client class WiderParam {
    resource function get foo() returns int {
        return 6;
    }

    resource function get [int id]() returns int {
        return id;
    }
}

type S service object {
    resource function get .() returns string;
};

service class Svc {
    *S;

    resource function get .() returns string {
        return "svc";
    }
}

public function main() {
    Implementing i = new;
    int foo = i->/foo;
    io:println(foo); // @output 1
    int id = i->/[7];
    io:println(id); // @output 7
    T t = i;
    any a = t;
    io:println(a is T); // @output true
    Structural s = new;
    T fromStructural = s;
    any st = fromStructural;
    io:println(st is T); // @output true
    any o = new OtherPath();
    io:println(o is T); // @output false
    any w = new WiderParam();
    io:println(w is T); // @output false
    any svc = new Svc();
    io:println(svc is S); // @output true
}
