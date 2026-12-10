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
// @productions byte-array-literal module-const-decl tuple-type-descriptor
import ballerina/io;

// Restriction (#2046): the literal is typed byte[1] in a const-expr unless the
// contextually expected type is a subtype of readonly.
const [171] C = base16 `AB`; // @error byte[1] is not a subtype of [171]

public function main() {
    io:println(C);
}
