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

// `x: 1` rules out `B` (and `D`), so `A` (and `C`) is selected. Structured key
// values are folded from the list and mapping constructors resolved for it, so
// equal keys are reported as duplicates (spec 6.7.3).
const int[] ONE = [1];

type K record {|
    int a;
    int b = 0;
|};

type ListRow record {|
    readonly int[] k;
|};

type MapRow record {|
    readonly K k;
|};

type A record {|
    table<ListRow> key(k) t;
    int x;
|};

type B record {|
    table<ListRow> key(k) t;
    string x;
|};

type C record {|
    table<MapRow> key(k) t;
    int x;
|};

type D record {|
    table<MapRow> key(k) t;
    string x;
|};

function listKeys() {
    A|B _ = {t: table [{k: [1, 2]}, {k: [1, 2]}], x: 1}; // @error
}

function spreadKeys() {
    A|B _ = {t: table [{k: [...ONE]}, {k: [1]}], x: 1}; // @error
}

function defaultedKeys() {
    C|D _ = {t: table [{k: {a: 1}}, {k: {a: 1, b: 0}}], x: 1}; // @error
}

public function main() {
    listKeys();
    spreadKeys();
    defaultedKeys();
}
