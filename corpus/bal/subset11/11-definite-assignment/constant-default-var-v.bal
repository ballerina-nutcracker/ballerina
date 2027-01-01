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
    int size = 10;
|};

type Failure error<Options>;

// A constant default runs no code, so a module initializer may rely on it. The type of these variables is inferred, so
// their initializers are resolved before the defaults of the module are.
int count = 3;
var makeOptions = function () returns Options {
    return {};
};
var sizes = [1, 2].map(function (int i) returns int {
    Options o = {};
    return o.size + i;
});
var failure = error Failure("failed");
var withDefault = function (Options o = {}, Failure f = error("default"), Options[] more = [{}]) returns string {
    return string `${o.size} ${f.message()} ${more[0].size}`;
};

class Holder {
    int size;

    function init() {
        // The defaults of record types that are written in a body belong to that body.
        var inline = function (record {| int size = 5; |} r = {}, record {| Options[] all = [{}]; |} q = {}) returns int
            => r.size + q.all[0].size;
        self.size = inline();
    }

    function get(Options o = {}) returns int => o.size + self.size;
}

int late;

function init() {
    var inline = function (record {| int size = 5; |} r = {}, record {| Options[] all = [{}]; |} q = {}) returns int
        => r.size + q.all[0].size;
    int size = [inline].length();
    late = size;
}

service class Service {
    Options options = {};

    function get(Options o = {}) returns int => o.size + late;
}

public function main() {
    io:println(makeOptions(), count); // @output {"size":10}3
    io:println(sizes); // @output [11,12]
    io:println(failure.message()); // @output failed
    io:println(withDefault()); // @output 10 default 10
    io:println(new Holder().get()); // @output 25
    io:println(new Service().get()); // @output 11
}
