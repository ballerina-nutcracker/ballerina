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

type Info record {| int code; |};

annotation Info info on type;

@deprecated
enum Color {
    RED,
    GREEN
}

@info {code: 5}
@display {label: "Size", iconPath: "size.svg"}
@deprecated
public enum Size {
    SMALL = "s",
    LARGE = "l"
}

public function main() {
    Color c = RED;
    io:println(c); // @output RED
    Size s = LARGE;
    io:println(s); // @output l
    Info? i = Size.@info;
    io:println(i); // @output {"code":5}
}
