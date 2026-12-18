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

final int[] nums = [1, 2];

class Counter {
    function init() {
    }

    function next() returns int {
        return 1;
    }
}

type F1 isolated function (Counter c, int x = c.next()); // @error invocation of a non-isolated function

type F2 isolated function (Counter c = new); // @error non isolated initialization

type F3 isolated function (function () returns int f, int x = f()); // @error invocation of a non-isolated function

type F4 isolated function (int[] a = nums); // @error access of mutable variable

public function main() {
}
