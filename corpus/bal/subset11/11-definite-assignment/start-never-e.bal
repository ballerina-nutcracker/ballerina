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

client class Remote {
    remote function halt() returns never {
        panic error("halt");
    }
}

class C {
    int value; // @error

    function init(function () returns never f) {
        future<never> _ = start f();
        io:println(self.value); // @error
    }
}

function stop() returns never {
    panic error("stop");
}

// A start completes at once, even if the call that it starts never does.
function started() {
    int x;
    future<never> _ = start stop();
    io:println(x); // @error
}

function startedRemote(Remote r) {
    int x;
    future<never> _ = start r->halt();
    io:println(x); // @error
}

public function main() {
    C _ = new (stop);
    started();
    startedRemote(new);
}
