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
    xml trailing = xml `a<!--c--> `;
    io:println("[", trailing.strip(), "]"); // @output [a ]
    io:println(trailing.strip().length()); // @output 1
    xml leading = xml ` <?p?>b`;
    io:println("[", leading.strip(), "]"); // @output [ b]
    xml mixed = xml `<e/> <!--c--> x <!--d--> <f/>`;
    io:println("[", mixed.strip(), "]"); // @output [<e/>  x  <f/>]
    xml whitespaceOnly = xml `<e/> <!--c--> <?p?> <f/>`;
    io:println("[", whitespaceOnly.strip(), "]"); // @output [<e/><f/>]
    xml concatenated = xml `a` + xml `<!--c-->` + xml ` `;
    io:println("[", concatenated.strip(), "]"); // @output [a ]
}
