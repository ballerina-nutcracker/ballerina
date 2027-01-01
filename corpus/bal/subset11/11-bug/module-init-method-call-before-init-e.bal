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

import ballerina/auth;
import ballerina/io;

int value;

isolated class Local {
    *auth:ListenerBasicAuthProvider;
    public isolated function authenticate(string credential) returns auth:UserDetails|auth:Error {
        return {username: credential};
    }
}

client class Cl {
    remote function get() returns int {
        return value;
    }

    resource function get path() returns int {
        return value;
    }
}

final auth:ListenerBasicAuthProvider provider = new Local(); // @error

function init() {
    auth:UserDetails|auth:Error d = provider.authenticate("x"); // @error
    io:println(d is auth:UserDetails);
    var use = function (Cl cl) {
        int a = cl->get(); // @error
        int b = cl->/path; // @error
        io:println(a, b);
    };
    value = 5;
    use(new);
}

public function main() {
    io:println(value);
}
