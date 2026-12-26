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

import ballerina/http;
import ballerina/io;

type Config record {|
    function () returns int read;
|};

type Reader function () returns int;

annotation Config settings on function, object function, return, field;

// An annotation value that the module can't read is not kept, but its function bodies are checked.
@settings {
    read: function () returns int {
        int x;
        return x; // @error
    }
}
function annotated() returns @settings {
    read: function () returns int {
        int x;
        return x; // @error
    }
} int {
    return 1;
}

class Annotated {
    @settings {
        read: function () returns int {
            int x;
            return x; // @error
        }
    }
    int value = 1;

    @settings {
        read: function () returns int {
            int x;
            return x; // @error
        }
    }
    function method() returns int => 1;
}

function inBodies() {
    int late;
    while true {
        record {|
            @settings {
                read: function () returns int {
                    int x;
                    return x; // @error
                }
            }
            int value;
        |} local = {value: 1};
        io:println(local);
        break;
    }
    late = 1;
    io:println(late);
}

service service object {
    *http:Service;
    record {|
        Reader read = function () returns int {
            int x;
            return x; // @error
        };
    |} content;
} / on new http:Listener(0) {
    record {| Reader read; |} content = {read: () => 1};
}

public function main() {
    io:println(annotated(), new Annotated().method());
    inBodies();
}
