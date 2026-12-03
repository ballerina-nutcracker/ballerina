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
    xml:Element first = xml `<a/>`;
    xml x = first + xml `<b/>text<!--note--><?p data?>`;
    io:println(x[0] === first); // @output true
    io:println(x[1]); // @output <b/>
    io:println(x[2]); // @output text
    io:println(x[3]); // @output <!--note-->
    io:println(x[4]); // @output <?p data?>
    io:println((x.<a|b>)[0]); // @output <a/>
    io:println(x[5].length()); // @output 0
    io:println(x[9223372036854775807].length()); // @output 0
    xml<never> empty = xml ``;
    io:println(empty[0].length()); // @output 0
}
