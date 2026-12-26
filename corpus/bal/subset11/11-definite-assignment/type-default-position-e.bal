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

type Reader function () returns int;

service class Holder {
    record {|
        Reader read = function () returns int {
            int x;
            return x; // @error
        };
    |} content = {read: () => 1};

    resource function get value() returns int {
        int x;
        return x; // @error
    }
}

class Generator {
    public isolated function next() returns record {| record {| int a; |} value; |}? => ();
}

annotation record {|
    Reader read = function () returns int {
        int x;
        return x; // @error
    };
|} reads on type;

function positions() {
    final int x;
    [record {| int a = x; |}] inTuple = [{a: 1}]; // @error
    [int, record {| int a = x; |}...] inRest = [1]; // @error
    record {| record {| int a = x; |} f; |} inField = {f: {a: 1}}; // @error
    record {| int f; record {| int a = x; |}...; |} inRestField = {f: 1}; // @error
    object { record {| int a = x; |} f; }? inObject = (); // @error
    readonly & record {| int a = x; |} inIntersection = {a: 1}; // @error
    stream<int, error<record {| int a = x; |}>?>? inCompletion = (); // @error
    table<record {| readonly int k; |}> key<record {| int a = x; |}>? inKey = (); // @error
    var inNew = new stream<record {| int a = x; |}>(new Generator()); // @error
    io:println(inTuple, inRest, inField, inRestField, inObject is (), inIntersection, inCompletion is (),
            inKey is (), inNew is any);
}

int late;

service on new http:Listener(0) {
    private Reader read = () => 1;
    private int first;

    function init() {
        self.first = self.read(); // @error
        io:println(combine(inner())); // @error
    }

    resource function get value() returns int {
        int x;
        return x; // @error
    }
}

function inner() returns int => late;

function combine(int n) returns int => n + late;

function init() {
    late = 1;
}

public function main() {
}
