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

public function main() {
    int y;
    match from int x in [1] do {
        io:println(y + x); // @error y is not initialized
    } {
        () => {
        }
    }
    ()[] inSelect = from int x in [1] select from int z in [x] do {
        io:println(y + z); // @error y is not initialized
    };
    error? cast = <error?>from int x in [1] do {
        io:println(y + x); // @error y is not initialized
    };
    foreach var _ in from int x in [1] select from int z in [x] do {
        io:println(y + z); // @error y is not initialized
    } {
    }
    from var _ in from int x in [1] select from int z in [x] do {
        io:println(y + z); // @error y is not initialized
    } do {
    };
    from int x in [1]
        let error? inLet = from int z in [x] do {
            io:println(y + z); // @error y is not initialized
        }
        do {
            io:println(inLet is ());
        };
    io:println(inSelect.length(), cast is ());
}
