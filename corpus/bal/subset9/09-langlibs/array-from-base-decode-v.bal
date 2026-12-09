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
    string b64 = "SGVsbG8=";
    var decoded = array:fromBase64(b64);
    io:println(decoded); // @output [72,101,108,108,111]

    string hex = "48656c6c6f";
    var decodedHex = array:fromBase16(hex);
    io:println(decodedHex); // @output [72,101,108,108,111]

    // error cases
    string badB64 = "SGVsbG8--";
    var decodedBad = array:fromBase64(badB64);
    io:println(decodedBad); // @output error("failed to decode base64 string")

    string badHex = "48656c6c6f==";
    var decodedBadHex = array:fromBase16(badHex);
    io:println(decodedBadHex); // @output error("failed to decode base16 string")
}
