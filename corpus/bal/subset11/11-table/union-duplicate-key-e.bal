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


// `x: 1` makes the mapping constructor invalid for `B`, so `A` is selected. A
// duplicate key value does not rule out a candidate (spec 6.7.2), and is then
// reported for the table constructor (spec 6.7.3).
type R record {|
    readonly int k;
|};

type A record {|
    table<R> key(k) t;
    int x;
|};

type B record {|
    table<R> key(k) t;
    string x;
|};

public function main() {
    A|B _ = {
        t: table [
            {k: 1},
            {k: 1} // @error
        ],
        x: 1
    };
}
