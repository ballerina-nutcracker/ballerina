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
import testorg/crossmoduleobjecttyperesource.api;

// An object type including an imported object type gets its resources.
type Counted client object {
    *api:Items;
    resource function get count() returns int;
};

client class CountedImpl {
    *Counted;

    resource function get name() returns string {
        return "main";
    }

    resource function get items/[byte id]() returns int {
        return id * 2;
    }

    resource function get files/[string... path]() returns int {
        return path.length() * 10;
    }

    resource function post items(int value) returns int {
        return value - 1;
    }

    resource function get count() returns int {
        return 7;
    }
}

// Client resource access through an imported object type selects by path.
function use(api:Items c) {
    string name = c->/name;
    io:println(name);
    int item = c->/items/[3];
    io:println(item);
    int files = c->/files/a/b;
    io:println(files);
    int posted = c->/items.post(41);
    io:println(posted);
}

public function main() {
    use(new api:ItemsImpl());
    // @output api
    // @output 3
    // @output 2
    // @output 42
    CountedImpl counted = new;
    use(counted);
    // @output main
    // @output 6
    // @output 20
    // @output 40
    Counted c = counted;
    int count = c->/count;
    io:println(count); // @output 7
    int item = c->/items/[4];
    io:println(item); // @output 8
}
