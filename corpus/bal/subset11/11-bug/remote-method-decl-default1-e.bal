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

int count = 0;

function next() returns int {
    return 1;
}

type Caller client object {
    remote function get(int x = count);
    remote function send(int x = "a"); // @error incompatible default value for parameter 'x'
    isolated remote function post(int x = count); // @error access of mutable variable
    remote isolated function put(int x = next()); // @error invocation of a non-isolated function
};

public function main() {
}
