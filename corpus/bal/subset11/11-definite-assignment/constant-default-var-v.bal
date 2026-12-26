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

public function main() {
    io:println(makeOptions(), count); // @output {"size":10}3
    io:println(sizes); // @output [11,12]
    io:println(failure.message()); // @output failed
}
