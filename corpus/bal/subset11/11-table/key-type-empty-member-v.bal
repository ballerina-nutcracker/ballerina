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

type R record {|
    readonly int id;
    string v;
|};

// The second member of the row type is empty, since its required field has type never, so its id need not be anydata.
public function main() {
    table<R|record {| readonly error id; never v; |}> key(id) t = table [{id: 2, v: "b"}];
    io:println(t); // @output [{"id":2,"v":"b"}]
    io:println(t[2]); // @output {"id":2,"v":"b"}
}
