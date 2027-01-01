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

// A key field of an inferred row type is not declared readonly in the rows, so its
// type is the broad type of its values (spec 6.7.2, 6.7.3): any int is a valid key.
public function main() {
    var t = table key(id) [{id: 1, name: "a"}, {id: 2, name: "b"}];
    io:println(t[3]); // @output
    int k = 2;
    io:println(t[k]); // @output {"id":2,"name":"b"}
}
