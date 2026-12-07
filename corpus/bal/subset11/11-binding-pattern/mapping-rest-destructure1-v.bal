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

type Person record {|
    string name;
    int age;
    string city;
|};

public function main() {
    string n = "";
    record {| int age; string city; |} rest = {age: 0, city: ""};
    Person p = {name: "Ann", age: 30, city: "Oslo"};
    {name: n, ...rest} = p;
    io:println(n, " ", rest); // @output Ann {"age":30,"city":"Oslo"}
}
