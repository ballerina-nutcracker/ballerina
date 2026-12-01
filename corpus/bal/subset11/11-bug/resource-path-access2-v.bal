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

client class Items {
    resource function get items/[int id]() returns int {
        return id;
    }
}

// Client resource access through an inline object type descriptor.
function inlineParam(client object { resource function get items/[int id]() returns int; } p) returns int {
    return p->/items/[9];
}

type Base client object {
    resource function get name() returns string|int;
};

// The own declaration narrows the included one's return type, and overrides it.
type Narrowed client object {
    resource function get name() returns string;
    *Base;
};

client class NarrowedImpl {
    resource function get name() returns string {
        return "narrowed";
    }
}

public function main() {
    io:println(inlineParam(new Items())); // @output 9
    client object { resource function get items/[int id]() returns int; } local = new Items();
    int fromLocal = local->/items/[4];
    io:println(fromLocal); // @output 4

    Narrowed e = new NarrowedImpl();
    string n = e->/name;
    io:println(n); // @output narrowed
}
