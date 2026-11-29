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

// A builtin type name as an operand of a conditional expression is that type's typedesc, with or
// without spaces around the colon.
public function main() {
    boolean c = true;
    boolean d = false;
    typedesc<anydata> t1 = c ? int : string;
    typedesc<anydata> t2 = d ? int : string;
    typedesc<anydata> t3 = c ? int:string;
    typedesc<anydata> t4 = d ? int:string;
    typedesc<anydata> t5 = d ? boolean:decimal;
    typedesc<anydata> t6 = c ? float : boolean;
    io:println(t1 is typedesc<int>, " ", t1 is typedesc<string>); // @output true false
    io:println(t2 is typedesc<int>, " ", t2 is typedesc<string>); // @output false true
    io:println(t3 is typedesc<int>, " ", t3 is typedesc<string>); // @output true false
    io:println(t4 is typedesc<int>, " ", t4 is typedesc<string>); // @output false true
    io:println(t5 is typedesc<boolean>, " ", t5 is typedesc<decimal>); // @output false true
    io:println(t6 is typedesc<float>, " ", t6 is typedesc<boolean>); // @output true false
}
