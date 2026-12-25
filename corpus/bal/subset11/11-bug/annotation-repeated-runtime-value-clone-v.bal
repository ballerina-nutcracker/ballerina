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
    int[] list;
|};

annotation Info[] infos on type;

int[] mut = [1, 2];

@infos {list: mut}
@infos {list: mut}
@infos {list: [9]}
type T int;

public function main() {
    mut.push(3);
    Info[]? v = T.@infos;
    io:println(v); // @output [{"list":[1,2]},{"list":[1,2]},{"list":[9]}]
    if v is Info[] {
        foreach Info i in v {
            io:println(i is readonly); // @output true
            // @output true
            // @output true
        }
        // ImmutableClone is applied to the value of each annotation separately.
        io:println(v[0].list === v[1].list); // @output false
    }
}
