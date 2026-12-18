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

class BitFn {
    function init(function (int) returns 0|1 callback, int marker) {
        var _ = callback;
        var _ = marker;
    }

    function kind() returns string {
        return "BitFn";
    }
}

class StrFn {
    function init(function (string) returns string callback, int marker) {
        var _ = callback;
        var _ = marker;
    }

    function kind() returns string {
        return "StrFn";
    }
}

public function main() {
    BitFn|StrFn f = new (v => v == 1 ? v : 0, 1);
    io:println(f.kind()); // @output BitFn
}
