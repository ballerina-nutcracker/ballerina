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


isolated int counter0 = 0;

type Pair0 record {|
    int a;
    string b;
|};

function match0(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate0(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair0 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter0 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run0() returns int {
    return match0(0) + match0("a") + iterate0({a: 1}, [1, 2]);
}

isolated int counter1 = 0;

type Pair1 record {|
    int a;
    string b;
|};

function match1(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate1(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair1 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter1 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run1() returns int {
    return match1(0) + match1("a") + iterate1({a: 1}, [1, 2]);
}

isolated int counter2 = 0;

type Pair2 record {|
    int a;
    string b;
|};

function match2(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate2(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair2 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter2 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run2() returns int {
    return match2(0) + match2("a") + iterate2({a: 1}, [1, 2]);
}

isolated int counter3 = 0;

type Pair3 record {|
    int a;
    string b;
|};

function match3(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate3(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair3 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter3 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run3() returns int {
    return match3(0) + match3("a") + iterate3({a: 1}, [1, 2]);
}

isolated int counter4 = 0;

type Pair4 record {|
    int a;
    string b;
|};

function match4(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate4(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair4 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter4 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run4() returns int {
    return match4(0) + match4("a") + iterate4({a: 1}, [1, 2]);
}

isolated int counter5 = 0;

type Pair5 record {|
    int a;
    string b;
|};

function match5(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate5(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair5 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter5 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run5() returns int {
    return match5(0) + match5("a") + iterate5({a: 1}, [1, 2]);
}

isolated int counter6 = 0;

type Pair6 record {|
    int a;
    string b;
|};

function match6(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate6(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair6 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter6 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run6() returns int {
    return match6(0) + match6("a") + iterate6({a: 1}, [1, 2]);
}

isolated int counter7 = 0;

type Pair7 record {|
    int a;
    string b;
|};

function match7(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate7(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair7 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter7 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run7() returns int {
    return match7(0) + match7("a") + iterate7({a: 1}, [1, 2]);
}

isolated int counter8 = 0;

type Pair8 record {|
    int a;
    string b;
|};

function match8(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate8(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair8 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter8 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run8() returns int {
    return match8(0) + match8("a") + iterate8({a: 1}, [1, 2]);
}

isolated int counter9 = 0;

type Pair9 record {|
    int a;
    string b;
|};

function match9(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate9(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair9 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter9 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run9() returns int {
    return match9(0) + match9("a") + iterate9({a: 1}, [1, 2]);
}

isolated int counter10 = 0;

type Pair10 record {|
    int a;
    string b;
|};

function match10(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate10(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair10 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter10 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run10() returns int {
    return match10(0) + match10("a") + iterate10({a: 1}, [1, 2]);
}

isolated int counter11 = 0;

type Pair11 record {|
    int a;
    string b;
|};

function match11(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate11(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair11 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter11 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run11() returns int {
    return match11(0) + match11("a") + iterate11({a: 1}, [1, 2]);
}

isolated int counter12 = 0;

type Pair12 record {|
    int a;
    string b;
|};

function match12(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate12(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair12 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter12 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run12() returns int {
    return match12(0) + match12("a") + iterate12({a: 1}, [1, 2]);
}

isolated int counter13 = 0;

type Pair13 record {|
    int a;
    string b;
|};

function match13(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate13(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair13 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter13 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run13() returns int {
    return match13(0) + match13("a") + iterate13({a: 1}, [1, 2]);
}

isolated int counter14 = 0;

type Pair14 record {|
    int a;
    string b;
|};

function match14(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate14(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair14 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter14 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run14() returns int {
    return match14(0) + match14("a") + iterate14({a: 1}, [1, 2]);
}

isolated int counter15 = 0;

type Pair15 record {|
    int a;
    string b;
|};

function match15(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate15(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair15 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter15 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run15() returns int {
    return match15(0) + match15("a") + iterate15({a: 1}, [1, 2]);
}

isolated int counter16 = 0;

type Pair16 record {|
    int a;
    string b;
|};

function match16(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate16(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair16 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter16 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run16() returns int {
    return match16(0) + match16("a") + iterate16({a: 1}, [1, 2]);
}

isolated int counter17 = 0;

type Pair17 record {|
    int a;
    string b;
|};

function match17(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate17(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair17 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter17 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run17() returns int {
    return match17(0) + match17("a") + iterate17({a: 1}, [1, 2]);
}

isolated int counter18 = 0;

type Pair18 record {|
    int a;
    string b;
|};

function match18(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate18(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair18 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter18 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run18() returns int {
    return match18(0) + match18("a") + iterate18({a: 1}, [1, 2]);
}

isolated int counter19 = 0;

type Pair19 record {|
    int a;
    string b;
|};

function match19(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate19(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair19 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter19 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run19() returns int {
    return match19(0) + match19("a") + iterate19({a: 1}, [1, 2]);
}

isolated int counter20 = 0;

type Pair20 record {|
    int a;
    string b;
|};

function match20(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate20(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair20 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter20 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run20() returns int {
    return match20(0) + match20("a") + iterate20({a: 1}, [1, 2]);
}

isolated int counter21 = 0;

type Pair21 record {|
    int a;
    string b;
|};

function match21(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate21(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair21 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter21 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run21() returns int {
    return match21(0) + match21("a") + iterate21({a: 1}, [1, 2]);
}

isolated int counter22 = 0;

type Pair22 record {|
    int a;
    string b;
|};

function match22(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate22(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair22 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter22 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run22() returns int {
    return match22(0) + match22("a") + iterate22({a: 1}, [1, 2]);
}

isolated int counter23 = 0;

type Pair23 record {|
    int a;
    string b;
|};

function match23(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate23(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair23 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter23 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run23() returns int {
    return match23(0) + match23("a") + iterate23({a: 1}, [1, 2]);
}

isolated int counter24 = 0;

type Pair24 record {|
    int a;
    string b;
|};

function match24(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate24(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair24 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter24 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run24() returns int {
    return match24(0) + match24("a") + iterate24({a: 1}, [1, 2]);
}

isolated int counter25 = 0;

type Pair25 record {|
    int a;
    string b;
|};

function match25(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate25(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair25 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter25 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run25() returns int {
    return match25(0) + match25("a") + iterate25({a: 1}, [1, 2]);
}

isolated int counter26 = 0;

type Pair26 record {|
    int a;
    string b;
|};

function match26(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate26(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair26 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter26 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run26() returns int {
    return match26(0) + match26("a") + iterate26({a: 1}, [1, 2]);
}

isolated int counter27 = 0;

type Pair27 record {|
    int a;
    string b;
|};

function match27(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate27(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair27 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter27 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run27() returns int {
    return match27(0) + match27("a") + iterate27({a: 1}, [1, 2]);
}

isolated int counter28 = 0;

type Pair28 record {|
    int a;
    string b;
|};

function match28(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate28(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair28 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter28 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run28() returns int {
    return match28(0) + match28("a") + iterate28({a: 1}, [1, 2]);
}

isolated int counter29 = 0;

type Pair29 record {|
    int a;
    string b;
|};

function match29(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate29(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair29 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter29 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run29() returns int {
    return match29(0) + match29("a") + iterate29({a: 1}, [1, 2]);
}

isolated int counter30 = 0;

type Pair30 record {|
    int a;
    string b;
|};

function match30(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate30(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair30 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter30 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run30() returns int {
    return match30(0) + match30("a") + iterate30({a: 1}, [1, 2]);
}

isolated int counter31 = 0;

type Pair31 record {|
    int a;
    string b;
|};

function match31(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate31(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair31 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter31 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run31() returns int {
    return match31(0) + match31("a") + iterate31({a: 1}, [1, 2]);
}

isolated int counter32 = 0;

type Pair32 record {|
    int a;
    string b;
|};

function match32(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate32(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair32 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter32 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run32() returns int {
    return match32(0) + match32("a") + iterate32({a: 1}, [1, 2]);
}

isolated int counter33 = 0;

type Pair33 record {|
    int a;
    string b;
|};

function match33(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate33(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair33 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter33 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run33() returns int {
    return match33(0) + match33("a") + iterate33({a: 1}, [1, 2]);
}

isolated int counter34 = 0;

type Pair34 record {|
    int a;
    string b;
|};

function match34(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate34(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair34 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter34 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run34() returns int {
    return match34(0) + match34("a") + iterate34({a: 1}, [1, 2]);
}

isolated int counter35 = 0;

type Pair35 record {|
    int a;
    string b;
|};

function match35(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate35(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair35 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter35 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run35() returns int {
    return match35(0) + match35("a") + iterate35({a: 1}, [1, 2]);
}

isolated int counter36 = 0;

type Pair36 record {|
    int a;
    string b;
|};

function match36(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate36(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair36 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter36 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run36() returns int {
    return match36(0) + match36("a") + iterate36({a: 1}, [1, 2]);
}

isolated int counter37 = 0;

type Pair37 record {|
    int a;
    string b;
|};

function match37(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate37(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair37 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter37 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run37() returns int {
    return match37(0) + match37("a") + iterate37({a: 1}, [1, 2]);
}

isolated int counter38 = 0;

type Pair38 record {|
    int a;
    string b;
|};

function match38(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate38(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair38 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter38 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run38() returns int {
    return match38(0) + match38("a") + iterate38({a: 1}, [1, 2]);
}

isolated int counter39 = 0;

type Pair39 record {|
    int a;
    string b;
|};

function match39(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate39(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair39 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter39 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run39() returns int {
    return match39(0) + match39("a") + iterate39({a: 1}, [1, 2]);
}

isolated int counter40 = 0;

type Pair40 record {|
    int a;
    string b;
|};

function match40(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate40(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair40 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter40 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run40() returns int {
    return match40(0) + match40("a") + iterate40({a: 1}, [1, 2]);
}

isolated int counter41 = 0;

type Pair41 record {|
    int a;
    string b;
|};

function match41(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate41(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair41 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter41 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run41() returns int {
    return match41(0) + match41("a") + iterate41({a: 1}, [1, 2]);
}

isolated int counter42 = 0;

type Pair42 record {|
    int a;
    string b;
|};

function match42(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate42(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair42 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter42 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run42() returns int {
    return match42(0) + match42("a") + iterate42({a: 1}, [1, 2]);
}

isolated int counter43 = 0;

type Pair43 record {|
    int a;
    string b;
|};

function match43(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate43(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair43 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter43 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run43() returns int {
    return match43(0) + match43("a") + iterate43({a: 1}, [1, 2]);
}

isolated int counter44 = 0;

type Pair44 record {|
    int a;
    string b;
|};

function match44(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate44(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair44 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter44 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run44() returns int {
    return match44(0) + match44("a") + iterate44({a: 1}, [1, 2]);
}

isolated int counter45 = 0;

type Pair45 record {|
    int a;
    string b;
|};

function match45(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate45(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair45 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter45 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run45() returns int {
    return match45(0) + match45("a") + iterate45({a: 1}, [1, 2]);
}

isolated int counter46 = 0;

type Pair46 record {|
    int a;
    string b;
|};

function match46(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate46(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair46 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter46 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run46() returns int {
    return match46(0) + match46("a") + iterate46({a: 1}, [1, 2]);
}

isolated int counter47 = 0;

type Pair47 record {|
    int a;
    string b;
|};

function match47(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate47(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair47 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter47 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run47() returns int {
    return match47(0) + match47("a") + iterate47({a: 1}, [1, 2]);
}

isolated int counter48 = 0;

type Pair48 record {|
    int a;
    string b;
|};

function match48(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate48(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair48 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter48 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run48() returns int {
    return match48(0) + match48("a") + iterate48({a: 1}, [1, 2]);
}

isolated int counter49 = 0;

type Pair49 record {|
    int a;
    string b;
|};

function match49(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate49(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair49 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter49 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run49() returns int {
    return match49(0) + match49("a") + iterate49({a: 1}, [1, 2]);
}

isolated int counter50 = 0;

type Pair50 record {|
    int a;
    string b;
|};

function match50(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate50(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair50 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter50 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run50() returns int {
    return match50(0) + match50("a") + iterate50({a: 1}, [1, 2]);
}

isolated int counter51 = 0;

type Pair51 record {|
    int a;
    string b;
|};

function match51(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate51(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair51 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter51 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run51() returns int {
    return match51(0) + match51("a") + iterate51({a: 1}, [1, 2]);
}

isolated int counter52 = 0;

type Pair52 record {|
    int a;
    string b;
|};

function match52(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate52(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair52 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter52 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run52() returns int {
    return match52(0) + match52("a") + iterate52({a: 1}, [1, 2]);
}

isolated int counter53 = 0;

type Pair53 record {|
    int a;
    string b;
|};

function match53(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate53(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair53 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter53 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run53() returns int {
    return match53(0) + match53("a") + iterate53({a: 1}, [1, 2]);
}

isolated int counter54 = 0;

type Pair54 record {|
    int a;
    string b;
|};

function match54(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate54(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair54 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter54 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run54() returns int {
    return match54(0) + match54("a") + iterate54({a: 1}, [1, 2]);
}

isolated int counter55 = 0;

type Pair55 record {|
    int a;
    string b;
|};

function match55(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate55(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair55 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter55 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run55() returns int {
    return match55(0) + match55("a") + iterate55({a: 1}, [1, 2]);
}

isolated int counter56 = 0;

type Pair56 record {|
    int a;
    string b;
|};

function match56(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate56(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair56 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter56 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run56() returns int {
    return match56(0) + match56("a") + iterate56({a: 1}, [1, 2]);
}

isolated int counter57 = 0;

type Pair57 record {|
    int a;
    string b;
|};

function match57(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate57(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair57 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter57 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run57() returns int {
    return match57(0) + match57("a") + iterate57({a: 1}, [1, 2]);
}

isolated int counter58 = 0;

type Pair58 record {|
    int a;
    string b;
|};

function match58(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate58(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair58 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter58 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run58() returns int {
    return match58(0) + match58("a") + iterate58({a: 1}, [1, 2]);
}

isolated int counter59 = 0;

type Pair59 record {|
    int a;
    string b;
|};

function match59(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate59(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair59 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter59 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run59() returns int {
    return match59(0) + match59("a") + iterate59({a: 1}, [1, 2]);
}

isolated int counter60 = 0;

type Pair60 record {|
    int a;
    string b;
|};

function match60(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate60(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair60 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter60 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run60() returns int {
    return match60(0) + match60("a") + iterate60({a: 1}, [1, 2]);
}

isolated int counter61 = 0;

type Pair61 record {|
    int a;
    string b;
|};

function match61(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate61(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair61 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter61 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run61() returns int {
    return match61(0) + match61("a") + iterate61({a: 1}, [1, 2]);
}

isolated int counter62 = 0;

type Pair62 record {|
    int a;
    string b;
|};

function match62(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate62(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair62 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter62 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run62() returns int {
    return match62(0) + match62("a") + iterate62({a: 1}, [1, 2]);
}

isolated int counter63 = 0;

type Pair63 record {|
    int a;
    string b;
|};

function match63(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate63(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair63 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter63 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run63() returns int {
    return match63(0) + match63("a") + iterate63({a: 1}, [1, 2]);
}

isolated int counter64 = 0;

type Pair64 record {|
    int a;
    string b;
|};

function match64(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate64(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair64 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter64 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run64() returns int {
    return match64(0) + match64("a") + iterate64({a: 1}, [1, 2]);
}

isolated int counter65 = 0;

type Pair65 record {|
    int a;
    string b;
|};

function match65(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate65(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair65 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter65 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run65() returns int {
    return match65(0) + match65("a") + iterate65({a: 1}, [1, 2]);
}

isolated int counter66 = 0;

type Pair66 record {|
    int a;
    string b;
|};

function match66(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate66(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair66 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter66 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run66() returns int {
    return match66(0) + match66("a") + iterate66({a: 1}, [1, 2]);
}

isolated int counter67 = 0;

type Pair67 record {|
    int a;
    string b;
|};

function match67(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate67(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair67 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter67 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run67() returns int {
    return match67(0) + match67("a") + iterate67({a: 1}, [1, 2]);
}

isolated int counter68 = 0;

type Pair68 record {|
    int a;
    string b;
|};

function match68(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate68(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair68 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter68 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run68() returns int {
    return match68(0) + match68("a") + iterate68({a: 1}, [1, 2]);
}

isolated int counter69 = 0;

type Pair69 record {|
    int a;
    string b;
|};

function match69(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate69(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair69 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter69 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run69() returns int {
    return match69(0) + match69("a") + iterate69({a: 1}, [1, 2]);
}

isolated int counter70 = 0;

type Pair70 record {|
    int a;
    string b;
|};

function match70(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate70(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair70 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter70 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run70() returns int {
    return match70(0) + match70("a") + iterate70({a: 1}, [1, 2]);
}

isolated int counter71 = 0;

type Pair71 record {|
    int a;
    string b;
|};

function match71(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate71(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair71 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter71 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run71() returns int {
    return match71(0) + match71("a") + iterate71({a: 1}, [1, 2]);
}

isolated int counter72 = 0;

type Pair72 record {|
    int a;
    string b;
|};

function match72(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate72(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair72 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter72 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run72() returns int {
    return match72(0) + match72("a") + iterate72({a: 1}, [1, 2]);
}

isolated int counter73 = 0;

type Pair73 record {|
    int a;
    string b;
|};

function match73(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate73(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair73 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter73 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run73() returns int {
    return match73(0) + match73("a") + iterate73({a: 1}, [1, 2]);
}

isolated int counter74 = 0;

type Pair74 record {|
    int a;
    string b;
|};

function match74(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate74(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair74 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter74 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run74() returns int {
    return match74(0) + match74("a") + iterate74({a: 1}, [1, 2]);
}

isolated int counter75 = 0;

type Pair75 record {|
    int a;
    string b;
|};

function match75(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate75(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair75 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter75 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run75() returns int {
    return match75(0) + match75("a") + iterate75({a: 1}, [1, 2]);
}

isolated int counter76 = 0;

type Pair76 record {|
    int a;
    string b;
|};

function match76(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate76(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair76 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter76 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run76() returns int {
    return match76(0) + match76("a") + iterate76({a: 1}, [1, 2]);
}

isolated int counter77 = 0;

type Pair77 record {|
    int a;
    string b;
|};

function match77(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate77(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair77 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter77 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run77() returns int {
    return match77(0) + match77("a") + iterate77({a: 1}, [1, 2]);
}

isolated int counter78 = 0;

type Pair78 record {|
    int a;
    string b;
|};

function match78(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate78(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair78 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter78 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run78() returns int {
    return match78(0) + match78("a") + iterate78({a: 1}, [1, 2]);
}

isolated int counter79 = 0;

type Pair79 record {|
    int a;
    string b;
|};

function match79(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate79(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair79 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter79 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run79() returns int {
    return match79(0) + match79("a") + iterate79({a: 1}, [1, 2]);
}

isolated int counter80 = 0;

type Pair80 record {|
    int a;
    string b;
|};

function match80(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate80(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair80 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter80 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run80() returns int {
    return match80(0) + match80("a") + iterate80({a: 1}, [1, 2]);
}

isolated int counter81 = 0;

type Pair81 record {|
    int a;
    string b;
|};

function match81(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate81(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair81 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter81 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run81() returns int {
    return match81(0) + match81("a") + iterate81({a: 1}, [1, 2]);
}

isolated int counter82 = 0;

type Pair82 record {|
    int a;
    string b;
|};

function match82(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate82(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair82 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter82 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run82() returns int {
    return match82(0) + match82("a") + iterate82({a: 1}, [1, 2]);
}

isolated int counter83 = 0;

type Pair83 record {|
    int a;
    string b;
|};

function match83(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate83(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair83 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter83 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run83() returns int {
    return match83(0) + match83("a") + iterate83({a: 1}, [1, 2]);
}

isolated int counter84 = 0;

type Pair84 record {|
    int a;
    string b;
|};

function match84(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate84(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair84 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter84 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run84() returns int {
    return match84(0) + match84("a") + iterate84({a: 1}, [1, 2]);
}

isolated int counter85 = 0;

type Pair85 record {|
    int a;
    string b;
|};

function match85(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate85(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair85 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter85 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run85() returns int {
    return match85(0) + match85("a") + iterate85({a: 1}, [1, 2]);
}

isolated int counter86 = 0;

type Pair86 record {|
    int a;
    string b;
|};

function match86(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate86(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair86 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter86 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run86() returns int {
    return match86(0) + match86("a") + iterate86({a: 1}, [1, 2]);
}

isolated int counter87 = 0;

type Pair87 record {|
    int a;
    string b;
|};

function match87(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate87(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair87 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter87 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run87() returns int {
    return match87(0) + match87("a") + iterate87({a: 1}, [1, 2]);
}

isolated int counter88 = 0;

type Pair88 record {|
    int a;
    string b;
|};

function match88(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate88(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair88 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter88 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run88() returns int {
    return match88(0) + match88("a") + iterate88({a: 1}, [1, 2]);
}

isolated int counter89 = 0;

type Pair89 record {|
    int a;
    string b;
|};

function match89(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate89(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair89 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter89 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run89() returns int {
    return match89(0) + match89("a") + iterate89({a: 1}, [1, 2]);
}

isolated int counter90 = 0;

type Pair90 record {|
    int a;
    string b;
|};

function match90(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate90(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair90 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter90 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run90() returns int {
    return match90(0) + match90("a") + iterate90({a: 1}, [1, 2]);
}

isolated int counter91 = 0;

type Pair91 record {|
    int a;
    string b;
|};

function match91(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate91(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair91 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter91 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run91() returns int {
    return match91(0) + match91("a") + iterate91({a: 1}, [1, 2]);
}

isolated int counter92 = 0;

type Pair92 record {|
    int a;
    string b;
|};

function match92(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate92(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair92 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter92 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run92() returns int {
    return match92(0) + match92("a") + iterate92({a: 1}, [1, 2]);
}

isolated int counter93 = 0;

type Pair93 record {|
    int a;
    string b;
|};

function match93(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate93(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair93 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter93 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run93() returns int {
    return match93(0) + match93("a") + iterate93({a: 1}, [1, 2]);
}

isolated int counter94 = 0;

type Pair94 record {|
    int a;
    string b;
|};

function match94(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate94(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair94 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter94 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run94() returns int {
    return match94(0) + match94("a") + iterate94({a: 1}, [1, 2]);
}

isolated int counter95 = 0;

type Pair95 record {|
    int a;
    string b;
|};

function match95(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate95(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair95 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter95 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run95() returns int {
    return match95(0) + match95("a") + iterate95({a: 1}, [1, 2]);
}

isolated int counter96 = 0;

type Pair96 record {|
    int a;
    string b;
|};

function match96(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate96(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair96 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter96 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run96() returns int {
    return match96(0) + match96("a") + iterate96({a: 1}, [1, 2]);
}

isolated int counter97 = 0;

type Pair97 record {|
    int a;
    string b;
|};

function match97(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate97(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair97 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter97 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run97() returns int {
    return match97(0) + match97("a") + iterate97({a: 1}, [1, 2]);
}

isolated int counter98 = 0;

type Pair98 record {|
    int a;
    string b;
|};

function match98(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate98(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair98 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter98 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run98() returns int {
    return match98(0) + match98("a") + iterate98({a: 1}, [1, 2]);
}

isolated int counter99 = 0;

type Pair99 record {|
    int a;
    string b;
|};

function match99(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate99(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair99 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter99 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run99() returns int {
    return match99(0) + match99("a") + iterate99({a: 1}, [1, 2]);
}

isolated int counter100 = 0;

type Pair100 record {|
    int a;
    string b;
|};

function match100(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate100(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair100 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter100 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run100() returns int {
    return match100(0) + match100("a") + iterate100({a: 1}, [1, 2]);
}

isolated int counter101 = 0;

type Pair101 record {|
    int a;
    string b;
|};

function match101(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate101(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair101 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter101 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run101() returns int {
    return match101(0) + match101("a") + iterate101({a: 1}, [1, 2]);
}

isolated int counter102 = 0;

type Pair102 record {|
    int a;
    string b;
|};

function match102(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate102(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair102 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter102 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run102() returns int {
    return match102(0) + match102("a") + iterate102({a: 1}, [1, 2]);
}

isolated int counter103 = 0;

type Pair103 record {|
    int a;
    string b;
|};

function match103(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate103(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair103 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter103 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run103() returns int {
    return match103(0) + match103("a") + iterate103({a: 1}, [1, 2]);
}

isolated int counter104 = 0;

type Pair104 record {|
    int a;
    string b;
|};

function match104(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate104(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair104 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter104 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run104() returns int {
    return match104(0) + match104("a") + iterate104({a: 1}, [1, 2]);
}

isolated int counter105 = 0;

type Pair105 record {|
    int a;
    string b;
|};

function match105(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate105(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair105 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter105 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run105() returns int {
    return match105(0) + match105("a") + iterate105({a: 1}, [1, 2]);
}

isolated int counter106 = 0;

type Pair106 record {|
    int a;
    string b;
|};

function match106(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate106(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair106 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter106 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run106() returns int {
    return match106(0) + match106("a") + iterate106({a: 1}, [1, 2]);
}

isolated int counter107 = 0;

type Pair107 record {|
    int a;
    string b;
|};

function match107(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate107(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair107 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter107 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run107() returns int {
    return match107(0) + match107("a") + iterate107({a: 1}, [1, 2]);
}

isolated int counter108 = 0;

type Pair108 record {|
    int a;
    string b;
|};

function match108(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate108(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair108 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter108 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run108() returns int {
    return match108(0) + match108("a") + iterate108({a: 1}, [1, 2]);
}

isolated int counter109 = 0;

type Pair109 record {|
    int a;
    string b;
|};

function match109(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate109(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair109 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter109 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run109() returns int {
    return match109(0) + match109("a") + iterate109({a: 1}, [1, 2]);
}

isolated int counter110 = 0;

type Pair110 record {|
    int a;
    string b;
|};

function match110(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate110(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair110 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter110 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run110() returns int {
    return match110(0) + match110("a") + iterate110({a: 1}, [1, 2]);
}

isolated int counter111 = 0;

type Pair111 record {|
    int a;
    string b;
|};

function match111(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate111(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair111 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter111 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run111() returns int {
    return match111(0) + match111("a") + iterate111({a: 1}, [1, 2]);
}

isolated int counter112 = 0;

type Pair112 record {|
    int a;
    string b;
|};

function match112(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate112(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair112 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter112 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run112() returns int {
    return match112(0) + match112("a") + iterate112({a: 1}, [1, 2]);
}

isolated int counter113 = 0;

type Pair113 record {|
    int a;
    string b;
|};

function match113(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate113(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair113 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter113 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run113() returns int {
    return match113(0) + match113("a") + iterate113({a: 1}, [1, 2]);
}

isolated int counter114 = 0;

type Pair114 record {|
    int a;
    string b;
|};

function match114(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate114(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair114 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter114 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run114() returns int {
    return match114(0) + match114("a") + iterate114({a: 1}, [1, 2]);
}

isolated int counter115 = 0;

type Pair115 record {|
    int a;
    string b;
|};

function match115(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate115(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair115 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter115 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run115() returns int {
    return match115(0) + match115("a") + iterate115({a: 1}, [1, 2]);
}

isolated int counter116 = 0;

type Pair116 record {|
    int a;
    string b;
|};

function match116(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate116(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair116 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter116 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run116() returns int {
    return match116(0) + match116("a") + iterate116({a: 1}, [1, 2]);
}

isolated int counter117 = 0;

type Pair117 record {|
    int a;
    string b;
|};

function match117(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate117(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair117 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter117 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run117() returns int {
    return match117(0) + match117("a") + iterate117({a: 1}, [1, 2]);
}

isolated int counter118 = 0;

type Pair118 record {|
    int a;
    string b;
|};

function match118(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate118(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair118 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter118 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run118() returns int {
    return match118(0) + match118("a") + iterate118({a: 1}, [1, 2]);
}

isolated int counter119 = 0;

type Pair119 record {|
    int a;
    string b;
|};

function match119(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate119(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair119 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter119 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run119() returns int {
    return match119(0) + match119("a") + iterate119({a: 1}, [1, 2]);
}

isolated int counter120 = 0;

type Pair120 record {|
    int a;
    string b;
|};

function match120(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate120(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair120 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter120 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run120() returns int {
    return match120(0) + match120("a") + iterate120({a: 1}, [1, 2]);
}

isolated int counter121 = 0;

type Pair121 record {|
    int a;
    string b;
|};

function match121(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate121(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair121 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter121 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run121() returns int {
    return match121(0) + match121("a") + iterate121({a: 1}, [1, 2]);
}

isolated int counter122 = 0;

type Pair122 record {|
    int a;
    string b;
|};

function match122(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate122(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair122 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter122 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run122() returns int {
    return match122(0) + match122("a") + iterate122({a: 1}, [1, 2]);
}

isolated int counter123 = 0;

type Pair123 record {|
    int a;
    string b;
|};

function match123(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate123(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair123 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter123 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run123() returns int {
    return match123(0) + match123("a") + iterate123({a: 1}, [1, 2]);
}

isolated int counter124 = 0;

type Pair124 record {|
    int a;
    string b;
|};

function match124(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate124(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair124 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter124 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run124() returns int {
    return match124(0) + match124("a") + iterate124({a: 1}, [1, 2]);
}

isolated int counter125 = 0;

type Pair125 record {|
    int a;
    string b;
|};

function match125(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate125(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair125 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter125 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run125() returns int {
    return match125(0) + match125("a") + iterate125({a: 1}, [1, 2]);
}

isolated int counter126 = 0;

type Pair126 record {|
    int a;
    string b;
|};

function match126(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate126(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair126 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter126 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run126() returns int {
    return match126(0) + match126("a") + iterate126({a: 1}, [1, 2]);
}

isolated int counter127 = 0;

type Pair127 record {|
    int a;
    string b;
|};

function match127(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate127(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair127 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter127 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run127() returns int {
    return match127(0) + match127("a") + iterate127({a: 1}, [1, 2]);
}

isolated int counter128 = 0;

type Pair128 record {|
    int a;
    string b;
|};

function match128(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate128(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair128 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter128 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run128() returns int {
    return match128(0) + match128("a") + iterate128({a: 1}, [1, 2]);
}

isolated int counter129 = 0;

type Pair129 record {|
    int a;
    string b;
|};

function match129(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate129(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair129 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter129 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run129() returns int {
    return match129(0) + match129("a") + iterate129({a: 1}, [1, 2]);
}

isolated int counter130 = 0;

type Pair130 record {|
    int a;
    string b;
|};

function match130(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate130(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair130 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter130 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run130() returns int {
    return match130(0) + match130("a") + iterate130({a: 1}, [1, 2]);
}

isolated int counter131 = 0;

type Pair131 record {|
    int a;
    string b;
|};

function match131(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate131(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair131 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter131 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run131() returns int {
    return match131(0) + match131("a") + iterate131({a: 1}, [1, 2]);
}

isolated int counter132 = 0;

type Pair132 record {|
    int a;
    string b;
|};

function match132(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate132(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair132 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter132 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run132() returns int {
    return match132(0) + match132("a") + iterate132({a: 1}, [1, 2]);
}

isolated int counter133 = 0;

type Pair133 record {|
    int a;
    string b;
|};

function match133(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate133(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair133 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter133 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run133() returns int {
    return match133(0) + match133("a") + iterate133({a: 1}, [1, 2]);
}

isolated int counter134 = 0;

type Pair134 record {|
    int a;
    string b;
|};

function match134(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate134(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair134 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter134 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run134() returns int {
    return match134(0) + match134("a") + iterate134({a: 1}, [1, 2]);
}

isolated int counter135 = 0;

type Pair135 record {|
    int a;
    string b;
|};

function match135(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate135(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair135 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter135 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run135() returns int {
    return match135(0) + match135("a") + iterate135({a: 1}, [1, 2]);
}

isolated int counter136 = 0;

type Pair136 record {|
    int a;
    string b;
|};

function match136(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate136(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair136 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter136 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run136() returns int {
    return match136(0) + match136("a") + iterate136({a: 1}, [1, 2]);
}

isolated int counter137 = 0;

type Pair137 record {|
    int a;
    string b;
|};

function match137(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate137(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair137 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter137 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run137() returns int {
    return match137(0) + match137("a") + iterate137({a: 1}, [1, 2]);
}

isolated int counter138 = 0;

type Pair138 record {|
    int a;
    string b;
|};

function match138(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate138(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair138 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter138 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run138() returns int {
    return match138(0) + match138("a") + iterate138({a: 1}, [1, 2]);
}

isolated int counter139 = 0;

type Pair139 record {|
    int a;
    string b;
|};

function match139(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate139(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair139 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter139 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run139() returns int {
    return match139(0) + match139("a") + iterate139({a: 1}, [1, 2]);
}

isolated int counter140 = 0;

type Pair140 record {|
    int a;
    string b;
|};

function match140(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate140(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair140 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter140 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run140() returns int {
    return match140(0) + match140("a") + iterate140({a: 1}, [1, 2]);
}

isolated int counter141 = 0;

type Pair141 record {|
    int a;
    string b;
|};

function match141(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate141(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair141 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter141 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run141() returns int {
    return match141(0) + match141("a") + iterate141({a: 1}, [1, 2]);
}

isolated int counter142 = 0;

type Pair142 record {|
    int a;
    string b;
|};

function match142(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate142(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair142 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter142 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run142() returns int {
    return match142(0) + match142("a") + iterate142({a: 1}, [1, 2]);
}

isolated int counter143 = 0;

type Pair143 record {|
    int a;
    string b;
|};

function match143(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate143(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair143 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter143 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run143() returns int {
    return match143(0) + match143("a") + iterate143({a: 1}, [1, 2]);
}

isolated int counter144 = 0;

type Pair144 record {|
    int a;
    string b;
|};

function match144(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate144(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair144 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter144 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run144() returns int {
    return match144(0) + match144("a") + iterate144({a: 1}, [1, 2]);
}

isolated int counter145 = 0;

type Pair145 record {|
    int a;
    string b;
|};

function match145(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate145(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair145 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter145 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run145() returns int {
    return match145(0) + match145("a") + iterate145({a: 1}, [1, 2]);
}

isolated int counter146 = 0;

type Pair146 record {|
    int a;
    string b;
|};

function match146(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate146(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair146 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter146 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run146() returns int {
    return match146(0) + match146("a") + iterate146({a: 1}, [1, 2]);
}

isolated int counter147 = 0;

type Pair147 record {|
    int a;
    string b;
|};

function match147(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate147(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair147 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter147 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run147() returns int {
    return match147(0) + match147("a") + iterate147({a: 1}, [1, 2]);
}

isolated int counter148 = 0;

type Pair148 record {|
    int a;
    string b;
|};

function match148(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate148(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair148 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter148 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run148() returns int {
    return match148(0) + match148("a") + iterate148({a: 1}, [1, 2]);
}

isolated int counter149 = 0;

type Pair149 record {|
    int a;
    string b;
|};

function match149(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate149(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair149 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter149 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run149() returns int {
    return match149(0) + match149("a") + iterate149({a: 1}, [1, 2]);
}

isolated int counter150 = 0;

type Pair150 record {|
    int a;
    string b;
|};

function match150(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate150(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair150 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter150 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run150() returns int {
    return match150(0) + match150("a") + iterate150({a: 1}, [1, 2]);
}

isolated int counter151 = 0;

type Pair151 record {|
    int a;
    string b;
|};

function match151(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate151(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair151 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter151 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run151() returns int {
    return match151(0) + match151("a") + iterate151({a: 1}, [1, 2]);
}

isolated int counter152 = 0;

type Pair152 record {|
    int a;
    string b;
|};

function match152(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate152(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair152 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter152 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run152() returns int {
    return match152(0) + match152("a") + iterate152({a: 1}, [1, 2]);
}

isolated int counter153 = 0;

type Pair153 record {|
    int a;
    string b;
|};

function match153(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate153(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair153 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter153 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run153() returns int {
    return match153(0) + match153("a") + iterate153({a: 1}, [1, 2]);
}

isolated int counter154 = 0;

type Pair154 record {|
    int a;
    string b;
|};

function match154(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate154(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair154 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter154 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run154() returns int {
    return match154(0) + match154("a") + iterate154({a: 1}, [1, 2]);
}

isolated int counter155 = 0;

type Pair155 record {|
    int a;
    string b;
|};

function match155(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate155(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair155 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter155 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run155() returns int {
    return match155(0) + match155("a") + iterate155({a: 1}, [1, 2]);
}

isolated int counter156 = 0;

type Pair156 record {|
    int a;
    string b;
|};

function match156(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate156(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair156 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter156 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run156() returns int {
    return match156(0) + match156("a") + iterate156({a: 1}, [1, 2]);
}

isolated int counter157 = 0;

type Pair157 record {|
    int a;
    string b;
|};

function match157(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate157(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair157 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter157 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run157() returns int {
    return match157(0) + match157("a") + iterate157({a: 1}, [1, 2]);
}

isolated int counter158 = 0;

type Pair158 record {|
    int a;
    string b;
|};

function match158(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate158(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair158 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter158 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run158() returns int {
    return match158(0) + match158("a") + iterate158({a: 1}, [1, 2]);
}

isolated int counter159 = 0;

type Pair159 record {|
    int a;
    string b;
|};

function match159(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate159(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair159 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter159 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run159() returns int {
    return match159(0) + match159("a") + iterate159({a: 1}, [1, 2]);
}

isolated int counter160 = 0;

type Pair160 record {|
    int a;
    string b;
|};

function match160(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate160(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair160 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter160 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run160() returns int {
    return match160(0) + match160("a") + iterate160({a: 1}, [1, 2]);
}

isolated int counter161 = 0;

type Pair161 record {|
    int a;
    string b;
|};

function match161(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate161(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair161 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter161 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run161() returns int {
    return match161(0) + match161("a") + iterate161({a: 1}, [1, 2]);
}

isolated int counter162 = 0;

type Pair162 record {|
    int a;
    string b;
|};

function match162(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate162(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair162 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter162 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run162() returns int {
    return match162(0) + match162("a") + iterate162({a: 1}, [1, 2]);
}

isolated int counter163 = 0;

type Pair163 record {|
    int a;
    string b;
|};

function match163(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate163(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair163 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter163 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run163() returns int {
    return match163(0) + match163("a") + iterate163({a: 1}, [1, 2]);
}

isolated int counter164 = 0;

type Pair164 record {|
    int a;
    string b;
|};

function match164(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate164(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair164 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter164 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run164() returns int {
    return match164(0) + match164("a") + iterate164({a: 1}, [1, 2]);
}

isolated int counter165 = 0;

type Pair165 record {|
    int a;
    string b;
|};

function match165(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate165(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair165 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter165 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run165() returns int {
    return match165(0) + match165("a") + iterate165({a: 1}, [1, 2]);
}

isolated int counter166 = 0;

type Pair166 record {|
    int a;
    string b;
|};

function match166(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate166(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair166 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter166 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run166() returns int {
    return match166(0) + match166("a") + iterate166({a: 1}, [1, 2]);
}

isolated int counter167 = 0;

type Pair167 record {|
    int a;
    string b;
|};

function match167(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate167(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair167 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter167 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run167() returns int {
    return match167(0) + match167("a") + iterate167({a: 1}, [1, 2]);
}

isolated int counter168 = 0;

type Pair168 record {|
    int a;
    string b;
|};

function match168(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate168(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair168 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter168 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run168() returns int {
    return match168(0) + match168("a") + iterate168({a: 1}, [1, 2]);
}

isolated int counter169 = 0;

type Pair169 record {|
    int a;
    string b;
|};

function match169(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate169(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair169 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter169 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run169() returns int {
    return match169(0) + match169("a") + iterate169({a: 1}, [1, 2]);
}

isolated int counter170 = 0;

type Pair170 record {|
    int a;
    string b;
|};

function match170(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate170(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair170 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter170 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run170() returns int {
    return match170(0) + match170("a") + iterate170({a: 1}, [1, 2]);
}

isolated int counter171 = 0;

type Pair171 record {|
    int a;
    string b;
|};

function match171(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate171(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair171 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter171 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run171() returns int {
    return match171(0) + match171("a") + iterate171({a: 1}, [1, 2]);
}

isolated int counter172 = 0;

type Pair172 record {|
    int a;
    string b;
|};

function match172(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate172(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair172 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter172 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run172() returns int {
    return match172(0) + match172("a") + iterate172({a: 1}, [1, 2]);
}

isolated int counter173 = 0;

type Pair173 record {|
    int a;
    string b;
|};

function match173(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate173(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair173 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter173 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run173() returns int {
    return match173(0) + match173("a") + iterate173({a: 1}, [1, 2]);
}

isolated int counter174 = 0;

type Pair174 record {|
    int a;
    string b;
|};

function match174(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate174(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair174 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter174 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run174() returns int {
    return match174(0) + match174("a") + iterate174({a: 1}, [1, 2]);
}

isolated int counter175 = 0;

type Pair175 record {|
    int a;
    string b;
|};

function match175(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate175(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair175 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter175 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run175() returns int {
    return match175(0) + match175("a") + iterate175({a: 1}, [1, 2]);
}

isolated int counter176 = 0;

type Pair176 record {|
    int a;
    string b;
|};

function match176(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate176(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair176 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter176 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run176() returns int {
    return match176(0) + match176("a") + iterate176({a: 1}, [1, 2]);
}

isolated int counter177 = 0;

type Pair177 record {|
    int a;
    string b;
|};

function match177(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate177(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair177 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter177 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run177() returns int {
    return match177(0) + match177("a") + iterate177({a: 1}, [1, 2]);
}

isolated int counter178 = 0;

type Pair178 record {|
    int a;
    string b;
|};

function match178(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate178(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair178 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter178 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run178() returns int {
    return match178(0) + match178("a") + iterate178({a: 1}, [1, 2]);
}

isolated int counter179 = 0;

type Pair179 record {|
    int a;
    string b;
|};

function match179(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate179(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair179 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter179 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run179() returns int {
    return match179(0) + match179("a") + iterate179({a: 1}, [1, 2]);
}

isolated int counter180 = 0;

type Pair180 record {|
    int a;
    string b;
|};

function match180(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate180(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair180 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter180 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run180() returns int {
    return match180(0) + match180("a") + iterate180({a: 1}, [1, 2]);
}

isolated int counter181 = 0;

type Pair181 record {|
    int a;
    string b;
|};

function match181(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate181(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair181 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter181 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run181() returns int {
    return match181(0) + match181("a") + iterate181({a: 1}, [1, 2]);
}

isolated int counter182 = 0;

type Pair182 record {|
    int a;
    string b;
|};

function match182(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate182(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair182 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter182 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run182() returns int {
    return match182(0) + match182("a") + iterate182({a: 1}, [1, 2]);
}

isolated int counter183 = 0;

type Pair183 record {|
    int a;
    string b;
|};

function match183(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate183(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair183 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter183 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run183() returns int {
    return match183(0) + match183("a") + iterate183({a: 1}, [1, 2]);
}

isolated int counter184 = 0;

type Pair184 record {|
    int a;
    string b;
|};

function match184(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate184(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair184 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter184 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run184() returns int {
    return match184(0) + match184("a") + iterate184({a: 1}, [1, 2]);
}

isolated int counter185 = 0;

type Pair185 record {|
    int a;
    string b;
|};

function match185(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate185(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair185 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter185 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run185() returns int {
    return match185(0) + match185("a") + iterate185({a: 1}, [1, 2]);
}

isolated int counter186 = 0;

type Pair186 record {|
    int a;
    string b;
|};

function match186(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate186(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair186 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter186 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run186() returns int {
    return match186(0) + match186("a") + iterate186({a: 1}, [1, 2]);
}

isolated int counter187 = 0;

type Pair187 record {|
    int a;
    string b;
|};

function match187(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate187(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair187 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter187 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run187() returns int {
    return match187(0) + match187("a") + iterate187({a: 1}, [1, 2]);
}

isolated int counter188 = 0;

type Pair188 record {|
    int a;
    string b;
|};

function match188(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate188(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair188 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter188 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run188() returns int {
    return match188(0) + match188("a") + iterate188({a: 1}, [1, 2]);
}

isolated int counter189 = 0;

type Pair189 record {|
    int a;
    string b;
|};

function match189(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate189(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair189 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter189 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run189() returns int {
    return match189(0) + match189("a") + iterate189({a: 1}, [1, 2]);
}

isolated int counter190 = 0;

type Pair190 record {|
    int a;
    string b;
|};

function match190(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate190(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair190 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter190 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run190() returns int {
    return match190(0) + match190("a") + iterate190({a: 1}, [1, 2]);
}

isolated int counter191 = 0;

type Pair191 record {|
    int a;
    string b;
|};

function match191(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate191(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair191 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter191 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run191() returns int {
    return match191(0) + match191("a") + iterate191({a: 1}, [1, 2]);
}

isolated int counter192 = 0;

type Pair192 record {|
    int a;
    string b;
|};

function match192(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate192(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair192 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter192 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run192() returns int {
    return match192(0) + match192("a") + iterate192({a: 1}, [1, 2]);
}

isolated int counter193 = 0;

type Pair193 record {|
    int a;
    string b;
|};

function match193(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate193(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair193 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter193 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run193() returns int {
    return match193(0) + match193("a") + iterate193({a: 1}, [1, 2]);
}

isolated int counter194 = 0;

type Pair194 record {|
    int a;
    string b;
|};

function match194(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate194(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair194 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter194 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run194() returns int {
    return match194(0) + match194("a") + iterate194({a: 1}, [1, 2]);
}

isolated int counter195 = 0;

type Pair195 record {|
    int a;
    string b;
|};

function match195(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate195(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair195 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter195 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run195() returns int {
    return match195(0) + match195("a") + iterate195({a: 1}, [1, 2]);
}

isolated int counter196 = 0;

type Pair196 record {|
    int a;
    string b;
|};

function match196(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate196(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair196 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter196 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run196() returns int {
    return match196(0) + match196("a") + iterate196({a: 1}, [1, 2]);
}

isolated int counter197 = 0;

type Pair197 record {|
    int a;
    string b;
|};

function match197(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate197(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair197 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter197 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run197() returns int {
    return match197(0) + match197("a") + iterate197({a: 1}, [1, 2]);
}

isolated int counter198 = 0;

type Pair198 record {|
    int a;
    string b;
|};

function match198(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate198(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair198 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter198 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run198() returns int {
    return match198(0) + match198("a") + iterate198({a: 1}, [1, 2]);
}

isolated int counter199 = 0;

type Pair199 record {|
    int a;
    string b;
|};

function match199(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate199(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair199 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter199 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run199() returns int {
    return match199(0) + match199("a") + iterate199({a: 1}, [1, 2]);
}

isolated int counter200 = 0;

type Pair200 record {|
    int a;
    string b;
|};

function match200(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate200(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair200 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter200 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run200() returns int {
    return match200(0) + match200("a") + iterate200({a: 1}, [1, 2]);
}

isolated int counter201 = 0;

type Pair201 record {|
    int a;
    string b;
|};

function match201(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate201(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair201 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter201 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run201() returns int {
    return match201(0) + match201("a") + iterate201({a: 1}, [1, 2]);
}

isolated int counter202 = 0;

type Pair202 record {|
    int a;
    string b;
|};

function match202(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate202(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair202 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter202 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run202() returns int {
    return match202(0) + match202("a") + iterate202({a: 1}, [1, 2]);
}

isolated int counter203 = 0;

type Pair203 record {|
    int a;
    string b;
|};

function match203(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate203(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair203 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter203 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run203() returns int {
    return match203(0) + match203("a") + iterate203({a: 1}, [1, 2]);
}

isolated int counter204 = 0;

type Pair204 record {|
    int a;
    string b;
|};

function match204(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate204(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair204 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter204 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run204() returns int {
    return match204(0) + match204("a") + iterate204({a: 1}, [1, 2]);
}

isolated int counter205 = 0;

type Pair205 record {|
    int a;
    string b;
|};

function match205(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate205(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair205 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter205 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run205() returns int {
    return match205(0) + match205("a") + iterate205({a: 1}, [1, 2]);
}

isolated int counter206 = 0;

type Pair206 record {|
    int a;
    string b;
|};

function match206(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate206(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair206 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter206 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run206() returns int {
    return match206(0) + match206("a") + iterate206({a: 1}, [1, 2]);
}

isolated int counter207 = 0;

type Pair207 record {|
    int a;
    string b;
|};

function match207(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate207(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair207 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter207 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run207() returns int {
    return match207(0) + match207("a") + iterate207({a: 1}, [1, 2]);
}

isolated int counter208 = 0;

type Pair208 record {|
    int a;
    string b;
|};

function match208(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate208(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair208 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter208 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run208() returns int {
    return match208(0) + match208("a") + iterate208({a: 1}, [1, 2]);
}

isolated int counter209 = 0;

type Pair209 record {|
    int a;
    string b;
|};

function match209(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate209(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair209 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter209 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run209() returns int {
    return match209(0) + match209("a") + iterate209({a: 1}, [1, 2]);
}

isolated int counter210 = 0;

type Pair210 record {|
    int a;
    string b;
|};

function match210(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate210(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair210 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter210 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run210() returns int {
    return match210(0) + match210("a") + iterate210({a: 1}, [1, 2]);
}

isolated int counter211 = 0;

type Pair211 record {|
    int a;
    string b;
|};

function match211(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate211(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair211 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter211 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run211() returns int {
    return match211(0) + match211("a") + iterate211({a: 1}, [1, 2]);
}

isolated int counter212 = 0;

type Pair212 record {|
    int a;
    string b;
|};

function match212(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate212(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair212 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter212 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run212() returns int {
    return match212(0) + match212("a") + iterate212({a: 1}, [1, 2]);
}

isolated int counter213 = 0;

type Pair213 record {|
    int a;
    string b;
|};

function match213(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate213(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair213 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter213 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run213() returns int {
    return match213(0) + match213("a") + iterate213({a: 1}, [1, 2]);
}

isolated int counter214 = 0;

type Pair214 record {|
    int a;
    string b;
|};

function match214(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate214(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair214 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter214 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run214() returns int {
    return match214(0) + match214("a") + iterate214({a: 1}, [1, 2]);
}

isolated int counter215 = 0;

type Pair215 record {|
    int a;
    string b;
|};

function match215(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate215(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair215 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter215 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run215() returns int {
    return match215(0) + match215("a") + iterate215({a: 1}, [1, 2]);
}

isolated int counter216 = 0;

type Pair216 record {|
    int a;
    string b;
|};

function match216(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate216(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair216 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter216 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run216() returns int {
    return match216(0) + match216("a") + iterate216({a: 1}, [1, 2]);
}

isolated int counter217 = 0;

type Pair217 record {|
    int a;
    string b;
|};

function match217(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate217(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair217 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter217 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run217() returns int {
    return match217(0) + match217("a") + iterate217({a: 1}, [1, 2]);
}

isolated int counter218 = 0;

type Pair218 record {|
    int a;
    string b;
|};

function match218(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate218(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair218 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter218 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run218() returns int {
    return match218(0) + match218("a") + iterate218({a: 1}, [1, 2]);
}

isolated int counter219 = 0;

type Pair219 record {|
    int a;
    string b;
|};

function match219(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate219(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair219 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter219 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run219() returns int {
    return match219(0) + match219("a") + iterate219({a: 1}, [1, 2]);
}

isolated int counter220 = 0;

type Pair220 record {|
    int a;
    string b;
|};

function match220(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate220(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair220 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter220 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run220() returns int {
    return match220(0) + match220("a") + iterate220({a: 1}, [1, 2]);
}

isolated int counter221 = 0;

type Pair221 record {|
    int a;
    string b;
|};

function match221(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate221(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair221 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter221 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run221() returns int {
    return match221(0) + match221("a") + iterate221({a: 1}, [1, 2]);
}

isolated int counter222 = 0;

type Pair222 record {|
    int a;
    string b;
|};

function match222(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate222(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair222 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter222 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run222() returns int {
    return match222(0) + match222("a") + iterate222({a: 1}, [1, 2]);
}

isolated int counter223 = 0;

type Pair223 record {|
    int a;
    string b;
|};

function match223(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate223(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair223 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter223 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run223() returns int {
    return match223(0) + match223("a") + iterate223({a: 1}, [1, 2]);
}

isolated int counter224 = 0;

type Pair224 record {|
    int a;
    string b;
|};

function match224(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate224(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair224 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter224 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run224() returns int {
    return match224(0) + match224("a") + iterate224({a: 1}, [1, 2]);
}

isolated int counter225 = 0;

type Pair225 record {|
    int a;
    string b;
|};

function match225(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate225(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair225 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter225 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run225() returns int {
    return match225(0) + match225("a") + iterate225({a: 1}, [1, 2]);
}

isolated int counter226 = 0;

type Pair226 record {|
    int a;
    string b;
|};

function match226(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate226(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair226 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter226 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run226() returns int {
    return match226(0) + match226("a") + iterate226({a: 1}, [1, 2]);
}

isolated int counter227 = 0;

type Pair227 record {|
    int a;
    string b;
|};

function match227(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate227(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair227 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter227 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run227() returns int {
    return match227(0) + match227("a") + iterate227({a: 1}, [1, 2]);
}

isolated int counter228 = 0;

type Pair228 record {|
    int a;
    string b;
|};

function match228(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate228(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair228 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter228 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run228() returns int {
    return match228(0) + match228("a") + iterate228({a: 1}, [1, 2]);
}

isolated int counter229 = 0;

type Pair229 record {|
    int a;
    string b;
|};

function match229(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate229(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair229 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter229 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run229() returns int {
    return match229(0) + match229("a") + iterate229({a: 1}, [1, 2]);
}

isolated int counter230 = 0;

type Pair230 record {|
    int a;
    string b;
|};

function match230(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate230(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair230 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter230 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run230() returns int {
    return match230(0) + match230("a") + iterate230({a: 1}, [1, 2]);
}

isolated int counter231 = 0;

type Pair231 record {|
    int a;
    string b;
|};

function match231(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate231(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair231 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter231 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run231() returns int {
    return match231(0) + match231("a") + iterate231({a: 1}, [1, 2]);
}

isolated int counter232 = 0;

type Pair232 record {|
    int a;
    string b;
|};

function match232(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate232(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair232 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter232 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run232() returns int {
    return match232(0) + match232("a") + iterate232({a: 1}, [1, 2]);
}

isolated int counter233 = 0;

type Pair233 record {|
    int a;
    string b;
|};

function match233(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate233(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair233 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter233 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run233() returns int {
    return match233(0) + match233("a") + iterate233({a: 1}, [1, 2]);
}

isolated int counter234 = 0;

type Pair234 record {|
    int a;
    string b;
|};

function match234(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate234(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair234 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter234 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run234() returns int {
    return match234(0) + match234("a") + iterate234({a: 1}, [1, 2]);
}

isolated int counter235 = 0;

type Pair235 record {|
    int a;
    string b;
|};

function match235(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate235(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair235 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter235 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run235() returns int {
    return match235(0) + match235("a") + iterate235({a: 1}, [1, 2]);
}

isolated int counter236 = 0;

type Pair236 record {|
    int a;
    string b;
|};

function match236(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate236(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair236 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter236 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run236() returns int {
    return match236(0) + match236("a") + iterate236({a: 1}, [1, 2]);
}

isolated int counter237 = 0;

type Pair237 record {|
    int a;
    string b;
|};

function match237(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate237(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair237 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter237 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run237() returns int {
    return match237(0) + match237("a") + iterate237({a: 1}, [1, 2]);
}

isolated int counter238 = 0;

type Pair238 record {|
    int a;
    string b;
|};

function match238(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate238(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair238 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter238 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run238() returns int {
    return match238(0) + match238("a") + iterate238({a: 1}, [1, 2]);
}

isolated int counter239 = 0;

type Pair239 record {|
    int a;
    string b;
|};

function match239(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate239(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair239 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter239 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run239() returns int {
    return match239(0) + match239("a") + iterate239({a: 1}, [1, 2]);
}

isolated int counter240 = 0;

type Pair240 record {|
    int a;
    string b;
|};

function match240(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate240(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair240 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter240 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run240() returns int {
    return match240(0) + match240("a") + iterate240({a: 1}, [1, 2]);
}

isolated int counter241 = 0;

type Pair241 record {|
    int a;
    string b;
|};

function match241(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate241(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair241 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter241 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run241() returns int {
    return match241(0) + match241("a") + iterate241({a: 1}, [1, 2]);
}

isolated int counter242 = 0;

type Pair242 record {|
    int a;
    string b;
|};

function match242(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate242(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair242 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter242 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run242() returns int {
    return match242(0) + match242("a") + iterate242({a: 1}, [1, 2]);
}

isolated int counter243 = 0;

type Pair243 record {|
    int a;
    string b;
|};

function match243(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate243(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair243 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter243 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run243() returns int {
    return match243(0) + match243("a") + iterate243({a: 1}, [1, 2]);
}

isolated int counter244 = 0;

type Pair244 record {|
    int a;
    string b;
|};

function match244(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate244(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair244 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter244 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run244() returns int {
    return match244(0) + match244("a") + iterate244({a: 1}, [1, 2]);
}

isolated int counter245 = 0;

type Pair245 record {|
    int a;
    string b;
|};

function match245(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate245(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair245 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter245 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run245() returns int {
    return match245(0) + match245("a") + iterate245({a: 1}, [1, 2]);
}

isolated int counter246 = 0;

type Pair246 record {|
    int a;
    string b;
|};

function match246(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate246(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair246 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter246 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run246() returns int {
    return match246(0) + match246("a") + iterate246({a: 1}, [1, 2]);
}

isolated int counter247 = 0;

type Pair247 record {|
    int a;
    string b;
|};

function match247(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate247(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair247 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter247 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run247() returns int {
    return match247(0) + match247("a") + iterate247({a: 1}, [1, 2]);
}

isolated int counter248 = 0;

type Pair248 record {|
    int a;
    string b;
|};

function match248(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate248(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair248 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter248 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run248() returns int {
    return match248(0) + match248("a") + iterate248({a: 1}, [1, 2]);
}

isolated int counter249 = 0;

type Pair249 record {|
    int a;
    string b;
|};

function match249(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate249(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair249 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter249 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run249() returns int {
    return match249(0) + match249("a") + iterate249({a: 1}, [1, 2]);
}

isolated int counter250 = 0;

type Pair250 record {|
    int a;
    string b;
|};

function match250(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate250(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair250 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter250 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run250() returns int {
    return match250(0) + match250("a") + iterate250({a: 1}, [1, 2]);
}

isolated int counter251 = 0;

type Pair251 record {|
    int a;
    string b;
|};

function match251(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate251(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair251 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter251 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run251() returns int {
    return match251(0) + match251("a") + iterate251({a: 1}, [1, 2]);
}

isolated int counter252 = 0;

type Pair252 record {|
    int a;
    string b;
|};

function match252(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate252(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair252 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter252 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run252() returns int {
    return match252(0) + match252("a") + iterate252({a: 1}, [1, 2]);
}

isolated int counter253 = 0;

type Pair253 record {|
    int a;
    string b;
|};

function match253(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate253(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair253 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter253 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run253() returns int {
    return match253(0) + match253("a") + iterate253({a: 1}, [1, 2]);
}

isolated int counter254 = 0;

type Pair254 record {|
    int a;
    string b;
|};

function match254(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate254(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair254 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter254 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run254() returns int {
    return match254(0) + match254("a") + iterate254({a: 1}, [1, 2]);
}

isolated int counter255 = 0;

type Pair255 record {|
    int a;
    string b;
|};

function match255(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate255(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair255 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter255 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run255() returns int {
    return match255(0) + match255("a") + iterate255({a: 1}, [1, 2]);
}

isolated int counter256 = 0;

type Pair256 record {|
    int a;
    string b;
|};

function match256(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate256(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair256 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter256 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run256() returns int {
    return match256(0) + match256("a") + iterate256({a: 1}, [1, 2]);
}

isolated int counter257 = 0;

type Pair257 record {|
    int a;
    string b;
|};

function match257(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate257(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair257 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter257 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run257() returns int {
    return match257(0) + match257("a") + iterate257({a: 1}, [1, 2]);
}

isolated int counter258 = 0;

type Pair258 record {|
    int a;
    string b;
|};

function match258(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate258(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair258 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter258 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run258() returns int {
    return match258(0) + match258("a") + iterate258({a: 1}, [1, 2]);
}

isolated int counter259 = 0;

type Pair259 record {|
    int a;
    string b;
|};

function match259(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate259(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair259 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter259 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run259() returns int {
    return match259(0) + match259("a") + iterate259({a: 1}, [1, 2]);
}

isolated int counter260 = 0;

type Pair260 record {|
    int a;
    string b;
|};

function match260(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate260(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair260 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter260 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run260() returns int {
    return match260(0) + match260("a") + iterate260({a: 1}, [1, 2]);
}

isolated int counter261 = 0;

type Pair261 record {|
    int a;
    string b;
|};

function match261(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate261(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair261 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter261 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run261() returns int {
    return match261(0) + match261("a") + iterate261({a: 1}, [1, 2]);
}

isolated int counter262 = 0;

type Pair262 record {|
    int a;
    string b;
|};

function match262(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate262(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair262 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter262 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run262() returns int {
    return match262(0) + match262("a") + iterate262({a: 1}, [1, 2]);
}

isolated int counter263 = 0;

type Pair263 record {|
    int a;
    string b;
|};

function match263(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate263(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair263 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter263 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run263() returns int {
    return match263(0) + match263("a") + iterate263({a: 1}, [1, 2]);
}

isolated int counter264 = 0;

type Pair264 record {|
    int a;
    string b;
|};

function match264(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate264(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair264 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter264 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run264() returns int {
    return match264(0) + match264("a") + iterate264({a: 1}, [1, 2]);
}

isolated int counter265 = 0;

type Pair265 record {|
    int a;
    string b;
|};

function match265(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate265(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair265 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter265 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run265() returns int {
    return match265(0) + match265("a") + iterate265({a: 1}, [1, 2]);
}

isolated int counter266 = 0;

type Pair266 record {|
    int a;
    string b;
|};

function match266(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate266(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair266 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter266 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run266() returns int {
    return match266(0) + match266("a") + iterate266({a: 1}, [1, 2]);
}

isolated int counter267 = 0;

type Pair267 record {|
    int a;
    string b;
|};

function match267(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate267(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair267 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter267 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run267() returns int {
    return match267(0) + match267("a") + iterate267({a: 1}, [1, 2]);
}

isolated int counter268 = 0;

type Pair268 record {|
    int a;
    string b;
|};

function match268(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate268(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair268 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter268 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run268() returns int {
    return match268(0) + match268("a") + iterate268({a: 1}, [1, 2]);
}

isolated int counter269 = 0;

type Pair269 record {|
    int a;
    string b;
|};

function match269(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate269(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair269 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter269 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run269() returns int {
    return match269(0) + match269("a") + iterate269({a: 1}, [1, 2]);
}

isolated int counter270 = 0;

type Pair270 record {|
    int a;
    string b;
|};

function match270(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate270(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair270 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter270 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run270() returns int {
    return match270(0) + match270("a") + iterate270({a: 1}, [1, 2]);
}

isolated int counter271 = 0;

type Pair271 record {|
    int a;
    string b;
|};

function match271(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate271(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair271 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter271 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run271() returns int {
    return match271(0) + match271("a") + iterate271({a: 1}, [1, 2]);
}

isolated int counter272 = 0;

type Pair272 record {|
    int a;
    string b;
|};

function match272(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate272(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair272 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter272 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run272() returns int {
    return match272(0) + match272("a") + iterate272({a: 1}, [1, 2]);
}

isolated int counter273 = 0;

type Pair273 record {|
    int a;
    string b;
|};

function match273(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate273(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair273 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter273 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run273() returns int {
    return match273(0) + match273("a") + iterate273({a: 1}, [1, 2]);
}

isolated int counter274 = 0;

type Pair274 record {|
    int a;
    string b;
|};

function match274(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate274(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair274 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter274 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run274() returns int {
    return match274(0) + match274("a") + iterate274({a: 1}, [1, 2]);
}

isolated int counter275 = 0;

type Pair275 record {|
    int a;
    string b;
|};

function match275(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate275(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair275 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter275 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run275() returns int {
    return match275(0) + match275("a") + iterate275({a: 1}, [1, 2]);
}

isolated int counter276 = 0;

type Pair276 record {|
    int a;
    string b;
|};

function match276(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate276(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair276 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter276 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run276() returns int {
    return match276(0) + match276("a") + iterate276({a: 1}, [1, 2]);
}

isolated int counter277 = 0;

type Pair277 record {|
    int a;
    string b;
|};

function match277(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate277(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair277 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter277 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run277() returns int {
    return match277(0) + match277("a") + iterate277({a: 1}, [1, 2]);
}

isolated int counter278 = 0;

type Pair278 record {|
    int a;
    string b;
|};

function match278(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate278(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair278 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter278 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run278() returns int {
    return match278(0) + match278("a") + iterate278({a: 1}, [1, 2]);
}

isolated int counter279 = 0;

type Pair279 record {|
    int a;
    string b;
|};

function match279(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate279(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair279 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter279 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run279() returns int {
    return match279(0) + match279("a") + iterate279({a: 1}, [1, 2]);
}

isolated int counter280 = 0;

type Pair280 record {|
    int a;
    string b;
|};

function match280(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate280(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair280 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter280 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run280() returns int {
    return match280(0) + match280("a") + iterate280({a: 1}, [1, 2]);
}

isolated int counter281 = 0;

type Pair281 record {|
    int a;
    string b;
|};

function match281(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate281(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair281 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter281 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run281() returns int {
    return match281(0) + match281("a") + iterate281({a: 1}, [1, 2]);
}

isolated int counter282 = 0;

type Pair282 record {|
    int a;
    string b;
|};

function match282(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate282(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair282 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter282 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run282() returns int {
    return match282(0) + match282("a") + iterate282({a: 1}, [1, 2]);
}

isolated int counter283 = 0;

type Pair283 record {|
    int a;
    string b;
|};

function match283(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate283(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair283 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter283 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run283() returns int {
    return match283(0) + match283("a") + iterate283({a: 1}, [1, 2]);
}

isolated int counter284 = 0;

type Pair284 record {|
    int a;
    string b;
|};

function match284(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate284(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair284 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter284 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run284() returns int {
    return match284(0) + match284("a") + iterate284({a: 1}, [1, 2]);
}

isolated int counter285 = 0;

type Pair285 record {|
    int a;
    string b;
|};

function match285(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate285(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair285 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter285 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run285() returns int {
    return match285(0) + match285("a") + iterate285({a: 1}, [1, 2]);
}

isolated int counter286 = 0;

type Pair286 record {|
    int a;
    string b;
|};

function match286(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate286(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair286 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter286 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run286() returns int {
    return match286(0) + match286("a") + iterate286({a: 1}, [1, 2]);
}

isolated int counter287 = 0;

type Pair287 record {|
    int a;
    string b;
|};

function match287(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate287(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair287 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter287 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run287() returns int {
    return match287(0) + match287("a") + iterate287({a: 1}, [1, 2]);
}

isolated int counter288 = 0;

type Pair288 record {|
    int a;
    string b;
|};

function match288(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate288(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair288 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter288 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run288() returns int {
    return match288(0) + match288("a") + iterate288({a: 1}, [1, 2]);
}

isolated int counter289 = 0;

type Pair289 record {|
    int a;
    string b;
|};

function match289(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate289(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair289 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter289 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run289() returns int {
    return match289(0) + match289("a") + iterate289({a: 1}, [1, 2]);
}

isolated int counter290 = 0;

type Pair290 record {|
    int a;
    string b;
|};

function match290(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate290(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair290 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter290 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run290() returns int {
    return match290(0) + match290("a") + iterate290({a: 1}, [1, 2]);
}

isolated int counter291 = 0;

type Pair291 record {|
    int a;
    string b;
|};

function match291(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate291(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair291 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter291 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run291() returns int {
    return match291(0) + match291("a") + iterate291({a: 1}, [1, 2]);
}

isolated int counter292 = 0;

type Pair292 record {|
    int a;
    string b;
|};

function match292(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate292(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair292 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter292 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run292() returns int {
    return match292(0) + match292("a") + iterate292({a: 1}, [1, 2]);
}

isolated int counter293 = 0;

type Pair293 record {|
    int a;
    string b;
|};

function match293(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate293(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair293 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter293 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run293() returns int {
    return match293(0) + match293("a") + iterate293({a: 1}, [1, 2]);
}

isolated int counter294 = 0;

type Pair294 record {|
    int a;
    string b;
|};

function match294(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate294(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair294 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter294 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run294() returns int {
    return match294(0) + match294("a") + iterate294({a: 1}, [1, 2]);
}

isolated int counter295 = 0;

type Pair295 record {|
    int a;
    string b;
|};

function match295(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate295(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair295 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter295 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run295() returns int {
    return match295(0) + match295("a") + iterate295({a: 1}, [1, 2]);
}

isolated int counter296 = 0;

type Pair296 record {|
    int a;
    string b;
|};

function match296(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate296(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair296 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter296 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run296() returns int {
    return match296(0) + match296("a") + iterate296({a: 1}, [1, 2]);
}

isolated int counter297 = 0;

type Pair297 record {|
    int a;
    string b;
|};

function match297(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate297(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair297 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter297 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run297() returns int {
    return match297(0) + match297("a") + iterate297({a: 1}, [1, 2]);
}

isolated int counter298 = 0;

type Pair298 record {|
    int a;
    string b;
|};

function match298(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate298(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair298 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter298 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run298() returns int {
    return match298(0) + match298("a") + iterate298({a: 1}, [1, 2]);
}

isolated int counter299 = 0;

type Pair299 record {|
    int a;
    string b;
|};

function match299(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate299(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair299 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter299 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run299() returns int {
    return match299(0) + match299("a") + iterate299({a: 1}, [1, 2]);
}

isolated int counter300 = 0;

type Pair300 record {|
    int a;
    string b;
|};

function match300(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate300(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair300 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter300 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run300() returns int {
    return match300(0) + match300("a") + iterate300({a: 1}, [1, 2]);
}

isolated int counter301 = 0;

type Pair301 record {|
    int a;
    string b;
|};

function match301(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate301(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair301 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter301 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run301() returns int {
    return match301(0) + match301("a") + iterate301({a: 1}, [1, 2]);
}

isolated int counter302 = 0;

type Pair302 record {|
    int a;
    string b;
|};

function match302(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate302(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair302 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter302 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run302() returns int {
    return match302(0) + match302("a") + iterate302({a: 1}, [1, 2]);
}

isolated int counter303 = 0;

type Pair303 record {|
    int a;
    string b;
|};

function match303(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate303(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair303 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter303 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run303() returns int {
    return match303(0) + match303("a") + iterate303({a: 1}, [1, 2]);
}

isolated int counter304 = 0;

type Pair304 record {|
    int a;
    string b;
|};

function match304(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate304(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair304 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter304 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run304() returns int {
    return match304(0) + match304("a") + iterate304({a: 1}, [1, 2]);
}

isolated int counter305 = 0;

type Pair305 record {|
    int a;
    string b;
|};

function match305(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate305(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair305 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter305 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run305() returns int {
    return match305(0) + match305("a") + iterate305({a: 1}, [1, 2]);
}

isolated int counter306 = 0;

type Pair306 record {|
    int a;
    string b;
|};

function match306(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate306(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair306 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter306 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run306() returns int {
    return match306(0) + match306("a") + iterate306({a: 1}, [1, 2]);
}

isolated int counter307 = 0;

type Pair307 record {|
    int a;
    string b;
|};

function match307(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate307(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair307 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter307 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run307() returns int {
    return match307(0) + match307("a") + iterate307({a: 1}, [1, 2]);
}

isolated int counter308 = 0;

type Pair308 record {|
    int a;
    string b;
|};

function match308(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate308(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair308 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter308 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run308() returns int {
    return match308(0) + match308("a") + iterate308({a: 1}, [1, 2]);
}

isolated int counter309 = 0;

type Pair309 record {|
    int a;
    string b;
|};

function match309(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate309(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair309 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter309 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run309() returns int {
    return match309(0) + match309("a") + iterate309({a: 1}, [1, 2]);
}

isolated int counter310 = 0;

type Pair310 record {|
    int a;
    string b;
|};

function match310(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate310(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair310 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter310 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run310() returns int {
    return match310(0) + match310("a") + iterate310({a: 1}, [1, 2]);
}

isolated int counter311 = 0;

type Pair311 record {|
    int a;
    string b;
|};

function match311(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate311(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair311 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter311 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run311() returns int {
    return match311(0) + match311("a") + iterate311({a: 1}, [1, 2]);
}

isolated int counter312 = 0;

type Pair312 record {|
    int a;
    string b;
|};

function match312(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate312(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair312 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter312 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run312() returns int {
    return match312(0) + match312("a") + iterate312({a: 1}, [1, 2]);
}

isolated int counter313 = 0;

type Pair313 record {|
    int a;
    string b;
|};

function match313(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate313(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair313 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter313 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run313() returns int {
    return match313(0) + match313("a") + iterate313({a: 1}, [1, 2]);
}

isolated int counter314 = 0;

type Pair314 record {|
    int a;
    string b;
|};

function match314(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate314(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair314 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter314 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run314() returns int {
    return match314(0) + match314("a") + iterate314({a: 1}, [1, 2]);
}

isolated int counter315 = 0;

type Pair315 record {|
    int a;
    string b;
|};

function match315(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate315(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair315 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter315 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run315() returns int {
    return match315(0) + match315("a") + iterate315({a: 1}, [1, 2]);
}

isolated int counter316 = 0;

type Pair316 record {|
    int a;
    string b;
|};

function match316(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate316(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair316 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter316 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run316() returns int {
    return match316(0) + match316("a") + iterate316({a: 1}, [1, 2]);
}

isolated int counter317 = 0;

type Pair317 record {|
    int a;
    string b;
|};

function match317(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate317(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair317 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter317 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run317() returns int {
    return match317(0) + match317("a") + iterate317({a: 1}, [1, 2]);
}

isolated int counter318 = 0;

type Pair318 record {|
    int a;
    string b;
|};

function match318(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate318(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair318 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter318 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run318() returns int {
    return match318(0) + match318("a") + iterate318({a: 1}, [1, 2]);
}

isolated int counter319 = 0;

type Pair319 record {|
    int a;
    string b;
|};

function match319(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate319(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair319 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter319 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run319() returns int {
    return match319(0) + match319("a") + iterate319({a: 1}, [1, 2]);
}

isolated int counter320 = 0;

type Pair320 record {|
    int a;
    string b;
|};

function match320(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate320(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair320 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter320 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run320() returns int {
    return match320(0) + match320("a") + iterate320({a: 1}, [1, 2]);
}

isolated int counter321 = 0;

type Pair321 record {|
    int a;
    string b;
|};

function match321(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate321(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair321 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter321 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run321() returns int {
    return match321(0) + match321("a") + iterate321({a: 1}, [1, 2]);
}

isolated int counter322 = 0;

type Pair322 record {|
    int a;
    string b;
|};

function match322(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate322(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair322 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter322 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run322() returns int {
    return match322(0) + match322("a") + iterate322({a: 1}, [1, 2]);
}

isolated int counter323 = 0;

type Pair323 record {|
    int a;
    string b;
|};

function match323(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate323(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair323 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter323 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run323() returns int {
    return match323(0) + match323("a") + iterate323({a: 1}, [1, 2]);
}

isolated int counter324 = 0;

type Pair324 record {|
    int a;
    string b;
|};

function match324(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate324(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair324 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter324 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run324() returns int {
    return match324(0) + match324("a") + iterate324({a: 1}, [1, 2]);
}

isolated int counter325 = 0;

type Pair325 record {|
    int a;
    string b;
|};

function match325(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate325(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair325 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter325 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run325() returns int {
    return match325(0) + match325("a") + iterate325({a: 1}, [1, 2]);
}

isolated int counter326 = 0;

type Pair326 record {|
    int a;
    string b;
|};

function match326(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate326(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair326 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter326 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run326() returns int {
    return match326(0) + match326("a") + iterate326({a: 1}, [1, 2]);
}

isolated int counter327 = 0;

type Pair327 record {|
    int a;
    string b;
|};

function match327(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate327(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair327 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter327 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run327() returns int {
    return match327(0) + match327("a") + iterate327({a: 1}, [1, 2]);
}

isolated int counter328 = 0;

type Pair328 record {|
    int a;
    string b;
|};

function match328(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate328(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair328 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter328 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run328() returns int {
    return match328(0) + match328("a") + iterate328({a: 1}, [1, 2]);
}

isolated int counter329 = 0;

type Pair329 record {|
    int a;
    string b;
|};

function match329(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate329(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair329 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter329 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run329() returns int {
    return match329(0) + match329("a") + iterate329({a: 1}, [1, 2]);
}

isolated int counter330 = 0;

type Pair330 record {|
    int a;
    string b;
|};

function match330(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate330(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair330 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter330 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run330() returns int {
    return match330(0) + match330("a") + iterate330({a: 1}, [1, 2]);
}

isolated int counter331 = 0;

type Pair331 record {|
    int a;
    string b;
|};

function match331(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate331(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair331 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter331 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run331() returns int {
    return match331(0) + match331("a") + iterate331({a: 1}, [1, 2]);
}

isolated int counter332 = 0;

type Pair332 record {|
    int a;
    string b;
|};

function match332(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate332(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair332 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter332 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run332() returns int {
    return match332(0) + match332("a") + iterate332({a: 1}, [1, 2]);
}

isolated int counter333 = 0;

type Pair333 record {|
    int a;
    string b;
|};

function match333(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate333(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair333 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter333 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run333() returns int {
    return match333(0) + match333("a") + iterate333({a: 1}, [1, 2]);
}

isolated int counter334 = 0;

type Pair334 record {|
    int a;
    string b;
|};

function match334(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate334(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair334 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter334 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run334() returns int {
    return match334(0) + match334("a") + iterate334({a: 1}, [1, 2]);
}

isolated int counter335 = 0;

type Pair335 record {|
    int a;
    string b;
|};

function match335(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate335(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair335 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter335 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run335() returns int {
    return match335(0) + match335("a") + iterate335({a: 1}, [1, 2]);
}

isolated int counter336 = 0;

type Pair336 record {|
    int a;
    string b;
|};

function match336(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate336(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair336 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter336 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run336() returns int {
    return match336(0) + match336("a") + iterate336({a: 1}, [1, 2]);
}

isolated int counter337 = 0;

type Pair337 record {|
    int a;
    string b;
|};

function match337(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate337(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair337 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter337 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run337() returns int {
    return match337(0) + match337("a") + iterate337({a: 1}, [1, 2]);
}

isolated int counter338 = 0;

type Pair338 record {|
    int a;
    string b;
|};

function match338(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate338(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair338 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter338 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run338() returns int {
    return match338(0) + match338("a") + iterate338({a: 1}, [1, 2]);
}

isolated int counter339 = 0;

type Pair339 record {|
    int a;
    string b;
|};

function match339(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate339(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair339 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter339 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run339() returns int {
    return match339(0) + match339("a") + iterate339({a: 1}, [1, 2]);
}

isolated int counter340 = 0;

type Pair340 record {|
    int a;
    string b;
|};

function match340(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate340(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair340 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter340 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run340() returns int {
    return match340(0) + match340("a") + iterate340({a: 1}, [1, 2]);
}

isolated int counter341 = 0;

type Pair341 record {|
    int a;
    string b;
|};

function match341(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate341(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair341 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter341 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run341() returns int {
    return match341(0) + match341("a") + iterate341({a: 1}, [1, 2]);
}

isolated int counter342 = 0;

type Pair342 record {|
    int a;
    string b;
|};

function match342(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate342(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair342 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter342 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run342() returns int {
    return match342(0) + match342("a") + iterate342({a: 1}, [1, 2]);
}

isolated int counter343 = 0;

type Pair343 record {|
    int a;
    string b;
|};

function match343(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate343(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair343 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter343 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run343() returns int {
    return match343(0) + match343("a") + iterate343({a: 1}, [1, 2]);
}

isolated int counter344 = 0;

type Pair344 record {|
    int a;
    string b;
|};

function match344(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate344(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair344 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter344 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run344() returns int {
    return match344(0) + match344("a") + iterate344({a: 1}, [1, 2]);
}

isolated int counter345 = 0;

type Pair345 record {|
    int a;
    string b;
|};

function match345(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate345(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair345 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter345 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run345() returns int {
    return match345(0) + match345("a") + iterate345({a: 1}, [1, 2]);
}

isolated int counter346 = 0;

type Pair346 record {|
    int a;
    string b;
|};

function match346(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate346(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair346 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter346 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run346() returns int {
    return match346(0) + match346("a") + iterate346({a: 1}, [1, 2]);
}

isolated int counter347 = 0;

type Pair347 record {|
    int a;
    string b;
|};

function match347(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate347(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair347 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter347 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run347() returns int {
    return match347(0) + match347("a") + iterate347({a: 1}, [1, 2]);
}

isolated int counter348 = 0;

type Pair348 record {|
    int a;
    string b;
|};

function match348(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate348(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair348 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter348 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run348() returns int {
    return match348(0) + match348("a") + iterate348({a: 1}, [1, 2]);
}

isolated int counter349 = 0;

type Pair349 record {|
    int a;
    string b;
|};

function match349(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate349(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair349 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter349 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run349() returns int {
    return match349(0) + match349("a") + iterate349({a: 1}, [1, 2]);
}

isolated int counter350 = 0;

type Pair350 record {|
    int a;
    string b;
|};

function match350(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate350(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair350 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter350 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run350() returns int {
    return match350(0) + match350("a") + iterate350({a: 1}, [1, 2]);
}

isolated int counter351 = 0;

type Pair351 record {|
    int a;
    string b;
|};

function match351(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate351(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair351 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter351 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run351() returns int {
    return match351(0) + match351("a") + iterate351({a: 1}, [1, 2]);
}

isolated int counter352 = 0;

type Pair352 record {|
    int a;
    string b;
|};

function match352(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate352(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair352 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter352 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run352() returns int {
    return match352(0) + match352("a") + iterate352({a: 1}, [1, 2]);
}

isolated int counter353 = 0;

type Pair353 record {|
    int a;
    string b;
|};

function match353(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate353(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair353 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter353 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run353() returns int {
    return match353(0) + match353("a") + iterate353({a: 1}, [1, 2]);
}

isolated int counter354 = 0;

type Pair354 record {|
    int a;
    string b;
|};

function match354(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate354(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair354 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter354 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run354() returns int {
    return match354(0) + match354("a") + iterate354({a: 1}, [1, 2]);
}

isolated int counter355 = 0;

type Pair355 record {|
    int a;
    string b;
|};

function match355(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate355(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair355 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter355 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run355() returns int {
    return match355(0) + match355("a") + iterate355({a: 1}, [1, 2]);
}

isolated int counter356 = 0;

type Pair356 record {|
    int a;
    string b;
|};

function match356(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate356(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair356 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter356 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run356() returns int {
    return match356(0) + match356("a") + iterate356({a: 1}, [1, 2]);
}

isolated int counter357 = 0;

type Pair357 record {|
    int a;
    string b;
|};

function match357(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate357(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair357 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter357 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run357() returns int {
    return match357(0) + match357("a") + iterate357({a: 1}, [1, 2]);
}

isolated int counter358 = 0;

type Pair358 record {|
    int a;
    string b;
|};

function match358(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate358(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair358 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter358 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run358() returns int {
    return match358(0) + match358("a") + iterate358({a: 1}, [1, 2]);
}

isolated int counter359 = 0;

type Pair359 record {|
    int a;
    string b;
|};

function match359(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate359(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair359 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter359 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run359() returns int {
    return match359(0) + match359("a") + iterate359({a: 1}, [1, 2]);
}

isolated int counter360 = 0;

type Pair360 record {|
    int a;
    string b;
|};

function match360(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate360(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair360 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter360 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run360() returns int {
    return match360(0) + match360("a") + iterate360({a: 1}, [1, 2]);
}

isolated int counter361 = 0;

type Pair361 record {|
    int a;
    string b;
|};

function match361(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate361(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair361 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter361 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run361() returns int {
    return match361(0) + match361("a") + iterate361({a: 1}, [1, 2]);
}

isolated int counter362 = 0;

type Pair362 record {|
    int a;
    string b;
|};

function match362(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate362(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair362 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter362 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run362() returns int {
    return match362(0) + match362("a") + iterate362({a: 1}, [1, 2]);
}

isolated int counter363 = 0;

type Pair363 record {|
    int a;
    string b;
|};

function match363(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate363(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair363 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter363 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run363() returns int {
    return match363(0) + match363("a") + iterate363({a: 1}, [1, 2]);
}

isolated int counter364 = 0;

type Pair364 record {|
    int a;
    string b;
|};

function match364(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate364(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair364 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter364 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run364() returns int {
    return match364(0) + match364("a") + iterate364({a: 1}, [1, 2]);
}

isolated int counter365 = 0;

type Pair365 record {|
    int a;
    string b;
|};

function match365(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate365(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair365 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter365 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run365() returns int {
    return match365(0) + match365("a") + iterate365({a: 1}, [1, 2]);
}

isolated int counter366 = 0;

type Pair366 record {|
    int a;
    string b;
|};

function match366(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate366(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair366 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter366 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run366() returns int {
    return match366(0) + match366("a") + iterate366({a: 1}, [1, 2]);
}

isolated int counter367 = 0;

type Pair367 record {|
    int a;
    string b;
|};

function match367(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate367(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair367 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter367 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run367() returns int {
    return match367(0) + match367("a") + iterate367({a: 1}, [1, 2]);
}

isolated int counter368 = 0;

type Pair368 record {|
    int a;
    string b;
|};

function match368(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate368(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair368 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter368 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run368() returns int {
    return match368(0) + match368("a") + iterate368({a: 1}, [1, 2]);
}

isolated int counter369 = 0;

type Pair369 record {|
    int a;
    string b;
|};

function match369(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate369(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair369 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter369 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run369() returns int {
    return match369(0) + match369("a") + iterate369({a: 1}, [1, 2]);
}

isolated int counter370 = 0;

type Pair370 record {|
    int a;
    string b;
|};

function match370(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate370(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair370 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter370 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run370() returns int {
    return match370(0) + match370("a") + iterate370({a: 1}, [1, 2]);
}

isolated int counter371 = 0;

type Pair371 record {|
    int a;
    string b;
|};

function match371(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate371(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair371 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter371 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run371() returns int {
    return match371(0) + match371("a") + iterate371({a: 1}, [1, 2]);
}

isolated int counter372 = 0;

type Pair372 record {|
    int a;
    string b;
|};

function match372(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate372(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair372 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter372 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run372() returns int {
    return match372(0) + match372("a") + iterate372({a: 1}, [1, 2]);
}

isolated int counter373 = 0;

type Pair373 record {|
    int a;
    string b;
|};

function match373(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate373(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair373 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter373 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run373() returns int {
    return match373(0) + match373("a") + iterate373({a: 1}, [1, 2]);
}

isolated int counter374 = 0;

type Pair374 record {|
    int a;
    string b;
|};

function match374(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate374(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair374 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter374 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run374() returns int {
    return match374(0) + match374("a") + iterate374({a: 1}, [1, 2]);
}

isolated int counter375 = 0;

type Pair375 record {|
    int a;
    string b;
|};

function match375(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate375(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair375 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter375 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run375() returns int {
    return match375(0) + match375("a") + iterate375({a: 1}, [1, 2]);
}

isolated int counter376 = 0;

type Pair376 record {|
    int a;
    string b;
|};

function match376(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate376(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair376 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter376 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run376() returns int {
    return match376(0) + match376("a") + iterate376({a: 1}, [1, 2]);
}

isolated int counter377 = 0;

type Pair377 record {|
    int a;
    string b;
|};

function match377(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate377(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair377 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter377 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run377() returns int {
    return match377(0) + match377("a") + iterate377({a: 1}, [1, 2]);
}

isolated int counter378 = 0;

type Pair378 record {|
    int a;
    string b;
|};

function match378(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate378(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair378 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter378 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run378() returns int {
    return match378(0) + match378("a") + iterate378({a: 1}, [1, 2]);
}

isolated int counter379 = 0;

type Pair379 record {|
    int a;
    string b;
|};

function match379(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate379(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair379 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter379 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run379() returns int {
    return match379(0) + match379("a") + iterate379({a: 1}, [1, 2]);
}

isolated int counter380 = 0;

type Pair380 record {|
    int a;
    string b;
|};

function match380(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate380(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair380 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter380 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run380() returns int {
    return match380(0) + match380("a") + iterate380({a: 1}, [1, 2]);
}

isolated int counter381 = 0;

type Pair381 record {|
    int a;
    string b;
|};

function match381(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate381(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair381 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter381 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run381() returns int {
    return match381(0) + match381("a") + iterate381({a: 1}, [1, 2]);
}

isolated int counter382 = 0;

type Pair382 record {|
    int a;
    string b;
|};

function match382(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate382(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair382 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter382 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run382() returns int {
    return match382(0) + match382("a") + iterate382({a: 1}, [1, 2]);
}

isolated int counter383 = 0;

type Pair383 record {|
    int a;
    string b;
|};

function match383(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate383(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair383 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter383 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run383() returns int {
    return match383(0) + match383("a") + iterate383({a: 1}, [1, 2]);
}

isolated int counter384 = 0;

type Pair384 record {|
    int a;
    string b;
|};

function match384(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate384(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair384 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter384 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run384() returns int {
    return match384(0) + match384("a") + iterate384({a: 1}, [1, 2]);
}

isolated int counter385 = 0;

type Pair385 record {|
    int a;
    string b;
|};

function match385(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate385(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair385 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter385 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run385() returns int {
    return match385(0) + match385("a") + iterate385({a: 1}, [1, 2]);
}

isolated int counter386 = 0;

type Pair386 record {|
    int a;
    string b;
|};

function match386(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate386(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair386 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter386 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run386() returns int {
    return match386(0) + match386("a") + iterate386({a: 1}, [1, 2]);
}

isolated int counter387 = 0;

type Pair387 record {|
    int a;
    string b;
|};

function match387(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate387(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair387 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter387 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run387() returns int {
    return match387(0) + match387("a") + iterate387({a: 1}, [1, 2]);
}

isolated int counter388 = 0;

type Pair388 record {|
    int a;
    string b;
|};

function match388(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate388(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair388 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter388 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run388() returns int {
    return match388(0) + match388("a") + iterate388({a: 1}, [1, 2]);
}

isolated int counter389 = 0;

type Pair389 record {|
    int a;
    string b;
|};

function match389(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate389(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair389 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter389 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run389() returns int {
    return match389(0) + match389("a") + iterate389({a: 1}, [1, 2]);
}

isolated int counter390 = 0;

type Pair390 record {|
    int a;
    string b;
|};

function match390(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate390(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair390 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter390 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run390() returns int {
    return match390(0) + match390("a") + iterate390({a: 1}, [1, 2]);
}

isolated int counter391 = 0;

type Pair391 record {|
    int a;
    string b;
|};

function match391(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate391(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair391 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter391 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run391() returns int {
    return match391(0) + match391("a") + iterate391({a: 1}, [1, 2]);
}

isolated int counter392 = 0;

type Pair392 record {|
    int a;
    string b;
|};

function match392(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate392(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair392 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter392 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run392() returns int {
    return match392(0) + match392("a") + iterate392({a: 1}, [1, 2]);
}

isolated int counter393 = 0;

type Pair393 record {|
    int a;
    string b;
|};

function match393(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate393(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair393 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter393 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run393() returns int {
    return match393(0) + match393("a") + iterate393({a: 1}, [1, 2]);
}

isolated int counter394 = 0;

type Pair394 record {|
    int a;
    string b;
|};

function match394(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate394(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair394 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter394 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run394() returns int {
    return match394(0) + match394("a") + iterate394({a: 1}, [1, 2]);
}

isolated int counter395 = 0;

type Pair395 record {|
    int a;
    string b;
|};

function match395(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate395(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair395 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter395 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run395() returns int {
    return match395(0) + match395("a") + iterate395({a: 1}, [1, 2]);
}

isolated int counter396 = 0;

type Pair396 record {|
    int a;
    string b;
|};

function match396(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate396(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair396 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter396 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run396() returns int {
    return match396(0) + match396("a") + iterate396({a: 1}, [1, 2]);
}

isolated int counter397 = 0;

type Pair397 record {|
    int a;
    string b;
|};

function match397(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate397(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair397 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter397 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run397() returns int {
    return match397(0) + match397("a") + iterate397({a: 1}, [1, 2]);
}

isolated int counter398 = 0;

type Pair398 record {|
    int a;
    string b;
|};

function match398(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate398(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair398 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter398 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run398() returns int {
    return match398(0) + match398("a") + iterate398({a: 1}, [1, 2]);
}

isolated int counter399 = 0;

type Pair399 record {|
    int a;
    string b;
|};

function match399(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate399(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair399 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter399 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run399() returns int {
    return match399(0) + match399("a") + iterate399({a: 1}, [1, 2]);
}

isolated int counter400 = 0;

type Pair400 record {|
    int a;
    string b;
|};

function match400(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate400(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair400 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter400 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run400() returns int {
    return match400(0) + match400("a") + iterate400({a: 1}, [1, 2]);
}

isolated int counter401 = 0;

type Pair401 record {|
    int a;
    string b;
|};

function match401(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate401(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair401 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter401 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run401() returns int {
    return match401(0) + match401("a") + iterate401({a: 1}, [1, 2]);
}

isolated int counter402 = 0;

type Pair402 record {|
    int a;
    string b;
|};

function match402(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate402(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair402 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter402 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run402() returns int {
    return match402(0) + match402("a") + iterate402({a: 1}, [1, 2]);
}

isolated int counter403 = 0;

type Pair403 record {|
    int a;
    string b;
|};

function match403(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate403(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair403 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter403 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run403() returns int {
    return match403(0) + match403("a") + iterate403({a: 1}, [1, 2]);
}

isolated int counter404 = 0;

type Pair404 record {|
    int a;
    string b;
|};

function match404(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate404(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair404 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter404 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run404() returns int {
    return match404(0) + match404("a") + iterate404({a: 1}, [1, 2]);
}

isolated int counter405 = 0;

type Pair405 record {|
    int a;
    string b;
|};

function match405(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate405(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair405 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter405 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run405() returns int {
    return match405(0) + match405("a") + iterate405({a: 1}, [1, 2]);
}

isolated int counter406 = 0;

type Pair406 record {|
    int a;
    string b;
|};

function match406(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate406(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair406 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter406 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run406() returns int {
    return match406(0) + match406("a") + iterate406({a: 1}, [1, 2]);
}

isolated int counter407 = 0;

type Pair407 record {|
    int a;
    string b;
|};

function match407(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate407(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair407 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter407 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run407() returns int {
    return match407(0) + match407("a") + iterate407({a: 1}, [1, 2]);
}

isolated int counter408 = 0;

type Pair408 record {|
    int a;
    string b;
|};

function match408(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate408(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair408 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter408 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run408() returns int {
    return match408(0) + match408("a") + iterate408({a: 1}, [1, 2]);
}

isolated int counter409 = 0;

type Pair409 record {|
    int a;
    string b;
|};

function match409(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate409(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair409 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter409 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run409() returns int {
    return match409(0) + match409("a") + iterate409({a: 1}, [1, 2]);
}

isolated int counter410 = 0;

type Pair410 record {|
    int a;
    string b;
|};

function match410(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate410(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair410 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter410 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run410() returns int {
    return match410(0) + match410("a") + iterate410({a: 1}, [1, 2]);
}

isolated int counter411 = 0;

type Pair411 record {|
    int a;
    string b;
|};

function match411(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate411(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair411 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter411 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run411() returns int {
    return match411(0) + match411("a") + iterate411({a: 1}, [1, 2]);
}

isolated int counter412 = 0;

type Pair412 record {|
    int a;
    string b;
|};

function match412(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate412(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair412 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter412 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run412() returns int {
    return match412(0) + match412("a") + iterate412({a: 1}, [1, 2]);
}

isolated int counter413 = 0;

type Pair413 record {|
    int a;
    string b;
|};

function match413(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate413(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair413 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter413 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run413() returns int {
    return match413(0) + match413("a") + iterate413({a: 1}, [1, 2]);
}

isolated int counter414 = 0;

type Pair414 record {|
    int a;
    string b;
|};

function match414(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate414(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair414 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter414 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run414() returns int {
    return match414(0) + match414("a") + iterate414({a: 1}, [1, 2]);
}

isolated int counter415 = 0;

type Pair415 record {|
    int a;
    string b;
|};

function match415(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate415(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair415 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter415 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run415() returns int {
    return match415(0) + match415("a") + iterate415({a: 1}, [1, 2]);
}

isolated int counter416 = 0;

type Pair416 record {|
    int a;
    string b;
|};

function match416(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate416(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair416 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter416 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run416() returns int {
    return match416(0) + match416("a") + iterate416({a: 1}, [1, 2]);
}

isolated int counter417 = 0;

type Pair417 record {|
    int a;
    string b;
|};

function match417(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate417(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair417 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter417 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run417() returns int {
    return match417(0) + match417("a") + iterate417({a: 1}, [1, 2]);
}

isolated int counter418 = 0;

type Pair418 record {|
    int a;
    string b;
|};

function match418(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate418(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair418 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter418 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run418() returns int {
    return match418(0) + match418("a") + iterate418({a: 1}, [1, 2]);
}

isolated int counter419 = 0;

type Pair419 record {|
    int a;
    string b;
|};

function match419(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate419(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair419 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter419 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run419() returns int {
    return match419(0) + match419("a") + iterate419({a: 1}, [1, 2]);
}

isolated int counter420 = 0;

type Pair420 record {|
    int a;
    string b;
|};

function match420(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate420(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair420 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter420 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run420() returns int {
    return match420(0) + match420("a") + iterate420({a: 1}, [1, 2]);
}

isolated int counter421 = 0;

type Pair421 record {|
    int a;
    string b;
|};

function match421(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate421(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair421 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter421 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run421() returns int {
    return match421(0) + match421("a") + iterate421({a: 1}, [1, 2]);
}

isolated int counter422 = 0;

type Pair422 record {|
    int a;
    string b;
|};

function match422(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate422(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair422 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter422 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run422() returns int {
    return match422(0) + match422("a") + iterate422({a: 1}, [1, 2]);
}

isolated int counter423 = 0;

type Pair423 record {|
    int a;
    string b;
|};

function match423(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate423(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair423 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter423 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run423() returns int {
    return match423(0) + match423("a") + iterate423({a: 1}, [1, 2]);
}

isolated int counter424 = 0;

type Pair424 record {|
    int a;
    string b;
|};

function match424(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate424(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair424 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter424 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run424() returns int {
    return match424(0) + match424("a") + iterate424({a: 1}, [1, 2]);
}

isolated int counter425 = 0;

type Pair425 record {|
    int a;
    string b;
|};

function match425(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate425(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair425 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter425 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run425() returns int {
    return match425(0) + match425("a") + iterate425({a: 1}, [1, 2]);
}

isolated int counter426 = 0;

type Pair426 record {|
    int a;
    string b;
|};

function match426(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate426(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair426 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter426 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run426() returns int {
    return match426(0) + match426("a") + iterate426({a: 1}, [1, 2]);
}

isolated int counter427 = 0;

type Pair427 record {|
    int a;
    string b;
|};

function match427(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate427(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair427 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter427 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run427() returns int {
    return match427(0) + match427("a") + iterate427({a: 1}, [1, 2]);
}

isolated int counter428 = 0;

type Pair428 record {|
    int a;
    string b;
|};

function match428(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate428(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair428 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter428 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run428() returns int {
    return match428(0) + match428("a") + iterate428({a: 1}, [1, 2]);
}

isolated int counter429 = 0;

type Pair429 record {|
    int a;
    string b;
|};

function match429(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate429(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair429 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter429 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run429() returns int {
    return match429(0) + match429("a") + iterate429({a: 1}, [1, 2]);
}

isolated int counter430 = 0;

type Pair430 record {|
    int a;
    string b;
|};

function match430(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate430(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair430 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter430 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run430() returns int {
    return match430(0) + match430("a") + iterate430({a: 1}, [1, 2]);
}

isolated int counter431 = 0;

type Pair431 record {|
    int a;
    string b;
|};

function match431(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate431(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair431 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter431 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run431() returns int {
    return match431(0) + match431("a") + iterate431({a: 1}, [1, 2]);
}

isolated int counter432 = 0;

type Pair432 record {|
    int a;
    string b;
|};

function match432(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate432(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair432 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter432 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run432() returns int {
    return match432(0) + match432("a") + iterate432({a: 1}, [1, 2]);
}

isolated int counter433 = 0;

type Pair433 record {|
    int a;
    string b;
|};

function match433(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate433(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair433 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter433 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run433() returns int {
    return match433(0) + match433("a") + iterate433({a: 1}, [1, 2]);
}

isolated int counter434 = 0;

type Pair434 record {|
    int a;
    string b;
|};

function match434(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate434(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair434 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter434 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run434() returns int {
    return match434(0) + match434("a") + iterate434({a: 1}, [1, 2]);
}

isolated int counter435 = 0;

type Pair435 record {|
    int a;
    string b;
|};

function match435(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate435(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair435 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter435 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run435() returns int {
    return match435(0) + match435("a") + iterate435({a: 1}, [1, 2]);
}

isolated int counter436 = 0;

type Pair436 record {|
    int a;
    string b;
|};

function match436(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate436(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair436 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter436 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run436() returns int {
    return match436(0) + match436("a") + iterate436({a: 1}, [1, 2]);
}

isolated int counter437 = 0;

type Pair437 record {|
    int a;
    string b;
|};

function match437(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate437(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair437 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter437 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run437() returns int {
    return match437(0) + match437("a") + iterate437({a: 1}, [1, 2]);
}

isolated int counter438 = 0;

type Pair438 record {|
    int a;
    string b;
|};

function match438(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate438(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair438 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter438 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run438() returns int {
    return match438(0) + match438("a") + iterate438({a: 1}, [1, 2]);
}

isolated int counter439 = 0;

type Pair439 record {|
    int a;
    string b;
|};

function match439(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate439(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair439 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter439 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run439() returns int {
    return match439(0) + match439("a") + iterate439({a: 1}, [1, 2]);
}

isolated int counter440 = 0;

type Pair440 record {|
    int a;
    string b;
|};

function match440(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate440(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair440 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter440 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run440() returns int {
    return match440(0) + match440("a") + iterate440({a: 1}, [1, 2]);
}

isolated int counter441 = 0;

type Pair441 record {|
    int a;
    string b;
|};

function match441(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate441(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair441 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter441 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run441() returns int {
    return match441(0) + match441("a") + iterate441({a: 1}, [1, 2]);
}

isolated int counter442 = 0;

type Pair442 record {|
    int a;
    string b;
|};

function match442(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate442(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair442 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter442 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run442() returns int {
    return match442(0) + match442("a") + iterate442({a: 1}, [1, 2]);
}

isolated int counter443 = 0;

type Pair443 record {|
    int a;
    string b;
|};

function match443(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate443(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair443 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter443 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run443() returns int {
    return match443(0) + match443("a") + iterate443({a: 1}, [1, 2]);
}

isolated int counter444 = 0;

type Pair444 record {|
    int a;
    string b;
|};

function match444(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate444(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair444 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter444 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run444() returns int {
    return match444(0) + match444("a") + iterate444({a: 1}, [1, 2]);
}

isolated int counter445 = 0;

type Pair445 record {|
    int a;
    string b;
|};

function match445(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate445(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair445 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter445 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run445() returns int {
    return match445(0) + match445("a") + iterate445({a: 1}, [1, 2]);
}

isolated int counter446 = 0;

type Pair446 record {|
    int a;
    string b;
|};

function match446(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate446(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair446 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter446 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run446() returns int {
    return match446(0) + match446("a") + iterate446({a: 1}, [1, 2]);
}

isolated int counter447 = 0;

type Pair447 record {|
    int a;
    string b;
|};

function match447(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate447(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair447 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter447 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run447() returns int {
    return match447(0) + match447("a") + iterate447({a: 1}, [1, 2]);
}

isolated int counter448 = 0;

type Pair448 record {|
    int a;
    string b;
|};

function match448(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate448(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair448 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter448 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run448() returns int {
    return match448(0) + match448("a") + iterate448({a: 1}, [1, 2]);
}

isolated int counter449 = 0;

type Pair449 record {|
    int a;
    string b;
|};

function match449(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate449(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair449 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter449 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run449() returns int {
    return match449(0) + match449("a") + iterate449({a: 1}, [1, 2]);
}

isolated int counter450 = 0;

type Pair450 record {|
    int a;
    string b;
|};

function match450(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate450(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair450 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter450 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run450() returns int {
    return match450(0) + match450("a") + iterate450({a: 1}, [1, 2]);
}

isolated int counter451 = 0;

type Pair451 record {|
    int a;
    string b;
|};

function match451(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate451(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair451 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter451 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run451() returns int {
    return match451(0) + match451("a") + iterate451({a: 1}, [1, 2]);
}

isolated int counter452 = 0;

type Pair452 record {|
    int a;
    string b;
|};

function match452(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate452(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair452 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter452 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run452() returns int {
    return match452(0) + match452("a") + iterate452({a: 1}, [1, 2]);
}

isolated int counter453 = 0;

type Pair453 record {|
    int a;
    string b;
|};

function match453(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate453(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair453 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter453 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run453() returns int {
    return match453(0) + match453("a") + iterate453({a: 1}, [1, 2]);
}

isolated int counter454 = 0;

type Pair454 record {|
    int a;
    string b;
|};

function match454(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate454(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair454 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter454 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run454() returns int {
    return match454(0) + match454("a") + iterate454({a: 1}, [1, 2]);
}

isolated int counter455 = 0;

type Pair455 record {|
    int a;
    string b;
|};

function match455(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate455(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair455 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter455 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run455() returns int {
    return match455(0) + match455("a") + iterate455({a: 1}, [1, 2]);
}

isolated int counter456 = 0;

type Pair456 record {|
    int a;
    string b;
|};

function match456(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate456(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair456 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter456 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run456() returns int {
    return match456(0) + match456("a") + iterate456({a: 1}, [1, 2]);
}

isolated int counter457 = 0;

type Pair457 record {|
    int a;
    string b;
|};

function match457(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate457(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair457 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter457 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run457() returns int {
    return match457(0) + match457("a") + iterate457({a: 1}, [1, 2]);
}

isolated int counter458 = 0;

type Pair458 record {|
    int a;
    string b;
|};

function match458(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate458(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair458 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter458 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run458() returns int {
    return match458(0) + match458("a") + iterate458({a: 1}, [1, 2]);
}

isolated int counter459 = 0;

type Pair459 record {|
    int a;
    string b;
|};

function match459(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate459(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair459 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter459 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run459() returns int {
    return match459(0) + match459("a") + iterate459({a: 1}, [1, 2]);
}

isolated int counter460 = 0;

type Pair460 record {|
    int a;
    string b;
|};

function match460(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate460(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair460 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter460 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run460() returns int {
    return match460(0) + match460("a") + iterate460({a: 1}, [1, 2]);
}

isolated int counter461 = 0;

type Pair461 record {|
    int a;
    string b;
|};

function match461(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate461(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair461 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter461 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run461() returns int {
    return match461(0) + match461("a") + iterate461({a: 1}, [1, 2]);
}

isolated int counter462 = 0;

type Pair462 record {|
    int a;
    string b;
|};

function match462(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate462(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair462 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter462 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run462() returns int {
    return match462(0) + match462("a") + iterate462({a: 1}, [1, 2]);
}

isolated int counter463 = 0;

type Pair463 record {|
    int a;
    string b;
|};

function match463(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate463(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair463 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter463 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run463() returns int {
    return match463(0) + match463("a") + iterate463({a: 1}, [1, 2]);
}

isolated int counter464 = 0;

type Pair464 record {|
    int a;
    string b;
|};

function match464(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate464(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair464 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter464 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run464() returns int {
    return match464(0) + match464("a") + iterate464({a: 1}, [1, 2]);
}

isolated int counter465 = 0;

type Pair465 record {|
    int a;
    string b;
|};

function match465(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate465(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair465 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter465 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run465() returns int {
    return match465(0) + match465("a") + iterate465({a: 1}, [1, 2]);
}

isolated int counter466 = 0;

type Pair466 record {|
    int a;
    string b;
|};

function match466(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate466(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair466 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter466 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run466() returns int {
    return match466(0) + match466("a") + iterate466({a: 1}, [1, 2]);
}

isolated int counter467 = 0;

type Pair467 record {|
    int a;
    string b;
|};

function match467(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate467(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair467 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter467 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run467() returns int {
    return match467(0) + match467("a") + iterate467({a: 1}, [1, 2]);
}

isolated int counter468 = 0;

type Pair468 record {|
    int a;
    string b;
|};

function match468(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate468(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair468 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter468 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run468() returns int {
    return match468(0) + match468("a") + iterate468({a: 1}, [1, 2]);
}

isolated int counter469 = 0;

type Pair469 record {|
    int a;
    string b;
|};

function match469(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate469(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair469 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter469 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run469() returns int {
    return match469(0) + match469("a") + iterate469({a: 1}, [1, 2]);
}

isolated int counter470 = 0;

type Pair470 record {|
    int a;
    string b;
|};

function match470(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate470(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair470 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter470 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run470() returns int {
    return match470(0) + match470("a") + iterate470({a: 1}, [1, 2]);
}

isolated int counter471 = 0;

type Pair471 record {|
    int a;
    string b;
|};

function match471(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate471(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair471 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter471 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run471() returns int {
    return match471(0) + match471("a") + iterate471({a: 1}, [1, 2]);
}

isolated int counter472 = 0;

type Pair472 record {|
    int a;
    string b;
|};

function match472(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate472(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair472 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter472 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run472() returns int {
    return match472(0) + match472("a") + iterate472({a: 1}, [1, 2]);
}

isolated int counter473 = 0;

type Pair473 record {|
    int a;
    string b;
|};

function match473(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate473(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair473 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter473 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run473() returns int {
    return match473(0) + match473("a") + iterate473({a: 1}, [1, 2]);
}

isolated int counter474 = 0;

type Pair474 record {|
    int a;
    string b;
|};

function match474(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate474(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair474 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter474 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run474() returns int {
    return match474(0) + match474("a") + iterate474({a: 1}, [1, 2]);
}

isolated int counter475 = 0;

type Pair475 record {|
    int a;
    string b;
|};

function match475(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate475(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair475 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter475 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run475() returns int {
    return match475(0) + match475("a") + iterate475({a: 1}, [1, 2]);
}

isolated int counter476 = 0;

type Pair476 record {|
    int a;
    string b;
|};

function match476(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate476(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair476 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter476 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run476() returns int {
    return match476(0) + match476("a") + iterate476({a: 1}, [1, 2]);
}

isolated int counter477 = 0;

type Pair477 record {|
    int a;
    string b;
|};

function match477(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate477(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair477 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter477 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run477() returns int {
    return match477(0) + match477("a") + iterate477({a: 1}, [1, 2]);
}

isolated int counter478 = 0;

type Pair478 record {|
    int a;
    string b;
|};

function match478(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate478(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair478 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter478 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run478() returns int {
    return match478(0) + match478("a") + iterate478({a: 1}, [1, 2]);
}

isolated int counter479 = 0;

type Pair479 record {|
    int a;
    string b;
|};

function match479(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate479(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair479 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter479 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run479() returns int {
    return match479(0) + match479("a") + iterate479({a: 1}, [1, 2]);
}

isolated int counter480 = 0;

type Pair480 record {|
    int a;
    string b;
|};

function match480(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate480(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair480 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter480 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run480() returns int {
    return match480(0) + match480("a") + iterate480({a: 1}, [1, 2]);
}

isolated int counter481 = 0;

type Pair481 record {|
    int a;
    string b;
|};

function match481(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate481(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair481 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter481 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run481() returns int {
    return match481(0) + match481("a") + iterate481({a: 1}, [1, 2]);
}

isolated int counter482 = 0;

type Pair482 record {|
    int a;
    string b;
|};

function match482(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate482(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair482 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter482 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run482() returns int {
    return match482(0) + match482("a") + iterate482({a: 1}, [1, 2]);
}

isolated int counter483 = 0;

type Pair483 record {|
    int a;
    string b;
|};

function match483(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate483(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair483 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter483 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run483() returns int {
    return match483(0) + match483("a") + iterate483({a: 1}, [1, 2]);
}

isolated int counter484 = 0;

type Pair484 record {|
    int a;
    string b;
|};

function match484(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate484(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair484 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter484 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run484() returns int {
    return match484(0) + match484("a") + iterate484({a: 1}, [1, 2]);
}

isolated int counter485 = 0;

type Pair485 record {|
    int a;
    string b;
|};

function match485(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate485(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair485 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter485 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run485() returns int {
    return match485(0) + match485("a") + iterate485({a: 1}, [1, 2]);
}

isolated int counter486 = 0;

type Pair486 record {|
    int a;
    string b;
|};

function match486(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate486(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair486 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter486 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run486() returns int {
    return match486(0) + match486("a") + iterate486({a: 1}, [1, 2]);
}

isolated int counter487 = 0;

type Pair487 record {|
    int a;
    string b;
|};

function match487(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate487(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair487 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter487 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run487() returns int {
    return match487(0) + match487("a") + iterate487({a: 1}, [1, 2]);
}

isolated int counter488 = 0;

type Pair488 record {|
    int a;
    string b;
|};

function match488(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate488(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair488 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter488 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run488() returns int {
    return match488(0) + match488("a") + iterate488({a: 1}, [1, 2]);
}

isolated int counter489 = 0;

type Pair489 record {|
    int a;
    string b;
|};

function match489(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate489(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair489 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter489 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run489() returns int {
    return match489(0) + match489("a") + iterate489({a: 1}, [1, 2]);
}

isolated int counter490 = 0;

type Pair490 record {|
    int a;
    string b;
|};

function match490(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate490(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair490 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter490 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run490() returns int {
    return match490(0) + match490("a") + iterate490({a: 1}, [1, 2]);
}

isolated int counter491 = 0;

type Pair491 record {|
    int a;
    string b;
|};

function match491(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate491(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair491 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter491 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run491() returns int {
    return match491(0) + match491("a") + iterate491({a: 1}, [1, 2]);
}

isolated int counter492 = 0;

type Pair492 record {|
    int a;
    string b;
|};

function match492(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate492(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair492 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter492 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run492() returns int {
    return match492(0) + match492("a") + iterate492({a: 1}, [1, 2]);
}

isolated int counter493 = 0;

type Pair493 record {|
    int a;
    string b;
|};

function match493(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate493(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair493 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter493 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run493() returns int {
    return match493(0) + match493("a") + iterate493({a: 1}, [1, 2]);
}

isolated int counter494 = 0;

type Pair494 record {|
    int a;
    string b;
|};

function match494(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate494(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair494 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter494 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run494() returns int {
    return match494(0) + match494("a") + iterate494({a: 1}, [1, 2]);
}

isolated int counter495 = 0;

type Pair495 record {|
    int a;
    string b;
|};

function match495(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate495(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair495 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter495 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run495() returns int {
    return match495(0) + match495("a") + iterate495({a: 1}, [1, 2]);
}

isolated int counter496 = 0;

type Pair496 record {|
    int a;
    string b;
|};

function match496(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate496(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair496 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter496 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run496() returns int {
    return match496(0) + match496("a") + iterate496({a: 1}, [1, 2]);
}

isolated int counter497 = 0;

type Pair497 record {|
    int a;
    string b;
|};

function match497(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate497(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair497 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter497 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run497() returns int {
    return match497(0) + match497("a") + iterate497({a: 1}, [1, 2]);
}

isolated int counter498 = 0;

type Pair498 record {|
    int a;
    string b;
|};

function match498(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate498(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair498 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter498 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run498() returns int {
    return match498(0) + match498("a") + iterate498({a: 1}, [1, 2]);
}

isolated int counter499 = 0;

type Pair499 record {|
    int a;
    string b;
|};

function match499(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate499(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair499 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter499 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run499() returns int {
    return match499(0) + match499("a") + iterate499({a: 1}, [1, 2]);
}

isolated int counter500 = 0;

type Pair500 record {|
    int a;
    string b;
|};

function match500(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate500(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair500 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter500 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run500() returns int {
    return match500(0) + match500("a") + iterate500({a: 1}, [1, 2]);
}

isolated int counter501 = 0;

type Pair501 record {|
    int a;
    string b;
|};

function match501(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate501(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair501 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter501 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run501() returns int {
    return match501(0) + match501("a") + iterate501({a: 1}, [1, 2]);
}

isolated int counter502 = 0;

type Pair502 record {|
    int a;
    string b;
|};

function match502(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate502(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair502 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter502 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run502() returns int {
    return match502(0) + match502("a") + iterate502({a: 1}, [1, 2]);
}

isolated int counter503 = 0;

type Pair503 record {|
    int a;
    string b;
|};

function match503(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate503(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair503 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter503 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run503() returns int {
    return match503(0) + match503("a") + iterate503({a: 1}, [1, 2]);
}

isolated int counter504 = 0;

type Pair504 record {|
    int a;
    string b;
|};

function match504(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate504(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair504 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter504 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run504() returns int {
    return match504(0) + match504("a") + iterate504({a: 1}, [1, 2]);
}

isolated int counter505 = 0;

type Pair505 record {|
    int a;
    string b;
|};

function match505(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate505(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair505 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter505 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run505() returns int {
    return match505(0) + match505("a") + iterate505({a: 1}, [1, 2]);
}

isolated int counter506 = 0;

type Pair506 record {|
    int a;
    string b;
|};

function match506(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate506(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair506 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter506 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run506() returns int {
    return match506(0) + match506("a") + iterate506({a: 1}, [1, 2]);
}

isolated int counter507 = 0;

type Pair507 record {|
    int a;
    string b;
|};

function match507(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate507(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair507 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter507 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run507() returns int {
    return match507(0) + match507("a") + iterate507({a: 1}, [1, 2]);
}

isolated int counter508 = 0;

type Pair508 record {|
    int a;
    string b;
|};

function match508(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate508(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair508 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter508 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run508() returns int {
    return match508(0) + match508("a") + iterate508({a: 1}, [1, 2]);
}

isolated int counter509 = 0;

type Pair509 record {|
    int a;
    string b;
|};

function match509(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate509(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair509 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter509 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run509() returns int {
    return match509(0) + match509("a") + iterate509({a: 1}, [1, 2]);
}

isolated int counter510 = 0;

type Pair510 record {|
    int a;
    string b;
|};

function match510(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate510(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair510 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter510 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run510() returns int {
    return match510(0) + match510("a") + iterate510({a: 1}, [1, 2]);
}

isolated int counter511 = 0;

type Pair511 record {|
    int a;
    string b;
|};

function match511(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate511(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair511 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter511 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run511() returns int {
    return match511(0) + match511("a") + iterate511({a: 1}, [1, 2]);
}

isolated int counter512 = 0;

type Pair512 record {|
    int a;
    string b;
|};

function match512(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate512(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair512 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter512 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run512() returns int {
    return match512(0) + match512("a") + iterate512({a: 1}, [1, 2]);
}

isolated int counter513 = 0;

type Pair513 record {|
    int a;
    string b;
|};

function match513(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate513(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair513 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter513 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run513() returns int {
    return match513(0) + match513("a") + iterate513({a: 1}, [1, 2]);
}

isolated int counter514 = 0;

type Pair514 record {|
    int a;
    string b;
|};

function match514(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate514(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair514 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter514 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run514() returns int {
    return match514(0) + match514("a") + iterate514({a: 1}, [1, 2]);
}

isolated int counter515 = 0;

type Pair515 record {|
    int a;
    string b;
|};

function match515(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate515(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair515 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter515 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run515() returns int {
    return match515(0) + match515("a") + iterate515({a: 1}, [1, 2]);
}

isolated int counter516 = 0;

type Pair516 record {|
    int a;
    string b;
|};

function match516(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate516(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair516 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter516 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run516() returns int {
    return match516(0) + match516("a") + iterate516({a: 1}, [1, 2]);
}

isolated int counter517 = 0;

type Pair517 record {|
    int a;
    string b;
|};

function match517(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate517(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair517 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter517 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run517() returns int {
    return match517(0) + match517("a") + iterate517({a: 1}, [1, 2]);
}

isolated int counter518 = 0;

type Pair518 record {|
    int a;
    string b;
|};

function match518(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate518(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair518 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter518 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run518() returns int {
    return match518(0) + match518("a") + iterate518({a: 1}, [1, 2]);
}

isolated int counter519 = 0;

type Pair519 record {|
    int a;
    string b;
|};

function match519(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate519(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair519 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter519 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run519() returns int {
    return match519(0) + match519("a") + iterate519({a: 1}, [1, 2]);
}

isolated int counter520 = 0;

type Pair520 record {|
    int a;
    string b;
|};

function match520(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate520(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair520 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter520 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run520() returns int {
    return match520(0) + match520("a") + iterate520({a: 1}, [1, 2]);
}

isolated int counter521 = 0;

type Pair521 record {|
    int a;
    string b;
|};

function match521(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate521(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair521 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter521 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run521() returns int {
    return match521(0) + match521("a") + iterate521({a: 1}, [1, 2]);
}

isolated int counter522 = 0;

type Pair522 record {|
    int a;
    string b;
|};

function match522(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate522(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair522 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter522 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run522() returns int {
    return match522(0) + match522("a") + iterate522({a: 1}, [1, 2]);
}

isolated int counter523 = 0;

type Pair523 record {|
    int a;
    string b;
|};

function match523(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate523(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair523 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter523 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run523() returns int {
    return match523(0) + match523("a") + iterate523({a: 1}, [1, 2]);
}

isolated int counter524 = 0;

type Pair524 record {|
    int a;
    string b;
|};

function match524(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate524(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair524 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter524 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run524() returns int {
    return match524(0) + match524("a") + iterate524({a: 1}, [1, 2]);
}

isolated int counter525 = 0;

type Pair525 record {|
    int a;
    string b;
|};

function match525(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate525(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair525 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter525 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run525() returns int {
    return match525(0) + match525("a") + iterate525({a: 1}, [1, 2]);
}

isolated int counter526 = 0;

type Pair526 record {|
    int a;
    string b;
|};

function match526(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate526(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair526 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter526 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run526() returns int {
    return match526(0) + match526("a") + iterate526({a: 1}, [1, 2]);
}

isolated int counter527 = 0;

type Pair527 record {|
    int a;
    string b;
|};

function match527(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate527(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair527 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter527 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run527() returns int {
    return match527(0) + match527("a") + iterate527({a: 1}, [1, 2]);
}

isolated int counter528 = 0;

type Pair528 record {|
    int a;
    string b;
|};

function match528(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate528(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair528 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter528 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run528() returns int {
    return match528(0) + match528("a") + iterate528({a: 1}, [1, 2]);
}

isolated int counter529 = 0;

type Pair529 record {|
    int a;
    string b;
|};

function match529(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate529(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair529 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter529 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run529() returns int {
    return match529(0) + match529("a") + iterate529({a: 1}, [1, 2]);
}

isolated int counter530 = 0;

type Pair530 record {|
    int a;
    string b;
|};

function match530(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate530(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair530 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter530 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run530() returns int {
    return match530(0) + match530("a") + iterate530({a: 1}, [1, 2]);
}

isolated int counter531 = 0;

type Pair531 record {|
    int a;
    string b;
|};

function match531(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate531(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair531 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter531 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run531() returns int {
    return match531(0) + match531("a") + iterate531({a: 1}, [1, 2]);
}

isolated int counter532 = 0;

type Pair532 record {|
    int a;
    string b;
|};

function match532(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate532(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair532 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter532 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run532() returns int {
    return match532(0) + match532("a") + iterate532({a: 1}, [1, 2]);
}

isolated int counter533 = 0;

type Pair533 record {|
    int a;
    string b;
|};

function match533(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate533(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair533 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter533 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run533() returns int {
    return match533(0) + match533("a") + iterate533({a: 1}, [1, 2]);
}

isolated int counter534 = 0;

type Pair534 record {|
    int a;
    string b;
|};

function match534(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate534(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair534 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter534 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run534() returns int {
    return match534(0) + match534("a") + iterate534({a: 1}, [1, 2]);
}

isolated int counter535 = 0;

type Pair535 record {|
    int a;
    string b;
|};

function match535(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate535(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair535 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter535 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run535() returns int {
    return match535(0) + match535("a") + iterate535({a: 1}, [1, 2]);
}

isolated int counter536 = 0;

type Pair536 record {|
    int a;
    string b;
|};

function match536(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate536(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair536 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter536 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run536() returns int {
    return match536(0) + match536("a") + iterate536({a: 1}, [1, 2]);
}

isolated int counter537 = 0;

type Pair537 record {|
    int a;
    string b;
|};

function match537(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate537(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair537 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter537 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run537() returns int {
    return match537(0) + match537("a") + iterate537({a: 1}, [1, 2]);
}

isolated int counter538 = 0;

type Pair538 record {|
    int a;
    string b;
|};

function match538(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate538(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair538 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter538 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run538() returns int {
    return match538(0) + match538("a") + iterate538({a: 1}, [1, 2]);
}

isolated int counter539 = 0;

type Pair539 record {|
    int a;
    string b;
|};

function match539(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate539(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair539 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter539 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run539() returns int {
    return match539(0) + match539("a") + iterate539({a: 1}, [1, 2]);
}

isolated int counter540 = 0;

type Pair540 record {|
    int a;
    string b;
|};

function match540(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate540(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair540 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter540 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run540() returns int {
    return match540(0) + match540("a") + iterate540({a: 1}, [1, 2]);
}

isolated int counter541 = 0;

type Pair541 record {|
    int a;
    string b;
|};

function match541(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate541(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair541 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter541 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run541() returns int {
    return match541(0) + match541("a") + iterate541({a: 1}, [1, 2]);
}

isolated int counter542 = 0;

type Pair542 record {|
    int a;
    string b;
|};

function match542(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate542(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair542 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter542 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run542() returns int {
    return match542(0) + match542("a") + iterate542({a: 1}, [1, 2]);
}

isolated int counter543 = 0;

type Pair543 record {|
    int a;
    string b;
|};

function match543(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate543(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair543 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter543 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run543() returns int {
    return match543(0) + match543("a") + iterate543({a: 1}, [1, 2]);
}

isolated int counter544 = 0;

type Pair544 record {|
    int a;
    string b;
|};

function match544(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate544(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair544 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter544 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run544() returns int {
    return match544(0) + match544("a") + iterate544({a: 1}, [1, 2]);
}

isolated int counter545 = 0;

type Pair545 record {|
    int a;
    string b;
|};

function match545(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate545(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair545 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter545 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run545() returns int {
    return match545(0) + match545("a") + iterate545({a: 1}, [1, 2]);
}

isolated int counter546 = 0;

type Pair546 record {|
    int a;
    string b;
|};

function match546(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate546(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair546 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter546 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run546() returns int {
    return match546(0) + match546("a") + iterate546({a: 1}, [1, 2]);
}

isolated int counter547 = 0;

type Pair547 record {|
    int a;
    string b;
|};

function match547(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate547(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair547 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter547 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run547() returns int {
    return match547(0) + match547("a") + iterate547({a: 1}, [1, 2]);
}

isolated int counter548 = 0;

type Pair548 record {|
    int a;
    string b;
|};

function match548(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate548(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair548 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter548 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run548() returns int {
    return match548(0) + match548("a") + iterate548({a: 1}, [1, 2]);
}

isolated int counter549 = 0;

type Pair549 record {|
    int a;
    string b;
|};

function match549(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate549(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair549 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter549 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run549() returns int {
    return match549(0) + match549("a") + iterate549({a: 1}, [1, 2]);
}

isolated int counter550 = 0;

type Pair550 record {|
    int a;
    string b;
|};

function match550(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate550(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair550 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter550 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run550() returns int {
    return match550(0) + match550("a") + iterate550({a: 1}, [1, 2]);
}

isolated int counter551 = 0;

type Pair551 record {|
    int a;
    string b;
|};

function match551(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate551(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair551 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter551 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run551() returns int {
    return match551(0) + match551("a") + iterate551({a: 1}, [1, 2]);
}

isolated int counter552 = 0;

type Pair552 record {|
    int a;
    string b;
|};

function match552(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate552(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair552 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter552 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run552() returns int {
    return match552(0) + match552("a") + iterate552({a: 1}, [1, 2]);
}

isolated int counter553 = 0;

type Pair553 record {|
    int a;
    string b;
|};

function match553(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate553(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair553 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter553 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run553() returns int {
    return match553(0) + match553("a") + iterate553({a: 1}, [1, 2]);
}

isolated int counter554 = 0;

type Pair554 record {|
    int a;
    string b;
|};

function match554(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate554(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair554 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter554 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run554() returns int {
    return match554(0) + match554("a") + iterate554({a: 1}, [1, 2]);
}

isolated int counter555 = 0;

type Pair555 record {|
    int a;
    string b;
|};

function match555(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate555(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair555 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter555 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run555() returns int {
    return match555(0) + match555("a") + iterate555({a: 1}, [1, 2]);
}

isolated int counter556 = 0;

type Pair556 record {|
    int a;
    string b;
|};

function match556(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate556(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair556 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter556 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run556() returns int {
    return match556(0) + match556("a") + iterate556({a: 1}, [1, 2]);
}

isolated int counter557 = 0;

type Pair557 record {|
    int a;
    string b;
|};

function match557(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate557(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair557 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter557 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run557() returns int {
    return match557(0) + match557("a") + iterate557({a: 1}, [1, 2]);
}

isolated int counter558 = 0;

type Pair558 record {|
    int a;
    string b;
|};

function match558(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate558(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair558 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter558 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run558() returns int {
    return match558(0) + match558("a") + iterate558({a: 1}, [1, 2]);
}

isolated int counter559 = 0;

type Pair559 record {|
    int a;
    string b;
|};

function match559(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate559(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair559 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter559 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run559() returns int {
    return match559(0) + match559("a") + iterate559({a: 1}, [1, 2]);
}

isolated int counter560 = 0;

type Pair560 record {|
    int a;
    string b;
|};

function match560(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate560(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair560 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter560 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run560() returns int {
    return match560(0) + match560("a") + iterate560({a: 1}, [1, 2]);
}

isolated int counter561 = 0;

type Pair561 record {|
    int a;
    string b;
|};

function match561(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate561(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair561 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter561 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run561() returns int {
    return match561(0) + match561("a") + iterate561({a: 1}, [1, 2]);
}

isolated int counter562 = 0;

type Pair562 record {|
    int a;
    string b;
|};

function match562(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate562(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair562 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter562 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run562() returns int {
    return match562(0) + match562("a") + iterate562({a: 1}, [1, 2]);
}

isolated int counter563 = 0;

type Pair563 record {|
    int a;
    string b;
|};

function match563(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate563(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair563 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter563 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run563() returns int {
    return match563(0) + match563("a") + iterate563({a: 1}, [1, 2]);
}

isolated int counter564 = 0;

type Pair564 record {|
    int a;
    string b;
|};

function match564(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate564(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair564 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter564 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run564() returns int {
    return match564(0) + match564("a") + iterate564({a: 1}, [1, 2]);
}

isolated int counter565 = 0;

type Pair565 record {|
    int a;
    string b;
|};

function match565(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate565(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair565 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter565 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run565() returns int {
    return match565(0) + match565("a") + iterate565({a: 1}, [1, 2]);
}

isolated int counter566 = 0;

type Pair566 record {|
    int a;
    string b;
|};

function match566(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate566(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair566 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter566 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run566() returns int {
    return match566(0) + match566("a") + iterate566({a: 1}, [1, 2]);
}

isolated int counter567 = 0;

type Pair567 record {|
    int a;
    string b;
|};

function match567(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate567(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair567 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter567 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run567() returns int {
    return match567(0) + match567("a") + iterate567({a: 1}, [1, 2]);
}

isolated int counter568 = 0;

type Pair568 record {|
    int a;
    string b;
|};

function match568(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate568(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair568 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter568 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run568() returns int {
    return match568(0) + match568("a") + iterate568({a: 1}, [1, 2]);
}

isolated int counter569 = 0;

type Pair569 record {|
    int a;
    string b;
|};

function match569(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate569(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair569 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter569 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run569() returns int {
    return match569(0) + match569("a") + iterate569({a: 1}, [1, 2]);
}

isolated int counter570 = 0;

type Pair570 record {|
    int a;
    string b;
|};

function match570(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate570(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair570 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter570 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run570() returns int {
    return match570(0) + match570("a") + iterate570({a: 1}, [1, 2]);
}

isolated int counter571 = 0;

type Pair571 record {|
    int a;
    string b;
|};

function match571(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate571(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair571 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter571 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run571() returns int {
    return match571(0) + match571("a") + iterate571({a: 1}, [1, 2]);
}

isolated int counter572 = 0;

type Pair572 record {|
    int a;
    string b;
|};

function match572(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate572(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair572 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter572 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run572() returns int {
    return match572(0) + match572("a") + iterate572({a: 1}, [1, 2]);
}

isolated int counter573 = 0;

type Pair573 record {|
    int a;
    string b;
|};

function match573(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate573(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair573 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter573 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run573() returns int {
    return match573(0) + match573("a") + iterate573({a: 1}, [1, 2]);
}

isolated int counter574 = 0;

type Pair574 record {|
    int a;
    string b;
|};

function match574(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate574(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair574 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter574 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run574() returns int {
    return match574(0) + match574("a") + iterate574({a: 1}, [1, 2]);
}

isolated int counter575 = 0;

type Pair575 record {|
    int a;
    string b;
|};

function match575(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate575(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair575 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter575 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run575() returns int {
    return match575(0) + match575("a") + iterate575({a: 1}, [1, 2]);
}

isolated int counter576 = 0;

type Pair576 record {|
    int a;
    string b;
|};

function match576(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate576(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair576 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter576 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run576() returns int {
    return match576(0) + match576("a") + iterate576({a: 1}, [1, 2]);
}

isolated int counter577 = 0;

type Pair577 record {|
    int a;
    string b;
|};

function match577(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate577(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair577 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter577 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run577() returns int {
    return match577(0) + match577("a") + iterate577({a: 1}, [1, 2]);
}

isolated int counter578 = 0;

type Pair578 record {|
    int a;
    string b;
|};

function match578(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate578(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair578 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter578 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run578() returns int {
    return match578(0) + match578("a") + iterate578({a: 1}, [1, 2]);
}

isolated int counter579 = 0;

type Pair579 record {|
    int a;
    string b;
|};

function match579(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate579(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair579 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter579 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run579() returns int {
    return match579(0) + match579("a") + iterate579({a: 1}, [1, 2]);
}

isolated int counter580 = 0;

type Pair580 record {|
    int a;
    string b;
|};

function match580(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate580(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair580 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter580 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run580() returns int {
    return match580(0) + match580("a") + iterate580({a: 1}, [1, 2]);
}

isolated int counter581 = 0;

type Pair581 record {|
    int a;
    string b;
|};

function match581(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate581(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair581 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter581 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run581() returns int {
    return match581(0) + match581("a") + iterate581({a: 1}, [1, 2]);
}

isolated int counter582 = 0;

type Pair582 record {|
    int a;
    string b;
|};

function match582(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate582(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair582 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter582 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run582() returns int {
    return match582(0) + match582("a") + iterate582({a: 1}, [1, 2]);
}

isolated int counter583 = 0;

type Pair583 record {|
    int a;
    string b;
|};

function match583(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate583(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair583 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter583 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run583() returns int {
    return match583(0) + match583("a") + iterate583({a: 1}, [1, 2]);
}

isolated int counter584 = 0;

type Pair584 record {|
    int a;
    string b;
|};

function match584(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate584(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair584 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter584 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run584() returns int {
    return match584(0) + match584("a") + iterate584({a: 1}, [1, 2]);
}

isolated int counter585 = 0;

type Pair585 record {|
    int a;
    string b;
|};

function match585(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate585(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair585 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter585 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run585() returns int {
    return match585(0) + match585("a") + iterate585({a: 1}, [1, 2]);
}

isolated int counter586 = 0;

type Pair586 record {|
    int a;
    string b;
|};

function match586(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate586(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair586 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter586 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run586() returns int {
    return match586(0) + match586("a") + iterate586({a: 1}, [1, 2]);
}

isolated int counter587 = 0;

type Pair587 record {|
    int a;
    string b;
|};

function match587(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate587(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair587 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter587 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run587() returns int {
    return match587(0) + match587("a") + iterate587({a: 1}, [1, 2]);
}

isolated int counter588 = 0;

type Pair588 record {|
    int a;
    string b;
|};

function match588(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate588(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair588 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter588 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run588() returns int {
    return match588(0) + match588("a") + iterate588({a: 1}, [1, 2]);
}

isolated int counter589 = 0;

type Pair589 record {|
    int a;
    string b;
|};

function match589(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate589(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair589 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter589 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run589() returns int {
    return match589(0) + match589("a") + iterate589({a: 1}, [1, 2]);
}

isolated int counter590 = 0;

type Pair590 record {|
    int a;
    string b;
|};

function match590(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate590(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair590 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter590 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run590() returns int {
    return match590(0) + match590("a") + iterate590({a: 1}, [1, 2]);
}

isolated int counter591 = 0;

type Pair591 record {|
    int a;
    string b;
|};

function match591(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate591(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair591 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter591 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run591() returns int {
    return match591(0) + match591("a") + iterate591({a: 1}, [1, 2]);
}

isolated int counter592 = 0;

type Pair592 record {|
    int a;
    string b;
|};

function match592(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate592(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair592 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter592 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run592() returns int {
    return match592(0) + match592("a") + iterate592({a: 1}, [1, 2]);
}

isolated int counter593 = 0;

type Pair593 record {|
    int a;
    string b;
|};

function match593(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate593(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair593 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter593 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run593() returns int {
    return match593(0) + match593("a") + iterate593({a: 1}, [1, 2]);
}

isolated int counter594 = 0;

type Pair594 record {|
    int a;
    string b;
|};

function match594(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate594(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair594 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter594 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run594() returns int {
    return match594(0) + match594("a") + iterate594({a: 1}, [1, 2]);
}

isolated int counter595 = 0;

type Pair595 record {|
    int a;
    string b;
|};

function match595(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate595(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair595 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter595 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run595() returns int {
    return match595(0) + match595("a") + iterate595({a: 1}, [1, 2]);
}

isolated int counter596 = 0;

type Pair596 record {|
    int a;
    string b;
|};

function match596(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate596(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair596 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter596 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run596() returns int {
    return match596(0) + match596("a") + iterate596({a: 1}, [1, 2]);
}

isolated int counter597 = 0;

type Pair597 record {|
    int a;
    string b;
|};

function match597(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate597(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair597 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter597 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run597() returns int {
    return match597(0) + match597("a") + iterate597({a: 1}, [1, 2]);
}

isolated int counter598 = 0;

type Pair598 record {|
    int a;
    string b;
|};

function match598(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate598(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair598 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter598 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run598() returns int {
    return match598(0) + match598("a") + iterate598({a: 1}, [1, 2]);
}

isolated int counter599 = 0;

type Pair599 record {|
    int a;
    string b;
|};

function match599(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate599(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair599 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter599 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run599() returns int {
    return match599(0) + match599("a") + iterate599({a: 1}, [1, 2]);
}

isolated int counter600 = 0;

type Pair600 record {|
    int a;
    string b;
|};

function match600(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate600(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair600 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter600 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run600() returns int {
    return match600(0) + match600("a") + iterate600({a: 1}, [1, 2]);
}

isolated int counter601 = 0;

type Pair601 record {|
    int a;
    string b;
|};

function match601(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate601(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair601 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter601 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run601() returns int {
    return match601(0) + match601("a") + iterate601({a: 1}, [1, 2]);
}

isolated int counter602 = 0;

type Pair602 record {|
    int a;
    string b;
|};

function match602(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate602(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair602 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter602 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run602() returns int {
    return match602(0) + match602("a") + iterate602({a: 1}, [1, 2]);
}

isolated int counter603 = 0;

type Pair603 record {|
    int a;
    string b;
|};

function match603(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate603(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair603 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter603 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run603() returns int {
    return match603(0) + match603("a") + iterate603({a: 1}, [1, 2]);
}

isolated int counter604 = 0;

type Pair604 record {|
    int a;
    string b;
|};

function match604(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate604(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair604 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter604 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run604() returns int {
    return match604(0) + match604("a") + iterate604({a: 1}, [1, 2]);
}

isolated int counter605 = 0;

type Pair605 record {|
    int a;
    string b;
|};

function match605(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate605(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair605 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter605 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run605() returns int {
    return match605(0) + match605("a") + iterate605({a: 1}, [1, 2]);
}

isolated int counter606 = 0;

type Pair606 record {|
    int a;
    string b;
|};

function match606(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate606(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair606 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter606 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run606() returns int {
    return match606(0) + match606("a") + iterate606({a: 1}, [1, 2]);
}

isolated int counter607 = 0;

type Pair607 record {|
    int a;
    string b;
|};

function match607(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate607(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair607 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter607 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run607() returns int {
    return match607(0) + match607("a") + iterate607({a: 1}, [1, 2]);
}

isolated int counter608 = 0;

type Pair608 record {|
    int a;
    string b;
|};

function match608(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate608(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair608 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter608 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run608() returns int {
    return match608(0) + match608("a") + iterate608({a: 1}, [1, 2]);
}

isolated int counter609 = 0;

type Pair609 record {|
    int a;
    string b;
|};

function match609(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate609(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair609 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter609 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run609() returns int {
    return match609(0) + match609("a") + iterate609({a: 1}, [1, 2]);
}

isolated int counter610 = 0;

type Pair610 record {|
    int a;
    string b;
|};

function match610(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate610(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair610 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter610 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run610() returns int {
    return match610(0) + match610("a") + iterate610({a: 1}, [1, 2]);
}

isolated int counter611 = 0;

type Pair611 record {|
    int a;
    string b;
|};

function match611(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate611(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair611 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter611 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run611() returns int {
    return match611(0) + match611("a") + iterate611({a: 1}, [1, 2]);
}

isolated int counter612 = 0;

type Pair612 record {|
    int a;
    string b;
|};

function match612(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate612(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair612 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter612 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run612() returns int {
    return match612(0) + match612("a") + iterate612({a: 1}, [1, 2]);
}

isolated int counter613 = 0;

type Pair613 record {|
    int a;
    string b;
|};

function match613(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate613(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair613 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter613 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run613() returns int {
    return match613(0) + match613("a") + iterate613({a: 1}, [1, 2]);
}

isolated int counter614 = 0;

type Pair614 record {|
    int a;
    string b;
|};

function match614(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate614(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair614 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter614 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run614() returns int {
    return match614(0) + match614("a") + iterate614({a: 1}, [1, 2]);
}

isolated int counter615 = 0;

type Pair615 record {|
    int a;
    string b;
|};

function match615(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate615(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair615 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter615 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run615() returns int {
    return match615(0) + match615("a") + iterate615({a: 1}, [1, 2]);
}

isolated int counter616 = 0;

type Pair616 record {|
    int a;
    string b;
|};

function match616(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate616(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair616 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter616 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run616() returns int {
    return match616(0) + match616("a") + iterate616({a: 1}, [1, 2]);
}

isolated int counter617 = 0;

type Pair617 record {|
    int a;
    string b;
|};

function match617(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate617(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair617 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter617 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run617() returns int {
    return match617(0) + match617("a") + iterate617({a: 1}, [1, 2]);
}

isolated int counter618 = 0;

type Pair618 record {|
    int a;
    string b;
|};

function match618(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate618(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair618 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter618 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run618() returns int {
    return match618(0) + match618("a") + iterate618({a: 1}, [1, 2]);
}

isolated int counter619 = 0;

type Pair619 record {|
    int a;
    string b;
|};

function match619(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate619(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair619 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter619 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run619() returns int {
    return match619(0) + match619("a") + iterate619({a: 1}, [1, 2]);
}

isolated int counter620 = 0;

type Pair620 record {|
    int a;
    string b;
|};

function match620(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate620(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair620 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter620 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run620() returns int {
    return match620(0) + match620("a") + iterate620({a: 1}, [1, 2]);
}

isolated int counter621 = 0;

type Pair621 record {|
    int a;
    string b;
|};

function match621(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate621(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair621 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter621 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run621() returns int {
    return match621(0) + match621("a") + iterate621({a: 1}, [1, 2]);
}

isolated int counter622 = 0;

type Pair622 record {|
    int a;
    string b;
|};

function match622(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate622(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair622 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter622 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run622() returns int {
    return match622(0) + match622("a") + iterate622({a: 1}, [1, 2]);
}

isolated int counter623 = 0;

type Pair623 record {|
    int a;
    string b;
|};

function match623(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate623(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair623 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter623 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run623() returns int {
    return match623(0) + match623("a") + iterate623({a: 1}, [1, 2]);
}

isolated int counter624 = 0;

type Pair624 record {|
    int a;
    string b;
|};

function match624(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate624(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair624 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter624 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run624() returns int {
    return match624(0) + match624("a") + iterate624({a: 1}, [1, 2]);
}

isolated int counter625 = 0;

type Pair625 record {|
    int a;
    string b;
|};

function match625(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate625(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair625 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter625 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run625() returns int {
    return match625(0) + match625("a") + iterate625({a: 1}, [1, 2]);
}

isolated int counter626 = 0;

type Pair626 record {|
    int a;
    string b;
|};

function match626(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate626(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair626 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter626 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run626() returns int {
    return match626(0) + match626("a") + iterate626({a: 1}, [1, 2]);
}

isolated int counter627 = 0;

type Pair627 record {|
    int a;
    string b;
|};

function match627(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate627(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair627 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter627 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run627() returns int {
    return match627(0) + match627("a") + iterate627({a: 1}, [1, 2]);
}

isolated int counter628 = 0;

type Pair628 record {|
    int a;
    string b;
|};

function match628(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate628(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair628 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter628 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run628() returns int {
    return match628(0) + match628("a") + iterate628({a: 1}, [1, 2]);
}

isolated int counter629 = 0;

type Pair629 record {|
    int a;
    string b;
|};

function match629(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate629(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair629 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter629 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run629() returns int {
    return match629(0) + match629("a") + iterate629({a: 1}, [1, 2]);
}

isolated int counter630 = 0;

type Pair630 record {|
    int a;
    string b;
|};

function match630(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate630(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair630 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter630 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run630() returns int {
    return match630(0) + match630("a") + iterate630({a: 1}, [1, 2]);
}

isolated int counter631 = 0;

type Pair631 record {|
    int a;
    string b;
|};

function match631(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate631(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair631 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter631 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run631() returns int {
    return match631(0) + match631("a") + iterate631({a: 1}, [1, 2]);
}

isolated int counter632 = 0;

type Pair632 record {|
    int a;
    string b;
|};

function match632(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate632(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair632 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter632 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run632() returns int {
    return match632(0) + match632("a") + iterate632({a: 1}, [1, 2]);
}

isolated int counter633 = 0;

type Pair633 record {|
    int a;
    string b;
|};

function match633(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate633(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair633 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter633 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run633() returns int {
    return match633(0) + match633("a") + iterate633({a: 1}, [1, 2]);
}

isolated int counter634 = 0;

type Pair634 record {|
    int a;
    string b;
|};

function match634(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate634(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair634 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter634 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run634() returns int {
    return match634(0) + match634("a") + iterate634({a: 1}, [1, 2]);
}

isolated int counter635 = 0;

type Pair635 record {|
    int a;
    string b;
|};

function match635(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate635(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair635 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter635 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run635() returns int {
    return match635(0) + match635("a") + iterate635({a: 1}, [1, 2]);
}

isolated int counter636 = 0;

type Pair636 record {|
    int a;
    string b;
|};

function match636(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate636(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair636 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter636 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run636() returns int {
    return match636(0) + match636("a") + iterate636({a: 1}, [1, 2]);
}

isolated int counter637 = 0;

type Pair637 record {|
    int a;
    string b;
|};

function match637(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate637(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair637 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter637 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run637() returns int {
    return match637(0) + match637("a") + iterate637({a: 1}, [1, 2]);
}

isolated int counter638 = 0;

type Pair638 record {|
    int a;
    string b;
|};

function match638(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate638(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair638 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter638 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run638() returns int {
    return match638(0) + match638("a") + iterate638({a: 1}, [1, 2]);
}

isolated int counter639 = 0;

type Pair639 record {|
    int a;
    string b;
|};

function match639(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate639(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair639 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter639 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run639() returns int {
    return match639(0) + match639("a") + iterate639({a: 1}, [1, 2]);
}

isolated int counter640 = 0;

type Pair640 record {|
    int a;
    string b;
|};

function match640(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate640(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair640 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter640 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run640() returns int {
    return match640(0) + match640("a") + iterate640({a: 1}, [1, 2]);
}

isolated int counter641 = 0;

type Pair641 record {|
    int a;
    string b;
|};

function match641(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate641(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair641 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter641 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run641() returns int {
    return match641(0) + match641("a") + iterate641({a: 1}, [1, 2]);
}

isolated int counter642 = 0;

type Pair642 record {|
    int a;
    string b;
|};

function match642(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate642(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair642 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter642 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run642() returns int {
    return match642(0) + match642("a") + iterate642({a: 1}, [1, 2]);
}

isolated int counter643 = 0;

type Pair643 record {|
    int a;
    string b;
|};

function match643(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate643(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair643 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter643 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run643() returns int {
    return match643(0) + match643("a") + iterate643({a: 1}, [1, 2]);
}

isolated int counter644 = 0;

type Pair644 record {|
    int a;
    string b;
|};

function match644(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate644(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair644 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter644 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run644() returns int {
    return match644(0) + match644("a") + iterate644({a: 1}, [1, 2]);
}

isolated int counter645 = 0;

type Pair645 record {|
    int a;
    string b;
|};

function match645(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate645(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair645 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter645 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run645() returns int {
    return match645(0) + match645("a") + iterate645({a: 1}, [1, 2]);
}

isolated int counter646 = 0;

type Pair646 record {|
    int a;
    string b;
|};

function match646(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate646(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair646 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter646 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run646() returns int {
    return match646(0) + match646("a") + iterate646({a: 1}, [1, 2]);
}

isolated int counter647 = 0;

type Pair647 record {|
    int a;
    string b;
|};

function match647(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate647(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair647 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter647 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run647() returns int {
    return match647(0) + match647("a") + iterate647({a: 1}, [1, 2]);
}

isolated int counter648 = 0;

type Pair648 record {|
    int a;
    string b;
|};

function match648(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate648(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair648 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter648 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run648() returns int {
    return match648(0) + match648("a") + iterate648({a: 1}, [1, 2]);
}

isolated int counter649 = 0;

type Pair649 record {|
    int a;
    string b;
|};

function match649(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate649(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair649 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter649 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run649() returns int {
    return match649(0) + match649("a") + iterate649({a: 1}, [1, 2]);
}

isolated int counter650 = 0;

type Pair650 record {|
    int a;
    string b;
|};

function match650(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate650(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair650 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter650 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run650() returns int {
    return match650(0) + match650("a") + iterate650({a: 1}, [1, 2]);
}

isolated int counter651 = 0;

type Pair651 record {|
    int a;
    string b;
|};

function match651(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate651(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair651 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter651 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run651() returns int {
    return match651(0) + match651("a") + iterate651({a: 1}, [1, 2]);
}

isolated int counter652 = 0;

type Pair652 record {|
    int a;
    string b;
|};

function match652(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate652(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair652 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter652 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run652() returns int {
    return match652(0) + match652("a") + iterate652({a: 1}, [1, 2]);
}

isolated int counter653 = 0;

type Pair653 record {|
    int a;
    string b;
|};

function match653(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate653(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair653 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter653 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run653() returns int {
    return match653(0) + match653("a") + iterate653({a: 1}, [1, 2]);
}

isolated int counter654 = 0;

type Pair654 record {|
    int a;
    string b;
|};

function match654(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate654(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair654 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter654 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run654() returns int {
    return match654(0) + match654("a") + iterate654({a: 1}, [1, 2]);
}

isolated int counter655 = 0;

type Pair655 record {|
    int a;
    string b;
|};

function match655(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate655(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair655 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter655 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run655() returns int {
    return match655(0) + match655("a") + iterate655({a: 1}, [1, 2]);
}

isolated int counter656 = 0;

type Pair656 record {|
    int a;
    string b;
|};

function match656(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate656(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair656 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter656 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run656() returns int {
    return match656(0) + match656("a") + iterate656({a: 1}, [1, 2]);
}

isolated int counter657 = 0;

type Pair657 record {|
    int a;
    string b;
|};

function match657(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate657(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair657 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter657 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run657() returns int {
    return match657(0) + match657("a") + iterate657({a: 1}, [1, 2]);
}

isolated int counter658 = 0;

type Pair658 record {|
    int a;
    string b;
|};

function match658(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate658(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair658 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter658 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run658() returns int {
    return match658(0) + match658("a") + iterate658({a: 1}, [1, 2]);
}

isolated int counter659 = 0;

type Pair659 record {|
    int a;
    string b;
|};

function match659(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate659(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair659 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter659 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run659() returns int {
    return match659(0) + match659("a") + iterate659({a: 1}, [1, 2]);
}

isolated int counter660 = 0;

type Pair660 record {|
    int a;
    string b;
|};

function match660(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate660(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair660 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter660 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run660() returns int {
    return match660(0) + match660("a") + iterate660({a: 1}, [1, 2]);
}

isolated int counter661 = 0;

type Pair661 record {|
    int a;
    string b;
|};

function match661(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate661(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair661 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter661 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run661() returns int {
    return match661(0) + match661("a") + iterate661({a: 1}, [1, 2]);
}

isolated int counter662 = 0;

type Pair662 record {|
    int a;
    string b;
|};

function match662(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate662(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair662 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter662 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run662() returns int {
    return match662(0) + match662("a") + iterate662({a: 1}, [1, 2]);
}

isolated int counter663 = 0;

type Pair663 record {|
    int a;
    string b;
|};

function match663(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate663(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair663 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter663 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run663() returns int {
    return match663(0) + match663("a") + iterate663({a: 1}, [1, 2]);
}

isolated int counter664 = 0;

type Pair664 record {|
    int a;
    string b;
|};

function match664(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate664(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair664 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter664 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run664() returns int {
    return match664(0) + match664("a") + iterate664({a: 1}, [1, 2]);
}

isolated int counter665 = 0;

type Pair665 record {|
    int a;
    string b;
|};

function match665(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate665(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair665 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter665 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run665() returns int {
    return match665(0) + match665("a") + iterate665({a: 1}, [1, 2]);
}

isolated int counter666 = 0;

type Pair666 record {|
    int a;
    string b;
|};

function match666(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate666(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair666 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter666 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run666() returns int {
    return match666(0) + match666("a") + iterate666({a: 1}, [1, 2]);
}

isolated int counter667 = 0;

type Pair667 record {|
    int a;
    string b;
|};

function match667(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate667(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair667 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter667 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run667() returns int {
    return match667(0) + match667("a") + iterate667({a: 1}, [1, 2]);
}

isolated int counter668 = 0;

type Pair668 record {|
    int a;
    string b;
|};

function match668(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate668(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair668 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter668 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run668() returns int {
    return match668(0) + match668("a") + iterate668({a: 1}, [1, 2]);
}

isolated int counter669 = 0;

type Pair669 record {|
    int a;
    string b;
|};

function match669(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate669(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair669 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter669 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run669() returns int {
    return match669(0) + match669("a") + iterate669({a: 1}, [1, 2]);
}

isolated int counter670 = 0;

type Pair670 record {|
    int a;
    string b;
|};

function match670(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate670(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair670 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter670 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run670() returns int {
    return match670(0) + match670("a") + iterate670({a: 1}, [1, 2]);
}

isolated int counter671 = 0;

type Pair671 record {|
    int a;
    string b;
|};

function match671(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate671(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair671 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter671 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run671() returns int {
    return match671(0) + match671("a") + iterate671({a: 1}, [1, 2]);
}

isolated int counter672 = 0;

type Pair672 record {|
    int a;
    string b;
|};

function match672(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate672(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair672 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter672 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run672() returns int {
    return match672(0) + match672("a") + iterate672({a: 1}, [1, 2]);
}

isolated int counter673 = 0;

type Pair673 record {|
    int a;
    string b;
|};

function match673(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate673(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair673 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter673 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run673() returns int {
    return match673(0) + match673("a") + iterate673({a: 1}, [1, 2]);
}

isolated int counter674 = 0;

type Pair674 record {|
    int a;
    string b;
|};

function match674(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate674(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair674 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter674 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run674() returns int {
    return match674(0) + match674("a") + iterate674({a: 1}, [1, 2]);
}

isolated int counter675 = 0;

type Pair675 record {|
    int a;
    string b;
|};

function match675(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate675(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair675 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter675 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run675() returns int {
    return match675(0) + match675("a") + iterate675({a: 1}, [1, 2]);
}

isolated int counter676 = 0;

type Pair676 record {|
    int a;
    string b;
|};

function match676(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate676(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair676 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter676 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run676() returns int {
    return match676(0) + match676("a") + iterate676({a: 1}, [1, 2]);
}

isolated int counter677 = 0;

type Pair677 record {|
    int a;
    string b;
|};

function match677(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate677(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair677 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter677 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run677() returns int {
    return match677(0) + match677("a") + iterate677({a: 1}, [1, 2]);
}

isolated int counter678 = 0;

type Pair678 record {|
    int a;
    string b;
|};

function match678(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate678(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair678 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter678 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run678() returns int {
    return match678(0) + match678("a") + iterate678({a: 1}, [1, 2]);
}

isolated int counter679 = 0;

type Pair679 record {|
    int a;
    string b;
|};

function match679(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate679(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair679 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter679 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run679() returns int {
    return match679(0) + match679("a") + iterate679({a: 1}, [1, 2]);
}

isolated int counter680 = 0;

type Pair680 record {|
    int a;
    string b;
|};

function match680(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate680(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair680 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter680 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run680() returns int {
    return match680(0) + match680("a") + iterate680({a: 1}, [1, 2]);
}

isolated int counter681 = 0;

type Pair681 record {|
    int a;
    string b;
|};

function match681(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate681(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair681 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter681 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run681() returns int {
    return match681(0) + match681("a") + iterate681({a: 1}, [1, 2]);
}

isolated int counter682 = 0;

type Pair682 record {|
    int a;
    string b;
|};

function match682(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate682(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair682 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter682 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run682() returns int {
    return match682(0) + match682("a") + iterate682({a: 1}, [1, 2]);
}

isolated int counter683 = 0;

type Pair683 record {|
    int a;
    string b;
|};

function match683(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate683(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair683 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter683 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run683() returns int {
    return match683(0) + match683("a") + iterate683({a: 1}, [1, 2]);
}

isolated int counter684 = 0;

type Pair684 record {|
    int a;
    string b;
|};

function match684(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate684(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair684 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter684 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run684() returns int {
    return match684(0) + match684("a") + iterate684({a: 1}, [1, 2]);
}

isolated int counter685 = 0;

type Pair685 record {|
    int a;
    string b;
|};

function match685(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate685(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair685 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter685 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run685() returns int {
    return match685(0) + match685("a") + iterate685({a: 1}, [1, 2]);
}

isolated int counter686 = 0;

type Pair686 record {|
    int a;
    string b;
|};

function match686(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate686(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair686 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter686 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run686() returns int {
    return match686(0) + match686("a") + iterate686({a: 1}, [1, 2]);
}

isolated int counter687 = 0;

type Pair687 record {|
    int a;
    string b;
|};

function match687(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate687(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair687 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter687 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run687() returns int {
    return match687(0) + match687("a") + iterate687({a: 1}, [1, 2]);
}

isolated int counter688 = 0;

type Pair688 record {|
    int a;
    string b;
|};

function match688(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate688(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair688 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter688 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run688() returns int {
    return match688(0) + match688("a") + iterate688({a: 1}, [1, 2]);
}

isolated int counter689 = 0;

type Pair689 record {|
    int a;
    string b;
|};

function match689(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate689(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair689 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter689 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run689() returns int {
    return match689(0) + match689("a") + iterate689({a: 1}, [1, 2]);
}

isolated int counter690 = 0;

type Pair690 record {|
    int a;
    string b;
|};

function match690(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate690(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair690 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter690 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run690() returns int {
    return match690(0) + match690("a") + iterate690({a: 1}, [1, 2]);
}

isolated int counter691 = 0;

type Pair691 record {|
    int a;
    string b;
|};

function match691(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate691(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair691 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter691 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run691() returns int {
    return match691(0) + match691("a") + iterate691({a: 1}, [1, 2]);
}

isolated int counter692 = 0;

type Pair692 record {|
    int a;
    string b;
|};

function match692(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate692(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair692 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter692 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run692() returns int {
    return match692(0) + match692("a") + iterate692({a: 1}, [1, 2]);
}

isolated int counter693 = 0;

type Pair693 record {|
    int a;
    string b;
|};

function match693(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate693(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair693 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter693 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run693() returns int {
    return match693(0) + match693("a") + iterate693({a: 1}, [1, 2]);
}

isolated int counter694 = 0;

type Pair694 record {|
    int a;
    string b;
|};

function match694(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate694(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair694 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter694 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run694() returns int {
    return match694(0) + match694("a") + iterate694({a: 1}, [1, 2]);
}

isolated int counter695 = 0;

type Pair695 record {|
    int a;
    string b;
|};

function match695(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate695(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair695 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter695 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run695() returns int {
    return match695(0) + match695("a") + iterate695({a: 1}, [1, 2]);
}

isolated int counter696 = 0;

type Pair696 record {|
    int a;
    string b;
|};

function match696(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate696(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair696 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter696 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run696() returns int {
    return match696(0) + match696("a") + iterate696({a: 1}, [1, 2]);
}

isolated int counter697 = 0;

type Pair697 record {|
    int a;
    string b;
|};

function match697(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate697(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair697 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter697 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run697() returns int {
    return match697(0) + match697("a") + iterate697({a: 1}, [1, 2]);
}

isolated int counter698 = 0;

type Pair698 record {|
    int a;
    string b;
|};

function match698(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate698(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair698 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter698 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run698() returns int {
    return match698(0) + match698("a") + iterate698({a: 1}, [1, 2]);
}

isolated int counter699 = 0;

type Pair699 record {|
    int a;
    string b;
|};

function match699(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate699(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair699 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter699 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run699() returns int {
    return match699(0) + match699("a") + iterate699({a: 1}, [1, 2]);
}

isolated int counter700 = 0;

type Pair700 record {|
    int a;
    string b;
|};

function match700(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate700(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair700 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter700 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run700() returns int {
    return match700(0) + match700("a") + iterate700({a: 1}, [1, 2]);
}

isolated int counter701 = 0;

type Pair701 record {|
    int a;
    string b;
|};

function match701(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate701(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair701 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter701 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run701() returns int {
    return match701(0) + match701("a") + iterate701({a: 1}, [1, 2]);
}

isolated int counter702 = 0;

type Pair702 record {|
    int a;
    string b;
|};

function match702(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate702(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair702 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter702 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run702() returns int {
    return match702(0) + match702("a") + iterate702({a: 1}, [1, 2]);
}

isolated int counter703 = 0;

type Pair703 record {|
    int a;
    string b;
|};

function match703(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate703(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair703 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter703 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run703() returns int {
    return match703(0) + match703("a") + iterate703({a: 1}, [1, 2]);
}

isolated int counter704 = 0;

type Pair704 record {|
    int a;
    string b;
|};

function match704(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate704(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair704 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter704 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run704() returns int {
    return match704(0) + match704("a") + iterate704({a: 1}, [1, 2]);
}

isolated int counter705 = 0;

type Pair705 record {|
    int a;
    string b;
|};

function match705(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate705(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair705 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter705 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run705() returns int {
    return match705(0) + match705("a") + iterate705({a: 1}, [1, 2]);
}

isolated int counter706 = 0;

type Pair706 record {|
    int a;
    string b;
|};

function match706(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate706(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair706 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter706 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run706() returns int {
    return match706(0) + match706("a") + iterate706({a: 1}, [1, 2]);
}

isolated int counter707 = 0;

type Pair707 record {|
    int a;
    string b;
|};

function match707(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate707(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair707 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter707 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run707() returns int {
    return match707(0) + match707("a") + iterate707({a: 1}, [1, 2]);
}

isolated int counter708 = 0;

type Pair708 record {|
    int a;
    string b;
|};

function match708(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate708(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair708 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter708 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run708() returns int {
    return match708(0) + match708("a") + iterate708({a: 1}, [1, 2]);
}

isolated int counter709 = 0;

type Pair709 record {|
    int a;
    string b;
|};

function match709(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate709(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair709 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter709 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run709() returns int {
    return match709(0) + match709("a") + iterate709({a: 1}, [1, 2]);
}

isolated int counter710 = 0;

type Pair710 record {|
    int a;
    string b;
|};

function match710(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate710(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair710 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter710 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run710() returns int {
    return match710(0) + match710("a") + iterate710({a: 1}, [1, 2]);
}

isolated int counter711 = 0;

type Pair711 record {|
    int a;
    string b;
|};

function match711(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate711(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair711 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter711 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run711() returns int {
    return match711(0) + match711("a") + iterate711({a: 1}, [1, 2]);
}

isolated int counter712 = 0;

type Pair712 record {|
    int a;
    string b;
|};

function match712(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate712(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair712 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter712 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run712() returns int {
    return match712(0) + match712("a") + iterate712({a: 1}, [1, 2]);
}

isolated int counter713 = 0;

type Pair713 record {|
    int a;
    string b;
|};

function match713(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate713(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair713 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter713 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run713() returns int {
    return match713(0) + match713("a") + iterate713({a: 1}, [1, 2]);
}

isolated int counter714 = 0;

type Pair714 record {|
    int a;
    string b;
|};

function match714(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate714(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair714 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter714 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run714() returns int {
    return match714(0) + match714("a") + iterate714({a: 1}, [1, 2]);
}

isolated int counter715 = 0;

type Pair715 record {|
    int a;
    string b;
|};

function match715(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate715(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair715 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter715 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run715() returns int {
    return match715(0) + match715("a") + iterate715({a: 1}, [1, 2]);
}

isolated int counter716 = 0;

type Pair716 record {|
    int a;
    string b;
|};

function match716(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate716(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair716 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter716 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run716() returns int {
    return match716(0) + match716("a") + iterate716({a: 1}, [1, 2]);
}

isolated int counter717 = 0;

type Pair717 record {|
    int a;
    string b;
|};

function match717(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate717(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair717 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter717 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run717() returns int {
    return match717(0) + match717("a") + iterate717({a: 1}, [1, 2]);
}

isolated int counter718 = 0;

type Pair718 record {|
    int a;
    string b;
|};

function match718(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate718(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair718 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter718 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run718() returns int {
    return match718(0) + match718("a") + iterate718({a: 1}, [1, 2]);
}

isolated int counter719 = 0;

type Pair719 record {|
    int a;
    string b;
|};

function match719(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate719(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair719 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter719 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run719() returns int {
    return match719(0) + match719("a") + iterate719({a: 1}, [1, 2]);
}

isolated int counter720 = 0;

type Pair720 record {|
    int a;
    string b;
|};

function match720(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate720(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair720 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter720 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run720() returns int {
    return match720(0) + match720("a") + iterate720({a: 1}, [1, 2]);
}

isolated int counter721 = 0;

type Pair721 record {|
    int a;
    string b;
|};

function match721(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate721(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair721 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter721 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run721() returns int {
    return match721(0) + match721("a") + iterate721({a: 1}, [1, 2]);
}

isolated int counter722 = 0;

type Pair722 record {|
    int a;
    string b;
|};

function match722(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate722(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair722 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter722 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run722() returns int {
    return match722(0) + match722("a") + iterate722({a: 1}, [1, 2]);
}

isolated int counter723 = 0;

type Pair723 record {|
    int a;
    string b;
|};

function match723(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate723(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair723 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter723 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run723() returns int {
    return match723(0) + match723("a") + iterate723({a: 1}, [1, 2]);
}

isolated int counter724 = 0;

type Pair724 record {|
    int a;
    string b;
|};

function match724(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate724(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair724 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter724 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run724() returns int {
    return match724(0) + match724("a") + iterate724({a: 1}, [1, 2]);
}

isolated int counter725 = 0;

type Pair725 record {|
    int a;
    string b;
|};

function match725(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate725(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair725 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter725 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run725() returns int {
    return match725(0) + match725("a") + iterate725({a: 1}, [1, 2]);
}

isolated int counter726 = 0;

type Pair726 record {|
    int a;
    string b;
|};

function match726(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate726(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair726 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter726 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run726() returns int {
    return match726(0) + match726("a") + iterate726({a: 1}, [1, 2]);
}

isolated int counter727 = 0;

type Pair727 record {|
    int a;
    string b;
|};

function match727(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate727(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair727 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter727 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run727() returns int {
    return match727(0) + match727("a") + iterate727({a: 1}, [1, 2]);
}

isolated int counter728 = 0;

type Pair728 record {|
    int a;
    string b;
|};

function match728(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate728(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair728 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter728 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run728() returns int {
    return match728(0) + match728("a") + iterate728({a: 1}, [1, 2]);
}

isolated int counter729 = 0;

type Pair729 record {|
    int a;
    string b;
|};

function match729(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate729(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair729 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter729 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run729() returns int {
    return match729(0) + match729("a") + iterate729({a: 1}, [1, 2]);
}

isolated int counter730 = 0;

type Pair730 record {|
    int a;
    string b;
|};

function match730(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate730(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair730 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter730 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run730() returns int {
    return match730(0) + match730("a") + iterate730({a: 1}, [1, 2]);
}

isolated int counter731 = 0;

type Pair731 record {|
    int a;
    string b;
|};

function match731(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate731(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair731 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter731 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run731() returns int {
    return match731(0) + match731("a") + iterate731({a: 1}, [1, 2]);
}

isolated int counter732 = 0;

type Pair732 record {|
    int a;
    string b;
|};

function match732(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate732(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair732 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter732 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run732() returns int {
    return match732(0) + match732("a") + iterate732({a: 1}, [1, 2]);
}

isolated int counter733 = 0;

type Pair733 record {|
    int a;
    string b;
|};

function match733(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate733(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair733 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter733 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run733() returns int {
    return match733(0) + match733("a") + iterate733({a: 1}, [1, 2]);
}

isolated int counter734 = 0;

type Pair734 record {|
    int a;
    string b;
|};

function match734(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate734(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair734 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter734 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run734() returns int {
    return match734(0) + match734("a") + iterate734({a: 1}, [1, 2]);
}

isolated int counter735 = 0;

type Pair735 record {|
    int a;
    string b;
|};

function match735(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate735(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair735 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter735 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run735() returns int {
    return match735(0) + match735("a") + iterate735({a: 1}, [1, 2]);
}

isolated int counter736 = 0;

type Pair736 record {|
    int a;
    string b;
|};

function match736(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate736(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair736 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter736 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run736() returns int {
    return match736(0) + match736("a") + iterate736({a: 1}, [1, 2]);
}

isolated int counter737 = 0;

type Pair737 record {|
    int a;
    string b;
|};

function match737(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate737(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair737 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter737 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run737() returns int {
    return match737(0) + match737("a") + iterate737({a: 1}, [1, 2]);
}

isolated int counter738 = 0;

type Pair738 record {|
    int a;
    string b;
|};

function match738(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate738(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair738 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter738 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run738() returns int {
    return match738(0) + match738("a") + iterate738({a: 1}, [1, 2]);
}

isolated int counter739 = 0;

type Pair739 record {|
    int a;
    string b;
|};

function match739(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate739(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair739 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter739 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run739() returns int {
    return match739(0) + match739("a") + iterate739({a: 1}, [1, 2]);
}

isolated int counter740 = 0;

type Pair740 record {|
    int a;
    string b;
|};

function match740(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate740(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair740 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter740 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run740() returns int {
    return match740(0) + match740("a") + iterate740({a: 1}, [1, 2]);
}

isolated int counter741 = 0;

type Pair741 record {|
    int a;
    string b;
|};

function match741(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate741(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair741 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter741 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run741() returns int {
    return match741(0) + match741("a") + iterate741({a: 1}, [1, 2]);
}

isolated int counter742 = 0;

type Pair742 record {|
    int a;
    string b;
|};

function match742(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate742(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair742 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter742 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run742() returns int {
    return match742(0) + match742("a") + iterate742({a: 1}, [1, 2]);
}

isolated int counter743 = 0;

type Pair743 record {|
    int a;
    string b;
|};

function match743(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate743(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair743 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter743 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run743() returns int {
    return match743(0) + match743("a") + iterate743({a: 1}, [1, 2]);
}

isolated int counter744 = 0;

type Pair744 record {|
    int a;
    string b;
|};

function match744(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate744(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair744 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter744 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run744() returns int {
    return match744(0) + match744("a") + iterate744({a: 1}, [1, 2]);
}

isolated int counter745 = 0;

type Pair745 record {|
    int a;
    string b;
|};

function match745(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate745(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair745 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter745 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run745() returns int {
    return match745(0) + match745("a") + iterate745({a: 1}, [1, 2]);
}

isolated int counter746 = 0;

type Pair746 record {|
    int a;
    string b;
|};

function match746(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate746(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair746 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter746 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run746() returns int {
    return match746(0) + match746("a") + iterate746({a: 1}, [1, 2]);
}

isolated int counter747 = 0;

type Pair747 record {|
    int a;
    string b;
|};

function match747(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate747(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair747 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter747 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run747() returns int {
    return match747(0) + match747("a") + iterate747({a: 1}, [1, 2]);
}

isolated int counter748 = 0;

type Pair748 record {|
    int a;
    string b;
|};

function match748(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate748(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair748 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter748 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run748() returns int {
    return match748(0) + match748("a") + iterate748({a: 1}, [1, 2]);
}

isolated int counter749 = 0;

type Pair749 record {|
    int a;
    string b;
|};

function match749(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate749(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair749 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter749 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run749() returns int {
    return match749(0) + match749("a") + iterate749({a: 1}, [1, 2]);
}

isolated int counter750 = 0;

type Pair750 record {|
    int a;
    string b;
|};

function match750(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate750(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair750 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter750 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run750() returns int {
    return match750(0) + match750("a") + iterate750({a: 1}, [1, 2]);
}

isolated int counter751 = 0;

type Pair751 record {|
    int a;
    string b;
|};

function match751(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate751(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair751 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter751 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run751() returns int {
    return match751(0) + match751("a") + iterate751({a: 1}, [1, 2]);
}

isolated int counter752 = 0;

type Pair752 record {|
    int a;
    string b;
|};

function match752(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate752(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair752 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter752 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run752() returns int {
    return match752(0) + match752("a") + iterate752({a: 1}, [1, 2]);
}

isolated int counter753 = 0;

type Pair753 record {|
    int a;
    string b;
|};

function match753(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate753(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair753 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter753 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run753() returns int {
    return match753(0) + match753("a") + iterate753({a: 1}, [1, 2]);
}

isolated int counter754 = 0;

type Pair754 record {|
    int a;
    string b;
|};

function match754(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate754(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair754 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter754 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run754() returns int {
    return match754(0) + match754("a") + iterate754({a: 1}, [1, 2]);
}

isolated int counter755 = 0;

type Pair755 record {|
    int a;
    string b;
|};

function match755(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate755(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair755 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter755 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run755() returns int {
    return match755(0) + match755("a") + iterate755({a: 1}, [1, 2]);
}

isolated int counter756 = 0;

type Pair756 record {|
    int a;
    string b;
|};

function match756(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate756(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair756 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter756 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run756() returns int {
    return match756(0) + match756("a") + iterate756({a: 1}, [1, 2]);
}

isolated int counter757 = 0;

type Pair757 record {|
    int a;
    string b;
|};

function match757(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate757(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair757 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter757 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run757() returns int {
    return match757(0) + match757("a") + iterate757({a: 1}, [1, 2]);
}

isolated int counter758 = 0;

type Pair758 record {|
    int a;
    string b;
|};

function match758(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate758(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair758 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter758 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run758() returns int {
    return match758(0) + match758("a") + iterate758({a: 1}, [1, 2]);
}

isolated int counter759 = 0;

type Pair759 record {|
    int a;
    string b;
|};

function match759(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate759(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair759 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter759 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run759() returns int {
    return match759(0) + match759("a") + iterate759({a: 1}, [1, 2]);
}

isolated int counter760 = 0;

type Pair760 record {|
    int a;
    string b;
|};

function match760(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate760(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair760 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter760 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run760() returns int {
    return match760(0) + match760("a") + iterate760({a: 1}, [1, 2]);
}

isolated int counter761 = 0;

type Pair761 record {|
    int a;
    string b;
|};

function match761(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate761(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair761 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter761 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run761() returns int {
    return match761(0) + match761("a") + iterate761({a: 1}, [1, 2]);
}

isolated int counter762 = 0;

type Pair762 record {|
    int a;
    string b;
|};

function match762(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate762(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair762 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter762 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run762() returns int {
    return match762(0) + match762("a") + iterate762({a: 1}, [1, 2]);
}

isolated int counter763 = 0;

type Pair763 record {|
    int a;
    string b;
|};

function match763(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate763(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair763 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter763 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run763() returns int {
    return match763(0) + match763("a") + iterate763({a: 1}, [1, 2]);
}

isolated int counter764 = 0;

type Pair764 record {|
    int a;
    string b;
|};

function match764(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate764(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair764 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter764 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run764() returns int {
    return match764(0) + match764("a") + iterate764({a: 1}, [1, 2]);
}

isolated int counter765 = 0;

type Pair765 record {|
    int a;
    string b;
|};

function match765(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate765(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair765 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter765 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run765() returns int {
    return match765(0) + match765("a") + iterate765({a: 1}, [1, 2]);
}

isolated int counter766 = 0;

type Pair766 record {|
    int a;
    string b;
|};

function match766(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate766(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair766 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter766 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run766() returns int {
    return match766(0) + match766("a") + iterate766({a: 1}, [1, 2]);
}

isolated int counter767 = 0;

type Pair767 record {|
    int a;
    string b;
|};

function match767(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate767(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair767 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter767 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run767() returns int {
    return match767(0) + match767("a") + iterate767({a: 1}, [1, 2]);
}

isolated int counter768 = 0;

type Pair768 record {|
    int a;
    string b;
|};

function match768(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate768(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair768 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter768 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run768() returns int {
    return match768(0) + match768("a") + iterate768({a: 1}, [1, 2]);
}

isolated int counter769 = 0;

type Pair769 record {|
    int a;
    string b;
|};

function match769(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate769(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair769 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter769 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run769() returns int {
    return match769(0) + match769("a") + iterate769({a: 1}, [1, 2]);
}

isolated int counter770 = 0;

type Pair770 record {|
    int a;
    string b;
|};

function match770(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate770(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair770 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter770 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run770() returns int {
    return match770(0) + match770("a") + iterate770({a: 1}, [1, 2]);
}

isolated int counter771 = 0;

type Pair771 record {|
    int a;
    string b;
|};

function match771(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate771(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair771 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter771 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run771() returns int {
    return match771(0) + match771("a") + iterate771({a: 1}, [1, 2]);
}

isolated int counter772 = 0;

type Pair772 record {|
    int a;
    string b;
|};

function match772(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate772(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair772 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter772 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run772() returns int {
    return match772(0) + match772("a") + iterate772({a: 1}, [1, 2]);
}

isolated int counter773 = 0;

type Pair773 record {|
    int a;
    string b;
|};

function match773(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate773(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair773 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter773 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run773() returns int {
    return match773(0) + match773("a") + iterate773({a: 1}, [1, 2]);
}

isolated int counter774 = 0;

type Pair774 record {|
    int a;
    string b;
|};

function match774(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate774(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair774 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter774 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run774() returns int {
    return match774(0) + match774("a") + iterate774({a: 1}, [1, 2]);
}

isolated int counter775 = 0;

type Pair775 record {|
    int a;
    string b;
|};

function match775(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate775(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair775 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter775 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run775() returns int {
    return match775(0) + match775("a") + iterate775({a: 1}, [1, 2]);
}

isolated int counter776 = 0;

type Pair776 record {|
    int a;
    string b;
|};

function match776(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate776(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair776 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter776 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run776() returns int {
    return match776(0) + match776("a") + iterate776({a: 1}, [1, 2]);
}

isolated int counter777 = 0;

type Pair777 record {|
    int a;
    string b;
|};

function match777(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate777(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair777 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter777 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run777() returns int {
    return match777(0) + match777("a") + iterate777({a: 1}, [1, 2]);
}

isolated int counter778 = 0;

type Pair778 record {|
    int a;
    string b;
|};

function match778(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate778(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair778 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter778 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run778() returns int {
    return match778(0) + match778("a") + iterate778({a: 1}, [1, 2]);
}

isolated int counter779 = 0;

type Pair779 record {|
    int a;
    string b;
|};

function match779(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate779(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair779 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter779 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run779() returns int {
    return match779(0) + match779("a") + iterate779({a: 1}, [1, 2]);
}

isolated int counter780 = 0;

type Pair780 record {|
    int a;
    string b;
|};

function match780(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate780(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair780 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter780 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run780() returns int {
    return match780(0) + match780("a") + iterate780({a: 1}, [1, 2]);
}

isolated int counter781 = 0;

type Pair781 record {|
    int a;
    string b;
|};

function match781(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate781(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair781 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter781 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run781() returns int {
    return match781(0) + match781("a") + iterate781({a: 1}, [1, 2]);
}

isolated int counter782 = 0;

type Pair782 record {|
    int a;
    string b;
|};

function match782(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate782(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair782 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter782 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run782() returns int {
    return match782(0) + match782("a") + iterate782({a: 1}, [1, 2]);
}

isolated int counter783 = 0;

type Pair783 record {|
    int a;
    string b;
|};

function match783(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate783(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair783 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter783 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run783() returns int {
    return match783(0) + match783("a") + iterate783({a: 1}, [1, 2]);
}

isolated int counter784 = 0;

type Pair784 record {|
    int a;
    string b;
|};

function match784(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate784(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair784 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter784 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run784() returns int {
    return match784(0) + match784("a") + iterate784({a: 1}, [1, 2]);
}

isolated int counter785 = 0;

type Pair785 record {|
    int a;
    string b;
|};

function match785(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate785(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair785 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter785 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run785() returns int {
    return match785(0) + match785("a") + iterate785({a: 1}, [1, 2]);
}

isolated int counter786 = 0;

type Pair786 record {|
    int a;
    string b;
|};

function match786(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate786(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair786 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter786 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run786() returns int {
    return match786(0) + match786("a") + iterate786({a: 1}, [1, 2]);
}

isolated int counter787 = 0;

type Pair787 record {|
    int a;
    string b;
|};

function match787(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate787(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair787 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter787 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run787() returns int {
    return match787(0) + match787("a") + iterate787({a: 1}, [1, 2]);
}

isolated int counter788 = 0;

type Pair788 record {|
    int a;
    string b;
|};

function match788(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate788(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair788 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter788 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run788() returns int {
    return match788(0) + match788("a") + iterate788({a: 1}, [1, 2]);
}

isolated int counter789 = 0;

type Pair789 record {|
    int a;
    string b;
|};

function match789(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate789(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair789 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter789 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run789() returns int {
    return match789(0) + match789("a") + iterate789({a: 1}, [1, 2]);
}

isolated int counter790 = 0;

type Pair790 record {|
    int a;
    string b;
|};

function match790(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate790(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair790 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter790 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run790() returns int {
    return match790(0) + match790("a") + iterate790({a: 1}, [1, 2]);
}

isolated int counter791 = 0;

type Pair791 record {|
    int a;
    string b;
|};

function match791(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate791(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair791 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter791 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run791() returns int {
    return match791(0) + match791("a") + iterate791({a: 1}, [1, 2]);
}

isolated int counter792 = 0;

type Pair792 record {|
    int a;
    string b;
|};

function match792(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate792(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair792 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter792 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run792() returns int {
    return match792(0) + match792("a") + iterate792({a: 1}, [1, 2]);
}

isolated int counter793 = 0;

type Pair793 record {|
    int a;
    string b;
|};

function match793(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate793(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair793 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter793 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run793() returns int {
    return match793(0) + match793("a") + iterate793({a: 1}, [1, 2]);
}

isolated int counter794 = 0;

type Pair794 record {|
    int a;
    string b;
|};

function match794(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate794(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair794 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter794 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run794() returns int {
    return match794(0) + match794("a") + iterate794({a: 1}, [1, 2]);
}

isolated int counter795 = 0;

type Pair795 record {|
    int a;
    string b;
|};

function match795(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate795(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair795 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter795 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run795() returns int {
    return match795(0) + match795("a") + iterate795({a: 1}, [1, 2]);
}

isolated int counter796 = 0;

type Pair796 record {|
    int a;
    string b;
|};

function match796(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate796(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair796 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter796 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run796() returns int {
    return match796(0) + match796("a") + iterate796({a: 1}, [1, 2]);
}

isolated int counter797 = 0;

type Pair797 record {|
    int a;
    string b;
|};

function match797(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate797(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair797 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter797 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run797() returns int {
    return match797(0) + match797("a") + iterate797({a: 1}, [1, 2]);
}

isolated int counter798 = 0;

type Pair798 record {|
    int a;
    string b;
|};

function match798(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate798(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair798 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter798 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run798() returns int {
    return match798(0) + match798("a") + iterate798({a: 1}, [1, 2]);
}

isolated int counter799 = 0;

type Pair799 record {|
    int a;
    string b;
|};

function match799(any v) returns int {
    int total = 0;
    match v {
        0 => {
            total += 1;
        }
        "a"|"b" => {
            total += 2;
        }
        true => {
            total += 3;
        }
        () => {
            total += 4;
        }
        _ => {
            panic error("unexpected");
        }
    }
    return total;
}

function iterate799(map<int> m, int[] xs) returns int {
    int total = 0;
    foreach string k in m.keys() {
        total += k.length();
    }
    foreach int val in m {
        total += val;
    }
    foreach string:Char c in "abc" {
        total += c.length();
    }
    xs[0] += total;
    m["z"] = total;
    int[] ys = [...xs, total];
    _ = ys.length();
    Pair799 p = {a: 1, b: "x"};
    p.a += 2;
    lock {
        counter799 += total;
    }
    while true {
        total += p.a;
        if total > 50 {
            break;
        } else {
            continue;
        }
    }
    return total;
}

function run799() returns int {
    return match799(0) + match799("a") + iterate799({a: 1}, [1, 2]);
}

function chunk0() returns int {
    int total = 0;
    total += run0();
    total += run1();
    total += run2();
    total += run3();
    total += run4();
    total += run5();
    total += run6();
    total += run7();
    total += run8();
    total += run9();
    total += run10();
    total += run11();
    total += run12();
    total += run13();
    total += run14();
    total += run15();
    total += run16();
    total += run17();
    total += run18();
    total += run19();
    total += run20();
    total += run21();
    total += run22();
    total += run23();
    total += run24();
    total += run25();
    total += run26();
    total += run27();
    total += run28();
    total += run29();
    total += run30();
    total += run31();
    total += run32();
    total += run33();
    total += run34();
    total += run35();
    total += run36();
    total += run37();
    total += run38();
    total += run39();
    total += run40();
    total += run41();
    total += run42();
    total += run43();
    total += run44();
    total += run45();
    total += run46();
    total += run47();
    total += run48();
    total += run49();
    total += run50();
    total += run51();
    total += run52();
    total += run53();
    total += run54();
    total += run55();
    total += run56();
    total += run57();
    total += run58();
    total += run59();
    total += run60();
    total += run61();
    total += run62();
    total += run63();
    total += run64();
    total += run65();
    total += run66();
    total += run67();
    total += run68();
    total += run69();
    total += run70();
    total += run71();
    total += run72();
    total += run73();
    total += run74();
    total += run75();
    total += run76();
    total += run77();
    total += run78();
    total += run79();
    total += run80();
    total += run81();
    total += run82();
    total += run83();
    total += run84();
    total += run85();
    total += run86();
    total += run87();
    total += run88();
    total += run89();
    total += run90();
    total += run91();
    total += run92();
    total += run93();
    total += run94();
    total += run95();
    total += run96();
    total += run97();
    total += run98();
    total += run99();
    return total;
}

function chunk1() returns int {
    int total = 0;
    total += run100();
    total += run101();
    total += run102();
    total += run103();
    total += run104();
    total += run105();
    total += run106();
    total += run107();
    total += run108();
    total += run109();
    total += run110();
    total += run111();
    total += run112();
    total += run113();
    total += run114();
    total += run115();
    total += run116();
    total += run117();
    total += run118();
    total += run119();
    total += run120();
    total += run121();
    total += run122();
    total += run123();
    total += run124();
    total += run125();
    total += run126();
    total += run127();
    total += run128();
    total += run129();
    total += run130();
    total += run131();
    total += run132();
    total += run133();
    total += run134();
    total += run135();
    total += run136();
    total += run137();
    total += run138();
    total += run139();
    total += run140();
    total += run141();
    total += run142();
    total += run143();
    total += run144();
    total += run145();
    total += run146();
    total += run147();
    total += run148();
    total += run149();
    total += run150();
    total += run151();
    total += run152();
    total += run153();
    total += run154();
    total += run155();
    total += run156();
    total += run157();
    total += run158();
    total += run159();
    total += run160();
    total += run161();
    total += run162();
    total += run163();
    total += run164();
    total += run165();
    total += run166();
    total += run167();
    total += run168();
    total += run169();
    total += run170();
    total += run171();
    total += run172();
    total += run173();
    total += run174();
    total += run175();
    total += run176();
    total += run177();
    total += run178();
    total += run179();
    total += run180();
    total += run181();
    total += run182();
    total += run183();
    total += run184();
    total += run185();
    total += run186();
    total += run187();
    total += run188();
    total += run189();
    total += run190();
    total += run191();
    total += run192();
    total += run193();
    total += run194();
    total += run195();
    total += run196();
    total += run197();
    total += run198();
    total += run199();
    return total;
}

function chunk2() returns int {
    int total = 0;
    total += run200();
    total += run201();
    total += run202();
    total += run203();
    total += run204();
    total += run205();
    total += run206();
    total += run207();
    total += run208();
    total += run209();
    total += run210();
    total += run211();
    total += run212();
    total += run213();
    total += run214();
    total += run215();
    total += run216();
    total += run217();
    total += run218();
    total += run219();
    total += run220();
    total += run221();
    total += run222();
    total += run223();
    total += run224();
    total += run225();
    total += run226();
    total += run227();
    total += run228();
    total += run229();
    total += run230();
    total += run231();
    total += run232();
    total += run233();
    total += run234();
    total += run235();
    total += run236();
    total += run237();
    total += run238();
    total += run239();
    total += run240();
    total += run241();
    total += run242();
    total += run243();
    total += run244();
    total += run245();
    total += run246();
    total += run247();
    total += run248();
    total += run249();
    total += run250();
    total += run251();
    total += run252();
    total += run253();
    total += run254();
    total += run255();
    total += run256();
    total += run257();
    total += run258();
    total += run259();
    total += run260();
    total += run261();
    total += run262();
    total += run263();
    total += run264();
    total += run265();
    total += run266();
    total += run267();
    total += run268();
    total += run269();
    total += run270();
    total += run271();
    total += run272();
    total += run273();
    total += run274();
    total += run275();
    total += run276();
    total += run277();
    total += run278();
    total += run279();
    total += run280();
    total += run281();
    total += run282();
    total += run283();
    total += run284();
    total += run285();
    total += run286();
    total += run287();
    total += run288();
    total += run289();
    total += run290();
    total += run291();
    total += run292();
    total += run293();
    total += run294();
    total += run295();
    total += run296();
    total += run297();
    total += run298();
    total += run299();
    return total;
}

function chunk3() returns int {
    int total = 0;
    total += run300();
    total += run301();
    total += run302();
    total += run303();
    total += run304();
    total += run305();
    total += run306();
    total += run307();
    total += run308();
    total += run309();
    total += run310();
    total += run311();
    total += run312();
    total += run313();
    total += run314();
    total += run315();
    total += run316();
    total += run317();
    total += run318();
    total += run319();
    total += run320();
    total += run321();
    total += run322();
    total += run323();
    total += run324();
    total += run325();
    total += run326();
    total += run327();
    total += run328();
    total += run329();
    total += run330();
    total += run331();
    total += run332();
    total += run333();
    total += run334();
    total += run335();
    total += run336();
    total += run337();
    total += run338();
    total += run339();
    total += run340();
    total += run341();
    total += run342();
    total += run343();
    total += run344();
    total += run345();
    total += run346();
    total += run347();
    total += run348();
    total += run349();
    total += run350();
    total += run351();
    total += run352();
    total += run353();
    total += run354();
    total += run355();
    total += run356();
    total += run357();
    total += run358();
    total += run359();
    total += run360();
    total += run361();
    total += run362();
    total += run363();
    total += run364();
    total += run365();
    total += run366();
    total += run367();
    total += run368();
    total += run369();
    total += run370();
    total += run371();
    total += run372();
    total += run373();
    total += run374();
    total += run375();
    total += run376();
    total += run377();
    total += run378();
    total += run379();
    total += run380();
    total += run381();
    total += run382();
    total += run383();
    total += run384();
    total += run385();
    total += run386();
    total += run387();
    total += run388();
    total += run389();
    total += run390();
    total += run391();
    total += run392();
    total += run393();
    total += run394();
    total += run395();
    total += run396();
    total += run397();
    total += run398();
    total += run399();
    return total;
}

function chunk4() returns int {
    int total = 0;
    total += run400();
    total += run401();
    total += run402();
    total += run403();
    total += run404();
    total += run405();
    total += run406();
    total += run407();
    total += run408();
    total += run409();
    total += run410();
    total += run411();
    total += run412();
    total += run413();
    total += run414();
    total += run415();
    total += run416();
    total += run417();
    total += run418();
    total += run419();
    total += run420();
    total += run421();
    total += run422();
    total += run423();
    total += run424();
    total += run425();
    total += run426();
    total += run427();
    total += run428();
    total += run429();
    total += run430();
    total += run431();
    total += run432();
    total += run433();
    total += run434();
    total += run435();
    total += run436();
    total += run437();
    total += run438();
    total += run439();
    total += run440();
    total += run441();
    total += run442();
    total += run443();
    total += run444();
    total += run445();
    total += run446();
    total += run447();
    total += run448();
    total += run449();
    total += run450();
    total += run451();
    total += run452();
    total += run453();
    total += run454();
    total += run455();
    total += run456();
    total += run457();
    total += run458();
    total += run459();
    total += run460();
    total += run461();
    total += run462();
    total += run463();
    total += run464();
    total += run465();
    total += run466();
    total += run467();
    total += run468();
    total += run469();
    total += run470();
    total += run471();
    total += run472();
    total += run473();
    total += run474();
    total += run475();
    total += run476();
    total += run477();
    total += run478();
    total += run479();
    total += run480();
    total += run481();
    total += run482();
    total += run483();
    total += run484();
    total += run485();
    total += run486();
    total += run487();
    total += run488();
    total += run489();
    total += run490();
    total += run491();
    total += run492();
    total += run493();
    total += run494();
    total += run495();
    total += run496();
    total += run497();
    total += run498();
    total += run499();
    return total;
}

function chunk5() returns int {
    int total = 0;
    total += run500();
    total += run501();
    total += run502();
    total += run503();
    total += run504();
    total += run505();
    total += run506();
    total += run507();
    total += run508();
    total += run509();
    total += run510();
    total += run511();
    total += run512();
    total += run513();
    total += run514();
    total += run515();
    total += run516();
    total += run517();
    total += run518();
    total += run519();
    total += run520();
    total += run521();
    total += run522();
    total += run523();
    total += run524();
    total += run525();
    total += run526();
    total += run527();
    total += run528();
    total += run529();
    total += run530();
    total += run531();
    total += run532();
    total += run533();
    total += run534();
    total += run535();
    total += run536();
    total += run537();
    total += run538();
    total += run539();
    total += run540();
    total += run541();
    total += run542();
    total += run543();
    total += run544();
    total += run545();
    total += run546();
    total += run547();
    total += run548();
    total += run549();
    total += run550();
    total += run551();
    total += run552();
    total += run553();
    total += run554();
    total += run555();
    total += run556();
    total += run557();
    total += run558();
    total += run559();
    total += run560();
    total += run561();
    total += run562();
    total += run563();
    total += run564();
    total += run565();
    total += run566();
    total += run567();
    total += run568();
    total += run569();
    total += run570();
    total += run571();
    total += run572();
    total += run573();
    total += run574();
    total += run575();
    total += run576();
    total += run577();
    total += run578();
    total += run579();
    total += run580();
    total += run581();
    total += run582();
    total += run583();
    total += run584();
    total += run585();
    total += run586();
    total += run587();
    total += run588();
    total += run589();
    total += run590();
    total += run591();
    total += run592();
    total += run593();
    total += run594();
    total += run595();
    total += run596();
    total += run597();
    total += run598();
    total += run599();
    return total;
}

function chunk6() returns int {
    int total = 0;
    total += run600();
    total += run601();
    total += run602();
    total += run603();
    total += run604();
    total += run605();
    total += run606();
    total += run607();
    total += run608();
    total += run609();
    total += run610();
    total += run611();
    total += run612();
    total += run613();
    total += run614();
    total += run615();
    total += run616();
    total += run617();
    total += run618();
    total += run619();
    total += run620();
    total += run621();
    total += run622();
    total += run623();
    total += run624();
    total += run625();
    total += run626();
    total += run627();
    total += run628();
    total += run629();
    total += run630();
    total += run631();
    total += run632();
    total += run633();
    total += run634();
    total += run635();
    total += run636();
    total += run637();
    total += run638();
    total += run639();
    total += run640();
    total += run641();
    total += run642();
    total += run643();
    total += run644();
    total += run645();
    total += run646();
    total += run647();
    total += run648();
    total += run649();
    total += run650();
    total += run651();
    total += run652();
    total += run653();
    total += run654();
    total += run655();
    total += run656();
    total += run657();
    total += run658();
    total += run659();
    total += run660();
    total += run661();
    total += run662();
    total += run663();
    total += run664();
    total += run665();
    total += run666();
    total += run667();
    total += run668();
    total += run669();
    total += run670();
    total += run671();
    total += run672();
    total += run673();
    total += run674();
    total += run675();
    total += run676();
    total += run677();
    total += run678();
    total += run679();
    total += run680();
    total += run681();
    total += run682();
    total += run683();
    total += run684();
    total += run685();
    total += run686();
    total += run687();
    total += run688();
    total += run689();
    total += run690();
    total += run691();
    total += run692();
    total += run693();
    total += run694();
    total += run695();
    total += run696();
    total += run697();
    total += run698();
    total += run699();
    return total;
}

function chunk7() returns int {
    int total = 0;
    total += run700();
    total += run701();
    total += run702();
    total += run703();
    total += run704();
    total += run705();
    total += run706();
    total += run707();
    total += run708();
    total += run709();
    total += run710();
    total += run711();
    total += run712();
    total += run713();
    total += run714();
    total += run715();
    total += run716();
    total += run717();
    total += run718();
    total += run719();
    total += run720();
    total += run721();
    total += run722();
    total += run723();
    total += run724();
    total += run725();
    total += run726();
    total += run727();
    total += run728();
    total += run729();
    total += run730();
    total += run731();
    total += run732();
    total += run733();
    total += run734();
    total += run735();
    total += run736();
    total += run737();
    total += run738();
    total += run739();
    total += run740();
    total += run741();
    total += run742();
    total += run743();
    total += run744();
    total += run745();
    total += run746();
    total += run747();
    total += run748();
    total += run749();
    total += run750();
    total += run751();
    total += run752();
    total += run753();
    total += run754();
    total += run755();
    total += run756();
    total += run757();
    total += run758();
    total += run759();
    total += run760();
    total += run761();
    total += run762();
    total += run763();
    total += run764();
    total += run765();
    total += run766();
    total += run767();
    total += run768();
    total += run769();
    total += run770();
    total += run771();
    total += run772();
    total += run773();
    total += run774();
    total += run775();
    total += run776();
    total += run777();
    total += run778();
    total += run779();
    total += run780();
    total += run781();
    total += run782();
    total += run783();
    total += run784();
    total += run785();
    total += run786();
    total += run787();
    total += run788();
    total += run789();
    total += run790();
    total += run791();
    total += run792();
    total += run793();
    total += run794();
    total += run795();
    total += run796();
    total += run797();
    total += run798();
    total += run799();
    return total;
}

public function main() {
    int total = 0;
    total += chunk0();
    total += chunk1();
    total += chunk2();
    total += chunk3();
    total += chunk4();
    total += chunk5();
    total += chunk6();
    total += chunk7();
    io:println(total);
}
