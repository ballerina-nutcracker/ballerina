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

function item(xml<xml:Element> receiver, byte index) returns xml:Element|xml<never> {
    return receiver[index];
}

public function main() {
    xml<xml:Element> receiver = xml `<a/><b/>`;
    io:println(item(receiver, 1)); // @output <b/>
    io:println(item(receiver, 2).length()); // @output 0
}
