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

isolated int counter = 0;

// Targets that are lock locals or wildcards are not defined outside the lock.
public function main() {
    lock {
        int x = 0;
        string s = "";
        [x, s] = [counter, "a"];
        {a: x, b: _} = {a: counter + 1, b: 2};
        [_, s] = [1, "b"];
        counter = x;
        io:println(x, s); // @output 1b
    }
}
