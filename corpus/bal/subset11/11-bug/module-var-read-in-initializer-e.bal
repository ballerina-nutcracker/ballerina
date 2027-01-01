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

int before = value; // @error

int value;
int other = value + 1; // @error
int[] list = [value]; // @error
int[] query = from int i in [1, 2]
    select i + value; // @error
configurable int config = value; // @error

function () returns int stored = function () returns int => value; // @error
int called = call(function () returns int { // @error
    return value; // @error
});

final int count;

type Info record {|
    int n;
|};

type Getter record {|
    isolated function () returns int get;
|};

annotation Info info on type, class, parameter;
annotation Getter getter on type;

@info {n: count} // @error
type Annotated record {||};

@getter {
    get: isolated function () returns int {
        return count; // @error
    }
}
type AnnotatedWithFunction record {||};

@info {n: count} // @error
class AnnotatedClass {
}

function annotatedParameter(@info {n: count} int param) returns int => param; // @error

function init() {
    value = 5;
    count = 6;
}

function call(function () returns int f) returns int => f();

public function main() {
    Annotated & AnnotatedWithFunction annotated = {};
    AnnotatedClass _ = new;
    io:println(before, other, list, query, config, stored(), called, annotated, annotatedParameter(1));
}
