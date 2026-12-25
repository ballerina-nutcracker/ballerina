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

int value;

class It {
    public function next() returns record {| int value; |}? {
        return {value: value};
    }
}

class Coll {
    *object:Iterable;
    public function iterator() returns object { public function next() returns record {| int value; |}?; } {
        return new It();
    }
}

final Coll c = new; // @error

function init() {
    foreach int v in c { // @error
        io:println(v);
        break;
    }
    foreach int v in <Coll>c { // @error
        io:println(v);
        break;
    }
    foreach int v in (c) { // @error
        io:println(v);
        break;
    }
    var iterate = function (Coll coll) {
        foreach int v in coll { // @error
            io:println(v);
            break;
        }
    };
    value = 5;
    iterate(c);
}

public function main() {
    io:println(value);
}
