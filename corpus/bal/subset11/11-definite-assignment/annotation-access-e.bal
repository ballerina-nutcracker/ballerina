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

type Info record {|
    int[] codes;
|};

annotation Info info on type;

int[] codes = [1];

@info {codes: codes}
type Tagged int;

typedesc<int> tagged = Tagged;

// Naming the type runs the initializer of its annotation first.
Info? direct = Tagged.@info;

// The type held by a variable may have any annotation of the module.
Info? throughValue = tagged.@info; // @error

public function main() {
    io:println(direct, throughValue);
}
