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

function isReadonly(any value) returns boolean {
    return value is readonly;
}

public function main() {
    map<int> & readonly plain = map from int x in [1, 2] select [x.toString(), x];
    io:println(isReadonly(plain), plain); // @output true{"1":1,"2":2}

    map<int[]> & readonly lists = map from int x in [1, 2] select [x.toString(), [x]];
    io:println(isReadonly(lists), isReadonly(lists["1"]), lists); // @output truetrue{"1":[1],"2":[2]}

    map<int> & readonly joined = map from int x in [1, 2]
        join int y in [2, 3] on x equals y
        select [x.toString(), y];
    io:println(isReadonly(joined), joined); // @output true{"2":2}

    (map<int> & readonly)|error unique = map from int x in [1, 2]
        select [x.toString(), x]
        on conflict error("duplicate");
    io:println(unique is map<int> & readonly, unique); // @output true{"1":1,"2":2}

    (map<int> & readonly)|error duplicated = map from int x in [1, 1]
        select [x.toString(), x]
        on conflict error("duplicate");
    io:println(duplicated is error); // @output true

    map<int> mutable = map from int x in [1, 2] select [x.toString(), x];
    mutable["3"] = 3;
    io:println(isReadonly(mutable), mutable); // @output false{"1":1,"2":2,"3":3}
}
