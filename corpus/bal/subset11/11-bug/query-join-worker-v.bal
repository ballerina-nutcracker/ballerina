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

function observe(future<int> f) returns int {
    return f is future<int> ? 1 : 2;
}

// A join collection is evaluated once, so it may reference a worker once.
public function main() {
    worker expressionWorker returns int {
        return 1;
    }
    worker actionWorker returns int {
        return 1;
    }
    int[] result = from int i in [1, 2]
        join int j in [observe(expressionWorker)] on i equals j
        select j;
    io:println(result); // @output [1]

    from int i in [1, 2]
        join int j in [observe(actionWorker)] on i equals j
        do {
            io:println(j); // @output 1
        };
}
