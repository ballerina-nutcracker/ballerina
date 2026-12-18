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

type RI record {|
    readonly int k;
    string v;
|};

type RB record {|
    readonly byte k;
    string v;
|};

type RS record {|
    readonly string k;
    string v;
|};

type RBool record {|
    readonly boolean k;
    string v;
|};

type RF record {|
    readonly float k;
    string v;
|};

type RN record {|
    readonly int? k;
    string v;
|};

type RU record {|
    readonly int|string|float|boolean|() k;
    string v;
|};

type RD record {|
    readonly decimal k;
    string v;
|};

type RT record {|
    readonly int a;
    readonly string b;
    string v;
|};

function look(table<map<anydata>> key<anydata> t, anydata k) returns map<anydata>? => t[k];

// A member access on a keyed table finds the member whose key value is DeepEquals
// to the key (spec 5.4.3, 5.9.3, 6.11). Positive and negative zero have the same
// shape and every NaN is the same value (spec 5.2.4); values of different basic
// types are never equal (spec 5.9.3).
public function main() {
    table<RI> key(k) ti = table [{k: 1, v: "one"}, {k: -2, v: "minus two"}];
    io:println(ti[1]); // @output {"k":1,"v":"one"}
    io:println(ti[-2]); // @output {"k":-2,"v":"minus two"}
    io:println(ti[3] is ()); // @output true
    byte b = 1;
    io:println(ti[b]); // @output {"k":1,"v":"one"}

    table<RB> key(k) tb = table [{k: 255, v: "max"}];
    io:println(tb[255]); // @output {"k":255,"v":"max"}

    table<RS> key(k) ts = table [{k: "a", v: "A"}, {k: "", v: "empty"}];
    io:println(ts["a"]); // @output {"k":"a","v":"A"}
    io:println(ts[""]); // @output {"k":"","v":"empty"}
    io:println(ts["A"] is ()); // @output true

    table<RBool> key(k) tbool = table [{k: true, v: "T"}];
    io:println(tbool[true]); // @output {"k":true,"v":"T"}
    io:println(tbool[false] is ()); // @output true

    table<RF> key(k) tf = table [{k: -0.0, v: "zero"}, {k: float:NaN, v: "nan"}, {k: 1.5, v: "one and a half"}];
    io:println(tf[0.0]); // @output {"k":-0.0,"v":"zero"}
    io:println(tf[-0.0]); // @output {"k":-0.0,"v":"zero"}
    io:println(tf[0.0 / 0.0]); // @output {"k":NaN,"v":"nan"}
    io:println(tf[1.5]); // @output {"k":1.5,"v":"one and a half"}
    io:println(tf[2.5] is ()); // @output true

    table<RN> key(k) tn = table [{k: (), v: "nil"}, {k: 5, v: "five"}];
    io:println(tn[()]); // @output {"k":null,"v":"nil"}
    io:println(tn[5]); // @output {"k":5,"v":"five"}

    table<RU> key(k) tu = table [{k: 1, v: "int"}, {k: "1", v: "string"}, {k: 1.0, v: "float"}, {k: true, v: "boolean"}, {k: (), v: "nil"}];
    io:println(tu[1]); // @output {"k":1,"v":"int"}
    io:println(tu["1"]); // @output {"k":"1","v":"string"}
    io:println(tu[1.0]); // @output {"k":1.0,"v":"float"}
    io:println(tu[true]); // @output {"k":true,"v":"boolean"}
    io:println(tu[()]); // @output {"k":null,"v":"nil"}
    io:println(tu[false] is ()); // @output true

    // Through a wider static type the key may belong to another basic type, which never matches.
    io:println(look(ti, 1)); // @output {"k":1,"v":"one"}
    io:println(look(ti, 1.0) is ()); // @output true
    io:println(look(ti, 1d) is ()); // @output true
    io:println(look(ti, "1") is ()); // @output true
    io:println(look(ti, [1]) is ()); // @output true
    io:println(look(tf, 0.0)); // @output {"k":-0.0,"v":"zero"}
    io:println(look(tf, 0) is ()); // @output true
    io:println(look(tu, 1.0)); // @output {"k":1.0,"v":"float"}

    // Decimal and multi-field keys use the generic implementation; lookups behave the same.
    table<RD> key(k) td = table [{k: 1.00d, v: "one"}];
    io:println(td[1d]); // @output {"k":1.00,"v":"one"}
    table<RT> key(a, b) tt = table [{a: 1, b: "x", v: "1x"}];
    io:println(tt[1, "x"]); // @output {"a":1,"b":"x","v":"1x"}

    // Filler values of a fixed-length list are empty tables of the member type.
    table<RI> key(k)[1] fixed = [];
    io:println(fixed[0][1] is ()); // @output true

    // Tables built at runtime from a type, and clones, look up the same way.
    table<RI> key(k) cloned = ti.clone();
    io:println(cloned[-2]); // @output {"k":-2,"v":"minus two"}
    table<RF> key(k)|error converted = ti.cloneWithType();
    if converted is table<RF> key(k) {
        io:println(converted[1.0]); // @output {"k":1.0,"v":"one"}
    }
    json j = [{k: "a", v: "A"}];
    table<RS> key(k)|error fromJson = j.fromJsonWithType();
    if fromJson is table<RS> key(k) {
        io:println(fromJson["a"]); // @output {"k":"a","v":"A"}
    }
    table<RI> key(k)[] grown = [];
    grown[1] = ti;
    io:println(grown[0][1] is ()); // @output true
}
