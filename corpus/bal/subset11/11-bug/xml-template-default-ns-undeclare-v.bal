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
import ballerina/lang.'xml;

public function main() returns error? {
    xml n = xml `<a xmlns="urn:u"><b xmlns=""/></a>`;
    io:println(n); // @output <a xmlns="urn:u"><b xmlns=""/></a>
    io:println(n/<b>); // @output <b xmlns=""/>
    xml:Element b = <xml:Element>(<xml:Element>n).getChildren();
    io:println(b.getName()); // @output b
    io:println(b.getAttributes()); // @output {"{http://www.w3.org/2000/xmlns/}xmlns":""}
    io:println(n == check xml:fromString("<a xmlns=\"urn:u\"><b xmlns=\"\"/></a>")); // @output true

    xml nested = xml `<a xmlns="urn:u"><b xmlns=""><c/></b></a>`;
    io:println(nested); // @output <a xmlns="urn:u"><b xmlns=""><c/></b></a>
    io:println(nested/**/<c>); // @output <c/>

    xml top = xml `<b xmlns=""/>`;
    io:println(top); // @output <b xmlns=""/>
    io:println((<xml:Element>top).getName()); // @output b

    undeclareBlockDefault();
}

function undeclareBlockDefault() {
    xmlns "urn:m";
    xml blockDefault = xml `<b xmlns=""><c/></b>`;
    io:println(blockDefault); // @output <b xmlns=""><c/></b>
    io:println((<xml:Element>blockDefault).getName()); // @output b
}
