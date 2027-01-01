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
|};

type Partial record {|
    int size?;
|};

type Failure error<Options>;

class Box {
    int content = 1;

    function open() returns int => self.content;
}

final int late;

isolated function initialSize() returns int => late;

function (int) returns int stored = function (int n) returns int => n;

// Each of these may run code of this module, before the variable itself is initialized.
int called = initialSize(); // @error
function () returns int reference = initialSize; // @error
int throughValue = stored(1); // @error
Options omitted = {}; // @error
Partial partial = {size: 1};
Options spread = {...partial}; // @error
Failure failure = error("failed"); // @error
Box box = new; // @error

int? early = ();

function init() {
    Options o = {}; // @error
    future<int> f = start stored(1); // @error
    future<int> g = start initialSize(); // @error
    Box? b = new Box(); // @error
    io:println(o, f, g, b);
    late = 1;
}

public function main() {
    io:println(called, reference(), throughValue, omitted, spread, failure, box.open(), early);
}
