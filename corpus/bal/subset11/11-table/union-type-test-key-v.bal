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

// The key values of a table constructor are folded once its inherent type is
// selected, so a type test key folds to its value and the keys stay distinct.
type R record {|
    readonly boolean k;
|};

type A record {|
    table<R> key(k) t;
    int x;
|};

type B record {|
    table<R> key(k) t;
    string x;
|};

public function main() {
    A|B v = {t: table [{k: 1 is int}, {k: "a" is int}], x: 1};
    io:println(v); // @output {"t":[{"k":true},{"k":false}],"x":1}
}
