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

type A client object {
    resource function get foo() returns string;
};

type Items client object {
    *A;
    resource function get items/[byte id]() returns int;
    resource function get files/[string... path]() returns int;
    resource function post items(int value) returns int;
};

client class ItemsImpl {
    *Items;

    resource function get foo() returns string {
        return "foo";
    }

    resource function get items/[byte id]() returns int {
        return id;
    }

    resource function get files/[string... path]() returns int {
        return path.length();
    }

    resource function post items(int value) returns int {
        return value + 1;
    }
}

// Client resource access through an object type selects by path (#1799).
function use(Items c) {
    string foo = c->/foo;
    io:println(foo); // @output foo
    byte b = 3;
    int item = c->/items/[b];
    io:println(item); // @output 3
    int files = c->/files/a/b;
    io:println(files); // @output 2
    int posted = c->/items.post(41);
    io:println(posted); // @output 42
}

public function main() {
    use(new ItemsImpl());
}
