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

type Items client object {
    resource function get items/[byte id]() returns int;
    resource function post items(int value) returns int;
};

function use(Items c) {
    int a = c->/missing; // @error
    int b = c->/items/["x"]; // @error
    int c2 = c->/items/[300]; // @error
    int e = c->/items.put(1); // @error
    _ = [a, b, c2, e];
}

public function main() {
}
