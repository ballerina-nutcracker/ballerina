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

type A error<record {| int code; int extra; |}>;
type B error<record {| int code; string note; |}>;

public function main() {
    A|B x = error A("a", code = 1, extra = 2);
    if x !is B {
        var error(code = c, ...r) = x; // @error rest binding pattern on a non-atomic type is not supported
        io:println(c); // @output 1
        io:println(r); // @output {"extra":2}
    }
}
