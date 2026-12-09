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
    int code;
|};

annotation Info[] infos on type;
const annotation Info[] constInfos on type;

int base = 1;

@infos {code: base}
@infos {code: 2}
type Runtime int;

@infos {code: 1}
@infos {code: 2}
type Constant int;

@constInfos {code: 1}
type Const int;

public function main() {
    Info[]? r = Runtime.@infos;
    io:println(r); // @output [{"code":1},{"code":2}]
    io:println(r is readonly); // @output true
    Info[]? c = Constant.@infos;
    io:println(c); // @output [{"code":1},{"code":2}]
    io:println(c is readonly); // @output true
    Info[]? k = Const.@constInfos;
    io:println(k); // @output [{"code":1}]
    io:println(k is readonly); // @output true
}
