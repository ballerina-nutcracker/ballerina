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

class SimpleListener {
    public function attach(service object {} svc, string[]|string? attachPoint = ()) returns error? {
        _ = svc;
        _ = attachPoint;
    }

    public function detach(service object {} svc) returns error? {
        _ = svc;
    }

    public function 'start() returns error? {
    }

    public function gracefulStop() returns error? {
    }

    public function immediateStop() returns error? {
    }
}


type User0 record {|
    int id;
    string name;
|};

service /api0 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User0 body) returns User0 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client0 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User0 body) returns User0 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call0(Client0 c) returns int {
    string a = c->/users/[10];
    User0 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run0() returns int => call0(new);


type User1 record {|
    int id;
    string name;
|};

service /api1 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User1 body) returns User1 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client1 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User1 body) returns User1 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call1(Client1 c) returns int {
    string a = c->/users/[10];
    User1 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run1() returns int => call1(new);


type User2 record {|
    int id;
    string name;
|};

service /api2 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User2 body) returns User2 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client2 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User2 body) returns User2 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call2(Client2 c) returns int {
    string a = c->/users/[10];
    User2 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run2() returns int => call2(new);


type User3 record {|
    int id;
    string name;
|};

service /api3 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User3 body) returns User3 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client3 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User3 body) returns User3 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call3(Client3 c) returns int {
    string a = c->/users/[10];
    User3 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run3() returns int => call3(new);


type User4 record {|
    int id;
    string name;
|};

service /api4 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User4 body) returns User4 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client4 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User4 body) returns User4 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call4(Client4 c) returns int {
    string a = c->/users/[10];
    User4 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run4() returns int => call4(new);


type User5 record {|
    int id;
    string name;
|};

service /api5 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User5 body) returns User5 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client5 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User5 body) returns User5 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call5(Client5 c) returns int {
    string a = c->/users/[10];
    User5 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run5() returns int => call5(new);


type User6 record {|
    int id;
    string name;
|};

service /api6 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User6 body) returns User6 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client6 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User6 body) returns User6 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call6(Client6 c) returns int {
    string a = c->/users/[10];
    User6 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run6() returns int => call6(new);


type User7 record {|
    int id;
    string name;
|};

service /api7 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User7 body) returns User7 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client7 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User7 body) returns User7 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call7(Client7 c) returns int {
    string a = c->/users/[10];
    User7 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run7() returns int => call7(new);


type User8 record {|
    int id;
    string name;
|};

service /api8 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User8 body) returns User8 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client8 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User8 body) returns User8 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call8(Client8 c) returns int {
    string a = c->/users/[10];
    User8 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run8() returns int => call8(new);


type User9 record {|
    int id;
    string name;
|};

service /api9 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User9 body) returns User9 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client9 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User9 body) returns User9 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call9(Client9 c) returns int {
    string a = c->/users/[10];
    User9 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run9() returns int => call9(new);


type User10 record {|
    int id;
    string name;
|};

service /api10 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User10 body) returns User10 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client10 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User10 body) returns User10 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call10(Client10 c) returns int {
    string a = c->/users/[10];
    User10 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run10() returns int => call10(new);


type User11 record {|
    int id;
    string name;
|};

service /api11 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User11 body) returns User11 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client11 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User11 body) returns User11 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call11(Client11 c) returns int {
    string a = c->/users/[10];
    User11 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run11() returns int => call11(new);


type User12 record {|
    int id;
    string name;
|};

service /api12 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User12 body) returns User12 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client12 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User12 body) returns User12 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call12(Client12 c) returns int {
    string a = c->/users/[10];
    User12 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run12() returns int => call12(new);


type User13 record {|
    int id;
    string name;
|};

service /api13 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User13 body) returns User13 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client13 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User13 body) returns User13 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call13(Client13 c) returns int {
    string a = c->/users/[10];
    User13 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run13() returns int => call13(new);


type User14 record {|
    int id;
    string name;
|};

service /api14 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User14 body) returns User14 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client14 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User14 body) returns User14 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call14(Client14 c) returns int {
    string a = c->/users/[10];
    User14 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run14() returns int => call14(new);


type User15 record {|
    int id;
    string name;
|};

service /api15 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User15 body) returns User15 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client15 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User15 body) returns User15 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call15(Client15 c) returns int {
    string a = c->/users/[10];
    User15 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run15() returns int => call15(new);


type User16 record {|
    int id;
    string name;
|};

service /api16 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User16 body) returns User16 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client16 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User16 body) returns User16 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call16(Client16 c) returns int {
    string a = c->/users/[10];
    User16 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run16() returns int => call16(new);


type User17 record {|
    int id;
    string name;
|};

service /api17 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User17 body) returns User17 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client17 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User17 body) returns User17 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call17(Client17 c) returns int {
    string a = c->/users/[10];
    User17 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run17() returns int => call17(new);


type User18 record {|
    int id;
    string name;
|};

service /api18 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User18 body) returns User18 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client18 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User18 body) returns User18 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call18(Client18 c) returns int {
    string a = c->/users/[10];
    User18 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run18() returns int => call18(new);


type User19 record {|
    int id;
    string name;
|};

service /api19 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User19 body) returns User19 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client19 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User19 body) returns User19 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call19(Client19 c) returns int {
    string a = c->/users/[10];
    User19 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run19() returns int => call19(new);


type User20 record {|
    int id;
    string name;
|};

service /api20 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User20 body) returns User20 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client20 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User20 body) returns User20 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call20(Client20 c) returns int {
    string a = c->/users/[10];
    User20 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run20() returns int => call20(new);


type User21 record {|
    int id;
    string name;
|};

service /api21 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User21 body) returns User21 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client21 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User21 body) returns User21 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call21(Client21 c) returns int {
    string a = c->/users/[10];
    User21 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run21() returns int => call21(new);


type User22 record {|
    int id;
    string name;
|};

service /api22 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User22 body) returns User22 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client22 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User22 body) returns User22 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call22(Client22 c) returns int {
    string a = c->/users/[10];
    User22 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run22() returns int => call22(new);


type User23 record {|
    int id;
    string name;
|};

service /api23 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User23 body) returns User23 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client23 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User23 body) returns User23 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call23(Client23 c) returns int {
    string a = c->/users/[10];
    User23 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run23() returns int => call23(new);


type User24 record {|
    int id;
    string name;
|};

service /api24 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User24 body) returns User24 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client24 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User24 body) returns User24 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call24(Client24 c) returns int {
    string a = c->/users/[10];
    User24 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run24() returns int => call24(new);


type User25 record {|
    int id;
    string name;
|};

service /api25 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User25 body) returns User25 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client25 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User25 body) returns User25 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call25(Client25 c) returns int {
    string a = c->/users/[10];
    User25 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run25() returns int => call25(new);


type User26 record {|
    int id;
    string name;
|};

service /api26 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User26 body) returns User26 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client26 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User26 body) returns User26 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call26(Client26 c) returns int {
    string a = c->/users/[10];
    User26 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run26() returns int => call26(new);


type User27 record {|
    int id;
    string name;
|};

service /api27 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User27 body) returns User27 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client27 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User27 body) returns User27 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call27(Client27 c) returns int {
    string a = c->/users/[10];
    User27 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run27() returns int => call27(new);


type User28 record {|
    int id;
    string name;
|};

service /api28 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User28 body) returns User28 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client28 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User28 body) returns User28 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call28(Client28 c) returns int {
    string a = c->/users/[10];
    User28 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run28() returns int => call28(new);


type User29 record {|
    int id;
    string name;
|};

service /api29 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User29 body) returns User29 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client29 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User29 body) returns User29 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call29(Client29 c) returns int {
    string a = c->/users/[10];
    User29 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run29() returns int => call29(new);


type User30 record {|
    int id;
    string name;
|};

service /api30 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User30 body) returns User30 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client30 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User30 body) returns User30 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call30(Client30 c) returns int {
    string a = c->/users/[10];
    User30 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run30() returns int => call30(new);


type User31 record {|
    int id;
    string name;
|};

service /api31 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User31 body) returns User31 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client31 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User31 body) returns User31 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call31(Client31 c) returns int {
    string a = c->/users/[10];
    User31 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run31() returns int => call31(new);


type User32 record {|
    int id;
    string name;
|};

service /api32 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User32 body) returns User32 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client32 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User32 body) returns User32 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call32(Client32 c) returns int {
    string a = c->/users/[10];
    User32 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run32() returns int => call32(new);


type User33 record {|
    int id;
    string name;
|};

service /api33 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User33 body) returns User33 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client33 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User33 body) returns User33 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call33(Client33 c) returns int {
    string a = c->/users/[10];
    User33 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run33() returns int => call33(new);


type User34 record {|
    int id;
    string name;
|};

service /api34 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User34 body) returns User34 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client34 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User34 body) returns User34 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call34(Client34 c) returns int {
    string a = c->/users/[10];
    User34 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run34() returns int => call34(new);


type User35 record {|
    int id;
    string name;
|};

service /api35 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User35 body) returns User35 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client35 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User35 body) returns User35 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call35(Client35 c) returns int {
    string a = c->/users/[10];
    User35 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run35() returns int => call35(new);


type User36 record {|
    int id;
    string name;
|};

service /api36 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User36 body) returns User36 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client36 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User36 body) returns User36 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call36(Client36 c) returns int {
    string a = c->/users/[10];
    User36 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run36() returns int => call36(new);


type User37 record {|
    int id;
    string name;
|};

service /api37 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User37 body) returns User37 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client37 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User37 body) returns User37 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call37(Client37 c) returns int {
    string a = c->/users/[10];
    User37 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run37() returns int => call37(new);


type User38 record {|
    int id;
    string name;
|};

service /api38 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User38 body) returns User38 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client38 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User38 body) returns User38 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call38(Client38 c) returns int {
    string a = c->/users/[10];
    User38 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run38() returns int => call38(new);


type User39 record {|
    int id;
    string name;
|};

service /api39 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User39 body) returns User39 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client39 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User39 body) returns User39 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call39(Client39 c) returns int {
    string a = c->/users/[10];
    User39 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run39() returns int => call39(new);


type User40 record {|
    int id;
    string name;
|};

service /api40 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User40 body) returns User40 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client40 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User40 body) returns User40 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call40(Client40 c) returns int {
    string a = c->/users/[10];
    User40 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run40() returns int => call40(new);


type User41 record {|
    int id;
    string name;
|};

service /api41 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User41 body) returns User41 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client41 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User41 body) returns User41 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call41(Client41 c) returns int {
    string a = c->/users/[10];
    User41 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run41() returns int => call41(new);


type User42 record {|
    int id;
    string name;
|};

service /api42 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User42 body) returns User42 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client42 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User42 body) returns User42 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call42(Client42 c) returns int {
    string a = c->/users/[10];
    User42 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run42() returns int => call42(new);


type User43 record {|
    int id;
    string name;
|};

service /api43 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User43 body) returns User43 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client43 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User43 body) returns User43 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call43(Client43 c) returns int {
    string a = c->/users/[10];
    User43 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run43() returns int => call43(new);


type User44 record {|
    int id;
    string name;
|};

service /api44 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User44 body) returns User44 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client44 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User44 body) returns User44 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call44(Client44 c) returns int {
    string a = c->/users/[10];
    User44 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run44() returns int => call44(new);


type User45 record {|
    int id;
    string name;
|};

service /api45 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User45 body) returns User45 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client45 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User45 body) returns User45 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call45(Client45 c) returns int {
    string a = c->/users/[10];
    User45 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run45() returns int => call45(new);


type User46 record {|
    int id;
    string name;
|};

service /api46 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User46 body) returns User46 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client46 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User46 body) returns User46 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call46(Client46 c) returns int {
    string a = c->/users/[10];
    User46 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run46() returns int => call46(new);


type User47 record {|
    int id;
    string name;
|};

service /api47 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User47 body) returns User47 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client47 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User47 body) returns User47 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call47(Client47 c) returns int {
    string a = c->/users/[10];
    User47 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run47() returns int => call47(new);


type User48 record {|
    int id;
    string name;
|};

service /api48 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User48 body) returns User48 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client48 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User48 body) returns User48 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call48(Client48 c) returns int {
    string a = c->/users/[10];
    User48 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run48() returns int => call48(new);


type User49 record {|
    int id;
    string name;
|};

service /api49 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User49 body) returns User49 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client49 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User49 body) returns User49 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call49(Client49 c) returns int {
    string a = c->/users/[10];
    User49 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run49() returns int => call49(new);


type User50 record {|
    int id;
    string name;
|};

service /api50 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User50 body) returns User50 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client50 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User50 body) returns User50 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call50(Client50 c) returns int {
    string a = c->/users/[10];
    User50 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run50() returns int => call50(new);


type User51 record {|
    int id;
    string name;
|};

service /api51 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User51 body) returns User51 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client51 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User51 body) returns User51 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call51(Client51 c) returns int {
    string a = c->/users/[10];
    User51 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run51() returns int => call51(new);


type User52 record {|
    int id;
    string name;
|};

service /api52 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User52 body) returns User52 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client52 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User52 body) returns User52 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call52(Client52 c) returns int {
    string a = c->/users/[10];
    User52 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run52() returns int => call52(new);


type User53 record {|
    int id;
    string name;
|};

service /api53 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User53 body) returns User53 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client53 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User53 body) returns User53 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call53(Client53 c) returns int {
    string a = c->/users/[10];
    User53 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run53() returns int => call53(new);


type User54 record {|
    int id;
    string name;
|};

service /api54 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User54 body) returns User54 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client54 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User54 body) returns User54 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call54(Client54 c) returns int {
    string a = c->/users/[10];
    User54 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run54() returns int => call54(new);


type User55 record {|
    int id;
    string name;
|};

service /api55 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User55 body) returns User55 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client55 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User55 body) returns User55 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call55(Client55 c) returns int {
    string a = c->/users/[10];
    User55 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run55() returns int => call55(new);


type User56 record {|
    int id;
    string name;
|};

service /api56 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User56 body) returns User56 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client56 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User56 body) returns User56 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call56(Client56 c) returns int {
    string a = c->/users/[10];
    User56 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run56() returns int => call56(new);


type User57 record {|
    int id;
    string name;
|};

service /api57 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User57 body) returns User57 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client57 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User57 body) returns User57 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call57(Client57 c) returns int {
    string a = c->/users/[10];
    User57 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run57() returns int => call57(new);


type User58 record {|
    int id;
    string name;
|};

service /api58 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User58 body) returns User58 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client58 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User58 body) returns User58 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call58(Client58 c) returns int {
    string a = c->/users/[10];
    User58 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run58() returns int => call58(new);


type User59 record {|
    int id;
    string name;
|};

service /api59 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User59 body) returns User59 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client59 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User59 body) returns User59 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call59(Client59 c) returns int {
    string a = c->/users/[10];
    User59 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run59() returns int => call59(new);


type User60 record {|
    int id;
    string name;
|};

service /api60 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User60 body) returns User60 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client60 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User60 body) returns User60 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call60(Client60 c) returns int {
    string a = c->/users/[10];
    User60 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run60() returns int => call60(new);


type User61 record {|
    int id;
    string name;
|};

service /api61 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User61 body) returns User61 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client61 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User61 body) returns User61 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call61(Client61 c) returns int {
    string a = c->/users/[10];
    User61 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run61() returns int => call61(new);


type User62 record {|
    int id;
    string name;
|};

service /api62 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User62 body) returns User62 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client62 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User62 body) returns User62 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call62(Client62 c) returns int {
    string a = c->/users/[10];
    User62 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run62() returns int => call62(new);


type User63 record {|
    int id;
    string name;
|};

service /api63 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User63 body) returns User63 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client63 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User63 body) returns User63 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call63(Client63 c) returns int {
    string a = c->/users/[10];
    User63 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run63() returns int => call63(new);


type User64 record {|
    int id;
    string name;
|};

service /api64 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User64 body) returns User64 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client64 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User64 body) returns User64 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call64(Client64 c) returns int {
    string a = c->/users/[10];
    User64 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run64() returns int => call64(new);


type User65 record {|
    int id;
    string name;
|};

service /api65 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User65 body) returns User65 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client65 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User65 body) returns User65 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call65(Client65 c) returns int {
    string a = c->/users/[10];
    User65 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run65() returns int => call65(new);


type User66 record {|
    int id;
    string name;
|};

service /api66 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User66 body) returns User66 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client66 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User66 body) returns User66 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call66(Client66 c) returns int {
    string a = c->/users/[10];
    User66 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run66() returns int => call66(new);


type User67 record {|
    int id;
    string name;
|};

service /api67 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User67 body) returns User67 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client67 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User67 body) returns User67 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call67(Client67 c) returns int {
    string a = c->/users/[10];
    User67 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run67() returns int => call67(new);


type User68 record {|
    int id;
    string name;
|};

service /api68 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User68 body) returns User68 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client68 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User68 body) returns User68 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call68(Client68 c) returns int {
    string a = c->/users/[10];
    User68 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run68() returns int => call68(new);


type User69 record {|
    int id;
    string name;
|};

service /api69 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User69 body) returns User69 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client69 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User69 body) returns User69 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call69(Client69 c) returns int {
    string a = c->/users/[10];
    User69 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run69() returns int => call69(new);


type User70 record {|
    int id;
    string name;
|};

service /api70 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User70 body) returns User70 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client70 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User70 body) returns User70 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call70(Client70 c) returns int {
    string a = c->/users/[10];
    User70 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run70() returns int => call70(new);


type User71 record {|
    int id;
    string name;
|};

service /api71 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User71 body) returns User71 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client71 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User71 body) returns User71 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call71(Client71 c) returns int {
    string a = c->/users/[10];
    User71 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run71() returns int => call71(new);


type User72 record {|
    int id;
    string name;
|};

service /api72 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User72 body) returns User72 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client72 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User72 body) returns User72 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call72(Client72 c) returns int {
    string a = c->/users/[10];
    User72 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run72() returns int => call72(new);


type User73 record {|
    int id;
    string name;
|};

service /api73 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User73 body) returns User73 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client73 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User73 body) returns User73 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call73(Client73 c) returns int {
    string a = c->/users/[10];
    User73 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run73() returns int => call73(new);


type User74 record {|
    int id;
    string name;
|};

service /api74 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User74 body) returns User74 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client74 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User74 body) returns User74 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call74(Client74 c) returns int {
    string a = c->/users/[10];
    User74 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run74() returns int => call74(new);


type User75 record {|
    int id;
    string name;
|};

service /api75 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User75 body) returns User75 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client75 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User75 body) returns User75 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call75(Client75 c) returns int {
    string a = c->/users/[10];
    User75 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run75() returns int => call75(new);


type User76 record {|
    int id;
    string name;
|};

service /api76 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User76 body) returns User76 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client76 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User76 body) returns User76 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call76(Client76 c) returns int {
    string a = c->/users/[10];
    User76 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run76() returns int => call76(new);


type User77 record {|
    int id;
    string name;
|};

service /api77 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User77 body) returns User77 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client77 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User77 body) returns User77 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call77(Client77 c) returns int {
    string a = c->/users/[10];
    User77 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run77() returns int => call77(new);


type User78 record {|
    int id;
    string name;
|};

service /api78 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User78 body) returns User78 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client78 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User78 body) returns User78 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call78(Client78 c) returns int {
    string a = c->/users/[10];
    User78 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run78() returns int => call78(new);


type User79 record {|
    int id;
    string name;
|};

service /api79 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User79 body) returns User79 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client79 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User79 body) returns User79 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call79(Client79 c) returns int {
    string a = c->/users/[10];
    User79 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run79() returns int => call79(new);


type User80 record {|
    int id;
    string name;
|};

service /api80 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User80 body) returns User80 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client80 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User80 body) returns User80 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call80(Client80 c) returns int {
    string a = c->/users/[10];
    User80 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run80() returns int => call80(new);


type User81 record {|
    int id;
    string name;
|};

service /api81 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User81 body) returns User81 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client81 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User81 body) returns User81 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call81(Client81 c) returns int {
    string a = c->/users/[10];
    User81 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run81() returns int => call81(new);


type User82 record {|
    int id;
    string name;
|};

service /api82 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User82 body) returns User82 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client82 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User82 body) returns User82 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call82(Client82 c) returns int {
    string a = c->/users/[10];
    User82 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run82() returns int => call82(new);


type User83 record {|
    int id;
    string name;
|};

service /api83 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User83 body) returns User83 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client83 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User83 body) returns User83 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call83(Client83 c) returns int {
    string a = c->/users/[10];
    User83 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run83() returns int => call83(new);


type User84 record {|
    int id;
    string name;
|};

service /api84 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User84 body) returns User84 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client84 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User84 body) returns User84 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call84(Client84 c) returns int {
    string a = c->/users/[10];
    User84 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run84() returns int => call84(new);


type User85 record {|
    int id;
    string name;
|};

service /api85 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User85 body) returns User85 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client85 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User85 body) returns User85 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call85(Client85 c) returns int {
    string a = c->/users/[10];
    User85 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run85() returns int => call85(new);


type User86 record {|
    int id;
    string name;
|};

service /api86 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User86 body) returns User86 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client86 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User86 body) returns User86 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call86(Client86 c) returns int {
    string a = c->/users/[10];
    User86 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run86() returns int => call86(new);


type User87 record {|
    int id;
    string name;
|};

service /api87 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User87 body) returns User87 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client87 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User87 body) returns User87 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call87(Client87 c) returns int {
    string a = c->/users/[10];
    User87 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run87() returns int => call87(new);


type User88 record {|
    int id;
    string name;
|};

service /api88 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User88 body) returns User88 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client88 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User88 body) returns User88 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call88(Client88 c) returns int {
    string a = c->/users/[10];
    User88 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run88() returns int => call88(new);


type User89 record {|
    int id;
    string name;
|};

service /api89 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User89 body) returns User89 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client89 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User89 body) returns User89 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call89(Client89 c) returns int {
    string a = c->/users/[10];
    User89 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run89() returns int => call89(new);


type User90 record {|
    int id;
    string name;
|};

service /api90 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User90 body) returns User90 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client90 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User90 body) returns User90 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call90(Client90 c) returns int {
    string a = c->/users/[10];
    User90 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run90() returns int => call90(new);


type User91 record {|
    int id;
    string name;
|};

service /api91 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User91 body) returns User91 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client91 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User91 body) returns User91 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call91(Client91 c) returns int {
    string a = c->/users/[10];
    User91 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run91() returns int => call91(new);


type User92 record {|
    int id;
    string name;
|};

service /api92 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User92 body) returns User92 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client92 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User92 body) returns User92 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call92(Client92 c) returns int {
    string a = c->/users/[10];
    User92 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run92() returns int => call92(new);


type User93 record {|
    int id;
    string name;
|};

service /api93 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User93 body) returns User93 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client93 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User93 body) returns User93 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call93(Client93 c) returns int {
    string a = c->/users/[10];
    User93 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run93() returns int => call93(new);


type User94 record {|
    int id;
    string name;
|};

service /api94 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User94 body) returns User94 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client94 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User94 body) returns User94 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call94(Client94 c) returns int {
    string a = c->/users/[10];
    User94 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run94() returns int => call94(new);


type User95 record {|
    int id;
    string name;
|};

service /api95 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User95 body) returns User95 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client95 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User95 body) returns User95 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call95(Client95 c) returns int {
    string a = c->/users/[10];
    User95 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run95() returns int => call95(new);


type User96 record {|
    int id;
    string name;
|};

service /api96 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User96 body) returns User96 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client96 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User96 body) returns User96 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call96(Client96 c) returns int {
    string a = c->/users/[10];
    User96 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run96() returns int => call96(new);


type User97 record {|
    int id;
    string name;
|};

service /api97 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User97 body) returns User97 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client97 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User97 body) returns User97 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call97(Client97 c) returns int {
    string a = c->/users/[10];
    User97 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run97() returns int => call97(new);


type User98 record {|
    int id;
    string name;
|};

service /api98 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User98 body) returns User98 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client98 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User98 body) returns User98 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call98(Client98 c) returns int {
    string a = c->/users/[10];
    User98 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run98() returns int => call98(new);


type User99 record {|
    int id;
    string name;
|};

service /api99 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User99 body) returns User99 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client99 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User99 body) returns User99 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call99(Client99 c) returns int {
    string a = c->/users/[10];
    User99 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run99() returns int => call99(new);


type User100 record {|
    int id;
    string name;
|};

service /api100 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User100 body) returns User100 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client100 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User100 body) returns User100 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call100(Client100 c) returns int {
    string a = c->/users/[10];
    User100 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run100() returns int => call100(new);


type User101 record {|
    int id;
    string name;
|};

service /api101 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User101 body) returns User101 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client101 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User101 body) returns User101 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call101(Client101 c) returns int {
    string a = c->/users/[10];
    User101 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run101() returns int => call101(new);


type User102 record {|
    int id;
    string name;
|};

service /api102 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User102 body) returns User102 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client102 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User102 body) returns User102 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call102(Client102 c) returns int {
    string a = c->/users/[10];
    User102 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run102() returns int => call102(new);


type User103 record {|
    int id;
    string name;
|};

service /api103 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User103 body) returns User103 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client103 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User103 body) returns User103 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call103(Client103 c) returns int {
    string a = c->/users/[10];
    User103 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run103() returns int => call103(new);


type User104 record {|
    int id;
    string name;
|};

service /api104 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User104 body) returns User104 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client104 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User104 body) returns User104 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call104(Client104 c) returns int {
    string a = c->/users/[10];
    User104 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run104() returns int => call104(new);


type User105 record {|
    int id;
    string name;
|};

service /api105 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User105 body) returns User105 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client105 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User105 body) returns User105 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call105(Client105 c) returns int {
    string a = c->/users/[10];
    User105 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run105() returns int => call105(new);


type User106 record {|
    int id;
    string name;
|};

service /api106 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User106 body) returns User106 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client106 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User106 body) returns User106 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call106(Client106 c) returns int {
    string a = c->/users/[10];
    User106 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run106() returns int => call106(new);


type User107 record {|
    int id;
    string name;
|};

service /api107 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User107 body) returns User107 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client107 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User107 body) returns User107 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call107(Client107 c) returns int {
    string a = c->/users/[10];
    User107 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run107() returns int => call107(new);


type User108 record {|
    int id;
    string name;
|};

service /api108 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User108 body) returns User108 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client108 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User108 body) returns User108 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call108(Client108 c) returns int {
    string a = c->/users/[10];
    User108 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run108() returns int => call108(new);


type User109 record {|
    int id;
    string name;
|};

service /api109 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User109 body) returns User109 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client109 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User109 body) returns User109 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call109(Client109 c) returns int {
    string a = c->/users/[10];
    User109 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run109() returns int => call109(new);


type User110 record {|
    int id;
    string name;
|};

service /api110 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User110 body) returns User110 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client110 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User110 body) returns User110 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call110(Client110 c) returns int {
    string a = c->/users/[10];
    User110 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run110() returns int => call110(new);


type User111 record {|
    int id;
    string name;
|};

service /api111 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User111 body) returns User111 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client111 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User111 body) returns User111 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call111(Client111 c) returns int {
    string a = c->/users/[10];
    User111 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run111() returns int => call111(new);


type User112 record {|
    int id;
    string name;
|};

service /api112 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User112 body) returns User112 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client112 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User112 body) returns User112 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call112(Client112 c) returns int {
    string a = c->/users/[10];
    User112 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run112() returns int => call112(new);


type User113 record {|
    int id;
    string name;
|};

service /api113 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User113 body) returns User113 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client113 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User113 body) returns User113 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call113(Client113 c) returns int {
    string a = c->/users/[10];
    User113 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run113() returns int => call113(new);


type User114 record {|
    int id;
    string name;
|};

service /api114 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User114 body) returns User114 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client114 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User114 body) returns User114 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call114(Client114 c) returns int {
    string a = c->/users/[10];
    User114 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run114() returns int => call114(new);


type User115 record {|
    int id;
    string name;
|};

service /api115 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User115 body) returns User115 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client115 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User115 body) returns User115 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call115(Client115 c) returns int {
    string a = c->/users/[10];
    User115 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run115() returns int => call115(new);


type User116 record {|
    int id;
    string name;
|};

service /api116 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User116 body) returns User116 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client116 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User116 body) returns User116 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call116(Client116 c) returns int {
    string a = c->/users/[10];
    User116 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run116() returns int => call116(new);


type User117 record {|
    int id;
    string name;
|};

service /api117 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User117 body) returns User117 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client117 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User117 body) returns User117 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call117(Client117 c) returns int {
    string a = c->/users/[10];
    User117 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run117() returns int => call117(new);


type User118 record {|
    int id;
    string name;
|};

service /api118 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User118 body) returns User118 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client118 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User118 body) returns User118 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call118(Client118 c) returns int {
    string a = c->/users/[10];
    User118 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run118() returns int => call118(new);


type User119 record {|
    int id;
    string name;
|};

service /api119 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User119 body) returns User119 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client119 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User119 body) returns User119 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call119(Client119 c) returns int {
    string a = c->/users/[10];
    User119 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run119() returns int => call119(new);


type User120 record {|
    int id;
    string name;
|};

service /api120 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User120 body) returns User120 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client120 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User120 body) returns User120 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call120(Client120 c) returns int {
    string a = c->/users/[10];
    User120 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run120() returns int => call120(new);


type User121 record {|
    int id;
    string name;
|};

service /api121 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User121 body) returns User121 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client121 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User121 body) returns User121 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call121(Client121 c) returns int {
    string a = c->/users/[10];
    User121 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run121() returns int => call121(new);


type User122 record {|
    int id;
    string name;
|};

service /api122 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User122 body) returns User122 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client122 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User122 body) returns User122 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call122(Client122 c) returns int {
    string a = c->/users/[10];
    User122 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run122() returns int => call122(new);


type User123 record {|
    int id;
    string name;
|};

service /api123 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User123 body) returns User123 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client123 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User123 body) returns User123 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call123(Client123 c) returns int {
    string a = c->/users/[10];
    User123 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run123() returns int => call123(new);


type User124 record {|
    int id;
    string name;
|};

service /api124 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User124 body) returns User124 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client124 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User124 body) returns User124 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call124(Client124 c) returns int {
    string a = c->/users/[10];
    User124 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run124() returns int => call124(new);


type User125 record {|
    int id;
    string name;
|};

service /api125 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User125 body) returns User125 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client125 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User125 body) returns User125 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call125(Client125 c) returns int {
    string a = c->/users/[10];
    User125 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run125() returns int => call125(new);


type User126 record {|
    int id;
    string name;
|};

service /api126 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User126 body) returns User126 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client126 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User126 body) returns User126 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call126(Client126 c) returns int {
    string a = c->/users/[10];
    User126 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run126() returns int => call126(new);


type User127 record {|
    int id;
    string name;
|};

service /api127 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User127 body) returns User127 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client127 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User127 body) returns User127 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call127(Client127 c) returns int {
    string a = c->/users/[10];
    User127 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run127() returns int => call127(new);


type User128 record {|
    int id;
    string name;
|};

service /api128 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User128 body) returns User128 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client128 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User128 body) returns User128 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call128(Client128 c) returns int {
    string a = c->/users/[10];
    User128 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run128() returns int => call128(new);


type User129 record {|
    int id;
    string name;
|};

service /api129 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User129 body) returns User129 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client129 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User129 body) returns User129 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call129(Client129 c) returns int {
    string a = c->/users/[10];
    User129 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run129() returns int => call129(new);


type User130 record {|
    int id;
    string name;
|};

service /api130 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User130 body) returns User130 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client130 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User130 body) returns User130 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call130(Client130 c) returns int {
    string a = c->/users/[10];
    User130 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run130() returns int => call130(new);


type User131 record {|
    int id;
    string name;
|};

service /api131 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User131 body) returns User131 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client131 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User131 body) returns User131 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call131(Client131 c) returns int {
    string a = c->/users/[10];
    User131 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run131() returns int => call131(new);


type User132 record {|
    int id;
    string name;
|};

service /api132 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User132 body) returns User132 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client132 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User132 body) returns User132 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call132(Client132 c) returns int {
    string a = c->/users/[10];
    User132 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run132() returns int => call132(new);


type User133 record {|
    int id;
    string name;
|};

service /api133 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User133 body) returns User133 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client133 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User133 body) returns User133 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call133(Client133 c) returns int {
    string a = c->/users/[10];
    User133 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run133() returns int => call133(new);


type User134 record {|
    int id;
    string name;
|};

service /api134 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User134 body) returns User134 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client134 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User134 body) returns User134 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call134(Client134 c) returns int {
    string a = c->/users/[10];
    User134 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run134() returns int => call134(new);


type User135 record {|
    int id;
    string name;
|};

service /api135 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User135 body) returns User135 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client135 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User135 body) returns User135 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call135(Client135 c) returns int {
    string a = c->/users/[10];
    User135 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run135() returns int => call135(new);


type User136 record {|
    int id;
    string name;
|};

service /api136 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User136 body) returns User136 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client136 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User136 body) returns User136 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call136(Client136 c) returns int {
    string a = c->/users/[10];
    User136 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run136() returns int => call136(new);


type User137 record {|
    int id;
    string name;
|};

service /api137 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User137 body) returns User137 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client137 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User137 body) returns User137 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call137(Client137 c) returns int {
    string a = c->/users/[10];
    User137 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run137() returns int => call137(new);


type User138 record {|
    int id;
    string name;
|};

service /api138 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User138 body) returns User138 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client138 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User138 body) returns User138 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call138(Client138 c) returns int {
    string a = c->/users/[10];
    User138 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run138() returns int => call138(new);


type User139 record {|
    int id;
    string name;
|};

service /api139 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User139 body) returns User139 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client139 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User139 body) returns User139 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call139(Client139 c) returns int {
    string a = c->/users/[10];
    User139 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run139() returns int => call139(new);


type User140 record {|
    int id;
    string name;
|};

service /api140 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User140 body) returns User140 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client140 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User140 body) returns User140 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call140(Client140 c) returns int {
    string a = c->/users/[10];
    User140 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run140() returns int => call140(new);


type User141 record {|
    int id;
    string name;
|};

service /api141 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User141 body) returns User141 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client141 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User141 body) returns User141 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call141(Client141 c) returns int {
    string a = c->/users/[10];
    User141 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run141() returns int => call141(new);


type User142 record {|
    int id;
    string name;
|};

service /api142 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User142 body) returns User142 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client142 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User142 body) returns User142 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call142(Client142 c) returns int {
    string a = c->/users/[10];
    User142 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run142() returns int => call142(new);


type User143 record {|
    int id;
    string name;
|};

service /api143 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User143 body) returns User143 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client143 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User143 body) returns User143 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call143(Client143 c) returns int {
    string a = c->/users/[10];
    User143 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run143() returns int => call143(new);


type User144 record {|
    int id;
    string name;
|};

service /api144 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User144 body) returns User144 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client144 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User144 body) returns User144 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call144(Client144 c) returns int {
    string a = c->/users/[10];
    User144 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run144() returns int => call144(new);


type User145 record {|
    int id;
    string name;
|};

service /api145 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User145 body) returns User145 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client145 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User145 body) returns User145 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call145(Client145 c) returns int {
    string a = c->/users/[10];
    User145 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run145() returns int => call145(new);


type User146 record {|
    int id;
    string name;
|};

service /api146 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User146 body) returns User146 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client146 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User146 body) returns User146 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call146(Client146 c) returns int {
    string a = c->/users/[10];
    User146 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run146() returns int => call146(new);


type User147 record {|
    int id;
    string name;
|};

service /api147 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User147 body) returns User147 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client147 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User147 body) returns User147 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call147(Client147 c) returns int {
    string a = c->/users/[10];
    User147 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run147() returns int => call147(new);


type User148 record {|
    int id;
    string name;
|};

service /api148 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User148 body) returns User148 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client148 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User148 body) returns User148 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call148(Client148 c) returns int {
    string a = c->/users/[10];
    User148 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run148() returns int => call148(new);


type User149 record {|
    int id;
    string name;
|};

service /api149 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User149 body) returns User149 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client149 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User149 body) returns User149 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call149(Client149 c) returns int {
    string a = c->/users/[10];
    User149 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run149() returns int => call149(new);


type User150 record {|
    int id;
    string name;
|};

service /api150 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User150 body) returns User150 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client150 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User150 body) returns User150 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call150(Client150 c) returns int {
    string a = c->/users/[10];
    User150 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run150() returns int => call150(new);


type User151 record {|
    int id;
    string name;
|};

service /api151 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User151 body) returns User151 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client151 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User151 body) returns User151 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call151(Client151 c) returns int {
    string a = c->/users/[10];
    User151 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run151() returns int => call151(new);


type User152 record {|
    int id;
    string name;
|};

service /api152 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User152 body) returns User152 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client152 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User152 body) returns User152 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call152(Client152 c) returns int {
    string a = c->/users/[10];
    User152 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run152() returns int => call152(new);


type User153 record {|
    int id;
    string name;
|};

service /api153 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User153 body) returns User153 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client153 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User153 body) returns User153 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call153(Client153 c) returns int {
    string a = c->/users/[10];
    User153 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run153() returns int => call153(new);


type User154 record {|
    int id;
    string name;
|};

service /api154 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User154 body) returns User154 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client154 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User154 body) returns User154 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call154(Client154 c) returns int {
    string a = c->/users/[10];
    User154 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run154() returns int => call154(new);


type User155 record {|
    int id;
    string name;
|};

service /api155 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User155 body) returns User155 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client155 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User155 body) returns User155 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call155(Client155 c) returns int {
    string a = c->/users/[10];
    User155 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run155() returns int => call155(new);


type User156 record {|
    int id;
    string name;
|};

service /api156 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User156 body) returns User156 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client156 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User156 body) returns User156 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call156(Client156 c) returns int {
    string a = c->/users/[10];
    User156 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run156() returns int => call156(new);


type User157 record {|
    int id;
    string name;
|};

service /api157 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User157 body) returns User157 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client157 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User157 body) returns User157 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call157(Client157 c) returns int {
    string a = c->/users/[10];
    User157 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run157() returns int => call157(new);


type User158 record {|
    int id;
    string name;
|};

service /api158 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User158 body) returns User158 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client158 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User158 body) returns User158 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call158(Client158 c) returns int {
    string a = c->/users/[10];
    User158 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run158() returns int => call158(new);


type User159 record {|
    int id;
    string name;
|};

service /api159 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User159 body) returns User159 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client159 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User159 body) returns User159 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call159(Client159 c) returns int {
    string a = c->/users/[10];
    User159 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run159() returns int => call159(new);


type User160 record {|
    int id;
    string name;
|};

service /api160 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User160 body) returns User160 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client160 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User160 body) returns User160 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call160(Client160 c) returns int {
    string a = c->/users/[10];
    User160 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run160() returns int => call160(new);


type User161 record {|
    int id;
    string name;
|};

service /api161 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User161 body) returns User161 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client161 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User161 body) returns User161 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call161(Client161 c) returns int {
    string a = c->/users/[10];
    User161 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run161() returns int => call161(new);


type User162 record {|
    int id;
    string name;
|};

service /api162 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User162 body) returns User162 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client162 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User162 body) returns User162 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call162(Client162 c) returns int {
    string a = c->/users/[10];
    User162 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run162() returns int => call162(new);


type User163 record {|
    int id;
    string name;
|};

service /api163 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User163 body) returns User163 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client163 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User163 body) returns User163 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call163(Client163 c) returns int {
    string a = c->/users/[10];
    User163 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run163() returns int => call163(new);


type User164 record {|
    int id;
    string name;
|};

service /api164 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User164 body) returns User164 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client164 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User164 body) returns User164 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call164(Client164 c) returns int {
    string a = c->/users/[10];
    User164 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run164() returns int => call164(new);


type User165 record {|
    int id;
    string name;
|};

service /api165 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User165 body) returns User165 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client165 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User165 body) returns User165 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call165(Client165 c) returns int {
    string a = c->/users/[10];
    User165 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run165() returns int => call165(new);


type User166 record {|
    int id;
    string name;
|};

service /api166 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User166 body) returns User166 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client166 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User166 body) returns User166 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call166(Client166 c) returns int {
    string a = c->/users/[10];
    User166 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run166() returns int => call166(new);


type User167 record {|
    int id;
    string name;
|};

service /api167 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User167 body) returns User167 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client167 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User167 body) returns User167 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call167(Client167 c) returns int {
    string a = c->/users/[10];
    User167 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run167() returns int => call167(new);


type User168 record {|
    int id;
    string name;
|};

service /api168 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User168 body) returns User168 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client168 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User168 body) returns User168 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call168(Client168 c) returns int {
    string a = c->/users/[10];
    User168 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run168() returns int => call168(new);


type User169 record {|
    int id;
    string name;
|};

service /api169 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User169 body) returns User169 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client169 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User169 body) returns User169 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call169(Client169 c) returns int {
    string a = c->/users/[10];
    User169 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run169() returns int => call169(new);


type User170 record {|
    int id;
    string name;
|};

service /api170 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User170 body) returns User170 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client170 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User170 body) returns User170 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call170(Client170 c) returns int {
    string a = c->/users/[10];
    User170 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run170() returns int => call170(new);


type User171 record {|
    int id;
    string name;
|};

service /api171 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User171 body) returns User171 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client171 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User171 body) returns User171 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call171(Client171 c) returns int {
    string a = c->/users/[10];
    User171 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run171() returns int => call171(new);


type User172 record {|
    int id;
    string name;
|};

service /api172 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User172 body) returns User172 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client172 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User172 body) returns User172 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call172(Client172 c) returns int {
    string a = c->/users/[10];
    User172 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run172() returns int => call172(new);


type User173 record {|
    int id;
    string name;
|};

service /api173 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User173 body) returns User173 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client173 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User173 body) returns User173 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call173(Client173 c) returns int {
    string a = c->/users/[10];
    User173 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run173() returns int => call173(new);


type User174 record {|
    int id;
    string name;
|};

service /api174 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User174 body) returns User174 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client174 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User174 body) returns User174 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call174(Client174 c) returns int {
    string a = c->/users/[10];
    User174 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run174() returns int => call174(new);


type User175 record {|
    int id;
    string name;
|};

service /api175 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User175 body) returns User175 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client175 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User175 body) returns User175 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call175(Client175 c) returns int {
    string a = c->/users/[10];
    User175 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run175() returns int => call175(new);


type User176 record {|
    int id;
    string name;
|};

service /api176 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User176 body) returns User176 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client176 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User176 body) returns User176 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call176(Client176 c) returns int {
    string a = c->/users/[10];
    User176 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run176() returns int => call176(new);


type User177 record {|
    int id;
    string name;
|};

service /api177 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User177 body) returns User177 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client177 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User177 body) returns User177 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call177(Client177 c) returns int {
    string a = c->/users/[10];
    User177 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run177() returns int => call177(new);


type User178 record {|
    int id;
    string name;
|};

service /api178 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User178 body) returns User178 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client178 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User178 body) returns User178 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call178(Client178 c) returns int {
    string a = c->/users/[10];
    User178 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run178() returns int => call178(new);


type User179 record {|
    int id;
    string name;
|};

service /api179 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User179 body) returns User179 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client179 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User179 body) returns User179 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call179(Client179 c) returns int {
    string a = c->/users/[10];
    User179 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run179() returns int => call179(new);


type User180 record {|
    int id;
    string name;
|};

service /api180 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User180 body) returns User180 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client180 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User180 body) returns User180 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call180(Client180 c) returns int {
    string a = c->/users/[10];
    User180 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run180() returns int => call180(new);


type User181 record {|
    int id;
    string name;
|};

service /api181 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User181 body) returns User181 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client181 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User181 body) returns User181 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call181(Client181 c) returns int {
    string a = c->/users/[10];
    User181 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run181() returns int => call181(new);


type User182 record {|
    int id;
    string name;
|};

service /api182 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User182 body) returns User182 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client182 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User182 body) returns User182 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call182(Client182 c) returns int {
    string a = c->/users/[10];
    User182 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run182() returns int => call182(new);


type User183 record {|
    int id;
    string name;
|};

service /api183 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User183 body) returns User183 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client183 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User183 body) returns User183 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call183(Client183 c) returns int {
    string a = c->/users/[10];
    User183 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run183() returns int => call183(new);


type User184 record {|
    int id;
    string name;
|};

service /api184 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User184 body) returns User184 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client184 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User184 body) returns User184 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call184(Client184 c) returns int {
    string a = c->/users/[10];
    User184 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run184() returns int => call184(new);


type User185 record {|
    int id;
    string name;
|};

service /api185 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User185 body) returns User185 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client185 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User185 body) returns User185 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call185(Client185 c) returns int {
    string a = c->/users/[10];
    User185 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run185() returns int => call185(new);


type User186 record {|
    int id;
    string name;
|};

service /api186 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User186 body) returns User186 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client186 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User186 body) returns User186 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call186(Client186 c) returns int {
    string a = c->/users/[10];
    User186 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run186() returns int => call186(new);


type User187 record {|
    int id;
    string name;
|};

service /api187 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User187 body) returns User187 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client187 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User187 body) returns User187 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call187(Client187 c) returns int {
    string a = c->/users/[10];
    User187 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run187() returns int => call187(new);


type User188 record {|
    int id;
    string name;
|};

service /api188 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User188 body) returns User188 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client188 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User188 body) returns User188 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call188(Client188 c) returns int {
    string a = c->/users/[10];
    User188 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run188() returns int => call188(new);


type User189 record {|
    int id;
    string name;
|};

service /api189 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User189 body) returns User189 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client189 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User189 body) returns User189 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call189(Client189 c) returns int {
    string a = c->/users/[10];
    User189 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run189() returns int => call189(new);


type User190 record {|
    int id;
    string name;
|};

service /api190 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User190 body) returns User190 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client190 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User190 body) returns User190 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call190(Client190 c) returns int {
    string a = c->/users/[10];
    User190 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run190() returns int => call190(new);


type User191 record {|
    int id;
    string name;
|};

service /api191 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User191 body) returns User191 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client191 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User191 body) returns User191 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call191(Client191 c) returns int {
    string a = c->/users/[10];
    User191 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run191() returns int => call191(new);


type User192 record {|
    int id;
    string name;
|};

service /api192 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User192 body) returns User192 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client192 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User192 body) returns User192 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call192(Client192 c) returns int {
    string a = c->/users/[10];
    User192 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run192() returns int => call192(new);


type User193 record {|
    int id;
    string name;
|};

service /api193 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User193 body) returns User193 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client193 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User193 body) returns User193 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call193(Client193 c) returns int {
    string a = c->/users/[10];
    User193 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run193() returns int => call193(new);


type User194 record {|
    int id;
    string name;
|};

service /api194 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User194 body) returns User194 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client194 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User194 body) returns User194 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call194(Client194 c) returns int {
    string a = c->/users/[10];
    User194 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run194() returns int => call194(new);


type User195 record {|
    int id;
    string name;
|};

service /api195 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User195 body) returns User195 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client195 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User195 body) returns User195 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call195(Client195 c) returns int {
    string a = c->/users/[10];
    User195 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run195() returns int => call195(new);


type User196 record {|
    int id;
    string name;
|};

service /api196 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User196 body) returns User196 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client196 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User196 body) returns User196 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call196(Client196 c) returns int {
    string a = c->/users/[10];
    User196 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run196() returns int => call196(new);


type User197 record {|
    int id;
    string name;
|};

service /api197 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User197 body) returns User197 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client197 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User197 body) returns User197 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call197(Client197 c) returns int {
    string a = c->/users/[10];
    User197 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run197() returns int => call197(new);


type User198 record {|
    int id;
    string name;
|};

service /api198 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User198 body) returns User198 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client198 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User198 body) returns User198 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call198(Client198 c) returns int {
    string a = c->/users/[10];
    User198 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run198() returns int => call198(new);


type User199 record {|
    int id;
    string name;
|};

service /api199 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User199 body) returns User199 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client199 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User199 body) returns User199 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call199(Client199 c) returns int {
    string a = c->/users/[10];
    User199 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run199() returns int => call199(new);


type User200 record {|
    int id;
    string name;
|};

service /api200 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User200 body) returns User200 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client200 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User200 body) returns User200 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call200(Client200 c) returns int {
    string a = c->/users/[10];
    User200 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run200() returns int => call200(new);


type User201 record {|
    int id;
    string name;
|};

service /api201 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User201 body) returns User201 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client201 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User201 body) returns User201 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call201(Client201 c) returns int {
    string a = c->/users/[10];
    User201 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run201() returns int => call201(new);


type User202 record {|
    int id;
    string name;
|};

service /api202 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User202 body) returns User202 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client202 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User202 body) returns User202 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call202(Client202 c) returns int {
    string a = c->/users/[10];
    User202 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run202() returns int => call202(new);


type User203 record {|
    int id;
    string name;
|};

service /api203 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User203 body) returns User203 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client203 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User203 body) returns User203 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call203(Client203 c) returns int {
    string a = c->/users/[10];
    User203 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run203() returns int => call203(new);


type User204 record {|
    int id;
    string name;
|};

service /api204 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User204 body) returns User204 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client204 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User204 body) returns User204 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call204(Client204 c) returns int {
    string a = c->/users/[10];
    User204 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run204() returns int => call204(new);


type User205 record {|
    int id;
    string name;
|};

service /api205 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User205 body) returns User205 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client205 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User205 body) returns User205 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call205(Client205 c) returns int {
    string a = c->/users/[10];
    User205 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run205() returns int => call205(new);


type User206 record {|
    int id;
    string name;
|};

service /api206 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User206 body) returns User206 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client206 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User206 body) returns User206 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call206(Client206 c) returns int {
    string a = c->/users/[10];
    User206 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run206() returns int => call206(new);


type User207 record {|
    int id;
    string name;
|};

service /api207 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User207 body) returns User207 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client207 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User207 body) returns User207 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call207(Client207 c) returns int {
    string a = c->/users/[10];
    User207 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run207() returns int => call207(new);


type User208 record {|
    int id;
    string name;
|};

service /api208 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User208 body) returns User208 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client208 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User208 body) returns User208 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call208(Client208 c) returns int {
    string a = c->/users/[10];
    User208 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run208() returns int => call208(new);


type User209 record {|
    int id;
    string name;
|};

service /api209 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User209 body) returns User209 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client209 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User209 body) returns User209 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call209(Client209 c) returns int {
    string a = c->/users/[10];
    User209 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run209() returns int => call209(new);


type User210 record {|
    int id;
    string name;
|};

service /api210 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User210 body) returns User210 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client210 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User210 body) returns User210 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call210(Client210 c) returns int {
    string a = c->/users/[10];
    User210 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run210() returns int => call210(new);


type User211 record {|
    int id;
    string name;
|};

service /api211 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User211 body) returns User211 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client211 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User211 body) returns User211 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call211(Client211 c) returns int {
    string a = c->/users/[10];
    User211 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run211() returns int => call211(new);


type User212 record {|
    int id;
    string name;
|};

service /api212 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User212 body) returns User212 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client212 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User212 body) returns User212 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call212(Client212 c) returns int {
    string a = c->/users/[10];
    User212 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run212() returns int => call212(new);


type User213 record {|
    int id;
    string name;
|};

service /api213 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User213 body) returns User213 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client213 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User213 body) returns User213 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call213(Client213 c) returns int {
    string a = c->/users/[10];
    User213 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run213() returns int => call213(new);


type User214 record {|
    int id;
    string name;
|};

service /api214 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User214 body) returns User214 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client214 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User214 body) returns User214 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call214(Client214 c) returns int {
    string a = c->/users/[10];
    User214 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run214() returns int => call214(new);


type User215 record {|
    int id;
    string name;
|};

service /api215 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User215 body) returns User215 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client215 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User215 body) returns User215 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call215(Client215 c) returns int {
    string a = c->/users/[10];
    User215 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run215() returns int => call215(new);


type User216 record {|
    int id;
    string name;
|};

service /api216 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User216 body) returns User216 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client216 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User216 body) returns User216 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call216(Client216 c) returns int {
    string a = c->/users/[10];
    User216 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run216() returns int => call216(new);


type User217 record {|
    int id;
    string name;
|};

service /api217 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User217 body) returns User217 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client217 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User217 body) returns User217 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call217(Client217 c) returns int {
    string a = c->/users/[10];
    User217 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run217() returns int => call217(new);


type User218 record {|
    int id;
    string name;
|};

service /api218 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User218 body) returns User218 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client218 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User218 body) returns User218 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call218(Client218 c) returns int {
    string a = c->/users/[10];
    User218 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run218() returns int => call218(new);


type User219 record {|
    int id;
    string name;
|};

service /api219 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User219 body) returns User219 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client219 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User219 body) returns User219 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call219(Client219 c) returns int {
    string a = c->/users/[10];
    User219 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run219() returns int => call219(new);


type User220 record {|
    int id;
    string name;
|};

service /api220 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User220 body) returns User220 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client220 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User220 body) returns User220 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call220(Client220 c) returns int {
    string a = c->/users/[10];
    User220 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run220() returns int => call220(new);


type User221 record {|
    int id;
    string name;
|};

service /api221 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User221 body) returns User221 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client221 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User221 body) returns User221 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call221(Client221 c) returns int {
    string a = c->/users/[10];
    User221 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run221() returns int => call221(new);


type User222 record {|
    int id;
    string name;
|};

service /api222 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User222 body) returns User222 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client222 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User222 body) returns User222 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call222(Client222 c) returns int {
    string a = c->/users/[10];
    User222 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run222() returns int => call222(new);


type User223 record {|
    int id;
    string name;
|};

service /api223 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User223 body) returns User223 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client223 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User223 body) returns User223 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call223(Client223 c) returns int {
    string a = c->/users/[10];
    User223 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run223() returns int => call223(new);


type User224 record {|
    int id;
    string name;
|};

service /api224 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User224 body) returns User224 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client224 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User224 body) returns User224 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call224(Client224 c) returns int {
    string a = c->/users/[10];
    User224 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run224() returns int => call224(new);


type User225 record {|
    int id;
    string name;
|};

service /api225 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User225 body) returns User225 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client225 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User225 body) returns User225 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call225(Client225 c) returns int {
    string a = c->/users/[10];
    User225 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run225() returns int => call225(new);


type User226 record {|
    int id;
    string name;
|};

service /api226 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User226 body) returns User226 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client226 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User226 body) returns User226 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call226(Client226 c) returns int {
    string a = c->/users/[10];
    User226 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run226() returns int => call226(new);


type User227 record {|
    int id;
    string name;
|};

service /api227 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User227 body) returns User227 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client227 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User227 body) returns User227 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call227(Client227 c) returns int {
    string a = c->/users/[10];
    User227 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run227() returns int => call227(new);


type User228 record {|
    int id;
    string name;
|};

service /api228 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User228 body) returns User228 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client228 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User228 body) returns User228 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call228(Client228 c) returns int {
    string a = c->/users/[10];
    User228 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run228() returns int => call228(new);


type User229 record {|
    int id;
    string name;
|};

service /api229 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User229 body) returns User229 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client229 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User229 body) returns User229 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call229(Client229 c) returns int {
    string a = c->/users/[10];
    User229 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run229() returns int => call229(new);


type User230 record {|
    int id;
    string name;
|};

service /api230 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User230 body) returns User230 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client230 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User230 body) returns User230 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call230(Client230 c) returns int {
    string a = c->/users/[10];
    User230 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run230() returns int => call230(new);


type User231 record {|
    int id;
    string name;
|};

service /api231 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User231 body) returns User231 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client231 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User231 body) returns User231 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call231(Client231 c) returns int {
    string a = c->/users/[10];
    User231 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run231() returns int => call231(new);


type User232 record {|
    int id;
    string name;
|};

service /api232 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User232 body) returns User232 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client232 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User232 body) returns User232 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call232(Client232 c) returns int {
    string a = c->/users/[10];
    User232 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run232() returns int => call232(new);


type User233 record {|
    int id;
    string name;
|};

service /api233 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User233 body) returns User233 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client233 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User233 body) returns User233 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call233(Client233 c) returns int {
    string a = c->/users/[10];
    User233 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run233() returns int => call233(new);


type User234 record {|
    int id;
    string name;
|};

service /api234 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User234 body) returns User234 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client234 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User234 body) returns User234 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call234(Client234 c) returns int {
    string a = c->/users/[10];
    User234 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run234() returns int => call234(new);


type User235 record {|
    int id;
    string name;
|};

service /api235 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User235 body) returns User235 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client235 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User235 body) returns User235 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call235(Client235 c) returns int {
    string a = c->/users/[10];
    User235 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run235() returns int => call235(new);


type User236 record {|
    int id;
    string name;
|};

service /api236 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User236 body) returns User236 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client236 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User236 body) returns User236 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call236(Client236 c) returns int {
    string a = c->/users/[10];
    User236 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run236() returns int => call236(new);


type User237 record {|
    int id;
    string name;
|};

service /api237 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User237 body) returns User237 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client237 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User237 body) returns User237 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call237(Client237 c) returns int {
    string a = c->/users/[10];
    User237 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run237() returns int => call237(new);


type User238 record {|
    int id;
    string name;
|};

service /api238 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User238 body) returns User238 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client238 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User238 body) returns User238 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call238(Client238 c) returns int {
    string a = c->/users/[10];
    User238 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run238() returns int => call238(new);


type User239 record {|
    int id;
    string name;
|};

service /api239 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User239 body) returns User239 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client239 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User239 body) returns User239 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call239(Client239 c) returns int {
    string a = c->/users/[10];
    User239 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run239() returns int => call239(new);


type User240 record {|
    int id;
    string name;
|};

service /api240 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User240 body) returns User240 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client240 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User240 body) returns User240 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call240(Client240 c) returns int {
    string a = c->/users/[10];
    User240 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run240() returns int => call240(new);


type User241 record {|
    int id;
    string name;
|};

service /api241 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User241 body) returns User241 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client241 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User241 body) returns User241 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call241(Client241 c) returns int {
    string a = c->/users/[10];
    User241 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run241() returns int => call241(new);


type User242 record {|
    int id;
    string name;
|};

service /api242 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User242 body) returns User242 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client242 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User242 body) returns User242 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call242(Client242 c) returns int {
    string a = c->/users/[10];
    User242 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run242() returns int => call242(new);


type User243 record {|
    int id;
    string name;
|};

service /api243 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User243 body) returns User243 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client243 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User243 body) returns User243 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call243(Client243 c) returns int {
    string a = c->/users/[10];
    User243 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run243() returns int => call243(new);


type User244 record {|
    int id;
    string name;
|};

service /api244 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User244 body) returns User244 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client244 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User244 body) returns User244 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call244(Client244 c) returns int {
    string a = c->/users/[10];
    User244 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run244() returns int => call244(new);


type User245 record {|
    int id;
    string name;
|};

service /api245 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User245 body) returns User245 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client245 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User245 body) returns User245 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call245(Client245 c) returns int {
    string a = c->/users/[10];
    User245 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run245() returns int => call245(new);


type User246 record {|
    int id;
    string name;
|};

service /api246 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User246 body) returns User246 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client246 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User246 body) returns User246 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call246(Client246 c) returns int {
    string a = c->/users/[10];
    User246 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run246() returns int => call246(new);


type User247 record {|
    int id;
    string name;
|};

service /api247 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User247 body) returns User247 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client247 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User247 body) returns User247 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call247(Client247 c) returns int {
    string a = c->/users/[10];
    User247 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run247() returns int => call247(new);


type User248 record {|
    int id;
    string name;
|};

service /api248 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User248 body) returns User248 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client248 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User248 body) returns User248 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call248(Client248 c) returns int {
    string a = c->/users/[10];
    User248 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run248() returns int => call248(new);


type User249 record {|
    int id;
    string name;
|};

service /api249 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User249 body) returns User249 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client249 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User249 body) returns User249 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call249(Client249 c) returns int {
    string a = c->/users/[10];
    User249 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run249() returns int => call249(new);


type User250 record {|
    int id;
    string name;
|};

service /api250 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User250 body) returns User250 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client250 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User250 body) returns User250 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call250(Client250 c) returns int {
    string a = c->/users/[10];
    User250 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run250() returns int => call250(new);


type User251 record {|
    int id;
    string name;
|};

service /api251 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User251 body) returns User251 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client251 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User251 body) returns User251 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call251(Client251 c) returns int {
    string a = c->/users/[10];
    User251 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run251() returns int => call251(new);


type User252 record {|
    int id;
    string name;
|};

service /api252 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User252 body) returns User252 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client252 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User252 body) returns User252 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call252(Client252 c) returns int {
    string a = c->/users/[10];
    User252 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run252() returns int => call252(new);


type User253 record {|
    int id;
    string name;
|};

service /api253 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User253 body) returns User253 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client253 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User253 body) returns User253 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call253(Client253 c) returns int {
    string a = c->/users/[10];
    User253 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run253() returns int => call253(new);


type User254 record {|
    int id;
    string name;
|};

service /api254 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User254 body) returns User254 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client254 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User254 body) returns User254 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call254(Client254 c) returns int {
    string a = c->/users/[10];
    User254 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run254() returns int => call254(new);


type User255 record {|
    int id;
    string name;
|};

service /api255 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User255 body) returns User255 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client255 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User255 body) returns User255 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call255(Client255 c) returns int {
    string a = c->/users/[10];
    User255 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run255() returns int => call255(new);


type User256 record {|
    int id;
    string name;
|};

service /api256 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User256 body) returns User256 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client256 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User256 body) returns User256 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call256(Client256 c) returns int {
    string a = c->/users/[10];
    User256 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run256() returns int => call256(new);


type User257 record {|
    int id;
    string name;
|};

service /api257 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User257 body) returns User257 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client257 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User257 body) returns User257 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call257(Client257 c) returns int {
    string a = c->/users/[10];
    User257 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run257() returns int => call257(new);


type User258 record {|
    int id;
    string name;
|};

service /api258 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User258 body) returns User258 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client258 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User258 body) returns User258 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call258(Client258 c) returns int {
    string a = c->/users/[10];
    User258 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run258() returns int => call258(new);


type User259 record {|
    int id;
    string name;
|};

service /api259 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User259 body) returns User259 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client259 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User259 body) returns User259 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call259(Client259 c) returns int {
    string a = c->/users/[10];
    User259 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run259() returns int => call259(new);


type User260 record {|
    int id;
    string name;
|};

service /api260 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User260 body) returns User260 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client260 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User260 body) returns User260 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call260(Client260 c) returns int {
    string a = c->/users/[10];
    User260 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run260() returns int => call260(new);


type User261 record {|
    int id;
    string name;
|};

service /api261 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User261 body) returns User261 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client261 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User261 body) returns User261 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call261(Client261 c) returns int {
    string a = c->/users/[10];
    User261 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run261() returns int => call261(new);


type User262 record {|
    int id;
    string name;
|};

service /api262 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User262 body) returns User262 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client262 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User262 body) returns User262 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call262(Client262 c) returns int {
    string a = c->/users/[10];
    User262 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run262() returns int => call262(new);


type User263 record {|
    int id;
    string name;
|};

service /api263 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User263 body) returns User263 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client263 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User263 body) returns User263 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call263(Client263 c) returns int {
    string a = c->/users/[10];
    User263 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run263() returns int => call263(new);


type User264 record {|
    int id;
    string name;
|};

service /api264 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User264 body) returns User264 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client264 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User264 body) returns User264 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call264(Client264 c) returns int {
    string a = c->/users/[10];
    User264 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run264() returns int => call264(new);


type User265 record {|
    int id;
    string name;
|};

service /api265 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User265 body) returns User265 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client265 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User265 body) returns User265 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call265(Client265 c) returns int {
    string a = c->/users/[10];
    User265 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run265() returns int => call265(new);


type User266 record {|
    int id;
    string name;
|};

service /api266 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User266 body) returns User266 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client266 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User266 body) returns User266 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call266(Client266 c) returns int {
    string a = c->/users/[10];
    User266 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run266() returns int => call266(new);


type User267 record {|
    int id;
    string name;
|};

service /api267 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User267 body) returns User267 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client267 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User267 body) returns User267 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call267(Client267 c) returns int {
    string a = c->/users/[10];
    User267 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run267() returns int => call267(new);


type User268 record {|
    int id;
    string name;
|};

service /api268 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User268 body) returns User268 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client268 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User268 body) returns User268 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call268(Client268 c) returns int {
    string a = c->/users/[10];
    User268 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run268() returns int => call268(new);


type User269 record {|
    int id;
    string name;
|};

service /api269 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User269 body) returns User269 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client269 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User269 body) returns User269 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call269(Client269 c) returns int {
    string a = c->/users/[10];
    User269 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run269() returns int => call269(new);


type User270 record {|
    int id;
    string name;
|};

service /api270 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User270 body) returns User270 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client270 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User270 body) returns User270 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call270(Client270 c) returns int {
    string a = c->/users/[10];
    User270 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run270() returns int => call270(new);


type User271 record {|
    int id;
    string name;
|};

service /api271 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User271 body) returns User271 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client271 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User271 body) returns User271 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call271(Client271 c) returns int {
    string a = c->/users/[10];
    User271 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run271() returns int => call271(new);


type User272 record {|
    int id;
    string name;
|};

service /api272 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User272 body) returns User272 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client272 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User272 body) returns User272 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call272(Client272 c) returns int {
    string a = c->/users/[10];
    User272 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run272() returns int => call272(new);


type User273 record {|
    int id;
    string name;
|};

service /api273 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User273 body) returns User273 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client273 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User273 body) returns User273 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call273(Client273 c) returns int {
    string a = c->/users/[10];
    User273 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run273() returns int => call273(new);


type User274 record {|
    int id;
    string name;
|};

service /api274 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User274 body) returns User274 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client274 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User274 body) returns User274 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call274(Client274 c) returns int {
    string a = c->/users/[10];
    User274 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run274() returns int => call274(new);


type User275 record {|
    int id;
    string name;
|};

service /api275 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User275 body) returns User275 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client275 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User275 body) returns User275 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call275(Client275 c) returns int {
    string a = c->/users/[10];
    User275 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run275() returns int => call275(new);


type User276 record {|
    int id;
    string name;
|};

service /api276 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User276 body) returns User276 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client276 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User276 body) returns User276 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call276(Client276 c) returns int {
    string a = c->/users/[10];
    User276 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run276() returns int => call276(new);


type User277 record {|
    int id;
    string name;
|};

service /api277 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User277 body) returns User277 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client277 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User277 body) returns User277 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call277(Client277 c) returns int {
    string a = c->/users/[10];
    User277 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run277() returns int => call277(new);


type User278 record {|
    int id;
    string name;
|};

service /api278 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User278 body) returns User278 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client278 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User278 body) returns User278 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call278(Client278 c) returns int {
    string a = c->/users/[10];
    User278 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run278() returns int => call278(new);


type User279 record {|
    int id;
    string name;
|};

service /api279 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User279 body) returns User279 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client279 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User279 body) returns User279 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call279(Client279 c) returns int {
    string a = c->/users/[10];
    User279 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run279() returns int => call279(new);


type User280 record {|
    int id;
    string name;
|};

service /api280 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User280 body) returns User280 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client280 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User280 body) returns User280 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call280(Client280 c) returns int {
    string a = c->/users/[10];
    User280 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run280() returns int => call280(new);


type User281 record {|
    int id;
    string name;
|};

service /api281 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User281 body) returns User281 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client281 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User281 body) returns User281 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call281(Client281 c) returns int {
    string a = c->/users/[10];
    User281 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run281() returns int => call281(new);


type User282 record {|
    int id;
    string name;
|};

service /api282 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User282 body) returns User282 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client282 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User282 body) returns User282 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call282(Client282 c) returns int {
    string a = c->/users/[10];
    User282 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run282() returns int => call282(new);


type User283 record {|
    int id;
    string name;
|};

service /api283 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User283 body) returns User283 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client283 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User283 body) returns User283 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call283(Client283 c) returns int {
    string a = c->/users/[10];
    User283 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run283() returns int => call283(new);


type User284 record {|
    int id;
    string name;
|};

service /api284 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User284 body) returns User284 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client284 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User284 body) returns User284 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call284(Client284 c) returns int {
    string a = c->/users/[10];
    User284 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run284() returns int => call284(new);


type User285 record {|
    int id;
    string name;
|};

service /api285 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User285 body) returns User285 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client285 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User285 body) returns User285 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call285(Client285 c) returns int {
    string a = c->/users/[10];
    User285 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run285() returns int => call285(new);


type User286 record {|
    int id;
    string name;
|};

service /api286 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User286 body) returns User286 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client286 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User286 body) returns User286 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call286(Client286 c) returns int {
    string a = c->/users/[10];
    User286 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run286() returns int => call286(new);


type User287 record {|
    int id;
    string name;
|};

service /api287 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User287 body) returns User287 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client287 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User287 body) returns User287 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call287(Client287 c) returns int {
    string a = c->/users/[10];
    User287 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run287() returns int => call287(new);


type User288 record {|
    int id;
    string name;
|};

service /api288 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User288 body) returns User288 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client288 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User288 body) returns User288 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call288(Client288 c) returns int {
    string a = c->/users/[10];
    User288 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run288() returns int => call288(new);


type User289 record {|
    int id;
    string name;
|};

service /api289 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User289 body) returns User289 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client289 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User289 body) returns User289 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call289(Client289 c) returns int {
    string a = c->/users/[10];
    User289 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run289() returns int => call289(new);


type User290 record {|
    int id;
    string name;
|};

service /api290 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User290 body) returns User290 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client290 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User290 body) returns User290 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call290(Client290 c) returns int {
    string a = c->/users/[10];
    User290 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run290() returns int => call290(new);


type User291 record {|
    int id;
    string name;
|};

service /api291 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User291 body) returns User291 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client291 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User291 body) returns User291 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call291(Client291 c) returns int {
    string a = c->/users/[10];
    User291 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run291() returns int => call291(new);


type User292 record {|
    int id;
    string name;
|};

service /api292 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User292 body) returns User292 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client292 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User292 body) returns User292 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call292(Client292 c) returns int {
    string a = c->/users/[10];
    User292 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run292() returns int => call292(new);


type User293 record {|
    int id;
    string name;
|};

service /api293 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User293 body) returns User293 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client293 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User293 body) returns User293 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call293(Client293 c) returns int {
    string a = c->/users/[10];
    User293 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run293() returns int => call293(new);


type User294 record {|
    int id;
    string name;
|};

service /api294 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User294 body) returns User294 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client294 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User294 body) returns User294 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call294(Client294 c) returns int {
    string a = c->/users/[10];
    User294 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run294() returns int => call294(new);


type User295 record {|
    int id;
    string name;
|};

service /api295 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User295 body) returns User295 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client295 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User295 body) returns User295 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call295(Client295 c) returns int {
    string a = c->/users/[10];
    User295 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run295() returns int => call295(new);


type User296 record {|
    int id;
    string name;
|};

service /api296 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User296 body) returns User296 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client296 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User296 body) returns User296 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call296(Client296 c) returns int {
    string a = c->/users/[10];
    User296 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run296() returns int => call296(new);


type User297 record {|
    int id;
    string name;
|};

service /api297 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User297 body) returns User297 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client297 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User297 body) returns User297 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call297(Client297 c) returns int {
    string a = c->/users/[10];
    User297 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run297() returns int => call297(new);


type User298 record {|
    int id;
    string name;
|};

service /api298 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User298 body) returns User298 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client298 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User298 body) returns User298 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call298(Client298 c) returns int {
    string a = c->/users/[10];
    User298 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run298() returns int => call298(new);


type User299 record {|
    int id;
    string name;
|};

service /api299 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User299 body) returns User299 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client299 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User299 body) returns User299 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call299(Client299 c) returns int {
    string a = c->/users/[10];
    User299 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run299() returns int => call299(new);


type User300 record {|
    int id;
    string name;
|};

service /api300 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User300 body) returns User300 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client300 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User300 body) returns User300 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call300(Client300 c) returns int {
    string a = c->/users/[10];
    User300 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run300() returns int => call300(new);


type User301 record {|
    int id;
    string name;
|};

service /api301 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User301 body) returns User301 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client301 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User301 body) returns User301 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call301(Client301 c) returns int {
    string a = c->/users/[10];
    User301 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run301() returns int => call301(new);


type User302 record {|
    int id;
    string name;
|};

service /api302 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User302 body) returns User302 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client302 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User302 body) returns User302 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call302(Client302 c) returns int {
    string a = c->/users/[10];
    User302 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run302() returns int => call302(new);


type User303 record {|
    int id;
    string name;
|};

service /api303 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User303 body) returns User303 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client303 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User303 body) returns User303 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call303(Client303 c) returns int {
    string a = c->/users/[10];
    User303 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run303() returns int => call303(new);


type User304 record {|
    int id;
    string name;
|};

service /api304 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User304 body) returns User304 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client304 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User304 body) returns User304 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call304(Client304 c) returns int {
    string a = c->/users/[10];
    User304 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run304() returns int => call304(new);


type User305 record {|
    int id;
    string name;
|};

service /api305 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User305 body) returns User305 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client305 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User305 body) returns User305 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call305(Client305 c) returns int {
    string a = c->/users/[10];
    User305 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run305() returns int => call305(new);


type User306 record {|
    int id;
    string name;
|};

service /api306 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User306 body) returns User306 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client306 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User306 body) returns User306 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call306(Client306 c) returns int {
    string a = c->/users/[10];
    User306 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run306() returns int => call306(new);


type User307 record {|
    int id;
    string name;
|};

service /api307 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User307 body) returns User307 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client307 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User307 body) returns User307 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call307(Client307 c) returns int {
    string a = c->/users/[10];
    User307 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run307() returns int => call307(new);


type User308 record {|
    int id;
    string name;
|};

service /api308 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User308 body) returns User308 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client308 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User308 body) returns User308 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call308(Client308 c) returns int {
    string a = c->/users/[10];
    User308 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run308() returns int => call308(new);


type User309 record {|
    int id;
    string name;
|};

service /api309 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User309 body) returns User309 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client309 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User309 body) returns User309 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call309(Client309 c) returns int {
    string a = c->/users/[10];
    User309 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run309() returns int => call309(new);


type User310 record {|
    int id;
    string name;
|};

service /api310 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User310 body) returns User310 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client310 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User310 body) returns User310 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call310(Client310 c) returns int {
    string a = c->/users/[10];
    User310 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run310() returns int => call310(new);


type User311 record {|
    int id;
    string name;
|};

service /api311 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User311 body) returns User311 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client311 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User311 body) returns User311 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call311(Client311 c) returns int {
    string a = c->/users/[10];
    User311 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run311() returns int => call311(new);


type User312 record {|
    int id;
    string name;
|};

service /api312 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User312 body) returns User312 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client312 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User312 body) returns User312 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call312(Client312 c) returns int {
    string a = c->/users/[10];
    User312 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run312() returns int => call312(new);


type User313 record {|
    int id;
    string name;
|};

service /api313 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User313 body) returns User313 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client313 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User313 body) returns User313 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call313(Client313 c) returns int {
    string a = c->/users/[10];
    User313 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run313() returns int => call313(new);


type User314 record {|
    int id;
    string name;
|};

service /api314 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User314 body) returns User314 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client314 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User314 body) returns User314 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call314(Client314 c) returns int {
    string a = c->/users/[10];
    User314 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run314() returns int => call314(new);


type User315 record {|
    int id;
    string name;
|};

service /api315 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User315 body) returns User315 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client315 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User315 body) returns User315 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call315(Client315 c) returns int {
    string a = c->/users/[10];
    User315 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run315() returns int => call315(new);


type User316 record {|
    int id;
    string name;
|};

service /api316 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User316 body) returns User316 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client316 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User316 body) returns User316 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call316(Client316 c) returns int {
    string a = c->/users/[10];
    User316 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run316() returns int => call316(new);


type User317 record {|
    int id;
    string name;
|};

service /api317 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User317 body) returns User317 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client317 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User317 body) returns User317 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call317(Client317 c) returns int {
    string a = c->/users/[10];
    User317 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run317() returns int => call317(new);


type User318 record {|
    int id;
    string name;
|};

service /api318 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User318 body) returns User318 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client318 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User318 body) returns User318 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call318(Client318 c) returns int {
    string a = c->/users/[10];
    User318 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run318() returns int => call318(new);


type User319 record {|
    int id;
    string name;
|};

service /api319 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User319 body) returns User319 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client319 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User319 body) returns User319 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call319(Client319 c) returns int {
    string a = c->/users/[10];
    User319 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run319() returns int => call319(new);


type User320 record {|
    int id;
    string name;
|};

service /api320 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User320 body) returns User320 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client320 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User320 body) returns User320 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call320(Client320 c) returns int {
    string a = c->/users/[10];
    User320 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run320() returns int => call320(new);


type User321 record {|
    int id;
    string name;
|};

service /api321 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User321 body) returns User321 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client321 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User321 body) returns User321 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call321(Client321 c) returns int {
    string a = c->/users/[10];
    User321 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run321() returns int => call321(new);


type User322 record {|
    int id;
    string name;
|};

service /api322 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User322 body) returns User322 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client322 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User322 body) returns User322 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call322(Client322 c) returns int {
    string a = c->/users/[10];
    User322 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run322() returns int => call322(new);


type User323 record {|
    int id;
    string name;
|};

service /api323 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User323 body) returns User323 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client323 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User323 body) returns User323 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call323(Client323 c) returns int {
    string a = c->/users/[10];
    User323 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run323() returns int => call323(new);


type User324 record {|
    int id;
    string name;
|};

service /api324 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User324 body) returns User324 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client324 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User324 body) returns User324 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call324(Client324 c) returns int {
    string a = c->/users/[10];
    User324 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run324() returns int => call324(new);


type User325 record {|
    int id;
    string name;
|};

service /api325 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User325 body) returns User325 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client325 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User325 body) returns User325 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call325(Client325 c) returns int {
    string a = c->/users/[10];
    User325 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run325() returns int => call325(new);


type User326 record {|
    int id;
    string name;
|};

service /api326 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User326 body) returns User326 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client326 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User326 body) returns User326 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call326(Client326 c) returns int {
    string a = c->/users/[10];
    User326 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run326() returns int => call326(new);


type User327 record {|
    int id;
    string name;
|};

service /api327 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User327 body) returns User327 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client327 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User327 body) returns User327 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call327(Client327 c) returns int {
    string a = c->/users/[10];
    User327 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run327() returns int => call327(new);


type User328 record {|
    int id;
    string name;
|};

service /api328 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User328 body) returns User328 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client328 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User328 body) returns User328 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call328(Client328 c) returns int {
    string a = c->/users/[10];
    User328 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run328() returns int => call328(new);


type User329 record {|
    int id;
    string name;
|};

service /api329 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User329 body) returns User329 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client329 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User329 body) returns User329 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call329(Client329 c) returns int {
    string a = c->/users/[10];
    User329 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run329() returns int => call329(new);


type User330 record {|
    int id;
    string name;
|};

service /api330 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User330 body) returns User330 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client330 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User330 body) returns User330 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call330(Client330 c) returns int {
    string a = c->/users/[10];
    User330 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run330() returns int => call330(new);


type User331 record {|
    int id;
    string name;
|};

service /api331 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User331 body) returns User331 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client331 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User331 body) returns User331 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call331(Client331 c) returns int {
    string a = c->/users/[10];
    User331 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run331() returns int => call331(new);


type User332 record {|
    int id;
    string name;
|};

service /api332 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User332 body) returns User332 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client332 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User332 body) returns User332 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call332(Client332 c) returns int {
    string a = c->/users/[10];
    User332 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run332() returns int => call332(new);


type User333 record {|
    int id;
    string name;
|};

service /api333 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User333 body) returns User333 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client333 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User333 body) returns User333 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call333(Client333 c) returns int {
    string a = c->/users/[10];
    User333 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run333() returns int => call333(new);


type User334 record {|
    int id;
    string name;
|};

service /api334 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User334 body) returns User334 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client334 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User334 body) returns User334 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call334(Client334 c) returns int {
    string a = c->/users/[10];
    User334 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run334() returns int => call334(new);


type User335 record {|
    int id;
    string name;
|};

service /api335 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User335 body) returns User335 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client335 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User335 body) returns User335 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call335(Client335 c) returns int {
    string a = c->/users/[10];
    User335 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run335() returns int => call335(new);


type User336 record {|
    int id;
    string name;
|};

service /api336 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User336 body) returns User336 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client336 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User336 body) returns User336 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call336(Client336 c) returns int {
    string a = c->/users/[10];
    User336 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run336() returns int => call336(new);


type User337 record {|
    int id;
    string name;
|};

service /api337 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User337 body) returns User337 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client337 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User337 body) returns User337 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call337(Client337 c) returns int {
    string a = c->/users/[10];
    User337 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run337() returns int => call337(new);


type User338 record {|
    int id;
    string name;
|};

service /api338 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User338 body) returns User338 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client338 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User338 body) returns User338 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call338(Client338 c) returns int {
    string a = c->/users/[10];
    User338 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run338() returns int => call338(new);


type User339 record {|
    int id;
    string name;
|};

service /api339 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User339 body) returns User339 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client339 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User339 body) returns User339 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call339(Client339 c) returns int {
    string a = c->/users/[10];
    User339 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run339() returns int => call339(new);


type User340 record {|
    int id;
    string name;
|};

service /api340 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User340 body) returns User340 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client340 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User340 body) returns User340 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call340(Client340 c) returns int {
    string a = c->/users/[10];
    User340 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run340() returns int => call340(new);


type User341 record {|
    int id;
    string name;
|};

service /api341 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User341 body) returns User341 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client341 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User341 body) returns User341 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call341(Client341 c) returns int {
    string a = c->/users/[10];
    User341 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run341() returns int => call341(new);


type User342 record {|
    int id;
    string name;
|};

service /api342 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User342 body) returns User342 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client342 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User342 body) returns User342 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call342(Client342 c) returns int {
    string a = c->/users/[10];
    User342 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run342() returns int => call342(new);


type User343 record {|
    int id;
    string name;
|};

service /api343 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User343 body) returns User343 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client343 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User343 body) returns User343 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call343(Client343 c) returns int {
    string a = c->/users/[10];
    User343 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run343() returns int => call343(new);


type User344 record {|
    int id;
    string name;
|};

service /api344 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User344 body) returns User344 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client344 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User344 body) returns User344 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call344(Client344 c) returns int {
    string a = c->/users/[10];
    User344 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run344() returns int => call344(new);


type User345 record {|
    int id;
    string name;
|};

service /api345 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User345 body) returns User345 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client345 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User345 body) returns User345 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call345(Client345 c) returns int {
    string a = c->/users/[10];
    User345 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run345() returns int => call345(new);


type User346 record {|
    int id;
    string name;
|};

service /api346 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User346 body) returns User346 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client346 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User346 body) returns User346 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call346(Client346 c) returns int {
    string a = c->/users/[10];
    User346 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run346() returns int => call346(new);


type User347 record {|
    int id;
    string name;
|};

service /api347 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User347 body) returns User347 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client347 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User347 body) returns User347 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call347(Client347 c) returns int {
    string a = c->/users/[10];
    User347 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run347() returns int => call347(new);


type User348 record {|
    int id;
    string name;
|};

service /api348 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User348 body) returns User348 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client348 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User348 body) returns User348 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call348(Client348 c) returns int {
    string a = c->/users/[10];
    User348 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run348() returns int => call348(new);


type User349 record {|
    int id;
    string name;
|};

service /api349 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User349 body) returns User349 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client349 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User349 body) returns User349 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call349(Client349 c) returns int {
    string a = c->/users/[10];
    User349 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run349() returns int => call349(new);


type User350 record {|
    int id;
    string name;
|};

service /api350 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User350 body) returns User350 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client350 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User350 body) returns User350 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call350(Client350 c) returns int {
    string a = c->/users/[10];
    User350 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run350() returns int => call350(new);


type User351 record {|
    int id;
    string name;
|};

service /api351 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User351 body) returns User351 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client351 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User351 body) returns User351 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call351(Client351 c) returns int {
    string a = c->/users/[10];
    User351 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run351() returns int => call351(new);


type User352 record {|
    int id;
    string name;
|};

service /api352 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User352 body) returns User352 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client352 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User352 body) returns User352 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call352(Client352 c) returns int {
    string a = c->/users/[10];
    User352 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run352() returns int => call352(new);


type User353 record {|
    int id;
    string name;
|};

service /api353 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User353 body) returns User353 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client353 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User353 body) returns User353 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call353(Client353 c) returns int {
    string a = c->/users/[10];
    User353 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run353() returns int => call353(new);


type User354 record {|
    int id;
    string name;
|};

service /api354 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User354 body) returns User354 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client354 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User354 body) returns User354 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call354(Client354 c) returns int {
    string a = c->/users/[10];
    User354 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run354() returns int => call354(new);


type User355 record {|
    int id;
    string name;
|};

service /api355 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User355 body) returns User355 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client355 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User355 body) returns User355 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call355(Client355 c) returns int {
    string a = c->/users/[10];
    User355 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run355() returns int => call355(new);


type User356 record {|
    int id;
    string name;
|};

service /api356 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User356 body) returns User356 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client356 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User356 body) returns User356 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call356(Client356 c) returns int {
    string a = c->/users/[10];
    User356 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run356() returns int => call356(new);


type User357 record {|
    int id;
    string name;
|};

service /api357 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User357 body) returns User357 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client357 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User357 body) returns User357 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call357(Client357 c) returns int {
    string a = c->/users/[10];
    User357 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run357() returns int => call357(new);


type User358 record {|
    int id;
    string name;
|};

service /api358 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User358 body) returns User358 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client358 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User358 body) returns User358 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call358(Client358 c) returns int {
    string a = c->/users/[10];
    User358 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run358() returns int => call358(new);


type User359 record {|
    int id;
    string name;
|};

service /api359 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User359 body) returns User359 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client359 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User359 body) returns User359 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call359(Client359 c) returns int {
    string a = c->/users/[10];
    User359 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run359() returns int => call359(new);


type User360 record {|
    int id;
    string name;
|};

service /api360 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User360 body) returns User360 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client360 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User360 body) returns User360 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call360(Client360 c) returns int {
    string a = c->/users/[10];
    User360 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run360() returns int => call360(new);


type User361 record {|
    int id;
    string name;
|};

service /api361 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User361 body) returns User361 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client361 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User361 body) returns User361 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call361(Client361 c) returns int {
    string a = c->/users/[10];
    User361 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run361() returns int => call361(new);


type User362 record {|
    int id;
    string name;
|};

service /api362 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User362 body) returns User362 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client362 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User362 body) returns User362 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call362(Client362 c) returns int {
    string a = c->/users/[10];
    User362 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run362() returns int => call362(new);


type User363 record {|
    int id;
    string name;
|};

service /api363 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User363 body) returns User363 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client363 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User363 body) returns User363 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call363(Client363 c) returns int {
    string a = c->/users/[10];
    User363 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run363() returns int => call363(new);


type User364 record {|
    int id;
    string name;
|};

service /api364 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User364 body) returns User364 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client364 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User364 body) returns User364 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call364(Client364 c) returns int {
    string a = c->/users/[10];
    User364 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run364() returns int => call364(new);


type User365 record {|
    int id;
    string name;
|};

service /api365 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User365 body) returns User365 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client365 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User365 body) returns User365 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call365(Client365 c) returns int {
    string a = c->/users/[10];
    User365 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run365() returns int => call365(new);


type User366 record {|
    int id;
    string name;
|};

service /api366 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User366 body) returns User366 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client366 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User366 body) returns User366 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call366(Client366 c) returns int {
    string a = c->/users/[10];
    User366 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run366() returns int => call366(new);


type User367 record {|
    int id;
    string name;
|};

service /api367 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User367 body) returns User367 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client367 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User367 body) returns User367 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call367(Client367 c) returns int {
    string a = c->/users/[10];
    User367 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run367() returns int => call367(new);


type User368 record {|
    int id;
    string name;
|};

service /api368 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User368 body) returns User368 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client368 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User368 body) returns User368 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call368(Client368 c) returns int {
    string a = c->/users/[10];
    User368 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run368() returns int => call368(new);


type User369 record {|
    int id;
    string name;
|};

service /api369 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User369 body) returns User369 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client369 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User369 body) returns User369 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call369(Client369 c) returns int {
    string a = c->/users/[10];
    User369 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run369() returns int => call369(new);


type User370 record {|
    int id;
    string name;
|};

service /api370 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User370 body) returns User370 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client370 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User370 body) returns User370 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call370(Client370 c) returns int {
    string a = c->/users/[10];
    User370 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run370() returns int => call370(new);


type User371 record {|
    int id;
    string name;
|};

service /api371 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User371 body) returns User371 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client371 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User371 body) returns User371 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call371(Client371 c) returns int {
    string a = c->/users/[10];
    User371 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run371() returns int => call371(new);


type User372 record {|
    int id;
    string name;
|};

service /api372 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User372 body) returns User372 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client372 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User372 body) returns User372 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call372(Client372 c) returns int {
    string a = c->/users/[10];
    User372 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run372() returns int => call372(new);


type User373 record {|
    int id;
    string name;
|};

service /api373 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User373 body) returns User373 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client373 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User373 body) returns User373 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call373(Client373 c) returns int {
    string a = c->/users/[10];
    User373 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run373() returns int => call373(new);


type User374 record {|
    int id;
    string name;
|};

service /api374 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User374 body) returns User374 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client374 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User374 body) returns User374 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call374(Client374 c) returns int {
    string a = c->/users/[10];
    User374 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run374() returns int => call374(new);


type User375 record {|
    int id;
    string name;
|};

service /api375 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User375 body) returns User375 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client375 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User375 body) returns User375 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call375(Client375 c) returns int {
    string a = c->/users/[10];
    User375 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run375() returns int => call375(new);


type User376 record {|
    int id;
    string name;
|};

service /api376 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User376 body) returns User376 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client376 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User376 body) returns User376 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call376(Client376 c) returns int {
    string a = c->/users/[10];
    User376 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run376() returns int => call376(new);


type User377 record {|
    int id;
    string name;
|};

service /api377 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User377 body) returns User377 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client377 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User377 body) returns User377 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call377(Client377 c) returns int {
    string a = c->/users/[10];
    User377 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run377() returns int => call377(new);


type User378 record {|
    int id;
    string name;
|};

service /api378 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User378 body) returns User378 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client378 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User378 body) returns User378 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call378(Client378 c) returns int {
    string a = c->/users/[10];
    User378 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run378() returns int => call378(new);


type User379 record {|
    int id;
    string name;
|};

service /api379 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User379 body) returns User379 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client379 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User379 body) returns User379 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call379(Client379 c) returns int {
    string a = c->/users/[10];
    User379 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run379() returns int => call379(new);


type User380 record {|
    int id;
    string name;
|};

service /api380 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User380 body) returns User380 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client380 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User380 body) returns User380 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call380(Client380 c) returns int {
    string a = c->/users/[10];
    User380 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run380() returns int => call380(new);


type User381 record {|
    int id;
    string name;
|};

service /api381 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User381 body) returns User381 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client381 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User381 body) returns User381 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call381(Client381 c) returns int {
    string a = c->/users/[10];
    User381 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run381() returns int => call381(new);


type User382 record {|
    int id;
    string name;
|};

service /api382 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User382 body) returns User382 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client382 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User382 body) returns User382 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call382(Client382 c) returns int {
    string a = c->/users/[10];
    User382 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run382() returns int => call382(new);


type User383 record {|
    int id;
    string name;
|};

service /api383 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User383 body) returns User383 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client383 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User383 body) returns User383 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call383(Client383 c) returns int {
    string a = c->/users/[10];
    User383 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run383() returns int => call383(new);


type User384 record {|
    int id;
    string name;
|};

service /api384 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User384 body) returns User384 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client384 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User384 body) returns User384 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call384(Client384 c) returns int {
    string a = c->/users/[10];
    User384 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run384() returns int => call384(new);


type User385 record {|
    int id;
    string name;
|};

service /api385 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User385 body) returns User385 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client385 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User385 body) returns User385 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call385(Client385 c) returns int {
    string a = c->/users/[10];
    User385 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run385() returns int => call385(new);


type User386 record {|
    int id;
    string name;
|};

service /api386 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User386 body) returns User386 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client386 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User386 body) returns User386 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call386(Client386 c) returns int {
    string a = c->/users/[10];
    User386 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run386() returns int => call386(new);


type User387 record {|
    int id;
    string name;
|};

service /api387 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User387 body) returns User387 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client387 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User387 body) returns User387 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call387(Client387 c) returns int {
    string a = c->/users/[10];
    User387 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run387() returns int => call387(new);


type User388 record {|
    int id;
    string name;
|};

service /api388 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User388 body) returns User388 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client388 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User388 body) returns User388 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call388(Client388 c) returns int {
    string a = c->/users/[10];
    User388 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run388() returns int => call388(new);


type User389 record {|
    int id;
    string name;
|};

service /api389 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User389 body) returns User389 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client389 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User389 body) returns User389 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call389(Client389 c) returns int {
    string a = c->/users/[10];
    User389 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run389() returns int => call389(new);


type User390 record {|
    int id;
    string name;
|};

service /api390 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User390 body) returns User390 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client390 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User390 body) returns User390 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call390(Client390 c) returns int {
    string a = c->/users/[10];
    User390 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run390() returns int => call390(new);


type User391 record {|
    int id;
    string name;
|};

service /api391 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User391 body) returns User391 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client391 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User391 body) returns User391 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call391(Client391 c) returns int {
    string a = c->/users/[10];
    User391 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run391() returns int => call391(new);


type User392 record {|
    int id;
    string name;
|};

service /api392 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User392 body) returns User392 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client392 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User392 body) returns User392 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call392(Client392 c) returns int {
    string a = c->/users/[10];
    User392 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run392() returns int => call392(new);


type User393 record {|
    int id;
    string name;
|};

service /api393 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User393 body) returns User393 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client393 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User393 body) returns User393 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call393(Client393 c) returns int {
    string a = c->/users/[10];
    User393 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run393() returns int => call393(new);


type User394 record {|
    int id;
    string name;
|};

service /api394 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User394 body) returns User394 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client394 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User394 body) returns User394 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call394(Client394 c) returns int {
    string a = c->/users/[10];
    User394 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run394() returns int => call394(new);


type User395 record {|
    int id;
    string name;
|};

service /api395 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User395 body) returns User395 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client395 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User395 body) returns User395 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call395(Client395 c) returns int {
    string a = c->/users/[10];
    User395 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run395() returns int => call395(new);


type User396 record {|
    int id;
    string name;
|};

service /api396 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User396 body) returns User396 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client396 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User396 body) returns User396 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call396(Client396 c) returns int {
    string a = c->/users/[10];
    User396 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run396() returns int => call396(new);


type User397 record {|
    int id;
    string name;
|};

service /api397 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User397 body) returns User397 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client397 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User397 body) returns User397 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call397(Client397 c) returns int {
    string a = c->/users/[10];
    User397 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run397() returns int => call397(new);


type User398 record {|
    int id;
    string name;
|};

service /api398 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User398 body) returns User398 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client398 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User398 body) returns User398 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call398(Client398 c) returns int {
    string a = c->/users/[10];
    User398 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run398() returns int => call398(new);


type User399 record {|
    int id;
    string name;
|};

service /api399 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User399 body) returns User399 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client399 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User399 body) returns User399 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call399(Client399 c) returns int {
    string a = c->/users/[10];
    User399 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run399() returns int => call399(new);


type User400 record {|
    int id;
    string name;
|};

service /api400 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User400 body) returns User400 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client400 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User400 body) returns User400 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call400(Client400 c) returns int {
    string a = c->/users/[10];
    User400 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run400() returns int => call400(new);


type User401 record {|
    int id;
    string name;
|};

service /api401 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User401 body) returns User401 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client401 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User401 body) returns User401 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call401(Client401 c) returns int {
    string a = c->/users/[10];
    User401 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run401() returns int => call401(new);


type User402 record {|
    int id;
    string name;
|};

service /api402 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User402 body) returns User402 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client402 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User402 body) returns User402 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call402(Client402 c) returns int {
    string a = c->/users/[10];
    User402 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run402() returns int => call402(new);


type User403 record {|
    int id;
    string name;
|};

service /api403 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User403 body) returns User403 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client403 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User403 body) returns User403 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call403(Client403 c) returns int {
    string a = c->/users/[10];
    User403 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run403() returns int => call403(new);


type User404 record {|
    int id;
    string name;
|};

service /api404 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User404 body) returns User404 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client404 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User404 body) returns User404 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call404(Client404 c) returns int {
    string a = c->/users/[10];
    User404 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run404() returns int => call404(new);


type User405 record {|
    int id;
    string name;
|};

service /api405 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User405 body) returns User405 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client405 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User405 body) returns User405 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call405(Client405 c) returns int {
    string a = c->/users/[10];
    User405 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run405() returns int => call405(new);


type User406 record {|
    int id;
    string name;
|};

service /api406 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User406 body) returns User406 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client406 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User406 body) returns User406 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call406(Client406 c) returns int {
    string a = c->/users/[10];
    User406 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run406() returns int => call406(new);


type User407 record {|
    int id;
    string name;
|};

service /api407 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User407 body) returns User407 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client407 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User407 body) returns User407 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call407(Client407 c) returns int {
    string a = c->/users/[10];
    User407 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run407() returns int => call407(new);


type User408 record {|
    int id;
    string name;
|};

service /api408 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User408 body) returns User408 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client408 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User408 body) returns User408 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call408(Client408 c) returns int {
    string a = c->/users/[10];
    User408 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run408() returns int => call408(new);


type User409 record {|
    int id;
    string name;
|};

service /api409 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User409 body) returns User409 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client409 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User409 body) returns User409 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call409(Client409 c) returns int {
    string a = c->/users/[10];
    User409 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run409() returns int => call409(new);


type User410 record {|
    int id;
    string name;
|};

service /api410 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User410 body) returns User410 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client410 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User410 body) returns User410 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call410(Client410 c) returns int {
    string a = c->/users/[10];
    User410 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run410() returns int => call410(new);


type User411 record {|
    int id;
    string name;
|};

service /api411 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User411 body) returns User411 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client411 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User411 body) returns User411 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call411(Client411 c) returns int {
    string a = c->/users/[10];
    User411 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run411() returns int => call411(new);


type User412 record {|
    int id;
    string name;
|};

service /api412 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User412 body) returns User412 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client412 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User412 body) returns User412 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call412(Client412 c) returns int {
    string a = c->/users/[10];
    User412 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run412() returns int => call412(new);


type User413 record {|
    int id;
    string name;
|};

service /api413 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User413 body) returns User413 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client413 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User413 body) returns User413 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call413(Client413 c) returns int {
    string a = c->/users/[10];
    User413 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run413() returns int => call413(new);


type User414 record {|
    int id;
    string name;
|};

service /api414 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User414 body) returns User414 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client414 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User414 body) returns User414 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call414(Client414 c) returns int {
    string a = c->/users/[10];
    User414 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run414() returns int => call414(new);


type User415 record {|
    int id;
    string name;
|};

service /api415 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User415 body) returns User415 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client415 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User415 body) returns User415 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call415(Client415 c) returns int {
    string a = c->/users/[10];
    User415 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run415() returns int => call415(new);


type User416 record {|
    int id;
    string name;
|};

service /api416 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User416 body) returns User416 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client416 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User416 body) returns User416 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call416(Client416 c) returns int {
    string a = c->/users/[10];
    User416 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run416() returns int => call416(new);


type User417 record {|
    int id;
    string name;
|};

service /api417 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User417 body) returns User417 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client417 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User417 body) returns User417 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call417(Client417 c) returns int {
    string a = c->/users/[10];
    User417 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run417() returns int => call417(new);


type User418 record {|
    int id;
    string name;
|};

service /api418 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User418 body) returns User418 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client418 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User418 body) returns User418 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call418(Client418 c) returns int {
    string a = c->/users/[10];
    User418 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run418() returns int => call418(new);


type User419 record {|
    int id;
    string name;
|};

service /api419 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User419 body) returns User419 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client419 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User419 body) returns User419 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call419(Client419 c) returns int {
    string a = c->/users/[10];
    User419 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run419() returns int => call419(new);


type User420 record {|
    int id;
    string name;
|};

service /api420 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User420 body) returns User420 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client420 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User420 body) returns User420 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call420(Client420 c) returns int {
    string a = c->/users/[10];
    User420 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run420() returns int => call420(new);


type User421 record {|
    int id;
    string name;
|};

service /api421 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User421 body) returns User421 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client421 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User421 body) returns User421 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call421(Client421 c) returns int {
    string a = c->/users/[10];
    User421 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run421() returns int => call421(new);


type User422 record {|
    int id;
    string name;
|};

service /api422 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User422 body) returns User422 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client422 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User422 body) returns User422 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call422(Client422 c) returns int {
    string a = c->/users/[10];
    User422 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run422() returns int => call422(new);


type User423 record {|
    int id;
    string name;
|};

service /api423 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User423 body) returns User423 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client423 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User423 body) returns User423 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call423(Client423 c) returns int {
    string a = c->/users/[10];
    User423 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run423() returns int => call423(new);


type User424 record {|
    int id;
    string name;
|};

service /api424 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User424 body) returns User424 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client424 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User424 body) returns User424 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call424(Client424 c) returns int {
    string a = c->/users/[10];
    User424 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run424() returns int => call424(new);


type User425 record {|
    int id;
    string name;
|};

service /api425 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User425 body) returns User425 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client425 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User425 body) returns User425 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call425(Client425 c) returns int {
    string a = c->/users/[10];
    User425 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run425() returns int => call425(new);


type User426 record {|
    int id;
    string name;
|};

service /api426 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User426 body) returns User426 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client426 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User426 body) returns User426 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call426(Client426 c) returns int {
    string a = c->/users/[10];
    User426 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run426() returns int => call426(new);


type User427 record {|
    int id;
    string name;
|};

service /api427 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User427 body) returns User427 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client427 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User427 body) returns User427 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call427(Client427 c) returns int {
    string a = c->/users/[10];
    User427 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run427() returns int => call427(new);


type User428 record {|
    int id;
    string name;
|};

service /api428 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User428 body) returns User428 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client428 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User428 body) returns User428 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call428(Client428 c) returns int {
    string a = c->/users/[10];
    User428 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run428() returns int => call428(new);


type User429 record {|
    int id;
    string name;
|};

service /api429 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User429 body) returns User429 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client429 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User429 body) returns User429 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call429(Client429 c) returns int {
    string a = c->/users/[10];
    User429 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run429() returns int => call429(new);


type User430 record {|
    int id;
    string name;
|};

service /api430 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User430 body) returns User430 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client430 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User430 body) returns User430 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call430(Client430 c) returns int {
    string a = c->/users/[10];
    User430 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run430() returns int => call430(new);


type User431 record {|
    int id;
    string name;
|};

service /api431 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User431 body) returns User431 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client431 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User431 body) returns User431 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call431(Client431 c) returns int {
    string a = c->/users/[10];
    User431 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run431() returns int => call431(new);


type User432 record {|
    int id;
    string name;
|};

service /api432 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User432 body) returns User432 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client432 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User432 body) returns User432 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call432(Client432 c) returns int {
    string a = c->/users/[10];
    User432 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run432() returns int => call432(new);


type User433 record {|
    int id;
    string name;
|};

service /api433 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User433 body) returns User433 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client433 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User433 body) returns User433 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call433(Client433 c) returns int {
    string a = c->/users/[10];
    User433 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run433() returns int => call433(new);


type User434 record {|
    int id;
    string name;
|};

service /api434 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User434 body) returns User434 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client434 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User434 body) returns User434 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call434(Client434 c) returns int {
    string a = c->/users/[10];
    User434 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run434() returns int => call434(new);


type User435 record {|
    int id;
    string name;
|};

service /api435 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User435 body) returns User435 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client435 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User435 body) returns User435 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call435(Client435 c) returns int {
    string a = c->/users/[10];
    User435 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run435() returns int => call435(new);


type User436 record {|
    int id;
    string name;
|};

service /api436 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User436 body) returns User436 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client436 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User436 body) returns User436 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call436(Client436 c) returns int {
    string a = c->/users/[10];
    User436 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run436() returns int => call436(new);


type User437 record {|
    int id;
    string name;
|};

service /api437 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User437 body) returns User437 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client437 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User437 body) returns User437 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call437(Client437 c) returns int {
    string a = c->/users/[10];
    User437 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run437() returns int => call437(new);


type User438 record {|
    int id;
    string name;
|};

service /api438 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User438 body) returns User438 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client438 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User438 body) returns User438 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call438(Client438 c) returns int {
    string a = c->/users/[10];
    User438 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run438() returns int => call438(new);


type User439 record {|
    int id;
    string name;
|};

service /api439 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User439 body) returns User439 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client439 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User439 body) returns User439 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call439(Client439 c) returns int {
    string a = c->/users/[10];
    User439 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run439() returns int => call439(new);


type User440 record {|
    int id;
    string name;
|};

service /api440 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User440 body) returns User440 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client440 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User440 body) returns User440 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call440(Client440 c) returns int {
    string a = c->/users/[10];
    User440 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run440() returns int => call440(new);


type User441 record {|
    int id;
    string name;
|};

service /api441 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User441 body) returns User441 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client441 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User441 body) returns User441 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call441(Client441 c) returns int {
    string a = c->/users/[10];
    User441 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run441() returns int => call441(new);


type User442 record {|
    int id;
    string name;
|};

service /api442 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User442 body) returns User442 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client442 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User442 body) returns User442 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call442(Client442 c) returns int {
    string a = c->/users/[10];
    User442 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run442() returns int => call442(new);


type User443 record {|
    int id;
    string name;
|};

service /api443 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User443 body) returns User443 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client443 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User443 body) returns User443 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call443(Client443 c) returns int {
    string a = c->/users/[10];
    User443 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run443() returns int => call443(new);


type User444 record {|
    int id;
    string name;
|};

service /api444 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User444 body) returns User444 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client444 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User444 body) returns User444 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call444(Client444 c) returns int {
    string a = c->/users/[10];
    User444 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run444() returns int => call444(new);


type User445 record {|
    int id;
    string name;
|};

service /api445 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User445 body) returns User445 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client445 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User445 body) returns User445 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call445(Client445 c) returns int {
    string a = c->/users/[10];
    User445 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run445() returns int => call445(new);


type User446 record {|
    int id;
    string name;
|};

service /api446 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User446 body) returns User446 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client446 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User446 body) returns User446 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call446(Client446 c) returns int {
    string a = c->/users/[10];
    User446 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run446() returns int => call446(new);


type User447 record {|
    int id;
    string name;
|};

service /api447 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User447 body) returns User447 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client447 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User447 body) returns User447 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call447(Client447 c) returns int {
    string a = c->/users/[10];
    User447 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run447() returns int => call447(new);


type User448 record {|
    int id;
    string name;
|};

service /api448 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User448 body) returns User448 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client448 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User448 body) returns User448 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call448(Client448 c) returns int {
    string a = c->/users/[10];
    User448 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run448() returns int => call448(new);


type User449 record {|
    int id;
    string name;
|};

service /api449 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User449 body) returns User449 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client449 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User449 body) returns User449 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call449(Client449 c) returns int {
    string a = c->/users/[10];
    User449 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run449() returns int => call449(new);


type User450 record {|
    int id;
    string name;
|};

service /api450 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User450 body) returns User450 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client450 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User450 body) returns User450 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call450(Client450 c) returns int {
    string a = c->/users/[10];
    User450 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run450() returns int => call450(new);


type User451 record {|
    int id;
    string name;
|};

service /api451 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User451 body) returns User451 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client451 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User451 body) returns User451 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call451(Client451 c) returns int {
    string a = c->/users/[10];
    User451 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run451() returns int => call451(new);


type User452 record {|
    int id;
    string name;
|};

service /api452 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User452 body) returns User452 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client452 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User452 body) returns User452 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call452(Client452 c) returns int {
    string a = c->/users/[10];
    User452 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run452() returns int => call452(new);


type User453 record {|
    int id;
    string name;
|};

service /api453 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User453 body) returns User453 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client453 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User453 body) returns User453 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call453(Client453 c) returns int {
    string a = c->/users/[10];
    User453 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run453() returns int => call453(new);


type User454 record {|
    int id;
    string name;
|};

service /api454 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User454 body) returns User454 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client454 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User454 body) returns User454 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call454(Client454 c) returns int {
    string a = c->/users/[10];
    User454 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run454() returns int => call454(new);


type User455 record {|
    int id;
    string name;
|};

service /api455 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User455 body) returns User455 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client455 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User455 body) returns User455 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call455(Client455 c) returns int {
    string a = c->/users/[10];
    User455 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run455() returns int => call455(new);


type User456 record {|
    int id;
    string name;
|};

service /api456 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User456 body) returns User456 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client456 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User456 body) returns User456 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call456(Client456 c) returns int {
    string a = c->/users/[10];
    User456 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run456() returns int => call456(new);


type User457 record {|
    int id;
    string name;
|};

service /api457 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User457 body) returns User457 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client457 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User457 body) returns User457 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call457(Client457 c) returns int {
    string a = c->/users/[10];
    User457 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run457() returns int => call457(new);


type User458 record {|
    int id;
    string name;
|};

service /api458 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User458 body) returns User458 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client458 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User458 body) returns User458 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call458(Client458 c) returns int {
    string a = c->/users/[10];
    User458 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run458() returns int => call458(new);


type User459 record {|
    int id;
    string name;
|};

service /api459 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User459 body) returns User459 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client459 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User459 body) returns User459 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call459(Client459 c) returns int {
    string a = c->/users/[10];
    User459 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run459() returns int => call459(new);


type User460 record {|
    int id;
    string name;
|};

service /api460 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User460 body) returns User460 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client460 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User460 body) returns User460 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call460(Client460 c) returns int {
    string a = c->/users/[10];
    User460 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run460() returns int => call460(new);


type User461 record {|
    int id;
    string name;
|};

service /api461 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User461 body) returns User461 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client461 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User461 body) returns User461 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call461(Client461 c) returns int {
    string a = c->/users/[10];
    User461 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run461() returns int => call461(new);


type User462 record {|
    int id;
    string name;
|};

service /api462 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User462 body) returns User462 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client462 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User462 body) returns User462 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call462(Client462 c) returns int {
    string a = c->/users/[10];
    User462 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run462() returns int => call462(new);


type User463 record {|
    int id;
    string name;
|};

service /api463 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User463 body) returns User463 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client463 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User463 body) returns User463 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call463(Client463 c) returns int {
    string a = c->/users/[10];
    User463 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run463() returns int => call463(new);


type User464 record {|
    int id;
    string name;
|};

service /api464 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User464 body) returns User464 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client464 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User464 body) returns User464 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call464(Client464 c) returns int {
    string a = c->/users/[10];
    User464 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run464() returns int => call464(new);


type User465 record {|
    int id;
    string name;
|};

service /api465 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User465 body) returns User465 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client465 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User465 body) returns User465 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call465(Client465 c) returns int {
    string a = c->/users/[10];
    User465 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run465() returns int => call465(new);


type User466 record {|
    int id;
    string name;
|};

service /api466 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User466 body) returns User466 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client466 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User466 body) returns User466 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call466(Client466 c) returns int {
    string a = c->/users/[10];
    User466 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run466() returns int => call466(new);


type User467 record {|
    int id;
    string name;
|};

service /api467 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User467 body) returns User467 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client467 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User467 body) returns User467 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call467(Client467 c) returns int {
    string a = c->/users/[10];
    User467 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run467() returns int => call467(new);


type User468 record {|
    int id;
    string name;
|};

service /api468 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User468 body) returns User468 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client468 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User468 body) returns User468 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call468(Client468 c) returns int {
    string a = c->/users/[10];
    User468 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run468() returns int => call468(new);


type User469 record {|
    int id;
    string name;
|};

service /api469 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User469 body) returns User469 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client469 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User469 body) returns User469 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call469(Client469 c) returns int {
    string a = c->/users/[10];
    User469 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run469() returns int => call469(new);


type User470 record {|
    int id;
    string name;
|};

service /api470 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User470 body) returns User470 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client470 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User470 body) returns User470 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call470(Client470 c) returns int {
    string a = c->/users/[10];
    User470 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run470() returns int => call470(new);


type User471 record {|
    int id;
    string name;
|};

service /api471 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User471 body) returns User471 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client471 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User471 body) returns User471 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call471(Client471 c) returns int {
    string a = c->/users/[10];
    User471 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run471() returns int => call471(new);


type User472 record {|
    int id;
    string name;
|};

service /api472 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User472 body) returns User472 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client472 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User472 body) returns User472 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call472(Client472 c) returns int {
    string a = c->/users/[10];
    User472 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run472() returns int => call472(new);


type User473 record {|
    int id;
    string name;
|};

service /api473 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User473 body) returns User473 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client473 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User473 body) returns User473 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call473(Client473 c) returns int {
    string a = c->/users/[10];
    User473 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run473() returns int => call473(new);


type User474 record {|
    int id;
    string name;
|};

service /api474 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User474 body) returns User474 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client474 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User474 body) returns User474 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call474(Client474 c) returns int {
    string a = c->/users/[10];
    User474 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run474() returns int => call474(new);


type User475 record {|
    int id;
    string name;
|};

service /api475 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User475 body) returns User475 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client475 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User475 body) returns User475 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call475(Client475 c) returns int {
    string a = c->/users/[10];
    User475 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run475() returns int => call475(new);


type User476 record {|
    int id;
    string name;
|};

service /api476 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User476 body) returns User476 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client476 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User476 body) returns User476 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call476(Client476 c) returns int {
    string a = c->/users/[10];
    User476 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run476() returns int => call476(new);


type User477 record {|
    int id;
    string name;
|};

service /api477 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User477 body) returns User477 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client477 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User477 body) returns User477 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call477(Client477 c) returns int {
    string a = c->/users/[10];
    User477 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run477() returns int => call477(new);


type User478 record {|
    int id;
    string name;
|};

service /api478 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User478 body) returns User478 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client478 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User478 body) returns User478 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call478(Client478 c) returns int {
    string a = c->/users/[10];
    User478 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run478() returns int => call478(new);


type User479 record {|
    int id;
    string name;
|};

service /api479 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User479 body) returns User479 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client479 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User479 body) returns User479 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call479(Client479 c) returns int {
    string a = c->/users/[10];
    User479 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run479() returns int => call479(new);


type User480 record {|
    int id;
    string name;
|};

service /api480 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User480 body) returns User480 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client480 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User480 body) returns User480 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call480(Client480 c) returns int {
    string a = c->/users/[10];
    User480 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run480() returns int => call480(new);


type User481 record {|
    int id;
    string name;
|};

service /api481 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User481 body) returns User481 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client481 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User481 body) returns User481 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call481(Client481 c) returns int {
    string a = c->/users/[10];
    User481 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run481() returns int => call481(new);


type User482 record {|
    int id;
    string name;
|};

service /api482 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User482 body) returns User482 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client482 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User482 body) returns User482 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call482(Client482 c) returns int {
    string a = c->/users/[10];
    User482 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run482() returns int => call482(new);


type User483 record {|
    int id;
    string name;
|};

service /api483 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User483 body) returns User483 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client483 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User483 body) returns User483 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call483(Client483 c) returns int {
    string a = c->/users/[10];
    User483 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run483() returns int => call483(new);


type User484 record {|
    int id;
    string name;
|};

service /api484 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User484 body) returns User484 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client484 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User484 body) returns User484 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call484(Client484 c) returns int {
    string a = c->/users/[10];
    User484 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run484() returns int => call484(new);


type User485 record {|
    int id;
    string name;
|};

service /api485 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User485 body) returns User485 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client485 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User485 body) returns User485 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call485(Client485 c) returns int {
    string a = c->/users/[10];
    User485 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run485() returns int => call485(new);


type User486 record {|
    int id;
    string name;
|};

service /api486 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User486 body) returns User486 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client486 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User486 body) returns User486 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call486(Client486 c) returns int {
    string a = c->/users/[10];
    User486 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run486() returns int => call486(new);


type User487 record {|
    int id;
    string name;
|};

service /api487 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User487 body) returns User487 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client487 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User487 body) returns User487 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call487(Client487 c) returns int {
    string a = c->/users/[10];
    User487 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run487() returns int => call487(new);


type User488 record {|
    int id;
    string name;
|};

service /api488 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User488 body) returns User488 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client488 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User488 body) returns User488 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call488(Client488 c) returns int {
    string a = c->/users/[10];
    User488 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run488() returns int => call488(new);


type User489 record {|
    int id;
    string name;
|};

service /api489 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User489 body) returns User489 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client489 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User489 body) returns User489 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call489(Client489 c) returns int {
    string a = c->/users/[10];
    User489 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run489() returns int => call489(new);


type User490 record {|
    int id;
    string name;
|};

service /api490 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User490 body) returns User490 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client490 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User490 body) returns User490 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call490(Client490 c) returns int {
    string a = c->/users/[10];
    User490 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run490() returns int => call490(new);


type User491 record {|
    int id;
    string name;
|};

service /api491 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User491 body) returns User491 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client491 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User491 body) returns User491 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call491(Client491 c) returns int {
    string a = c->/users/[10];
    User491 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run491() returns int => call491(new);


type User492 record {|
    int id;
    string name;
|};

service /api492 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User492 body) returns User492 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client492 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User492 body) returns User492 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call492(Client492 c) returns int {
    string a = c->/users/[10];
    User492 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run492() returns int => call492(new);


type User493 record {|
    int id;
    string name;
|};

service /api493 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User493 body) returns User493 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client493 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User493 body) returns User493 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call493(Client493 c) returns int {
    string a = c->/users/[10];
    User493 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run493() returns int => call493(new);


type User494 record {|
    int id;
    string name;
|};

service /api494 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User494 body) returns User494 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client494 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User494 body) returns User494 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call494(Client494 c) returns int {
    string a = c->/users/[10];
    User494 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run494() returns int => call494(new);


type User495 record {|
    int id;
    string name;
|};

service /api495 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User495 body) returns User495 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client495 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User495 body) returns User495 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call495(Client495 c) returns int {
    string a = c->/users/[10];
    User495 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run495() returns int => call495(new);


type User496 record {|
    int id;
    string name;
|};

service /api496 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User496 body) returns User496 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client496 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User496 body) returns User496 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call496(Client496 c) returns int {
    string a = c->/users/[10];
    User496 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run496() returns int => call496(new);


type User497 record {|
    int id;
    string name;
|};

service /api497 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User497 body) returns User497 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client497 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User497 body) returns User497 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call497(Client497 c) returns int {
    string a = c->/users/[10];
    User497 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run497() returns int => call497(new);


type User498 record {|
    int id;
    string name;
|};

service /api498 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User498 body) returns User498 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client498 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User498 body) returns User498 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call498(Client498 c) returns int {
    string a = c->/users/[10];
    User498 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run498() returns int => call498(new);


type User499 record {|
    int id;
    string name;
|};

service /api499 on new SimpleListener() {
    private int hits = 0;

    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User499 body) returns User499 => body;

    resource function get [string... path]() returns string => path.toString();

    remote function ping() returns int {
        self.hits += 1;
        return self.hits;
    }
}

client class Client499 {
    resource function get users/[int id]() returns string => id.toString();

    resource function post users(User499 body) returns User499 => body;

    resource function get files/[string... path]() returns int => path.length();

    remote function ping() returns string => "pong";
}

function call499(Client499 c) returns int {
    string a = c->/users/[10];
    User499 u = c->/users.post({id: 1, name: "a"});
    int n = c->/files/a/b;
    string b = c->ping();
    return a.length() + b.length() + u.id + n;
}

function run499() returns int => call499(new);

function chunk0() returns int {
    int total = 0;
    total += run0();
    total += run1();
    total += run2();
    total += run3();
    total += run4();
    total += run5();
    total += run6();
    total += run7();
    total += run8();
    total += run9();
    total += run10();
    total += run11();
    total += run12();
    total += run13();
    total += run14();
    total += run15();
    total += run16();
    total += run17();
    total += run18();
    total += run19();
    total += run20();
    total += run21();
    total += run22();
    total += run23();
    total += run24();
    total += run25();
    total += run26();
    total += run27();
    total += run28();
    total += run29();
    total += run30();
    total += run31();
    total += run32();
    total += run33();
    total += run34();
    total += run35();
    total += run36();
    total += run37();
    total += run38();
    total += run39();
    total += run40();
    total += run41();
    total += run42();
    total += run43();
    total += run44();
    total += run45();
    total += run46();
    total += run47();
    total += run48();
    total += run49();
    total += run50();
    total += run51();
    total += run52();
    total += run53();
    total += run54();
    total += run55();
    total += run56();
    total += run57();
    total += run58();
    total += run59();
    total += run60();
    total += run61();
    total += run62();
    total += run63();
    total += run64();
    total += run65();
    total += run66();
    total += run67();
    total += run68();
    total += run69();
    total += run70();
    total += run71();
    total += run72();
    total += run73();
    total += run74();
    total += run75();
    total += run76();
    total += run77();
    total += run78();
    total += run79();
    total += run80();
    total += run81();
    total += run82();
    total += run83();
    total += run84();
    total += run85();
    total += run86();
    total += run87();
    total += run88();
    total += run89();
    total += run90();
    total += run91();
    total += run92();
    total += run93();
    total += run94();
    total += run95();
    total += run96();
    total += run97();
    total += run98();
    total += run99();
    return total;
}

function chunk1() returns int {
    int total = 0;
    total += run100();
    total += run101();
    total += run102();
    total += run103();
    total += run104();
    total += run105();
    total += run106();
    total += run107();
    total += run108();
    total += run109();
    total += run110();
    total += run111();
    total += run112();
    total += run113();
    total += run114();
    total += run115();
    total += run116();
    total += run117();
    total += run118();
    total += run119();
    total += run120();
    total += run121();
    total += run122();
    total += run123();
    total += run124();
    total += run125();
    total += run126();
    total += run127();
    total += run128();
    total += run129();
    total += run130();
    total += run131();
    total += run132();
    total += run133();
    total += run134();
    total += run135();
    total += run136();
    total += run137();
    total += run138();
    total += run139();
    total += run140();
    total += run141();
    total += run142();
    total += run143();
    total += run144();
    total += run145();
    total += run146();
    total += run147();
    total += run148();
    total += run149();
    total += run150();
    total += run151();
    total += run152();
    total += run153();
    total += run154();
    total += run155();
    total += run156();
    total += run157();
    total += run158();
    total += run159();
    total += run160();
    total += run161();
    total += run162();
    total += run163();
    total += run164();
    total += run165();
    total += run166();
    total += run167();
    total += run168();
    total += run169();
    total += run170();
    total += run171();
    total += run172();
    total += run173();
    total += run174();
    total += run175();
    total += run176();
    total += run177();
    total += run178();
    total += run179();
    total += run180();
    total += run181();
    total += run182();
    total += run183();
    total += run184();
    total += run185();
    total += run186();
    total += run187();
    total += run188();
    total += run189();
    total += run190();
    total += run191();
    total += run192();
    total += run193();
    total += run194();
    total += run195();
    total += run196();
    total += run197();
    total += run198();
    total += run199();
    return total;
}

function chunk2() returns int {
    int total = 0;
    total += run200();
    total += run201();
    total += run202();
    total += run203();
    total += run204();
    total += run205();
    total += run206();
    total += run207();
    total += run208();
    total += run209();
    total += run210();
    total += run211();
    total += run212();
    total += run213();
    total += run214();
    total += run215();
    total += run216();
    total += run217();
    total += run218();
    total += run219();
    total += run220();
    total += run221();
    total += run222();
    total += run223();
    total += run224();
    total += run225();
    total += run226();
    total += run227();
    total += run228();
    total += run229();
    total += run230();
    total += run231();
    total += run232();
    total += run233();
    total += run234();
    total += run235();
    total += run236();
    total += run237();
    total += run238();
    total += run239();
    total += run240();
    total += run241();
    total += run242();
    total += run243();
    total += run244();
    total += run245();
    total += run246();
    total += run247();
    total += run248();
    total += run249();
    total += run250();
    total += run251();
    total += run252();
    total += run253();
    total += run254();
    total += run255();
    total += run256();
    total += run257();
    total += run258();
    total += run259();
    total += run260();
    total += run261();
    total += run262();
    total += run263();
    total += run264();
    total += run265();
    total += run266();
    total += run267();
    total += run268();
    total += run269();
    total += run270();
    total += run271();
    total += run272();
    total += run273();
    total += run274();
    total += run275();
    total += run276();
    total += run277();
    total += run278();
    total += run279();
    total += run280();
    total += run281();
    total += run282();
    total += run283();
    total += run284();
    total += run285();
    total += run286();
    total += run287();
    total += run288();
    total += run289();
    total += run290();
    total += run291();
    total += run292();
    total += run293();
    total += run294();
    total += run295();
    total += run296();
    total += run297();
    total += run298();
    total += run299();
    return total;
}

function chunk3() returns int {
    int total = 0;
    total += run300();
    total += run301();
    total += run302();
    total += run303();
    total += run304();
    total += run305();
    total += run306();
    total += run307();
    total += run308();
    total += run309();
    total += run310();
    total += run311();
    total += run312();
    total += run313();
    total += run314();
    total += run315();
    total += run316();
    total += run317();
    total += run318();
    total += run319();
    total += run320();
    total += run321();
    total += run322();
    total += run323();
    total += run324();
    total += run325();
    total += run326();
    total += run327();
    total += run328();
    total += run329();
    total += run330();
    total += run331();
    total += run332();
    total += run333();
    total += run334();
    total += run335();
    total += run336();
    total += run337();
    total += run338();
    total += run339();
    total += run340();
    total += run341();
    total += run342();
    total += run343();
    total += run344();
    total += run345();
    total += run346();
    total += run347();
    total += run348();
    total += run349();
    total += run350();
    total += run351();
    total += run352();
    total += run353();
    total += run354();
    total += run355();
    total += run356();
    total += run357();
    total += run358();
    total += run359();
    total += run360();
    total += run361();
    total += run362();
    total += run363();
    total += run364();
    total += run365();
    total += run366();
    total += run367();
    total += run368();
    total += run369();
    total += run370();
    total += run371();
    total += run372();
    total += run373();
    total += run374();
    total += run375();
    total += run376();
    total += run377();
    total += run378();
    total += run379();
    total += run380();
    total += run381();
    total += run382();
    total += run383();
    total += run384();
    total += run385();
    total += run386();
    total += run387();
    total += run388();
    total += run389();
    total += run390();
    total += run391();
    total += run392();
    total += run393();
    total += run394();
    total += run395();
    total += run396();
    total += run397();
    total += run398();
    total += run399();
    return total;
}

function chunk4() returns int {
    int total = 0;
    total += run400();
    total += run401();
    total += run402();
    total += run403();
    total += run404();
    total += run405();
    total += run406();
    total += run407();
    total += run408();
    total += run409();
    total += run410();
    total += run411();
    total += run412();
    total += run413();
    total += run414();
    total += run415();
    total += run416();
    total += run417();
    total += run418();
    total += run419();
    total += run420();
    total += run421();
    total += run422();
    total += run423();
    total += run424();
    total += run425();
    total += run426();
    total += run427();
    total += run428();
    total += run429();
    total += run430();
    total += run431();
    total += run432();
    total += run433();
    total += run434();
    total += run435();
    total += run436();
    total += run437();
    total += run438();
    total += run439();
    total += run440();
    total += run441();
    total += run442();
    total += run443();
    total += run444();
    total += run445();
    total += run446();
    total += run447();
    total += run448();
    total += run449();
    total += run450();
    total += run451();
    total += run452();
    total += run453();
    total += run454();
    total += run455();
    total += run456();
    total += run457();
    total += run458();
    total += run459();
    total += run460();
    total += run461();
    total += run462();
    total += run463();
    total += run464();
    total += run465();
    total += run466();
    total += run467();
    total += run468();
    total += run469();
    total += run470();
    total += run471();
    total += run472();
    total += run473();
    total += run474();
    total += run475();
    total += run476();
    total += run477();
    total += run478();
    total += run479();
    total += run480();
    total += run481();
    total += run482();
    total += run483();
    total += run484();
    total += run485();
    total += run486();
    total += run487();
    total += run488();
    total += run489();
    total += run490();
    total += run491();
    total += run492();
    total += run493();
    total += run494();
    total += run495();
    total += run496();
    total += run497();
    total += run498();
    total += run499();
    return total;
}

public function main() {
    int total = 0;
    total += chunk0();
    total += chunk1();
    total += chunk2();
    total += chunk3();
    total += chunk4();
    io:println(total); // @output 4500
    panic error("stop listeners"); // @panic
}
