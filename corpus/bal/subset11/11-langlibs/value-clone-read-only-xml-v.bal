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
import ballerina/lang.'xml as xmllib;

// cloneReadOnly of xml constructs read-only copies of its mutable items
// (spec 5.9.2.2); immutability is deep (spec 5.1.2).
public function main() {
    xml element = xml `<p id="1">text<!--c--></p>`;
    xml & readonly elementRo = element.cloneReadOnly();
    io:println(elementRo); // @output <p id="1">text<!--c--></p>
    io:println(elementRo == element); // @output true
    io:println(elementRo === element); // @output false
    any ae = elementRo;
    io:println(ae is xml & readonly); // @output true
    io:println(element is readonly); // @output false
    if elementRo is xmllib:Element {
        io:println(elementRo.getChildren() is readonly); // @output true
        io:println(elementRo.getAttributes() is readonly); // @output true
    }

    xml sequence = xmllib:createElement("a") + xml `<!--b-->`;
    xml & readonly sequenceRo = sequence.cloneReadOnly();
    io:println(sequenceRo); // @output <a/><!--b-->
    any aseq = sequenceRo;
    io:println(aseq is xml & readonly); // @output true
    foreach xml item in sequenceRo {
        io:println(item is readonly); // @output true
                                      // @output true
    }

    xml instruction = xmllib:createProcessingInstruction("t", "d");
    any ai = instruction.cloneReadOnly();
    io:println(ai is xmllib:ProcessingInstruction & readonly); // @output true

    xml & readonly text = xml `hello`;
    io:println(text.cloneReadOnly() === text); // @output true
}
