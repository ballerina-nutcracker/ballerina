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

type E error<record {| int code; boolean again; |}>;

public function main() {
    E e = error E("e", code = 1, again = true);
    string m = "";
    int c = 0;
    record {| boolean again; |} r = {again: false};
    error(m, code = c, ...r) = e;
    io:println(m, c, r); // @output e1{"again":true}
    map<anydata> all = {};
    error(...all) = e;
    all["x"] = [1];
    io:println(all); // @output {"code":1,"again":true,"x":[1]}
    record {| boolean again?; anydata...; |} open = {};
    [error(code = c, ...open)] = [e];
    io:println(c, open); // @output 1{"again":true}
}
