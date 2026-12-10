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
// @productions byte-array-literal
import ballerina/io;

public function main() {
    byte[] onePad = base64 `SGk=`;
    io:println(onePad); // @output [72,105]
    byte[] twoPad = base64 `SA==`;
    io:println(twoPad); // @output [72]
    byte[] noPad = base64 `SGVs`;
    io:println(noPad); // @output [72,101,108]
    byte[] symbols = base64 `+/8=`;
    io:println(symbols); // @output [251,255]
    byte[] spaced = base64 ` S A
        =	= `;
    io:println(spaced); // @output [72]
    byte[] empty = base64 ``;
    io:println(empty.length()); // @output 0
}
