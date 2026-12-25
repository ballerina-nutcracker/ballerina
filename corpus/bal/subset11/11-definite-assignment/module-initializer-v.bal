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

type Options record {|
    int size = initialSize();
    int bound = 10;
|};

type Partial record {|
    int size;
    int bound?;
|};

final int late;
int base = 2;

// Imported code reads no variable of this module.
string hex = base.toHexString();

// A function defined in the initializer may run at once: it is checked from what the initializer may read.
int[] scaled = [1, 2].map(function (int n) returns int => n * base);

// The default defined in this module does not run when the field is given.
Options given = {size: 3};
Partial partial = {size: 4};
Options spread = {...partial};

// A later initializer is run first when it is referred to.
int sum = after + 1;
int after = 5;

function (int) returns int stored = function (int n) returns int => n + base;

// Referring to a variable that holds a function does not call it.
function (int) returns int alias = stored;

function init() {
    if base > 1 {
        late = 2;
    } else {
        late = 0;
    }
    // Every variable of the module is initialized here.
    io:println(initialSize()); // @output 2
    io:println(alias(1)); // @output 3
}

isolated function initialSize() returns int => late;

public function main() {
    io:println(hex, " ", scaled); // @output 2 [2,4]
    io:println(given, " ", spread); // @output {"size":3,"bound":10} {"size":4,"bound":10}
    io:println(sum); // @output 6
}
