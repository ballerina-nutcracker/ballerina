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

readonly class Tagged {
    int tag = 1;

    isolated function get() returns int {
        return self.tag;
    }
}

isolated class B {
    isolated function get() returns int {
        return 2;
    }
}

class C {
    final isolated function () returns int get = isolated function () returns int {
        return 3;
    };
}

function run(isolated function () returns int f) returns int {
    return f();
}

// The type test leaves B|C. The get of B is a method of an isolated object, and the get of C is a field of an
// isolated function type.
function getUntagged(Tagged|B|C x) returns int {
    if x !is Tagged {
        return run(x.get);
    }
    return 0;
}

public function main() {
    io:println(getUntagged(new B())); // @output 2
    io:println(getUntagged(new C())); // @output 3
    io:println(getUntagged(new Tagged())); // @output 0
}
