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

import ballerina/http;
import ballerina/io;

int port;
int bound;

// A service is created and attached before the init function runs.
service on new http:Listener(port) { // @error
    private int max = bound; // @error
    private int count;

    function init() {
        io:println(bound); // @error
        self.count = 0;
    }

    function describe() returns int => bound; // @error

    // Runs only for a request.
    resource function get status() returns int => bound + self.max + self.count;
}

service /other on new http:Listener(0) {
    private int total; // @error

    function init() {
        if int:fromString("1") is int {
            self.total = 0;
        }
    }
}

function init() {
    port = 9090;
    bound = 1;
}

public function main() {
}
