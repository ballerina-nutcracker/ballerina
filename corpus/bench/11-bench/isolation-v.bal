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


isolated int[] store0 = [];

isolated class Counter0 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add0(int v) {
    lock {
        store0.push(v);
    }
}

isolated function swap0(int[] values) returns int[] {
    lock {
        store0 = values.clone();
        return store0.clone();
    }
}

isolated function apply0(isolated function (int) returns int f, int v) returns int => f(v);

function inferred0(int v) returns int => apply0(x => x + 1, v);

isolated function run0() returns int {
    Counter0 c = new;
    c.inc([1, 2]);
    add0(0);
    future<int> f = start apply0(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap0([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store1 = [];

isolated class Counter1 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add1(int v) {
    lock {
        store1.push(v);
    }
}

isolated function swap1(int[] values) returns int[] {
    lock {
        store1 = values.clone();
        return store1.clone();
    }
}

isolated function apply1(isolated function (int) returns int f, int v) returns int => f(v);

function inferred1(int v) returns int => apply1(x => x + 1, v);

isolated function run1() returns int {
    Counter1 c = new;
    c.inc([1, 2]);
    add1(0);
    future<int> f = start apply1(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap1([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store2 = [];

isolated class Counter2 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add2(int v) {
    lock {
        store2.push(v);
    }
}

isolated function swap2(int[] values) returns int[] {
    lock {
        store2 = values.clone();
        return store2.clone();
    }
}

isolated function apply2(isolated function (int) returns int f, int v) returns int => f(v);

function inferred2(int v) returns int => apply2(x => x + 1, v);

isolated function run2() returns int {
    Counter2 c = new;
    c.inc([1, 2]);
    add2(0);
    future<int> f = start apply2(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap2([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store3 = [];

isolated class Counter3 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add3(int v) {
    lock {
        store3.push(v);
    }
}

isolated function swap3(int[] values) returns int[] {
    lock {
        store3 = values.clone();
        return store3.clone();
    }
}

isolated function apply3(isolated function (int) returns int f, int v) returns int => f(v);

function inferred3(int v) returns int => apply3(x => x + 1, v);

isolated function run3() returns int {
    Counter3 c = new;
    c.inc([1, 2]);
    add3(0);
    future<int> f = start apply3(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap3([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store4 = [];

isolated class Counter4 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add4(int v) {
    lock {
        store4.push(v);
    }
}

isolated function swap4(int[] values) returns int[] {
    lock {
        store4 = values.clone();
        return store4.clone();
    }
}

isolated function apply4(isolated function (int) returns int f, int v) returns int => f(v);

function inferred4(int v) returns int => apply4(x => x + 1, v);

isolated function run4() returns int {
    Counter4 c = new;
    c.inc([1, 2]);
    add4(0);
    future<int> f = start apply4(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap4([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store5 = [];

isolated class Counter5 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add5(int v) {
    lock {
        store5.push(v);
    }
}

isolated function swap5(int[] values) returns int[] {
    lock {
        store5 = values.clone();
        return store5.clone();
    }
}

isolated function apply5(isolated function (int) returns int f, int v) returns int => f(v);

function inferred5(int v) returns int => apply5(x => x + 1, v);

isolated function run5() returns int {
    Counter5 c = new;
    c.inc([1, 2]);
    add5(0);
    future<int> f = start apply5(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap5([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store6 = [];

isolated class Counter6 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add6(int v) {
    lock {
        store6.push(v);
    }
}

isolated function swap6(int[] values) returns int[] {
    lock {
        store6 = values.clone();
        return store6.clone();
    }
}

isolated function apply6(isolated function (int) returns int f, int v) returns int => f(v);

function inferred6(int v) returns int => apply6(x => x + 1, v);

isolated function run6() returns int {
    Counter6 c = new;
    c.inc([1, 2]);
    add6(0);
    future<int> f = start apply6(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap6([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store7 = [];

isolated class Counter7 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add7(int v) {
    lock {
        store7.push(v);
    }
}

isolated function swap7(int[] values) returns int[] {
    lock {
        store7 = values.clone();
        return store7.clone();
    }
}

isolated function apply7(isolated function (int) returns int f, int v) returns int => f(v);

function inferred7(int v) returns int => apply7(x => x + 1, v);

isolated function run7() returns int {
    Counter7 c = new;
    c.inc([1, 2]);
    add7(0);
    future<int> f = start apply7(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap7([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store8 = [];

isolated class Counter8 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add8(int v) {
    lock {
        store8.push(v);
    }
}

isolated function swap8(int[] values) returns int[] {
    lock {
        store8 = values.clone();
        return store8.clone();
    }
}

isolated function apply8(isolated function (int) returns int f, int v) returns int => f(v);

function inferred8(int v) returns int => apply8(x => x + 1, v);

isolated function run8() returns int {
    Counter8 c = new;
    c.inc([1, 2]);
    add8(0);
    future<int> f = start apply8(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap8([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store9 = [];

isolated class Counter9 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add9(int v) {
    lock {
        store9.push(v);
    }
}

isolated function swap9(int[] values) returns int[] {
    lock {
        store9 = values.clone();
        return store9.clone();
    }
}

isolated function apply9(isolated function (int) returns int f, int v) returns int => f(v);

function inferred9(int v) returns int => apply9(x => x + 1, v);

isolated function run9() returns int {
    Counter9 c = new;
    c.inc([1, 2]);
    add9(0);
    future<int> f = start apply9(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap9([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store10 = [];

isolated class Counter10 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add10(int v) {
    lock {
        store10.push(v);
    }
}

isolated function swap10(int[] values) returns int[] {
    lock {
        store10 = values.clone();
        return store10.clone();
    }
}

isolated function apply10(isolated function (int) returns int f, int v) returns int => f(v);

function inferred10(int v) returns int => apply10(x => x + 1, v);

isolated function run10() returns int {
    Counter10 c = new;
    c.inc([1, 2]);
    add10(0);
    future<int> f = start apply10(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap10([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store11 = [];

isolated class Counter11 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add11(int v) {
    lock {
        store11.push(v);
    }
}

isolated function swap11(int[] values) returns int[] {
    lock {
        store11 = values.clone();
        return store11.clone();
    }
}

isolated function apply11(isolated function (int) returns int f, int v) returns int => f(v);

function inferred11(int v) returns int => apply11(x => x + 1, v);

isolated function run11() returns int {
    Counter11 c = new;
    c.inc([1, 2]);
    add11(0);
    future<int> f = start apply11(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap11([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store12 = [];

isolated class Counter12 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add12(int v) {
    lock {
        store12.push(v);
    }
}

isolated function swap12(int[] values) returns int[] {
    lock {
        store12 = values.clone();
        return store12.clone();
    }
}

isolated function apply12(isolated function (int) returns int f, int v) returns int => f(v);

function inferred12(int v) returns int => apply12(x => x + 1, v);

isolated function run12() returns int {
    Counter12 c = new;
    c.inc([1, 2]);
    add12(0);
    future<int> f = start apply12(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap12([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store13 = [];

isolated class Counter13 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add13(int v) {
    lock {
        store13.push(v);
    }
}

isolated function swap13(int[] values) returns int[] {
    lock {
        store13 = values.clone();
        return store13.clone();
    }
}

isolated function apply13(isolated function (int) returns int f, int v) returns int => f(v);

function inferred13(int v) returns int => apply13(x => x + 1, v);

isolated function run13() returns int {
    Counter13 c = new;
    c.inc([1, 2]);
    add13(0);
    future<int> f = start apply13(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap13([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store14 = [];

isolated class Counter14 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add14(int v) {
    lock {
        store14.push(v);
    }
}

isolated function swap14(int[] values) returns int[] {
    lock {
        store14 = values.clone();
        return store14.clone();
    }
}

isolated function apply14(isolated function (int) returns int f, int v) returns int => f(v);

function inferred14(int v) returns int => apply14(x => x + 1, v);

isolated function run14() returns int {
    Counter14 c = new;
    c.inc([1, 2]);
    add14(0);
    future<int> f = start apply14(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap14([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store15 = [];

isolated class Counter15 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add15(int v) {
    lock {
        store15.push(v);
    }
}

isolated function swap15(int[] values) returns int[] {
    lock {
        store15 = values.clone();
        return store15.clone();
    }
}

isolated function apply15(isolated function (int) returns int f, int v) returns int => f(v);

function inferred15(int v) returns int => apply15(x => x + 1, v);

isolated function run15() returns int {
    Counter15 c = new;
    c.inc([1, 2]);
    add15(0);
    future<int> f = start apply15(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap15([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store16 = [];

isolated class Counter16 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add16(int v) {
    lock {
        store16.push(v);
    }
}

isolated function swap16(int[] values) returns int[] {
    lock {
        store16 = values.clone();
        return store16.clone();
    }
}

isolated function apply16(isolated function (int) returns int f, int v) returns int => f(v);

function inferred16(int v) returns int => apply16(x => x + 1, v);

isolated function run16() returns int {
    Counter16 c = new;
    c.inc([1, 2]);
    add16(0);
    future<int> f = start apply16(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap16([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store17 = [];

isolated class Counter17 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add17(int v) {
    lock {
        store17.push(v);
    }
}

isolated function swap17(int[] values) returns int[] {
    lock {
        store17 = values.clone();
        return store17.clone();
    }
}

isolated function apply17(isolated function (int) returns int f, int v) returns int => f(v);

function inferred17(int v) returns int => apply17(x => x + 1, v);

isolated function run17() returns int {
    Counter17 c = new;
    c.inc([1, 2]);
    add17(0);
    future<int> f = start apply17(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap17([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store18 = [];

isolated class Counter18 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add18(int v) {
    lock {
        store18.push(v);
    }
}

isolated function swap18(int[] values) returns int[] {
    lock {
        store18 = values.clone();
        return store18.clone();
    }
}

isolated function apply18(isolated function (int) returns int f, int v) returns int => f(v);

function inferred18(int v) returns int => apply18(x => x + 1, v);

isolated function run18() returns int {
    Counter18 c = new;
    c.inc([1, 2]);
    add18(0);
    future<int> f = start apply18(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap18([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store19 = [];

isolated class Counter19 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add19(int v) {
    lock {
        store19.push(v);
    }
}

isolated function swap19(int[] values) returns int[] {
    lock {
        store19 = values.clone();
        return store19.clone();
    }
}

isolated function apply19(isolated function (int) returns int f, int v) returns int => f(v);

function inferred19(int v) returns int => apply19(x => x + 1, v);

isolated function run19() returns int {
    Counter19 c = new;
    c.inc([1, 2]);
    add19(0);
    future<int> f = start apply19(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap19([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store20 = [];

isolated class Counter20 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add20(int v) {
    lock {
        store20.push(v);
    }
}

isolated function swap20(int[] values) returns int[] {
    lock {
        store20 = values.clone();
        return store20.clone();
    }
}

isolated function apply20(isolated function (int) returns int f, int v) returns int => f(v);

function inferred20(int v) returns int => apply20(x => x + 1, v);

isolated function run20() returns int {
    Counter20 c = new;
    c.inc([1, 2]);
    add20(0);
    future<int> f = start apply20(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap20([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store21 = [];

isolated class Counter21 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add21(int v) {
    lock {
        store21.push(v);
    }
}

isolated function swap21(int[] values) returns int[] {
    lock {
        store21 = values.clone();
        return store21.clone();
    }
}

isolated function apply21(isolated function (int) returns int f, int v) returns int => f(v);

function inferred21(int v) returns int => apply21(x => x + 1, v);

isolated function run21() returns int {
    Counter21 c = new;
    c.inc([1, 2]);
    add21(0);
    future<int> f = start apply21(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap21([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store22 = [];

isolated class Counter22 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add22(int v) {
    lock {
        store22.push(v);
    }
}

isolated function swap22(int[] values) returns int[] {
    lock {
        store22 = values.clone();
        return store22.clone();
    }
}

isolated function apply22(isolated function (int) returns int f, int v) returns int => f(v);

function inferred22(int v) returns int => apply22(x => x + 1, v);

isolated function run22() returns int {
    Counter22 c = new;
    c.inc([1, 2]);
    add22(0);
    future<int> f = start apply22(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap22([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store23 = [];

isolated class Counter23 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add23(int v) {
    lock {
        store23.push(v);
    }
}

isolated function swap23(int[] values) returns int[] {
    lock {
        store23 = values.clone();
        return store23.clone();
    }
}

isolated function apply23(isolated function (int) returns int f, int v) returns int => f(v);

function inferred23(int v) returns int => apply23(x => x + 1, v);

isolated function run23() returns int {
    Counter23 c = new;
    c.inc([1, 2]);
    add23(0);
    future<int> f = start apply23(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap23([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store24 = [];

isolated class Counter24 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add24(int v) {
    lock {
        store24.push(v);
    }
}

isolated function swap24(int[] values) returns int[] {
    lock {
        store24 = values.clone();
        return store24.clone();
    }
}

isolated function apply24(isolated function (int) returns int f, int v) returns int => f(v);

function inferred24(int v) returns int => apply24(x => x + 1, v);

isolated function run24() returns int {
    Counter24 c = new;
    c.inc([1, 2]);
    add24(0);
    future<int> f = start apply24(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap24([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store25 = [];

isolated class Counter25 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add25(int v) {
    lock {
        store25.push(v);
    }
}

isolated function swap25(int[] values) returns int[] {
    lock {
        store25 = values.clone();
        return store25.clone();
    }
}

isolated function apply25(isolated function (int) returns int f, int v) returns int => f(v);

function inferred25(int v) returns int => apply25(x => x + 1, v);

isolated function run25() returns int {
    Counter25 c = new;
    c.inc([1, 2]);
    add25(0);
    future<int> f = start apply25(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap25([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store26 = [];

isolated class Counter26 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add26(int v) {
    lock {
        store26.push(v);
    }
}

isolated function swap26(int[] values) returns int[] {
    lock {
        store26 = values.clone();
        return store26.clone();
    }
}

isolated function apply26(isolated function (int) returns int f, int v) returns int => f(v);

function inferred26(int v) returns int => apply26(x => x + 1, v);

isolated function run26() returns int {
    Counter26 c = new;
    c.inc([1, 2]);
    add26(0);
    future<int> f = start apply26(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap26([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store27 = [];

isolated class Counter27 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add27(int v) {
    lock {
        store27.push(v);
    }
}

isolated function swap27(int[] values) returns int[] {
    lock {
        store27 = values.clone();
        return store27.clone();
    }
}

isolated function apply27(isolated function (int) returns int f, int v) returns int => f(v);

function inferred27(int v) returns int => apply27(x => x + 1, v);

isolated function run27() returns int {
    Counter27 c = new;
    c.inc([1, 2]);
    add27(0);
    future<int> f = start apply27(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap27([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store28 = [];

isolated class Counter28 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add28(int v) {
    lock {
        store28.push(v);
    }
}

isolated function swap28(int[] values) returns int[] {
    lock {
        store28 = values.clone();
        return store28.clone();
    }
}

isolated function apply28(isolated function (int) returns int f, int v) returns int => f(v);

function inferred28(int v) returns int => apply28(x => x + 1, v);

isolated function run28() returns int {
    Counter28 c = new;
    c.inc([1, 2]);
    add28(0);
    future<int> f = start apply28(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap28([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store29 = [];

isolated class Counter29 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add29(int v) {
    lock {
        store29.push(v);
    }
}

isolated function swap29(int[] values) returns int[] {
    lock {
        store29 = values.clone();
        return store29.clone();
    }
}

isolated function apply29(isolated function (int) returns int f, int v) returns int => f(v);

function inferred29(int v) returns int => apply29(x => x + 1, v);

isolated function run29() returns int {
    Counter29 c = new;
    c.inc([1, 2]);
    add29(0);
    future<int> f = start apply29(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap29([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store30 = [];

isolated class Counter30 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add30(int v) {
    lock {
        store30.push(v);
    }
}

isolated function swap30(int[] values) returns int[] {
    lock {
        store30 = values.clone();
        return store30.clone();
    }
}

isolated function apply30(isolated function (int) returns int f, int v) returns int => f(v);

function inferred30(int v) returns int => apply30(x => x + 1, v);

isolated function run30() returns int {
    Counter30 c = new;
    c.inc([1, 2]);
    add30(0);
    future<int> f = start apply30(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap30([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store31 = [];

isolated class Counter31 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add31(int v) {
    lock {
        store31.push(v);
    }
}

isolated function swap31(int[] values) returns int[] {
    lock {
        store31 = values.clone();
        return store31.clone();
    }
}

isolated function apply31(isolated function (int) returns int f, int v) returns int => f(v);

function inferred31(int v) returns int => apply31(x => x + 1, v);

isolated function run31() returns int {
    Counter31 c = new;
    c.inc([1, 2]);
    add31(0);
    future<int> f = start apply31(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap31([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store32 = [];

isolated class Counter32 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add32(int v) {
    lock {
        store32.push(v);
    }
}

isolated function swap32(int[] values) returns int[] {
    lock {
        store32 = values.clone();
        return store32.clone();
    }
}

isolated function apply32(isolated function (int) returns int f, int v) returns int => f(v);

function inferred32(int v) returns int => apply32(x => x + 1, v);

isolated function run32() returns int {
    Counter32 c = new;
    c.inc([1, 2]);
    add32(0);
    future<int> f = start apply32(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap32([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store33 = [];

isolated class Counter33 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add33(int v) {
    lock {
        store33.push(v);
    }
}

isolated function swap33(int[] values) returns int[] {
    lock {
        store33 = values.clone();
        return store33.clone();
    }
}

isolated function apply33(isolated function (int) returns int f, int v) returns int => f(v);

function inferred33(int v) returns int => apply33(x => x + 1, v);

isolated function run33() returns int {
    Counter33 c = new;
    c.inc([1, 2]);
    add33(0);
    future<int> f = start apply33(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap33([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store34 = [];

isolated class Counter34 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add34(int v) {
    lock {
        store34.push(v);
    }
}

isolated function swap34(int[] values) returns int[] {
    lock {
        store34 = values.clone();
        return store34.clone();
    }
}

isolated function apply34(isolated function (int) returns int f, int v) returns int => f(v);

function inferred34(int v) returns int => apply34(x => x + 1, v);

isolated function run34() returns int {
    Counter34 c = new;
    c.inc([1, 2]);
    add34(0);
    future<int> f = start apply34(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap34([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store35 = [];

isolated class Counter35 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add35(int v) {
    lock {
        store35.push(v);
    }
}

isolated function swap35(int[] values) returns int[] {
    lock {
        store35 = values.clone();
        return store35.clone();
    }
}

isolated function apply35(isolated function (int) returns int f, int v) returns int => f(v);

function inferred35(int v) returns int => apply35(x => x + 1, v);

isolated function run35() returns int {
    Counter35 c = new;
    c.inc([1, 2]);
    add35(0);
    future<int> f = start apply35(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap35([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store36 = [];

isolated class Counter36 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add36(int v) {
    lock {
        store36.push(v);
    }
}

isolated function swap36(int[] values) returns int[] {
    lock {
        store36 = values.clone();
        return store36.clone();
    }
}

isolated function apply36(isolated function (int) returns int f, int v) returns int => f(v);

function inferred36(int v) returns int => apply36(x => x + 1, v);

isolated function run36() returns int {
    Counter36 c = new;
    c.inc([1, 2]);
    add36(0);
    future<int> f = start apply36(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap36([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store37 = [];

isolated class Counter37 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add37(int v) {
    lock {
        store37.push(v);
    }
}

isolated function swap37(int[] values) returns int[] {
    lock {
        store37 = values.clone();
        return store37.clone();
    }
}

isolated function apply37(isolated function (int) returns int f, int v) returns int => f(v);

function inferred37(int v) returns int => apply37(x => x + 1, v);

isolated function run37() returns int {
    Counter37 c = new;
    c.inc([1, 2]);
    add37(0);
    future<int> f = start apply37(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap37([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store38 = [];

isolated class Counter38 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add38(int v) {
    lock {
        store38.push(v);
    }
}

isolated function swap38(int[] values) returns int[] {
    lock {
        store38 = values.clone();
        return store38.clone();
    }
}

isolated function apply38(isolated function (int) returns int f, int v) returns int => f(v);

function inferred38(int v) returns int => apply38(x => x + 1, v);

isolated function run38() returns int {
    Counter38 c = new;
    c.inc([1, 2]);
    add38(0);
    future<int> f = start apply38(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap38([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store39 = [];

isolated class Counter39 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add39(int v) {
    lock {
        store39.push(v);
    }
}

isolated function swap39(int[] values) returns int[] {
    lock {
        store39 = values.clone();
        return store39.clone();
    }
}

isolated function apply39(isolated function (int) returns int f, int v) returns int => f(v);

function inferred39(int v) returns int => apply39(x => x + 1, v);

isolated function run39() returns int {
    Counter39 c = new;
    c.inc([1, 2]);
    add39(0);
    future<int> f = start apply39(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap39([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store40 = [];

isolated class Counter40 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add40(int v) {
    lock {
        store40.push(v);
    }
}

isolated function swap40(int[] values) returns int[] {
    lock {
        store40 = values.clone();
        return store40.clone();
    }
}

isolated function apply40(isolated function (int) returns int f, int v) returns int => f(v);

function inferred40(int v) returns int => apply40(x => x + 1, v);

isolated function run40() returns int {
    Counter40 c = new;
    c.inc([1, 2]);
    add40(0);
    future<int> f = start apply40(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap40([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store41 = [];

isolated class Counter41 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add41(int v) {
    lock {
        store41.push(v);
    }
}

isolated function swap41(int[] values) returns int[] {
    lock {
        store41 = values.clone();
        return store41.clone();
    }
}

isolated function apply41(isolated function (int) returns int f, int v) returns int => f(v);

function inferred41(int v) returns int => apply41(x => x + 1, v);

isolated function run41() returns int {
    Counter41 c = new;
    c.inc([1, 2]);
    add41(0);
    future<int> f = start apply41(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap41([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store42 = [];

isolated class Counter42 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add42(int v) {
    lock {
        store42.push(v);
    }
}

isolated function swap42(int[] values) returns int[] {
    lock {
        store42 = values.clone();
        return store42.clone();
    }
}

isolated function apply42(isolated function (int) returns int f, int v) returns int => f(v);

function inferred42(int v) returns int => apply42(x => x + 1, v);

isolated function run42() returns int {
    Counter42 c = new;
    c.inc([1, 2]);
    add42(0);
    future<int> f = start apply42(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap42([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store43 = [];

isolated class Counter43 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add43(int v) {
    lock {
        store43.push(v);
    }
}

isolated function swap43(int[] values) returns int[] {
    lock {
        store43 = values.clone();
        return store43.clone();
    }
}

isolated function apply43(isolated function (int) returns int f, int v) returns int => f(v);

function inferred43(int v) returns int => apply43(x => x + 1, v);

isolated function run43() returns int {
    Counter43 c = new;
    c.inc([1, 2]);
    add43(0);
    future<int> f = start apply43(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap43([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store44 = [];

isolated class Counter44 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add44(int v) {
    lock {
        store44.push(v);
    }
}

isolated function swap44(int[] values) returns int[] {
    lock {
        store44 = values.clone();
        return store44.clone();
    }
}

isolated function apply44(isolated function (int) returns int f, int v) returns int => f(v);

function inferred44(int v) returns int => apply44(x => x + 1, v);

isolated function run44() returns int {
    Counter44 c = new;
    c.inc([1, 2]);
    add44(0);
    future<int> f = start apply44(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap44([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store45 = [];

isolated class Counter45 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add45(int v) {
    lock {
        store45.push(v);
    }
}

isolated function swap45(int[] values) returns int[] {
    lock {
        store45 = values.clone();
        return store45.clone();
    }
}

isolated function apply45(isolated function (int) returns int f, int v) returns int => f(v);

function inferred45(int v) returns int => apply45(x => x + 1, v);

isolated function run45() returns int {
    Counter45 c = new;
    c.inc([1, 2]);
    add45(0);
    future<int> f = start apply45(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap45([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store46 = [];

isolated class Counter46 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add46(int v) {
    lock {
        store46.push(v);
    }
}

isolated function swap46(int[] values) returns int[] {
    lock {
        store46 = values.clone();
        return store46.clone();
    }
}

isolated function apply46(isolated function (int) returns int f, int v) returns int => f(v);

function inferred46(int v) returns int => apply46(x => x + 1, v);

isolated function run46() returns int {
    Counter46 c = new;
    c.inc([1, 2]);
    add46(0);
    future<int> f = start apply46(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap46([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store47 = [];

isolated class Counter47 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add47(int v) {
    lock {
        store47.push(v);
    }
}

isolated function swap47(int[] values) returns int[] {
    lock {
        store47 = values.clone();
        return store47.clone();
    }
}

isolated function apply47(isolated function (int) returns int f, int v) returns int => f(v);

function inferred47(int v) returns int => apply47(x => x + 1, v);

isolated function run47() returns int {
    Counter47 c = new;
    c.inc([1, 2]);
    add47(0);
    future<int> f = start apply47(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap47([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store48 = [];

isolated class Counter48 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add48(int v) {
    lock {
        store48.push(v);
    }
}

isolated function swap48(int[] values) returns int[] {
    lock {
        store48 = values.clone();
        return store48.clone();
    }
}

isolated function apply48(isolated function (int) returns int f, int v) returns int => f(v);

function inferred48(int v) returns int => apply48(x => x + 1, v);

isolated function run48() returns int {
    Counter48 c = new;
    c.inc([1, 2]);
    add48(0);
    future<int> f = start apply48(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap48([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store49 = [];

isolated class Counter49 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add49(int v) {
    lock {
        store49.push(v);
    }
}

isolated function swap49(int[] values) returns int[] {
    lock {
        store49 = values.clone();
        return store49.clone();
    }
}

isolated function apply49(isolated function (int) returns int f, int v) returns int => f(v);

function inferred49(int v) returns int => apply49(x => x + 1, v);

isolated function run49() returns int {
    Counter49 c = new;
    c.inc([1, 2]);
    add49(0);
    future<int> f = start apply49(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap49([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store50 = [];

isolated class Counter50 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add50(int v) {
    lock {
        store50.push(v);
    }
}

isolated function swap50(int[] values) returns int[] {
    lock {
        store50 = values.clone();
        return store50.clone();
    }
}

isolated function apply50(isolated function (int) returns int f, int v) returns int => f(v);

function inferred50(int v) returns int => apply50(x => x + 1, v);

isolated function run50() returns int {
    Counter50 c = new;
    c.inc([1, 2]);
    add50(0);
    future<int> f = start apply50(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap50([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store51 = [];

isolated class Counter51 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add51(int v) {
    lock {
        store51.push(v);
    }
}

isolated function swap51(int[] values) returns int[] {
    lock {
        store51 = values.clone();
        return store51.clone();
    }
}

isolated function apply51(isolated function (int) returns int f, int v) returns int => f(v);

function inferred51(int v) returns int => apply51(x => x + 1, v);

isolated function run51() returns int {
    Counter51 c = new;
    c.inc([1, 2]);
    add51(0);
    future<int> f = start apply51(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap51([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store52 = [];

isolated class Counter52 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add52(int v) {
    lock {
        store52.push(v);
    }
}

isolated function swap52(int[] values) returns int[] {
    lock {
        store52 = values.clone();
        return store52.clone();
    }
}

isolated function apply52(isolated function (int) returns int f, int v) returns int => f(v);

function inferred52(int v) returns int => apply52(x => x + 1, v);

isolated function run52() returns int {
    Counter52 c = new;
    c.inc([1, 2]);
    add52(0);
    future<int> f = start apply52(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap52([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store53 = [];

isolated class Counter53 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add53(int v) {
    lock {
        store53.push(v);
    }
}

isolated function swap53(int[] values) returns int[] {
    lock {
        store53 = values.clone();
        return store53.clone();
    }
}

isolated function apply53(isolated function (int) returns int f, int v) returns int => f(v);

function inferred53(int v) returns int => apply53(x => x + 1, v);

isolated function run53() returns int {
    Counter53 c = new;
    c.inc([1, 2]);
    add53(0);
    future<int> f = start apply53(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap53([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store54 = [];

isolated class Counter54 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add54(int v) {
    lock {
        store54.push(v);
    }
}

isolated function swap54(int[] values) returns int[] {
    lock {
        store54 = values.clone();
        return store54.clone();
    }
}

isolated function apply54(isolated function (int) returns int f, int v) returns int => f(v);

function inferred54(int v) returns int => apply54(x => x + 1, v);

isolated function run54() returns int {
    Counter54 c = new;
    c.inc([1, 2]);
    add54(0);
    future<int> f = start apply54(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap54([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store55 = [];

isolated class Counter55 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add55(int v) {
    lock {
        store55.push(v);
    }
}

isolated function swap55(int[] values) returns int[] {
    lock {
        store55 = values.clone();
        return store55.clone();
    }
}

isolated function apply55(isolated function (int) returns int f, int v) returns int => f(v);

function inferred55(int v) returns int => apply55(x => x + 1, v);

isolated function run55() returns int {
    Counter55 c = new;
    c.inc([1, 2]);
    add55(0);
    future<int> f = start apply55(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap55([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store56 = [];

isolated class Counter56 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add56(int v) {
    lock {
        store56.push(v);
    }
}

isolated function swap56(int[] values) returns int[] {
    lock {
        store56 = values.clone();
        return store56.clone();
    }
}

isolated function apply56(isolated function (int) returns int f, int v) returns int => f(v);

function inferred56(int v) returns int => apply56(x => x + 1, v);

isolated function run56() returns int {
    Counter56 c = new;
    c.inc([1, 2]);
    add56(0);
    future<int> f = start apply56(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap56([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store57 = [];

isolated class Counter57 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add57(int v) {
    lock {
        store57.push(v);
    }
}

isolated function swap57(int[] values) returns int[] {
    lock {
        store57 = values.clone();
        return store57.clone();
    }
}

isolated function apply57(isolated function (int) returns int f, int v) returns int => f(v);

function inferred57(int v) returns int => apply57(x => x + 1, v);

isolated function run57() returns int {
    Counter57 c = new;
    c.inc([1, 2]);
    add57(0);
    future<int> f = start apply57(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap57([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store58 = [];

isolated class Counter58 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add58(int v) {
    lock {
        store58.push(v);
    }
}

isolated function swap58(int[] values) returns int[] {
    lock {
        store58 = values.clone();
        return store58.clone();
    }
}

isolated function apply58(isolated function (int) returns int f, int v) returns int => f(v);

function inferred58(int v) returns int => apply58(x => x + 1, v);

isolated function run58() returns int {
    Counter58 c = new;
    c.inc([1, 2]);
    add58(0);
    future<int> f = start apply58(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap58([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store59 = [];

isolated class Counter59 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add59(int v) {
    lock {
        store59.push(v);
    }
}

isolated function swap59(int[] values) returns int[] {
    lock {
        store59 = values.clone();
        return store59.clone();
    }
}

isolated function apply59(isolated function (int) returns int f, int v) returns int => f(v);

function inferred59(int v) returns int => apply59(x => x + 1, v);

isolated function run59() returns int {
    Counter59 c = new;
    c.inc([1, 2]);
    add59(0);
    future<int> f = start apply59(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap59([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store60 = [];

isolated class Counter60 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add60(int v) {
    lock {
        store60.push(v);
    }
}

isolated function swap60(int[] values) returns int[] {
    lock {
        store60 = values.clone();
        return store60.clone();
    }
}

isolated function apply60(isolated function (int) returns int f, int v) returns int => f(v);

function inferred60(int v) returns int => apply60(x => x + 1, v);

isolated function run60() returns int {
    Counter60 c = new;
    c.inc([1, 2]);
    add60(0);
    future<int> f = start apply60(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap60([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store61 = [];

isolated class Counter61 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add61(int v) {
    lock {
        store61.push(v);
    }
}

isolated function swap61(int[] values) returns int[] {
    lock {
        store61 = values.clone();
        return store61.clone();
    }
}

isolated function apply61(isolated function (int) returns int f, int v) returns int => f(v);

function inferred61(int v) returns int => apply61(x => x + 1, v);

isolated function run61() returns int {
    Counter61 c = new;
    c.inc([1, 2]);
    add61(0);
    future<int> f = start apply61(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap61([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store62 = [];

isolated class Counter62 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add62(int v) {
    lock {
        store62.push(v);
    }
}

isolated function swap62(int[] values) returns int[] {
    lock {
        store62 = values.clone();
        return store62.clone();
    }
}

isolated function apply62(isolated function (int) returns int f, int v) returns int => f(v);

function inferred62(int v) returns int => apply62(x => x + 1, v);

isolated function run62() returns int {
    Counter62 c = new;
    c.inc([1, 2]);
    add62(0);
    future<int> f = start apply62(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap62([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store63 = [];

isolated class Counter63 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add63(int v) {
    lock {
        store63.push(v);
    }
}

isolated function swap63(int[] values) returns int[] {
    lock {
        store63 = values.clone();
        return store63.clone();
    }
}

isolated function apply63(isolated function (int) returns int f, int v) returns int => f(v);

function inferred63(int v) returns int => apply63(x => x + 1, v);

isolated function run63() returns int {
    Counter63 c = new;
    c.inc([1, 2]);
    add63(0);
    future<int> f = start apply63(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap63([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store64 = [];

isolated class Counter64 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add64(int v) {
    lock {
        store64.push(v);
    }
}

isolated function swap64(int[] values) returns int[] {
    lock {
        store64 = values.clone();
        return store64.clone();
    }
}

isolated function apply64(isolated function (int) returns int f, int v) returns int => f(v);

function inferred64(int v) returns int => apply64(x => x + 1, v);

isolated function run64() returns int {
    Counter64 c = new;
    c.inc([1, 2]);
    add64(0);
    future<int> f = start apply64(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap64([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store65 = [];

isolated class Counter65 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add65(int v) {
    lock {
        store65.push(v);
    }
}

isolated function swap65(int[] values) returns int[] {
    lock {
        store65 = values.clone();
        return store65.clone();
    }
}

isolated function apply65(isolated function (int) returns int f, int v) returns int => f(v);

function inferred65(int v) returns int => apply65(x => x + 1, v);

isolated function run65() returns int {
    Counter65 c = new;
    c.inc([1, 2]);
    add65(0);
    future<int> f = start apply65(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap65([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store66 = [];

isolated class Counter66 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add66(int v) {
    lock {
        store66.push(v);
    }
}

isolated function swap66(int[] values) returns int[] {
    lock {
        store66 = values.clone();
        return store66.clone();
    }
}

isolated function apply66(isolated function (int) returns int f, int v) returns int => f(v);

function inferred66(int v) returns int => apply66(x => x + 1, v);

isolated function run66() returns int {
    Counter66 c = new;
    c.inc([1, 2]);
    add66(0);
    future<int> f = start apply66(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap66([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store67 = [];

isolated class Counter67 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add67(int v) {
    lock {
        store67.push(v);
    }
}

isolated function swap67(int[] values) returns int[] {
    lock {
        store67 = values.clone();
        return store67.clone();
    }
}

isolated function apply67(isolated function (int) returns int f, int v) returns int => f(v);

function inferred67(int v) returns int => apply67(x => x + 1, v);

isolated function run67() returns int {
    Counter67 c = new;
    c.inc([1, 2]);
    add67(0);
    future<int> f = start apply67(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap67([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store68 = [];

isolated class Counter68 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add68(int v) {
    lock {
        store68.push(v);
    }
}

isolated function swap68(int[] values) returns int[] {
    lock {
        store68 = values.clone();
        return store68.clone();
    }
}

isolated function apply68(isolated function (int) returns int f, int v) returns int => f(v);

function inferred68(int v) returns int => apply68(x => x + 1, v);

isolated function run68() returns int {
    Counter68 c = new;
    c.inc([1, 2]);
    add68(0);
    future<int> f = start apply68(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap68([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store69 = [];

isolated class Counter69 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add69(int v) {
    lock {
        store69.push(v);
    }
}

isolated function swap69(int[] values) returns int[] {
    lock {
        store69 = values.clone();
        return store69.clone();
    }
}

isolated function apply69(isolated function (int) returns int f, int v) returns int => f(v);

function inferred69(int v) returns int => apply69(x => x + 1, v);

isolated function run69() returns int {
    Counter69 c = new;
    c.inc([1, 2]);
    add69(0);
    future<int> f = start apply69(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap69([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store70 = [];

isolated class Counter70 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add70(int v) {
    lock {
        store70.push(v);
    }
}

isolated function swap70(int[] values) returns int[] {
    lock {
        store70 = values.clone();
        return store70.clone();
    }
}

isolated function apply70(isolated function (int) returns int f, int v) returns int => f(v);

function inferred70(int v) returns int => apply70(x => x + 1, v);

isolated function run70() returns int {
    Counter70 c = new;
    c.inc([1, 2]);
    add70(0);
    future<int> f = start apply70(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap70([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store71 = [];

isolated class Counter71 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add71(int v) {
    lock {
        store71.push(v);
    }
}

isolated function swap71(int[] values) returns int[] {
    lock {
        store71 = values.clone();
        return store71.clone();
    }
}

isolated function apply71(isolated function (int) returns int f, int v) returns int => f(v);

function inferred71(int v) returns int => apply71(x => x + 1, v);

isolated function run71() returns int {
    Counter71 c = new;
    c.inc([1, 2]);
    add71(0);
    future<int> f = start apply71(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap71([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store72 = [];

isolated class Counter72 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add72(int v) {
    lock {
        store72.push(v);
    }
}

isolated function swap72(int[] values) returns int[] {
    lock {
        store72 = values.clone();
        return store72.clone();
    }
}

isolated function apply72(isolated function (int) returns int f, int v) returns int => f(v);

function inferred72(int v) returns int => apply72(x => x + 1, v);

isolated function run72() returns int {
    Counter72 c = new;
    c.inc([1, 2]);
    add72(0);
    future<int> f = start apply72(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap72([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store73 = [];

isolated class Counter73 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add73(int v) {
    lock {
        store73.push(v);
    }
}

isolated function swap73(int[] values) returns int[] {
    lock {
        store73 = values.clone();
        return store73.clone();
    }
}

isolated function apply73(isolated function (int) returns int f, int v) returns int => f(v);

function inferred73(int v) returns int => apply73(x => x + 1, v);

isolated function run73() returns int {
    Counter73 c = new;
    c.inc([1, 2]);
    add73(0);
    future<int> f = start apply73(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap73([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store74 = [];

isolated class Counter74 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add74(int v) {
    lock {
        store74.push(v);
    }
}

isolated function swap74(int[] values) returns int[] {
    lock {
        store74 = values.clone();
        return store74.clone();
    }
}

isolated function apply74(isolated function (int) returns int f, int v) returns int => f(v);

function inferred74(int v) returns int => apply74(x => x + 1, v);

isolated function run74() returns int {
    Counter74 c = new;
    c.inc([1, 2]);
    add74(0);
    future<int> f = start apply74(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap74([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store75 = [];

isolated class Counter75 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add75(int v) {
    lock {
        store75.push(v);
    }
}

isolated function swap75(int[] values) returns int[] {
    lock {
        store75 = values.clone();
        return store75.clone();
    }
}

isolated function apply75(isolated function (int) returns int f, int v) returns int => f(v);

function inferred75(int v) returns int => apply75(x => x + 1, v);

isolated function run75() returns int {
    Counter75 c = new;
    c.inc([1, 2]);
    add75(0);
    future<int> f = start apply75(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap75([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store76 = [];

isolated class Counter76 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add76(int v) {
    lock {
        store76.push(v);
    }
}

isolated function swap76(int[] values) returns int[] {
    lock {
        store76 = values.clone();
        return store76.clone();
    }
}

isolated function apply76(isolated function (int) returns int f, int v) returns int => f(v);

function inferred76(int v) returns int => apply76(x => x + 1, v);

isolated function run76() returns int {
    Counter76 c = new;
    c.inc([1, 2]);
    add76(0);
    future<int> f = start apply76(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap76([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store77 = [];

isolated class Counter77 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add77(int v) {
    lock {
        store77.push(v);
    }
}

isolated function swap77(int[] values) returns int[] {
    lock {
        store77 = values.clone();
        return store77.clone();
    }
}

isolated function apply77(isolated function (int) returns int f, int v) returns int => f(v);

function inferred77(int v) returns int => apply77(x => x + 1, v);

isolated function run77() returns int {
    Counter77 c = new;
    c.inc([1, 2]);
    add77(0);
    future<int> f = start apply77(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap77([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store78 = [];

isolated class Counter78 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add78(int v) {
    lock {
        store78.push(v);
    }
}

isolated function swap78(int[] values) returns int[] {
    lock {
        store78 = values.clone();
        return store78.clone();
    }
}

isolated function apply78(isolated function (int) returns int f, int v) returns int => f(v);

function inferred78(int v) returns int => apply78(x => x + 1, v);

isolated function run78() returns int {
    Counter78 c = new;
    c.inc([1, 2]);
    add78(0);
    future<int> f = start apply78(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap78([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store79 = [];

isolated class Counter79 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add79(int v) {
    lock {
        store79.push(v);
    }
}

isolated function swap79(int[] values) returns int[] {
    lock {
        store79 = values.clone();
        return store79.clone();
    }
}

isolated function apply79(isolated function (int) returns int f, int v) returns int => f(v);

function inferred79(int v) returns int => apply79(x => x + 1, v);

isolated function run79() returns int {
    Counter79 c = new;
    c.inc([1, 2]);
    add79(0);
    future<int> f = start apply79(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap79([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store80 = [];

isolated class Counter80 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add80(int v) {
    lock {
        store80.push(v);
    }
}

isolated function swap80(int[] values) returns int[] {
    lock {
        store80 = values.clone();
        return store80.clone();
    }
}

isolated function apply80(isolated function (int) returns int f, int v) returns int => f(v);

function inferred80(int v) returns int => apply80(x => x + 1, v);

isolated function run80() returns int {
    Counter80 c = new;
    c.inc([1, 2]);
    add80(0);
    future<int> f = start apply80(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap80([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store81 = [];

isolated class Counter81 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add81(int v) {
    lock {
        store81.push(v);
    }
}

isolated function swap81(int[] values) returns int[] {
    lock {
        store81 = values.clone();
        return store81.clone();
    }
}

isolated function apply81(isolated function (int) returns int f, int v) returns int => f(v);

function inferred81(int v) returns int => apply81(x => x + 1, v);

isolated function run81() returns int {
    Counter81 c = new;
    c.inc([1, 2]);
    add81(0);
    future<int> f = start apply81(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap81([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store82 = [];

isolated class Counter82 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add82(int v) {
    lock {
        store82.push(v);
    }
}

isolated function swap82(int[] values) returns int[] {
    lock {
        store82 = values.clone();
        return store82.clone();
    }
}

isolated function apply82(isolated function (int) returns int f, int v) returns int => f(v);

function inferred82(int v) returns int => apply82(x => x + 1, v);

isolated function run82() returns int {
    Counter82 c = new;
    c.inc([1, 2]);
    add82(0);
    future<int> f = start apply82(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap82([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store83 = [];

isolated class Counter83 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add83(int v) {
    lock {
        store83.push(v);
    }
}

isolated function swap83(int[] values) returns int[] {
    lock {
        store83 = values.clone();
        return store83.clone();
    }
}

isolated function apply83(isolated function (int) returns int f, int v) returns int => f(v);

function inferred83(int v) returns int => apply83(x => x + 1, v);

isolated function run83() returns int {
    Counter83 c = new;
    c.inc([1, 2]);
    add83(0);
    future<int> f = start apply83(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap83([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store84 = [];

isolated class Counter84 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add84(int v) {
    lock {
        store84.push(v);
    }
}

isolated function swap84(int[] values) returns int[] {
    lock {
        store84 = values.clone();
        return store84.clone();
    }
}

isolated function apply84(isolated function (int) returns int f, int v) returns int => f(v);

function inferred84(int v) returns int => apply84(x => x + 1, v);

isolated function run84() returns int {
    Counter84 c = new;
    c.inc([1, 2]);
    add84(0);
    future<int> f = start apply84(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap84([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store85 = [];

isolated class Counter85 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add85(int v) {
    lock {
        store85.push(v);
    }
}

isolated function swap85(int[] values) returns int[] {
    lock {
        store85 = values.clone();
        return store85.clone();
    }
}

isolated function apply85(isolated function (int) returns int f, int v) returns int => f(v);

function inferred85(int v) returns int => apply85(x => x + 1, v);

isolated function run85() returns int {
    Counter85 c = new;
    c.inc([1, 2]);
    add85(0);
    future<int> f = start apply85(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap85([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store86 = [];

isolated class Counter86 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add86(int v) {
    lock {
        store86.push(v);
    }
}

isolated function swap86(int[] values) returns int[] {
    lock {
        store86 = values.clone();
        return store86.clone();
    }
}

isolated function apply86(isolated function (int) returns int f, int v) returns int => f(v);

function inferred86(int v) returns int => apply86(x => x + 1, v);

isolated function run86() returns int {
    Counter86 c = new;
    c.inc([1, 2]);
    add86(0);
    future<int> f = start apply86(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap86([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store87 = [];

isolated class Counter87 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add87(int v) {
    lock {
        store87.push(v);
    }
}

isolated function swap87(int[] values) returns int[] {
    lock {
        store87 = values.clone();
        return store87.clone();
    }
}

isolated function apply87(isolated function (int) returns int f, int v) returns int => f(v);

function inferred87(int v) returns int => apply87(x => x + 1, v);

isolated function run87() returns int {
    Counter87 c = new;
    c.inc([1, 2]);
    add87(0);
    future<int> f = start apply87(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap87([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store88 = [];

isolated class Counter88 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add88(int v) {
    lock {
        store88.push(v);
    }
}

isolated function swap88(int[] values) returns int[] {
    lock {
        store88 = values.clone();
        return store88.clone();
    }
}

isolated function apply88(isolated function (int) returns int f, int v) returns int => f(v);

function inferred88(int v) returns int => apply88(x => x + 1, v);

isolated function run88() returns int {
    Counter88 c = new;
    c.inc([1, 2]);
    add88(0);
    future<int> f = start apply88(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap88([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store89 = [];

isolated class Counter89 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add89(int v) {
    lock {
        store89.push(v);
    }
}

isolated function swap89(int[] values) returns int[] {
    lock {
        store89 = values.clone();
        return store89.clone();
    }
}

isolated function apply89(isolated function (int) returns int f, int v) returns int => f(v);

function inferred89(int v) returns int => apply89(x => x + 1, v);

isolated function run89() returns int {
    Counter89 c = new;
    c.inc([1, 2]);
    add89(0);
    future<int> f = start apply89(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap89([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store90 = [];

isolated class Counter90 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add90(int v) {
    lock {
        store90.push(v);
    }
}

isolated function swap90(int[] values) returns int[] {
    lock {
        store90 = values.clone();
        return store90.clone();
    }
}

isolated function apply90(isolated function (int) returns int f, int v) returns int => f(v);

function inferred90(int v) returns int => apply90(x => x + 1, v);

isolated function run90() returns int {
    Counter90 c = new;
    c.inc([1, 2]);
    add90(0);
    future<int> f = start apply90(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap90([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store91 = [];

isolated class Counter91 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add91(int v) {
    lock {
        store91.push(v);
    }
}

isolated function swap91(int[] values) returns int[] {
    lock {
        store91 = values.clone();
        return store91.clone();
    }
}

isolated function apply91(isolated function (int) returns int f, int v) returns int => f(v);

function inferred91(int v) returns int => apply91(x => x + 1, v);

isolated function run91() returns int {
    Counter91 c = new;
    c.inc([1, 2]);
    add91(0);
    future<int> f = start apply91(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap91([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store92 = [];

isolated class Counter92 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add92(int v) {
    lock {
        store92.push(v);
    }
}

isolated function swap92(int[] values) returns int[] {
    lock {
        store92 = values.clone();
        return store92.clone();
    }
}

isolated function apply92(isolated function (int) returns int f, int v) returns int => f(v);

function inferred92(int v) returns int => apply92(x => x + 1, v);

isolated function run92() returns int {
    Counter92 c = new;
    c.inc([1, 2]);
    add92(0);
    future<int> f = start apply92(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap92([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store93 = [];

isolated class Counter93 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add93(int v) {
    lock {
        store93.push(v);
    }
}

isolated function swap93(int[] values) returns int[] {
    lock {
        store93 = values.clone();
        return store93.clone();
    }
}

isolated function apply93(isolated function (int) returns int f, int v) returns int => f(v);

function inferred93(int v) returns int => apply93(x => x + 1, v);

isolated function run93() returns int {
    Counter93 c = new;
    c.inc([1, 2]);
    add93(0);
    future<int> f = start apply93(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap93([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store94 = [];

isolated class Counter94 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add94(int v) {
    lock {
        store94.push(v);
    }
}

isolated function swap94(int[] values) returns int[] {
    lock {
        store94 = values.clone();
        return store94.clone();
    }
}

isolated function apply94(isolated function (int) returns int f, int v) returns int => f(v);

function inferred94(int v) returns int => apply94(x => x + 1, v);

isolated function run94() returns int {
    Counter94 c = new;
    c.inc([1, 2]);
    add94(0);
    future<int> f = start apply94(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap94([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store95 = [];

isolated class Counter95 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add95(int v) {
    lock {
        store95.push(v);
    }
}

isolated function swap95(int[] values) returns int[] {
    lock {
        store95 = values.clone();
        return store95.clone();
    }
}

isolated function apply95(isolated function (int) returns int f, int v) returns int => f(v);

function inferred95(int v) returns int => apply95(x => x + 1, v);

isolated function run95() returns int {
    Counter95 c = new;
    c.inc([1, 2]);
    add95(0);
    future<int> f = start apply95(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap95([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store96 = [];

isolated class Counter96 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add96(int v) {
    lock {
        store96.push(v);
    }
}

isolated function swap96(int[] values) returns int[] {
    lock {
        store96 = values.clone();
        return store96.clone();
    }
}

isolated function apply96(isolated function (int) returns int f, int v) returns int => f(v);

function inferred96(int v) returns int => apply96(x => x + 1, v);

isolated function run96() returns int {
    Counter96 c = new;
    c.inc([1, 2]);
    add96(0);
    future<int> f = start apply96(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap96([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store97 = [];

isolated class Counter97 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add97(int v) {
    lock {
        store97.push(v);
    }
}

isolated function swap97(int[] values) returns int[] {
    lock {
        store97 = values.clone();
        return store97.clone();
    }
}

isolated function apply97(isolated function (int) returns int f, int v) returns int => f(v);

function inferred97(int v) returns int => apply97(x => x + 1, v);

isolated function run97() returns int {
    Counter97 c = new;
    c.inc([1, 2]);
    add97(0);
    future<int> f = start apply97(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap97([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store98 = [];

isolated class Counter98 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add98(int v) {
    lock {
        store98.push(v);
    }
}

isolated function swap98(int[] values) returns int[] {
    lock {
        store98 = values.clone();
        return store98.clone();
    }
}

isolated function apply98(isolated function (int) returns int f, int v) returns int => f(v);

function inferred98(int v) returns int => apply98(x => x + 1, v);

isolated function run98() returns int {
    Counter98 c = new;
    c.inc([1, 2]);
    add98(0);
    future<int> f = start apply98(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap98([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store99 = [];

isolated class Counter99 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add99(int v) {
    lock {
        store99.push(v);
    }
}

isolated function swap99(int[] values) returns int[] {
    lock {
        store99 = values.clone();
        return store99.clone();
    }
}

isolated function apply99(isolated function (int) returns int f, int v) returns int => f(v);

function inferred99(int v) returns int => apply99(x => x + 1, v);

isolated function run99() returns int {
    Counter99 c = new;
    c.inc([1, 2]);
    add99(0);
    future<int> f = start apply99(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap99([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store100 = [];

isolated class Counter100 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add100(int v) {
    lock {
        store100.push(v);
    }
}

isolated function swap100(int[] values) returns int[] {
    lock {
        store100 = values.clone();
        return store100.clone();
    }
}

isolated function apply100(isolated function (int) returns int f, int v) returns int => f(v);

function inferred100(int v) returns int => apply100(x => x + 1, v);

isolated function run100() returns int {
    Counter100 c = new;
    c.inc([1, 2]);
    add100(0);
    future<int> f = start apply100(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap100([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store101 = [];

isolated class Counter101 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add101(int v) {
    lock {
        store101.push(v);
    }
}

isolated function swap101(int[] values) returns int[] {
    lock {
        store101 = values.clone();
        return store101.clone();
    }
}

isolated function apply101(isolated function (int) returns int f, int v) returns int => f(v);

function inferred101(int v) returns int => apply101(x => x + 1, v);

isolated function run101() returns int {
    Counter101 c = new;
    c.inc([1, 2]);
    add101(0);
    future<int> f = start apply101(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap101([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store102 = [];

isolated class Counter102 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add102(int v) {
    lock {
        store102.push(v);
    }
}

isolated function swap102(int[] values) returns int[] {
    lock {
        store102 = values.clone();
        return store102.clone();
    }
}

isolated function apply102(isolated function (int) returns int f, int v) returns int => f(v);

function inferred102(int v) returns int => apply102(x => x + 1, v);

isolated function run102() returns int {
    Counter102 c = new;
    c.inc([1, 2]);
    add102(0);
    future<int> f = start apply102(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap102([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store103 = [];

isolated class Counter103 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add103(int v) {
    lock {
        store103.push(v);
    }
}

isolated function swap103(int[] values) returns int[] {
    lock {
        store103 = values.clone();
        return store103.clone();
    }
}

isolated function apply103(isolated function (int) returns int f, int v) returns int => f(v);

function inferred103(int v) returns int => apply103(x => x + 1, v);

isolated function run103() returns int {
    Counter103 c = new;
    c.inc([1, 2]);
    add103(0);
    future<int> f = start apply103(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap103([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store104 = [];

isolated class Counter104 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add104(int v) {
    lock {
        store104.push(v);
    }
}

isolated function swap104(int[] values) returns int[] {
    lock {
        store104 = values.clone();
        return store104.clone();
    }
}

isolated function apply104(isolated function (int) returns int f, int v) returns int => f(v);

function inferred104(int v) returns int => apply104(x => x + 1, v);

isolated function run104() returns int {
    Counter104 c = new;
    c.inc([1, 2]);
    add104(0);
    future<int> f = start apply104(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap104([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store105 = [];

isolated class Counter105 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add105(int v) {
    lock {
        store105.push(v);
    }
}

isolated function swap105(int[] values) returns int[] {
    lock {
        store105 = values.clone();
        return store105.clone();
    }
}

isolated function apply105(isolated function (int) returns int f, int v) returns int => f(v);

function inferred105(int v) returns int => apply105(x => x + 1, v);

isolated function run105() returns int {
    Counter105 c = new;
    c.inc([1, 2]);
    add105(0);
    future<int> f = start apply105(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap105([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store106 = [];

isolated class Counter106 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add106(int v) {
    lock {
        store106.push(v);
    }
}

isolated function swap106(int[] values) returns int[] {
    lock {
        store106 = values.clone();
        return store106.clone();
    }
}

isolated function apply106(isolated function (int) returns int f, int v) returns int => f(v);

function inferred106(int v) returns int => apply106(x => x + 1, v);

isolated function run106() returns int {
    Counter106 c = new;
    c.inc([1, 2]);
    add106(0);
    future<int> f = start apply106(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap106([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store107 = [];

isolated class Counter107 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add107(int v) {
    lock {
        store107.push(v);
    }
}

isolated function swap107(int[] values) returns int[] {
    lock {
        store107 = values.clone();
        return store107.clone();
    }
}

isolated function apply107(isolated function (int) returns int f, int v) returns int => f(v);

function inferred107(int v) returns int => apply107(x => x + 1, v);

isolated function run107() returns int {
    Counter107 c = new;
    c.inc([1, 2]);
    add107(0);
    future<int> f = start apply107(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap107([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store108 = [];

isolated class Counter108 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add108(int v) {
    lock {
        store108.push(v);
    }
}

isolated function swap108(int[] values) returns int[] {
    lock {
        store108 = values.clone();
        return store108.clone();
    }
}

isolated function apply108(isolated function (int) returns int f, int v) returns int => f(v);

function inferred108(int v) returns int => apply108(x => x + 1, v);

isolated function run108() returns int {
    Counter108 c = new;
    c.inc([1, 2]);
    add108(0);
    future<int> f = start apply108(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap108([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store109 = [];

isolated class Counter109 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add109(int v) {
    lock {
        store109.push(v);
    }
}

isolated function swap109(int[] values) returns int[] {
    lock {
        store109 = values.clone();
        return store109.clone();
    }
}

isolated function apply109(isolated function (int) returns int f, int v) returns int => f(v);

function inferred109(int v) returns int => apply109(x => x + 1, v);

isolated function run109() returns int {
    Counter109 c = new;
    c.inc([1, 2]);
    add109(0);
    future<int> f = start apply109(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap109([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store110 = [];

isolated class Counter110 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add110(int v) {
    lock {
        store110.push(v);
    }
}

isolated function swap110(int[] values) returns int[] {
    lock {
        store110 = values.clone();
        return store110.clone();
    }
}

isolated function apply110(isolated function (int) returns int f, int v) returns int => f(v);

function inferred110(int v) returns int => apply110(x => x + 1, v);

isolated function run110() returns int {
    Counter110 c = new;
    c.inc([1, 2]);
    add110(0);
    future<int> f = start apply110(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap110([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store111 = [];

isolated class Counter111 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add111(int v) {
    lock {
        store111.push(v);
    }
}

isolated function swap111(int[] values) returns int[] {
    lock {
        store111 = values.clone();
        return store111.clone();
    }
}

isolated function apply111(isolated function (int) returns int f, int v) returns int => f(v);

function inferred111(int v) returns int => apply111(x => x + 1, v);

isolated function run111() returns int {
    Counter111 c = new;
    c.inc([1, 2]);
    add111(0);
    future<int> f = start apply111(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap111([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store112 = [];

isolated class Counter112 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add112(int v) {
    lock {
        store112.push(v);
    }
}

isolated function swap112(int[] values) returns int[] {
    lock {
        store112 = values.clone();
        return store112.clone();
    }
}

isolated function apply112(isolated function (int) returns int f, int v) returns int => f(v);

function inferred112(int v) returns int => apply112(x => x + 1, v);

isolated function run112() returns int {
    Counter112 c = new;
    c.inc([1, 2]);
    add112(0);
    future<int> f = start apply112(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap112([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store113 = [];

isolated class Counter113 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add113(int v) {
    lock {
        store113.push(v);
    }
}

isolated function swap113(int[] values) returns int[] {
    lock {
        store113 = values.clone();
        return store113.clone();
    }
}

isolated function apply113(isolated function (int) returns int f, int v) returns int => f(v);

function inferred113(int v) returns int => apply113(x => x + 1, v);

isolated function run113() returns int {
    Counter113 c = new;
    c.inc([1, 2]);
    add113(0);
    future<int> f = start apply113(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap113([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store114 = [];

isolated class Counter114 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add114(int v) {
    lock {
        store114.push(v);
    }
}

isolated function swap114(int[] values) returns int[] {
    lock {
        store114 = values.clone();
        return store114.clone();
    }
}

isolated function apply114(isolated function (int) returns int f, int v) returns int => f(v);

function inferred114(int v) returns int => apply114(x => x + 1, v);

isolated function run114() returns int {
    Counter114 c = new;
    c.inc([1, 2]);
    add114(0);
    future<int> f = start apply114(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap114([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store115 = [];

isolated class Counter115 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add115(int v) {
    lock {
        store115.push(v);
    }
}

isolated function swap115(int[] values) returns int[] {
    lock {
        store115 = values.clone();
        return store115.clone();
    }
}

isolated function apply115(isolated function (int) returns int f, int v) returns int => f(v);

function inferred115(int v) returns int => apply115(x => x + 1, v);

isolated function run115() returns int {
    Counter115 c = new;
    c.inc([1, 2]);
    add115(0);
    future<int> f = start apply115(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap115([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store116 = [];

isolated class Counter116 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add116(int v) {
    lock {
        store116.push(v);
    }
}

isolated function swap116(int[] values) returns int[] {
    lock {
        store116 = values.clone();
        return store116.clone();
    }
}

isolated function apply116(isolated function (int) returns int f, int v) returns int => f(v);

function inferred116(int v) returns int => apply116(x => x + 1, v);

isolated function run116() returns int {
    Counter116 c = new;
    c.inc([1, 2]);
    add116(0);
    future<int> f = start apply116(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap116([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store117 = [];

isolated class Counter117 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add117(int v) {
    lock {
        store117.push(v);
    }
}

isolated function swap117(int[] values) returns int[] {
    lock {
        store117 = values.clone();
        return store117.clone();
    }
}

isolated function apply117(isolated function (int) returns int f, int v) returns int => f(v);

function inferred117(int v) returns int => apply117(x => x + 1, v);

isolated function run117() returns int {
    Counter117 c = new;
    c.inc([1, 2]);
    add117(0);
    future<int> f = start apply117(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap117([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store118 = [];

isolated class Counter118 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add118(int v) {
    lock {
        store118.push(v);
    }
}

isolated function swap118(int[] values) returns int[] {
    lock {
        store118 = values.clone();
        return store118.clone();
    }
}

isolated function apply118(isolated function (int) returns int f, int v) returns int => f(v);

function inferred118(int v) returns int => apply118(x => x + 1, v);

isolated function run118() returns int {
    Counter118 c = new;
    c.inc([1, 2]);
    add118(0);
    future<int> f = start apply118(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap118([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store119 = [];

isolated class Counter119 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add119(int v) {
    lock {
        store119.push(v);
    }
}

isolated function swap119(int[] values) returns int[] {
    lock {
        store119 = values.clone();
        return store119.clone();
    }
}

isolated function apply119(isolated function (int) returns int f, int v) returns int => f(v);

function inferred119(int v) returns int => apply119(x => x + 1, v);

isolated function run119() returns int {
    Counter119 c = new;
    c.inc([1, 2]);
    add119(0);
    future<int> f = start apply119(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap119([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store120 = [];

isolated class Counter120 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add120(int v) {
    lock {
        store120.push(v);
    }
}

isolated function swap120(int[] values) returns int[] {
    lock {
        store120 = values.clone();
        return store120.clone();
    }
}

isolated function apply120(isolated function (int) returns int f, int v) returns int => f(v);

function inferred120(int v) returns int => apply120(x => x + 1, v);

isolated function run120() returns int {
    Counter120 c = new;
    c.inc([1, 2]);
    add120(0);
    future<int> f = start apply120(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap120([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store121 = [];

isolated class Counter121 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add121(int v) {
    lock {
        store121.push(v);
    }
}

isolated function swap121(int[] values) returns int[] {
    lock {
        store121 = values.clone();
        return store121.clone();
    }
}

isolated function apply121(isolated function (int) returns int f, int v) returns int => f(v);

function inferred121(int v) returns int => apply121(x => x + 1, v);

isolated function run121() returns int {
    Counter121 c = new;
    c.inc([1, 2]);
    add121(0);
    future<int> f = start apply121(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap121([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store122 = [];

isolated class Counter122 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add122(int v) {
    lock {
        store122.push(v);
    }
}

isolated function swap122(int[] values) returns int[] {
    lock {
        store122 = values.clone();
        return store122.clone();
    }
}

isolated function apply122(isolated function (int) returns int f, int v) returns int => f(v);

function inferred122(int v) returns int => apply122(x => x + 1, v);

isolated function run122() returns int {
    Counter122 c = new;
    c.inc([1, 2]);
    add122(0);
    future<int> f = start apply122(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap122([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store123 = [];

isolated class Counter123 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add123(int v) {
    lock {
        store123.push(v);
    }
}

isolated function swap123(int[] values) returns int[] {
    lock {
        store123 = values.clone();
        return store123.clone();
    }
}

isolated function apply123(isolated function (int) returns int f, int v) returns int => f(v);

function inferred123(int v) returns int => apply123(x => x + 1, v);

isolated function run123() returns int {
    Counter123 c = new;
    c.inc([1, 2]);
    add123(0);
    future<int> f = start apply123(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap123([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store124 = [];

isolated class Counter124 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add124(int v) {
    lock {
        store124.push(v);
    }
}

isolated function swap124(int[] values) returns int[] {
    lock {
        store124 = values.clone();
        return store124.clone();
    }
}

isolated function apply124(isolated function (int) returns int f, int v) returns int => f(v);

function inferred124(int v) returns int => apply124(x => x + 1, v);

isolated function run124() returns int {
    Counter124 c = new;
    c.inc([1, 2]);
    add124(0);
    future<int> f = start apply124(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap124([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store125 = [];

isolated class Counter125 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add125(int v) {
    lock {
        store125.push(v);
    }
}

isolated function swap125(int[] values) returns int[] {
    lock {
        store125 = values.clone();
        return store125.clone();
    }
}

isolated function apply125(isolated function (int) returns int f, int v) returns int => f(v);

function inferred125(int v) returns int => apply125(x => x + 1, v);

isolated function run125() returns int {
    Counter125 c = new;
    c.inc([1, 2]);
    add125(0);
    future<int> f = start apply125(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap125([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store126 = [];

isolated class Counter126 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add126(int v) {
    lock {
        store126.push(v);
    }
}

isolated function swap126(int[] values) returns int[] {
    lock {
        store126 = values.clone();
        return store126.clone();
    }
}

isolated function apply126(isolated function (int) returns int f, int v) returns int => f(v);

function inferred126(int v) returns int => apply126(x => x + 1, v);

isolated function run126() returns int {
    Counter126 c = new;
    c.inc([1, 2]);
    add126(0);
    future<int> f = start apply126(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap126([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store127 = [];

isolated class Counter127 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add127(int v) {
    lock {
        store127.push(v);
    }
}

isolated function swap127(int[] values) returns int[] {
    lock {
        store127 = values.clone();
        return store127.clone();
    }
}

isolated function apply127(isolated function (int) returns int f, int v) returns int => f(v);

function inferred127(int v) returns int => apply127(x => x + 1, v);

isolated function run127() returns int {
    Counter127 c = new;
    c.inc([1, 2]);
    add127(0);
    future<int> f = start apply127(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap127([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store128 = [];

isolated class Counter128 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add128(int v) {
    lock {
        store128.push(v);
    }
}

isolated function swap128(int[] values) returns int[] {
    lock {
        store128 = values.clone();
        return store128.clone();
    }
}

isolated function apply128(isolated function (int) returns int f, int v) returns int => f(v);

function inferred128(int v) returns int => apply128(x => x + 1, v);

isolated function run128() returns int {
    Counter128 c = new;
    c.inc([1, 2]);
    add128(0);
    future<int> f = start apply128(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap128([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store129 = [];

isolated class Counter129 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add129(int v) {
    lock {
        store129.push(v);
    }
}

isolated function swap129(int[] values) returns int[] {
    lock {
        store129 = values.clone();
        return store129.clone();
    }
}

isolated function apply129(isolated function (int) returns int f, int v) returns int => f(v);

function inferred129(int v) returns int => apply129(x => x + 1, v);

isolated function run129() returns int {
    Counter129 c = new;
    c.inc([1, 2]);
    add129(0);
    future<int> f = start apply129(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap129([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store130 = [];

isolated class Counter130 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add130(int v) {
    lock {
        store130.push(v);
    }
}

isolated function swap130(int[] values) returns int[] {
    lock {
        store130 = values.clone();
        return store130.clone();
    }
}

isolated function apply130(isolated function (int) returns int f, int v) returns int => f(v);

function inferred130(int v) returns int => apply130(x => x + 1, v);

isolated function run130() returns int {
    Counter130 c = new;
    c.inc([1, 2]);
    add130(0);
    future<int> f = start apply130(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap130([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store131 = [];

isolated class Counter131 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add131(int v) {
    lock {
        store131.push(v);
    }
}

isolated function swap131(int[] values) returns int[] {
    lock {
        store131 = values.clone();
        return store131.clone();
    }
}

isolated function apply131(isolated function (int) returns int f, int v) returns int => f(v);

function inferred131(int v) returns int => apply131(x => x + 1, v);

isolated function run131() returns int {
    Counter131 c = new;
    c.inc([1, 2]);
    add131(0);
    future<int> f = start apply131(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap131([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store132 = [];

isolated class Counter132 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add132(int v) {
    lock {
        store132.push(v);
    }
}

isolated function swap132(int[] values) returns int[] {
    lock {
        store132 = values.clone();
        return store132.clone();
    }
}

isolated function apply132(isolated function (int) returns int f, int v) returns int => f(v);

function inferred132(int v) returns int => apply132(x => x + 1, v);

isolated function run132() returns int {
    Counter132 c = new;
    c.inc([1, 2]);
    add132(0);
    future<int> f = start apply132(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap132([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store133 = [];

isolated class Counter133 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add133(int v) {
    lock {
        store133.push(v);
    }
}

isolated function swap133(int[] values) returns int[] {
    lock {
        store133 = values.clone();
        return store133.clone();
    }
}

isolated function apply133(isolated function (int) returns int f, int v) returns int => f(v);

function inferred133(int v) returns int => apply133(x => x + 1, v);

isolated function run133() returns int {
    Counter133 c = new;
    c.inc([1, 2]);
    add133(0);
    future<int> f = start apply133(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap133([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store134 = [];

isolated class Counter134 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add134(int v) {
    lock {
        store134.push(v);
    }
}

isolated function swap134(int[] values) returns int[] {
    lock {
        store134 = values.clone();
        return store134.clone();
    }
}

isolated function apply134(isolated function (int) returns int f, int v) returns int => f(v);

function inferred134(int v) returns int => apply134(x => x + 1, v);

isolated function run134() returns int {
    Counter134 c = new;
    c.inc([1, 2]);
    add134(0);
    future<int> f = start apply134(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap134([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store135 = [];

isolated class Counter135 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add135(int v) {
    lock {
        store135.push(v);
    }
}

isolated function swap135(int[] values) returns int[] {
    lock {
        store135 = values.clone();
        return store135.clone();
    }
}

isolated function apply135(isolated function (int) returns int f, int v) returns int => f(v);

function inferred135(int v) returns int => apply135(x => x + 1, v);

isolated function run135() returns int {
    Counter135 c = new;
    c.inc([1, 2]);
    add135(0);
    future<int> f = start apply135(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap135([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store136 = [];

isolated class Counter136 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add136(int v) {
    lock {
        store136.push(v);
    }
}

isolated function swap136(int[] values) returns int[] {
    lock {
        store136 = values.clone();
        return store136.clone();
    }
}

isolated function apply136(isolated function (int) returns int f, int v) returns int => f(v);

function inferred136(int v) returns int => apply136(x => x + 1, v);

isolated function run136() returns int {
    Counter136 c = new;
    c.inc([1, 2]);
    add136(0);
    future<int> f = start apply136(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap136([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store137 = [];

isolated class Counter137 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add137(int v) {
    lock {
        store137.push(v);
    }
}

isolated function swap137(int[] values) returns int[] {
    lock {
        store137 = values.clone();
        return store137.clone();
    }
}

isolated function apply137(isolated function (int) returns int f, int v) returns int => f(v);

function inferred137(int v) returns int => apply137(x => x + 1, v);

isolated function run137() returns int {
    Counter137 c = new;
    c.inc([1, 2]);
    add137(0);
    future<int> f = start apply137(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap137([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store138 = [];

isolated class Counter138 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add138(int v) {
    lock {
        store138.push(v);
    }
}

isolated function swap138(int[] values) returns int[] {
    lock {
        store138 = values.clone();
        return store138.clone();
    }
}

isolated function apply138(isolated function (int) returns int f, int v) returns int => f(v);

function inferred138(int v) returns int => apply138(x => x + 1, v);

isolated function run138() returns int {
    Counter138 c = new;
    c.inc([1, 2]);
    add138(0);
    future<int> f = start apply138(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap138([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store139 = [];

isolated class Counter139 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add139(int v) {
    lock {
        store139.push(v);
    }
}

isolated function swap139(int[] values) returns int[] {
    lock {
        store139 = values.clone();
        return store139.clone();
    }
}

isolated function apply139(isolated function (int) returns int f, int v) returns int => f(v);

function inferred139(int v) returns int => apply139(x => x + 1, v);

isolated function run139() returns int {
    Counter139 c = new;
    c.inc([1, 2]);
    add139(0);
    future<int> f = start apply139(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap139([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store140 = [];

isolated class Counter140 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add140(int v) {
    lock {
        store140.push(v);
    }
}

isolated function swap140(int[] values) returns int[] {
    lock {
        store140 = values.clone();
        return store140.clone();
    }
}

isolated function apply140(isolated function (int) returns int f, int v) returns int => f(v);

function inferred140(int v) returns int => apply140(x => x + 1, v);

isolated function run140() returns int {
    Counter140 c = new;
    c.inc([1, 2]);
    add140(0);
    future<int> f = start apply140(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap140([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store141 = [];

isolated class Counter141 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add141(int v) {
    lock {
        store141.push(v);
    }
}

isolated function swap141(int[] values) returns int[] {
    lock {
        store141 = values.clone();
        return store141.clone();
    }
}

isolated function apply141(isolated function (int) returns int f, int v) returns int => f(v);

function inferred141(int v) returns int => apply141(x => x + 1, v);

isolated function run141() returns int {
    Counter141 c = new;
    c.inc([1, 2]);
    add141(0);
    future<int> f = start apply141(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap141([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store142 = [];

isolated class Counter142 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add142(int v) {
    lock {
        store142.push(v);
    }
}

isolated function swap142(int[] values) returns int[] {
    lock {
        store142 = values.clone();
        return store142.clone();
    }
}

isolated function apply142(isolated function (int) returns int f, int v) returns int => f(v);

function inferred142(int v) returns int => apply142(x => x + 1, v);

isolated function run142() returns int {
    Counter142 c = new;
    c.inc([1, 2]);
    add142(0);
    future<int> f = start apply142(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap142([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store143 = [];

isolated class Counter143 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add143(int v) {
    lock {
        store143.push(v);
    }
}

isolated function swap143(int[] values) returns int[] {
    lock {
        store143 = values.clone();
        return store143.clone();
    }
}

isolated function apply143(isolated function (int) returns int f, int v) returns int => f(v);

function inferred143(int v) returns int => apply143(x => x + 1, v);

isolated function run143() returns int {
    Counter143 c = new;
    c.inc([1, 2]);
    add143(0);
    future<int> f = start apply143(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap143([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store144 = [];

isolated class Counter144 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add144(int v) {
    lock {
        store144.push(v);
    }
}

isolated function swap144(int[] values) returns int[] {
    lock {
        store144 = values.clone();
        return store144.clone();
    }
}

isolated function apply144(isolated function (int) returns int f, int v) returns int => f(v);

function inferred144(int v) returns int => apply144(x => x + 1, v);

isolated function run144() returns int {
    Counter144 c = new;
    c.inc([1, 2]);
    add144(0);
    future<int> f = start apply144(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap144([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store145 = [];

isolated class Counter145 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add145(int v) {
    lock {
        store145.push(v);
    }
}

isolated function swap145(int[] values) returns int[] {
    lock {
        store145 = values.clone();
        return store145.clone();
    }
}

isolated function apply145(isolated function (int) returns int f, int v) returns int => f(v);

function inferred145(int v) returns int => apply145(x => x + 1, v);

isolated function run145() returns int {
    Counter145 c = new;
    c.inc([1, 2]);
    add145(0);
    future<int> f = start apply145(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap145([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store146 = [];

isolated class Counter146 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add146(int v) {
    lock {
        store146.push(v);
    }
}

isolated function swap146(int[] values) returns int[] {
    lock {
        store146 = values.clone();
        return store146.clone();
    }
}

isolated function apply146(isolated function (int) returns int f, int v) returns int => f(v);

function inferred146(int v) returns int => apply146(x => x + 1, v);

isolated function run146() returns int {
    Counter146 c = new;
    c.inc([1, 2]);
    add146(0);
    future<int> f = start apply146(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap146([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store147 = [];

isolated class Counter147 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add147(int v) {
    lock {
        store147.push(v);
    }
}

isolated function swap147(int[] values) returns int[] {
    lock {
        store147 = values.clone();
        return store147.clone();
    }
}

isolated function apply147(isolated function (int) returns int f, int v) returns int => f(v);

function inferred147(int v) returns int => apply147(x => x + 1, v);

isolated function run147() returns int {
    Counter147 c = new;
    c.inc([1, 2]);
    add147(0);
    future<int> f = start apply147(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap147([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store148 = [];

isolated class Counter148 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add148(int v) {
    lock {
        store148.push(v);
    }
}

isolated function swap148(int[] values) returns int[] {
    lock {
        store148 = values.clone();
        return store148.clone();
    }
}

isolated function apply148(isolated function (int) returns int f, int v) returns int => f(v);

function inferred148(int v) returns int => apply148(x => x + 1, v);

isolated function run148() returns int {
    Counter148 c = new;
    c.inc([1, 2]);
    add148(0);
    future<int> f = start apply148(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap148([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store149 = [];

isolated class Counter149 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add149(int v) {
    lock {
        store149.push(v);
    }
}

isolated function swap149(int[] values) returns int[] {
    lock {
        store149 = values.clone();
        return store149.clone();
    }
}

isolated function apply149(isolated function (int) returns int f, int v) returns int => f(v);

function inferred149(int v) returns int => apply149(x => x + 1, v);

isolated function run149() returns int {
    Counter149 c = new;
    c.inc([1, 2]);
    add149(0);
    future<int> f = start apply149(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap149([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store150 = [];

isolated class Counter150 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add150(int v) {
    lock {
        store150.push(v);
    }
}

isolated function swap150(int[] values) returns int[] {
    lock {
        store150 = values.clone();
        return store150.clone();
    }
}

isolated function apply150(isolated function (int) returns int f, int v) returns int => f(v);

function inferred150(int v) returns int => apply150(x => x + 1, v);

isolated function run150() returns int {
    Counter150 c = new;
    c.inc([1, 2]);
    add150(0);
    future<int> f = start apply150(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap150([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store151 = [];

isolated class Counter151 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add151(int v) {
    lock {
        store151.push(v);
    }
}

isolated function swap151(int[] values) returns int[] {
    lock {
        store151 = values.clone();
        return store151.clone();
    }
}

isolated function apply151(isolated function (int) returns int f, int v) returns int => f(v);

function inferred151(int v) returns int => apply151(x => x + 1, v);

isolated function run151() returns int {
    Counter151 c = new;
    c.inc([1, 2]);
    add151(0);
    future<int> f = start apply151(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap151([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store152 = [];

isolated class Counter152 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add152(int v) {
    lock {
        store152.push(v);
    }
}

isolated function swap152(int[] values) returns int[] {
    lock {
        store152 = values.clone();
        return store152.clone();
    }
}

isolated function apply152(isolated function (int) returns int f, int v) returns int => f(v);

function inferred152(int v) returns int => apply152(x => x + 1, v);

isolated function run152() returns int {
    Counter152 c = new;
    c.inc([1, 2]);
    add152(0);
    future<int> f = start apply152(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap152([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store153 = [];

isolated class Counter153 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add153(int v) {
    lock {
        store153.push(v);
    }
}

isolated function swap153(int[] values) returns int[] {
    lock {
        store153 = values.clone();
        return store153.clone();
    }
}

isolated function apply153(isolated function (int) returns int f, int v) returns int => f(v);

function inferred153(int v) returns int => apply153(x => x + 1, v);

isolated function run153() returns int {
    Counter153 c = new;
    c.inc([1, 2]);
    add153(0);
    future<int> f = start apply153(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap153([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store154 = [];

isolated class Counter154 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add154(int v) {
    lock {
        store154.push(v);
    }
}

isolated function swap154(int[] values) returns int[] {
    lock {
        store154 = values.clone();
        return store154.clone();
    }
}

isolated function apply154(isolated function (int) returns int f, int v) returns int => f(v);

function inferred154(int v) returns int => apply154(x => x + 1, v);

isolated function run154() returns int {
    Counter154 c = new;
    c.inc([1, 2]);
    add154(0);
    future<int> f = start apply154(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap154([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store155 = [];

isolated class Counter155 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add155(int v) {
    lock {
        store155.push(v);
    }
}

isolated function swap155(int[] values) returns int[] {
    lock {
        store155 = values.clone();
        return store155.clone();
    }
}

isolated function apply155(isolated function (int) returns int f, int v) returns int => f(v);

function inferred155(int v) returns int => apply155(x => x + 1, v);

isolated function run155() returns int {
    Counter155 c = new;
    c.inc([1, 2]);
    add155(0);
    future<int> f = start apply155(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap155([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store156 = [];

isolated class Counter156 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add156(int v) {
    lock {
        store156.push(v);
    }
}

isolated function swap156(int[] values) returns int[] {
    lock {
        store156 = values.clone();
        return store156.clone();
    }
}

isolated function apply156(isolated function (int) returns int f, int v) returns int => f(v);

function inferred156(int v) returns int => apply156(x => x + 1, v);

isolated function run156() returns int {
    Counter156 c = new;
    c.inc([1, 2]);
    add156(0);
    future<int> f = start apply156(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap156([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store157 = [];

isolated class Counter157 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add157(int v) {
    lock {
        store157.push(v);
    }
}

isolated function swap157(int[] values) returns int[] {
    lock {
        store157 = values.clone();
        return store157.clone();
    }
}

isolated function apply157(isolated function (int) returns int f, int v) returns int => f(v);

function inferred157(int v) returns int => apply157(x => x + 1, v);

isolated function run157() returns int {
    Counter157 c = new;
    c.inc([1, 2]);
    add157(0);
    future<int> f = start apply157(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap157([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store158 = [];

isolated class Counter158 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add158(int v) {
    lock {
        store158.push(v);
    }
}

isolated function swap158(int[] values) returns int[] {
    lock {
        store158 = values.clone();
        return store158.clone();
    }
}

isolated function apply158(isolated function (int) returns int f, int v) returns int => f(v);

function inferred158(int v) returns int => apply158(x => x + 1, v);

isolated function run158() returns int {
    Counter158 c = new;
    c.inc([1, 2]);
    add158(0);
    future<int> f = start apply158(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap158([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store159 = [];

isolated class Counter159 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add159(int v) {
    lock {
        store159.push(v);
    }
}

isolated function swap159(int[] values) returns int[] {
    lock {
        store159 = values.clone();
        return store159.clone();
    }
}

isolated function apply159(isolated function (int) returns int f, int v) returns int => f(v);

function inferred159(int v) returns int => apply159(x => x + 1, v);

isolated function run159() returns int {
    Counter159 c = new;
    c.inc([1, 2]);
    add159(0);
    future<int> f = start apply159(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap159([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store160 = [];

isolated class Counter160 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add160(int v) {
    lock {
        store160.push(v);
    }
}

isolated function swap160(int[] values) returns int[] {
    lock {
        store160 = values.clone();
        return store160.clone();
    }
}

isolated function apply160(isolated function (int) returns int f, int v) returns int => f(v);

function inferred160(int v) returns int => apply160(x => x + 1, v);

isolated function run160() returns int {
    Counter160 c = new;
    c.inc([1, 2]);
    add160(0);
    future<int> f = start apply160(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap160([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store161 = [];

isolated class Counter161 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add161(int v) {
    lock {
        store161.push(v);
    }
}

isolated function swap161(int[] values) returns int[] {
    lock {
        store161 = values.clone();
        return store161.clone();
    }
}

isolated function apply161(isolated function (int) returns int f, int v) returns int => f(v);

function inferred161(int v) returns int => apply161(x => x + 1, v);

isolated function run161() returns int {
    Counter161 c = new;
    c.inc([1, 2]);
    add161(0);
    future<int> f = start apply161(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap161([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store162 = [];

isolated class Counter162 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add162(int v) {
    lock {
        store162.push(v);
    }
}

isolated function swap162(int[] values) returns int[] {
    lock {
        store162 = values.clone();
        return store162.clone();
    }
}

isolated function apply162(isolated function (int) returns int f, int v) returns int => f(v);

function inferred162(int v) returns int => apply162(x => x + 1, v);

isolated function run162() returns int {
    Counter162 c = new;
    c.inc([1, 2]);
    add162(0);
    future<int> f = start apply162(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap162([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store163 = [];

isolated class Counter163 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add163(int v) {
    lock {
        store163.push(v);
    }
}

isolated function swap163(int[] values) returns int[] {
    lock {
        store163 = values.clone();
        return store163.clone();
    }
}

isolated function apply163(isolated function (int) returns int f, int v) returns int => f(v);

function inferred163(int v) returns int => apply163(x => x + 1, v);

isolated function run163() returns int {
    Counter163 c = new;
    c.inc([1, 2]);
    add163(0);
    future<int> f = start apply163(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap163([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store164 = [];

isolated class Counter164 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add164(int v) {
    lock {
        store164.push(v);
    }
}

isolated function swap164(int[] values) returns int[] {
    lock {
        store164 = values.clone();
        return store164.clone();
    }
}

isolated function apply164(isolated function (int) returns int f, int v) returns int => f(v);

function inferred164(int v) returns int => apply164(x => x + 1, v);

isolated function run164() returns int {
    Counter164 c = new;
    c.inc([1, 2]);
    add164(0);
    future<int> f = start apply164(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap164([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store165 = [];

isolated class Counter165 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add165(int v) {
    lock {
        store165.push(v);
    }
}

isolated function swap165(int[] values) returns int[] {
    lock {
        store165 = values.clone();
        return store165.clone();
    }
}

isolated function apply165(isolated function (int) returns int f, int v) returns int => f(v);

function inferred165(int v) returns int => apply165(x => x + 1, v);

isolated function run165() returns int {
    Counter165 c = new;
    c.inc([1, 2]);
    add165(0);
    future<int> f = start apply165(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap165([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store166 = [];

isolated class Counter166 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add166(int v) {
    lock {
        store166.push(v);
    }
}

isolated function swap166(int[] values) returns int[] {
    lock {
        store166 = values.clone();
        return store166.clone();
    }
}

isolated function apply166(isolated function (int) returns int f, int v) returns int => f(v);

function inferred166(int v) returns int => apply166(x => x + 1, v);

isolated function run166() returns int {
    Counter166 c = new;
    c.inc([1, 2]);
    add166(0);
    future<int> f = start apply166(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap166([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store167 = [];

isolated class Counter167 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add167(int v) {
    lock {
        store167.push(v);
    }
}

isolated function swap167(int[] values) returns int[] {
    lock {
        store167 = values.clone();
        return store167.clone();
    }
}

isolated function apply167(isolated function (int) returns int f, int v) returns int => f(v);

function inferred167(int v) returns int => apply167(x => x + 1, v);

isolated function run167() returns int {
    Counter167 c = new;
    c.inc([1, 2]);
    add167(0);
    future<int> f = start apply167(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap167([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store168 = [];

isolated class Counter168 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add168(int v) {
    lock {
        store168.push(v);
    }
}

isolated function swap168(int[] values) returns int[] {
    lock {
        store168 = values.clone();
        return store168.clone();
    }
}

isolated function apply168(isolated function (int) returns int f, int v) returns int => f(v);

function inferred168(int v) returns int => apply168(x => x + 1, v);

isolated function run168() returns int {
    Counter168 c = new;
    c.inc([1, 2]);
    add168(0);
    future<int> f = start apply168(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap168([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store169 = [];

isolated class Counter169 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add169(int v) {
    lock {
        store169.push(v);
    }
}

isolated function swap169(int[] values) returns int[] {
    lock {
        store169 = values.clone();
        return store169.clone();
    }
}

isolated function apply169(isolated function (int) returns int f, int v) returns int => f(v);

function inferred169(int v) returns int => apply169(x => x + 1, v);

isolated function run169() returns int {
    Counter169 c = new;
    c.inc([1, 2]);
    add169(0);
    future<int> f = start apply169(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap169([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store170 = [];

isolated class Counter170 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add170(int v) {
    lock {
        store170.push(v);
    }
}

isolated function swap170(int[] values) returns int[] {
    lock {
        store170 = values.clone();
        return store170.clone();
    }
}

isolated function apply170(isolated function (int) returns int f, int v) returns int => f(v);

function inferred170(int v) returns int => apply170(x => x + 1, v);

isolated function run170() returns int {
    Counter170 c = new;
    c.inc([1, 2]);
    add170(0);
    future<int> f = start apply170(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap170([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store171 = [];

isolated class Counter171 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add171(int v) {
    lock {
        store171.push(v);
    }
}

isolated function swap171(int[] values) returns int[] {
    lock {
        store171 = values.clone();
        return store171.clone();
    }
}

isolated function apply171(isolated function (int) returns int f, int v) returns int => f(v);

function inferred171(int v) returns int => apply171(x => x + 1, v);

isolated function run171() returns int {
    Counter171 c = new;
    c.inc([1, 2]);
    add171(0);
    future<int> f = start apply171(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap171([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store172 = [];

isolated class Counter172 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add172(int v) {
    lock {
        store172.push(v);
    }
}

isolated function swap172(int[] values) returns int[] {
    lock {
        store172 = values.clone();
        return store172.clone();
    }
}

isolated function apply172(isolated function (int) returns int f, int v) returns int => f(v);

function inferred172(int v) returns int => apply172(x => x + 1, v);

isolated function run172() returns int {
    Counter172 c = new;
    c.inc([1, 2]);
    add172(0);
    future<int> f = start apply172(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap172([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store173 = [];

isolated class Counter173 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add173(int v) {
    lock {
        store173.push(v);
    }
}

isolated function swap173(int[] values) returns int[] {
    lock {
        store173 = values.clone();
        return store173.clone();
    }
}

isolated function apply173(isolated function (int) returns int f, int v) returns int => f(v);

function inferred173(int v) returns int => apply173(x => x + 1, v);

isolated function run173() returns int {
    Counter173 c = new;
    c.inc([1, 2]);
    add173(0);
    future<int> f = start apply173(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap173([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store174 = [];

isolated class Counter174 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add174(int v) {
    lock {
        store174.push(v);
    }
}

isolated function swap174(int[] values) returns int[] {
    lock {
        store174 = values.clone();
        return store174.clone();
    }
}

isolated function apply174(isolated function (int) returns int f, int v) returns int => f(v);

function inferred174(int v) returns int => apply174(x => x + 1, v);

isolated function run174() returns int {
    Counter174 c = new;
    c.inc([1, 2]);
    add174(0);
    future<int> f = start apply174(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap174([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store175 = [];

isolated class Counter175 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add175(int v) {
    lock {
        store175.push(v);
    }
}

isolated function swap175(int[] values) returns int[] {
    lock {
        store175 = values.clone();
        return store175.clone();
    }
}

isolated function apply175(isolated function (int) returns int f, int v) returns int => f(v);

function inferred175(int v) returns int => apply175(x => x + 1, v);

isolated function run175() returns int {
    Counter175 c = new;
    c.inc([1, 2]);
    add175(0);
    future<int> f = start apply175(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap175([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store176 = [];

isolated class Counter176 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add176(int v) {
    lock {
        store176.push(v);
    }
}

isolated function swap176(int[] values) returns int[] {
    lock {
        store176 = values.clone();
        return store176.clone();
    }
}

isolated function apply176(isolated function (int) returns int f, int v) returns int => f(v);

function inferred176(int v) returns int => apply176(x => x + 1, v);

isolated function run176() returns int {
    Counter176 c = new;
    c.inc([1, 2]);
    add176(0);
    future<int> f = start apply176(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap176([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store177 = [];

isolated class Counter177 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add177(int v) {
    lock {
        store177.push(v);
    }
}

isolated function swap177(int[] values) returns int[] {
    lock {
        store177 = values.clone();
        return store177.clone();
    }
}

isolated function apply177(isolated function (int) returns int f, int v) returns int => f(v);

function inferred177(int v) returns int => apply177(x => x + 1, v);

isolated function run177() returns int {
    Counter177 c = new;
    c.inc([1, 2]);
    add177(0);
    future<int> f = start apply177(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap177([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store178 = [];

isolated class Counter178 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add178(int v) {
    lock {
        store178.push(v);
    }
}

isolated function swap178(int[] values) returns int[] {
    lock {
        store178 = values.clone();
        return store178.clone();
    }
}

isolated function apply178(isolated function (int) returns int f, int v) returns int => f(v);

function inferred178(int v) returns int => apply178(x => x + 1, v);

isolated function run178() returns int {
    Counter178 c = new;
    c.inc([1, 2]);
    add178(0);
    future<int> f = start apply178(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap178([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store179 = [];

isolated class Counter179 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add179(int v) {
    lock {
        store179.push(v);
    }
}

isolated function swap179(int[] values) returns int[] {
    lock {
        store179 = values.clone();
        return store179.clone();
    }
}

isolated function apply179(isolated function (int) returns int f, int v) returns int => f(v);

function inferred179(int v) returns int => apply179(x => x + 1, v);

isolated function run179() returns int {
    Counter179 c = new;
    c.inc([1, 2]);
    add179(0);
    future<int> f = start apply179(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap179([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store180 = [];

isolated class Counter180 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add180(int v) {
    lock {
        store180.push(v);
    }
}

isolated function swap180(int[] values) returns int[] {
    lock {
        store180 = values.clone();
        return store180.clone();
    }
}

isolated function apply180(isolated function (int) returns int f, int v) returns int => f(v);

function inferred180(int v) returns int => apply180(x => x + 1, v);

isolated function run180() returns int {
    Counter180 c = new;
    c.inc([1, 2]);
    add180(0);
    future<int> f = start apply180(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap180([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store181 = [];

isolated class Counter181 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add181(int v) {
    lock {
        store181.push(v);
    }
}

isolated function swap181(int[] values) returns int[] {
    lock {
        store181 = values.clone();
        return store181.clone();
    }
}

isolated function apply181(isolated function (int) returns int f, int v) returns int => f(v);

function inferred181(int v) returns int => apply181(x => x + 1, v);

isolated function run181() returns int {
    Counter181 c = new;
    c.inc([1, 2]);
    add181(0);
    future<int> f = start apply181(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap181([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store182 = [];

isolated class Counter182 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add182(int v) {
    lock {
        store182.push(v);
    }
}

isolated function swap182(int[] values) returns int[] {
    lock {
        store182 = values.clone();
        return store182.clone();
    }
}

isolated function apply182(isolated function (int) returns int f, int v) returns int => f(v);

function inferred182(int v) returns int => apply182(x => x + 1, v);

isolated function run182() returns int {
    Counter182 c = new;
    c.inc([1, 2]);
    add182(0);
    future<int> f = start apply182(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap182([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store183 = [];

isolated class Counter183 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add183(int v) {
    lock {
        store183.push(v);
    }
}

isolated function swap183(int[] values) returns int[] {
    lock {
        store183 = values.clone();
        return store183.clone();
    }
}

isolated function apply183(isolated function (int) returns int f, int v) returns int => f(v);

function inferred183(int v) returns int => apply183(x => x + 1, v);

isolated function run183() returns int {
    Counter183 c = new;
    c.inc([1, 2]);
    add183(0);
    future<int> f = start apply183(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap183([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store184 = [];

isolated class Counter184 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add184(int v) {
    lock {
        store184.push(v);
    }
}

isolated function swap184(int[] values) returns int[] {
    lock {
        store184 = values.clone();
        return store184.clone();
    }
}

isolated function apply184(isolated function (int) returns int f, int v) returns int => f(v);

function inferred184(int v) returns int => apply184(x => x + 1, v);

isolated function run184() returns int {
    Counter184 c = new;
    c.inc([1, 2]);
    add184(0);
    future<int> f = start apply184(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap184([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store185 = [];

isolated class Counter185 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add185(int v) {
    lock {
        store185.push(v);
    }
}

isolated function swap185(int[] values) returns int[] {
    lock {
        store185 = values.clone();
        return store185.clone();
    }
}

isolated function apply185(isolated function (int) returns int f, int v) returns int => f(v);

function inferred185(int v) returns int => apply185(x => x + 1, v);

isolated function run185() returns int {
    Counter185 c = new;
    c.inc([1, 2]);
    add185(0);
    future<int> f = start apply185(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap185([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store186 = [];

isolated class Counter186 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add186(int v) {
    lock {
        store186.push(v);
    }
}

isolated function swap186(int[] values) returns int[] {
    lock {
        store186 = values.clone();
        return store186.clone();
    }
}

isolated function apply186(isolated function (int) returns int f, int v) returns int => f(v);

function inferred186(int v) returns int => apply186(x => x + 1, v);

isolated function run186() returns int {
    Counter186 c = new;
    c.inc([1, 2]);
    add186(0);
    future<int> f = start apply186(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap186([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store187 = [];

isolated class Counter187 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add187(int v) {
    lock {
        store187.push(v);
    }
}

isolated function swap187(int[] values) returns int[] {
    lock {
        store187 = values.clone();
        return store187.clone();
    }
}

isolated function apply187(isolated function (int) returns int f, int v) returns int => f(v);

function inferred187(int v) returns int => apply187(x => x + 1, v);

isolated function run187() returns int {
    Counter187 c = new;
    c.inc([1, 2]);
    add187(0);
    future<int> f = start apply187(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap187([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store188 = [];

isolated class Counter188 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add188(int v) {
    lock {
        store188.push(v);
    }
}

isolated function swap188(int[] values) returns int[] {
    lock {
        store188 = values.clone();
        return store188.clone();
    }
}

isolated function apply188(isolated function (int) returns int f, int v) returns int => f(v);

function inferred188(int v) returns int => apply188(x => x + 1, v);

isolated function run188() returns int {
    Counter188 c = new;
    c.inc([1, 2]);
    add188(0);
    future<int> f = start apply188(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap188([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store189 = [];

isolated class Counter189 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add189(int v) {
    lock {
        store189.push(v);
    }
}

isolated function swap189(int[] values) returns int[] {
    lock {
        store189 = values.clone();
        return store189.clone();
    }
}

isolated function apply189(isolated function (int) returns int f, int v) returns int => f(v);

function inferred189(int v) returns int => apply189(x => x + 1, v);

isolated function run189() returns int {
    Counter189 c = new;
    c.inc([1, 2]);
    add189(0);
    future<int> f = start apply189(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap189([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store190 = [];

isolated class Counter190 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add190(int v) {
    lock {
        store190.push(v);
    }
}

isolated function swap190(int[] values) returns int[] {
    lock {
        store190 = values.clone();
        return store190.clone();
    }
}

isolated function apply190(isolated function (int) returns int f, int v) returns int => f(v);

function inferred190(int v) returns int => apply190(x => x + 1, v);

isolated function run190() returns int {
    Counter190 c = new;
    c.inc([1, 2]);
    add190(0);
    future<int> f = start apply190(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap190([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store191 = [];

isolated class Counter191 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add191(int v) {
    lock {
        store191.push(v);
    }
}

isolated function swap191(int[] values) returns int[] {
    lock {
        store191 = values.clone();
        return store191.clone();
    }
}

isolated function apply191(isolated function (int) returns int f, int v) returns int => f(v);

function inferred191(int v) returns int => apply191(x => x + 1, v);

isolated function run191() returns int {
    Counter191 c = new;
    c.inc([1, 2]);
    add191(0);
    future<int> f = start apply191(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap191([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store192 = [];

isolated class Counter192 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add192(int v) {
    lock {
        store192.push(v);
    }
}

isolated function swap192(int[] values) returns int[] {
    lock {
        store192 = values.clone();
        return store192.clone();
    }
}

isolated function apply192(isolated function (int) returns int f, int v) returns int => f(v);

function inferred192(int v) returns int => apply192(x => x + 1, v);

isolated function run192() returns int {
    Counter192 c = new;
    c.inc([1, 2]);
    add192(0);
    future<int> f = start apply192(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap192([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store193 = [];

isolated class Counter193 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add193(int v) {
    lock {
        store193.push(v);
    }
}

isolated function swap193(int[] values) returns int[] {
    lock {
        store193 = values.clone();
        return store193.clone();
    }
}

isolated function apply193(isolated function (int) returns int f, int v) returns int => f(v);

function inferred193(int v) returns int => apply193(x => x + 1, v);

isolated function run193() returns int {
    Counter193 c = new;
    c.inc([1, 2]);
    add193(0);
    future<int> f = start apply193(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap193([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store194 = [];

isolated class Counter194 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add194(int v) {
    lock {
        store194.push(v);
    }
}

isolated function swap194(int[] values) returns int[] {
    lock {
        store194 = values.clone();
        return store194.clone();
    }
}

isolated function apply194(isolated function (int) returns int f, int v) returns int => f(v);

function inferred194(int v) returns int => apply194(x => x + 1, v);

isolated function run194() returns int {
    Counter194 c = new;
    c.inc([1, 2]);
    add194(0);
    future<int> f = start apply194(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap194([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store195 = [];

isolated class Counter195 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add195(int v) {
    lock {
        store195.push(v);
    }
}

isolated function swap195(int[] values) returns int[] {
    lock {
        store195 = values.clone();
        return store195.clone();
    }
}

isolated function apply195(isolated function (int) returns int f, int v) returns int => f(v);

function inferred195(int v) returns int => apply195(x => x + 1, v);

isolated function run195() returns int {
    Counter195 c = new;
    c.inc([1, 2]);
    add195(0);
    future<int> f = start apply195(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap195([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store196 = [];

isolated class Counter196 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add196(int v) {
    lock {
        store196.push(v);
    }
}

isolated function swap196(int[] values) returns int[] {
    lock {
        store196 = values.clone();
        return store196.clone();
    }
}

isolated function apply196(isolated function (int) returns int f, int v) returns int => f(v);

function inferred196(int v) returns int => apply196(x => x + 1, v);

isolated function run196() returns int {
    Counter196 c = new;
    c.inc([1, 2]);
    add196(0);
    future<int> f = start apply196(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap196([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store197 = [];

isolated class Counter197 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add197(int v) {
    lock {
        store197.push(v);
    }
}

isolated function swap197(int[] values) returns int[] {
    lock {
        store197 = values.clone();
        return store197.clone();
    }
}

isolated function apply197(isolated function (int) returns int f, int v) returns int => f(v);

function inferred197(int v) returns int => apply197(x => x + 1, v);

isolated function run197() returns int {
    Counter197 c = new;
    c.inc([1, 2]);
    add197(0);
    future<int> f = start apply197(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap197([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store198 = [];

isolated class Counter198 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add198(int v) {
    lock {
        store198.push(v);
    }
}

isolated function swap198(int[] values) returns int[] {
    lock {
        store198 = values.clone();
        return store198.clone();
    }
}

isolated function apply198(isolated function (int) returns int f, int v) returns int => f(v);

function inferred198(int v) returns int => apply198(x => x + 1, v);

isolated function run198() returns int {
    Counter198 c = new;
    c.inc([1, 2]);
    add198(0);
    future<int> f = start apply198(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap198([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store199 = [];

isolated class Counter199 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add199(int v) {
    lock {
        store199.push(v);
    }
}

isolated function swap199(int[] values) returns int[] {
    lock {
        store199 = values.clone();
        return store199.clone();
    }
}

isolated function apply199(isolated function (int) returns int f, int v) returns int => f(v);

function inferred199(int v) returns int => apply199(x => x + 1, v);

isolated function run199() returns int {
    Counter199 c = new;
    c.inc([1, 2]);
    add199(0);
    future<int> f = start apply199(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap199([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store200 = [];

isolated class Counter200 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add200(int v) {
    lock {
        store200.push(v);
    }
}

isolated function swap200(int[] values) returns int[] {
    lock {
        store200 = values.clone();
        return store200.clone();
    }
}

isolated function apply200(isolated function (int) returns int f, int v) returns int => f(v);

function inferred200(int v) returns int => apply200(x => x + 1, v);

isolated function run200() returns int {
    Counter200 c = new;
    c.inc([1, 2]);
    add200(0);
    future<int> f = start apply200(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap200([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store201 = [];

isolated class Counter201 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add201(int v) {
    lock {
        store201.push(v);
    }
}

isolated function swap201(int[] values) returns int[] {
    lock {
        store201 = values.clone();
        return store201.clone();
    }
}

isolated function apply201(isolated function (int) returns int f, int v) returns int => f(v);

function inferred201(int v) returns int => apply201(x => x + 1, v);

isolated function run201() returns int {
    Counter201 c = new;
    c.inc([1, 2]);
    add201(0);
    future<int> f = start apply201(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap201([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store202 = [];

isolated class Counter202 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add202(int v) {
    lock {
        store202.push(v);
    }
}

isolated function swap202(int[] values) returns int[] {
    lock {
        store202 = values.clone();
        return store202.clone();
    }
}

isolated function apply202(isolated function (int) returns int f, int v) returns int => f(v);

function inferred202(int v) returns int => apply202(x => x + 1, v);

isolated function run202() returns int {
    Counter202 c = new;
    c.inc([1, 2]);
    add202(0);
    future<int> f = start apply202(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap202([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store203 = [];

isolated class Counter203 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add203(int v) {
    lock {
        store203.push(v);
    }
}

isolated function swap203(int[] values) returns int[] {
    lock {
        store203 = values.clone();
        return store203.clone();
    }
}

isolated function apply203(isolated function (int) returns int f, int v) returns int => f(v);

function inferred203(int v) returns int => apply203(x => x + 1, v);

isolated function run203() returns int {
    Counter203 c = new;
    c.inc([1, 2]);
    add203(0);
    future<int> f = start apply203(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap203([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store204 = [];

isolated class Counter204 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add204(int v) {
    lock {
        store204.push(v);
    }
}

isolated function swap204(int[] values) returns int[] {
    lock {
        store204 = values.clone();
        return store204.clone();
    }
}

isolated function apply204(isolated function (int) returns int f, int v) returns int => f(v);

function inferred204(int v) returns int => apply204(x => x + 1, v);

isolated function run204() returns int {
    Counter204 c = new;
    c.inc([1, 2]);
    add204(0);
    future<int> f = start apply204(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap204([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store205 = [];

isolated class Counter205 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add205(int v) {
    lock {
        store205.push(v);
    }
}

isolated function swap205(int[] values) returns int[] {
    lock {
        store205 = values.clone();
        return store205.clone();
    }
}

isolated function apply205(isolated function (int) returns int f, int v) returns int => f(v);

function inferred205(int v) returns int => apply205(x => x + 1, v);

isolated function run205() returns int {
    Counter205 c = new;
    c.inc([1, 2]);
    add205(0);
    future<int> f = start apply205(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap205([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store206 = [];

isolated class Counter206 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add206(int v) {
    lock {
        store206.push(v);
    }
}

isolated function swap206(int[] values) returns int[] {
    lock {
        store206 = values.clone();
        return store206.clone();
    }
}

isolated function apply206(isolated function (int) returns int f, int v) returns int => f(v);

function inferred206(int v) returns int => apply206(x => x + 1, v);

isolated function run206() returns int {
    Counter206 c = new;
    c.inc([1, 2]);
    add206(0);
    future<int> f = start apply206(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap206([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store207 = [];

isolated class Counter207 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add207(int v) {
    lock {
        store207.push(v);
    }
}

isolated function swap207(int[] values) returns int[] {
    lock {
        store207 = values.clone();
        return store207.clone();
    }
}

isolated function apply207(isolated function (int) returns int f, int v) returns int => f(v);

function inferred207(int v) returns int => apply207(x => x + 1, v);

isolated function run207() returns int {
    Counter207 c = new;
    c.inc([1, 2]);
    add207(0);
    future<int> f = start apply207(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap207([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store208 = [];

isolated class Counter208 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add208(int v) {
    lock {
        store208.push(v);
    }
}

isolated function swap208(int[] values) returns int[] {
    lock {
        store208 = values.clone();
        return store208.clone();
    }
}

isolated function apply208(isolated function (int) returns int f, int v) returns int => f(v);

function inferred208(int v) returns int => apply208(x => x + 1, v);

isolated function run208() returns int {
    Counter208 c = new;
    c.inc([1, 2]);
    add208(0);
    future<int> f = start apply208(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap208([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store209 = [];

isolated class Counter209 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add209(int v) {
    lock {
        store209.push(v);
    }
}

isolated function swap209(int[] values) returns int[] {
    lock {
        store209 = values.clone();
        return store209.clone();
    }
}

isolated function apply209(isolated function (int) returns int f, int v) returns int => f(v);

function inferred209(int v) returns int => apply209(x => x + 1, v);

isolated function run209() returns int {
    Counter209 c = new;
    c.inc([1, 2]);
    add209(0);
    future<int> f = start apply209(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap209([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store210 = [];

isolated class Counter210 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add210(int v) {
    lock {
        store210.push(v);
    }
}

isolated function swap210(int[] values) returns int[] {
    lock {
        store210 = values.clone();
        return store210.clone();
    }
}

isolated function apply210(isolated function (int) returns int f, int v) returns int => f(v);

function inferred210(int v) returns int => apply210(x => x + 1, v);

isolated function run210() returns int {
    Counter210 c = new;
    c.inc([1, 2]);
    add210(0);
    future<int> f = start apply210(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap210([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store211 = [];

isolated class Counter211 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add211(int v) {
    lock {
        store211.push(v);
    }
}

isolated function swap211(int[] values) returns int[] {
    lock {
        store211 = values.clone();
        return store211.clone();
    }
}

isolated function apply211(isolated function (int) returns int f, int v) returns int => f(v);

function inferred211(int v) returns int => apply211(x => x + 1, v);

isolated function run211() returns int {
    Counter211 c = new;
    c.inc([1, 2]);
    add211(0);
    future<int> f = start apply211(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap211([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store212 = [];

isolated class Counter212 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add212(int v) {
    lock {
        store212.push(v);
    }
}

isolated function swap212(int[] values) returns int[] {
    lock {
        store212 = values.clone();
        return store212.clone();
    }
}

isolated function apply212(isolated function (int) returns int f, int v) returns int => f(v);

function inferred212(int v) returns int => apply212(x => x + 1, v);

isolated function run212() returns int {
    Counter212 c = new;
    c.inc([1, 2]);
    add212(0);
    future<int> f = start apply212(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap212([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store213 = [];

isolated class Counter213 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add213(int v) {
    lock {
        store213.push(v);
    }
}

isolated function swap213(int[] values) returns int[] {
    lock {
        store213 = values.clone();
        return store213.clone();
    }
}

isolated function apply213(isolated function (int) returns int f, int v) returns int => f(v);

function inferred213(int v) returns int => apply213(x => x + 1, v);

isolated function run213() returns int {
    Counter213 c = new;
    c.inc([1, 2]);
    add213(0);
    future<int> f = start apply213(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap213([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store214 = [];

isolated class Counter214 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add214(int v) {
    lock {
        store214.push(v);
    }
}

isolated function swap214(int[] values) returns int[] {
    lock {
        store214 = values.clone();
        return store214.clone();
    }
}

isolated function apply214(isolated function (int) returns int f, int v) returns int => f(v);

function inferred214(int v) returns int => apply214(x => x + 1, v);

isolated function run214() returns int {
    Counter214 c = new;
    c.inc([1, 2]);
    add214(0);
    future<int> f = start apply214(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap214([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store215 = [];

isolated class Counter215 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add215(int v) {
    lock {
        store215.push(v);
    }
}

isolated function swap215(int[] values) returns int[] {
    lock {
        store215 = values.clone();
        return store215.clone();
    }
}

isolated function apply215(isolated function (int) returns int f, int v) returns int => f(v);

function inferred215(int v) returns int => apply215(x => x + 1, v);

isolated function run215() returns int {
    Counter215 c = new;
    c.inc([1, 2]);
    add215(0);
    future<int> f = start apply215(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap215([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store216 = [];

isolated class Counter216 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add216(int v) {
    lock {
        store216.push(v);
    }
}

isolated function swap216(int[] values) returns int[] {
    lock {
        store216 = values.clone();
        return store216.clone();
    }
}

isolated function apply216(isolated function (int) returns int f, int v) returns int => f(v);

function inferred216(int v) returns int => apply216(x => x + 1, v);

isolated function run216() returns int {
    Counter216 c = new;
    c.inc([1, 2]);
    add216(0);
    future<int> f = start apply216(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap216([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store217 = [];

isolated class Counter217 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add217(int v) {
    lock {
        store217.push(v);
    }
}

isolated function swap217(int[] values) returns int[] {
    lock {
        store217 = values.clone();
        return store217.clone();
    }
}

isolated function apply217(isolated function (int) returns int f, int v) returns int => f(v);

function inferred217(int v) returns int => apply217(x => x + 1, v);

isolated function run217() returns int {
    Counter217 c = new;
    c.inc([1, 2]);
    add217(0);
    future<int> f = start apply217(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap217([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store218 = [];

isolated class Counter218 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add218(int v) {
    lock {
        store218.push(v);
    }
}

isolated function swap218(int[] values) returns int[] {
    lock {
        store218 = values.clone();
        return store218.clone();
    }
}

isolated function apply218(isolated function (int) returns int f, int v) returns int => f(v);

function inferred218(int v) returns int => apply218(x => x + 1, v);

isolated function run218() returns int {
    Counter218 c = new;
    c.inc([1, 2]);
    add218(0);
    future<int> f = start apply218(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap218([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store219 = [];

isolated class Counter219 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add219(int v) {
    lock {
        store219.push(v);
    }
}

isolated function swap219(int[] values) returns int[] {
    lock {
        store219 = values.clone();
        return store219.clone();
    }
}

isolated function apply219(isolated function (int) returns int f, int v) returns int => f(v);

function inferred219(int v) returns int => apply219(x => x + 1, v);

isolated function run219() returns int {
    Counter219 c = new;
    c.inc([1, 2]);
    add219(0);
    future<int> f = start apply219(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap219([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store220 = [];

isolated class Counter220 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add220(int v) {
    lock {
        store220.push(v);
    }
}

isolated function swap220(int[] values) returns int[] {
    lock {
        store220 = values.clone();
        return store220.clone();
    }
}

isolated function apply220(isolated function (int) returns int f, int v) returns int => f(v);

function inferred220(int v) returns int => apply220(x => x + 1, v);

isolated function run220() returns int {
    Counter220 c = new;
    c.inc([1, 2]);
    add220(0);
    future<int> f = start apply220(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap220([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store221 = [];

isolated class Counter221 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add221(int v) {
    lock {
        store221.push(v);
    }
}

isolated function swap221(int[] values) returns int[] {
    lock {
        store221 = values.clone();
        return store221.clone();
    }
}

isolated function apply221(isolated function (int) returns int f, int v) returns int => f(v);

function inferred221(int v) returns int => apply221(x => x + 1, v);

isolated function run221() returns int {
    Counter221 c = new;
    c.inc([1, 2]);
    add221(0);
    future<int> f = start apply221(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap221([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store222 = [];

isolated class Counter222 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add222(int v) {
    lock {
        store222.push(v);
    }
}

isolated function swap222(int[] values) returns int[] {
    lock {
        store222 = values.clone();
        return store222.clone();
    }
}

isolated function apply222(isolated function (int) returns int f, int v) returns int => f(v);

function inferred222(int v) returns int => apply222(x => x + 1, v);

isolated function run222() returns int {
    Counter222 c = new;
    c.inc([1, 2]);
    add222(0);
    future<int> f = start apply222(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap222([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store223 = [];

isolated class Counter223 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add223(int v) {
    lock {
        store223.push(v);
    }
}

isolated function swap223(int[] values) returns int[] {
    lock {
        store223 = values.clone();
        return store223.clone();
    }
}

isolated function apply223(isolated function (int) returns int f, int v) returns int => f(v);

function inferred223(int v) returns int => apply223(x => x + 1, v);

isolated function run223() returns int {
    Counter223 c = new;
    c.inc([1, 2]);
    add223(0);
    future<int> f = start apply223(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap223([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store224 = [];

isolated class Counter224 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add224(int v) {
    lock {
        store224.push(v);
    }
}

isolated function swap224(int[] values) returns int[] {
    lock {
        store224 = values.clone();
        return store224.clone();
    }
}

isolated function apply224(isolated function (int) returns int f, int v) returns int => f(v);

function inferred224(int v) returns int => apply224(x => x + 1, v);

isolated function run224() returns int {
    Counter224 c = new;
    c.inc([1, 2]);
    add224(0);
    future<int> f = start apply224(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap224([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store225 = [];

isolated class Counter225 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add225(int v) {
    lock {
        store225.push(v);
    }
}

isolated function swap225(int[] values) returns int[] {
    lock {
        store225 = values.clone();
        return store225.clone();
    }
}

isolated function apply225(isolated function (int) returns int f, int v) returns int => f(v);

function inferred225(int v) returns int => apply225(x => x + 1, v);

isolated function run225() returns int {
    Counter225 c = new;
    c.inc([1, 2]);
    add225(0);
    future<int> f = start apply225(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap225([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store226 = [];

isolated class Counter226 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add226(int v) {
    lock {
        store226.push(v);
    }
}

isolated function swap226(int[] values) returns int[] {
    lock {
        store226 = values.clone();
        return store226.clone();
    }
}

isolated function apply226(isolated function (int) returns int f, int v) returns int => f(v);

function inferred226(int v) returns int => apply226(x => x + 1, v);

isolated function run226() returns int {
    Counter226 c = new;
    c.inc([1, 2]);
    add226(0);
    future<int> f = start apply226(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap226([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store227 = [];

isolated class Counter227 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add227(int v) {
    lock {
        store227.push(v);
    }
}

isolated function swap227(int[] values) returns int[] {
    lock {
        store227 = values.clone();
        return store227.clone();
    }
}

isolated function apply227(isolated function (int) returns int f, int v) returns int => f(v);

function inferred227(int v) returns int => apply227(x => x + 1, v);

isolated function run227() returns int {
    Counter227 c = new;
    c.inc([1, 2]);
    add227(0);
    future<int> f = start apply227(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap227([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store228 = [];

isolated class Counter228 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add228(int v) {
    lock {
        store228.push(v);
    }
}

isolated function swap228(int[] values) returns int[] {
    lock {
        store228 = values.clone();
        return store228.clone();
    }
}

isolated function apply228(isolated function (int) returns int f, int v) returns int => f(v);

function inferred228(int v) returns int => apply228(x => x + 1, v);

isolated function run228() returns int {
    Counter228 c = new;
    c.inc([1, 2]);
    add228(0);
    future<int> f = start apply228(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap228([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store229 = [];

isolated class Counter229 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add229(int v) {
    lock {
        store229.push(v);
    }
}

isolated function swap229(int[] values) returns int[] {
    lock {
        store229 = values.clone();
        return store229.clone();
    }
}

isolated function apply229(isolated function (int) returns int f, int v) returns int => f(v);

function inferred229(int v) returns int => apply229(x => x + 1, v);

isolated function run229() returns int {
    Counter229 c = new;
    c.inc([1, 2]);
    add229(0);
    future<int> f = start apply229(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap229([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store230 = [];

isolated class Counter230 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add230(int v) {
    lock {
        store230.push(v);
    }
}

isolated function swap230(int[] values) returns int[] {
    lock {
        store230 = values.clone();
        return store230.clone();
    }
}

isolated function apply230(isolated function (int) returns int f, int v) returns int => f(v);

function inferred230(int v) returns int => apply230(x => x + 1, v);

isolated function run230() returns int {
    Counter230 c = new;
    c.inc([1, 2]);
    add230(0);
    future<int> f = start apply230(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap230([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store231 = [];

isolated class Counter231 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add231(int v) {
    lock {
        store231.push(v);
    }
}

isolated function swap231(int[] values) returns int[] {
    lock {
        store231 = values.clone();
        return store231.clone();
    }
}

isolated function apply231(isolated function (int) returns int f, int v) returns int => f(v);

function inferred231(int v) returns int => apply231(x => x + 1, v);

isolated function run231() returns int {
    Counter231 c = new;
    c.inc([1, 2]);
    add231(0);
    future<int> f = start apply231(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap231([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store232 = [];

isolated class Counter232 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add232(int v) {
    lock {
        store232.push(v);
    }
}

isolated function swap232(int[] values) returns int[] {
    lock {
        store232 = values.clone();
        return store232.clone();
    }
}

isolated function apply232(isolated function (int) returns int f, int v) returns int => f(v);

function inferred232(int v) returns int => apply232(x => x + 1, v);

isolated function run232() returns int {
    Counter232 c = new;
    c.inc([1, 2]);
    add232(0);
    future<int> f = start apply232(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap232([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store233 = [];

isolated class Counter233 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add233(int v) {
    lock {
        store233.push(v);
    }
}

isolated function swap233(int[] values) returns int[] {
    lock {
        store233 = values.clone();
        return store233.clone();
    }
}

isolated function apply233(isolated function (int) returns int f, int v) returns int => f(v);

function inferred233(int v) returns int => apply233(x => x + 1, v);

isolated function run233() returns int {
    Counter233 c = new;
    c.inc([1, 2]);
    add233(0);
    future<int> f = start apply233(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap233([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store234 = [];

isolated class Counter234 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add234(int v) {
    lock {
        store234.push(v);
    }
}

isolated function swap234(int[] values) returns int[] {
    lock {
        store234 = values.clone();
        return store234.clone();
    }
}

isolated function apply234(isolated function (int) returns int f, int v) returns int => f(v);

function inferred234(int v) returns int => apply234(x => x + 1, v);

isolated function run234() returns int {
    Counter234 c = new;
    c.inc([1, 2]);
    add234(0);
    future<int> f = start apply234(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap234([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store235 = [];

isolated class Counter235 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add235(int v) {
    lock {
        store235.push(v);
    }
}

isolated function swap235(int[] values) returns int[] {
    lock {
        store235 = values.clone();
        return store235.clone();
    }
}

isolated function apply235(isolated function (int) returns int f, int v) returns int => f(v);

function inferred235(int v) returns int => apply235(x => x + 1, v);

isolated function run235() returns int {
    Counter235 c = new;
    c.inc([1, 2]);
    add235(0);
    future<int> f = start apply235(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap235([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store236 = [];

isolated class Counter236 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add236(int v) {
    lock {
        store236.push(v);
    }
}

isolated function swap236(int[] values) returns int[] {
    lock {
        store236 = values.clone();
        return store236.clone();
    }
}

isolated function apply236(isolated function (int) returns int f, int v) returns int => f(v);

function inferred236(int v) returns int => apply236(x => x + 1, v);

isolated function run236() returns int {
    Counter236 c = new;
    c.inc([1, 2]);
    add236(0);
    future<int> f = start apply236(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap236([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store237 = [];

isolated class Counter237 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add237(int v) {
    lock {
        store237.push(v);
    }
}

isolated function swap237(int[] values) returns int[] {
    lock {
        store237 = values.clone();
        return store237.clone();
    }
}

isolated function apply237(isolated function (int) returns int f, int v) returns int => f(v);

function inferred237(int v) returns int => apply237(x => x + 1, v);

isolated function run237() returns int {
    Counter237 c = new;
    c.inc([1, 2]);
    add237(0);
    future<int> f = start apply237(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap237([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store238 = [];

isolated class Counter238 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add238(int v) {
    lock {
        store238.push(v);
    }
}

isolated function swap238(int[] values) returns int[] {
    lock {
        store238 = values.clone();
        return store238.clone();
    }
}

isolated function apply238(isolated function (int) returns int f, int v) returns int => f(v);

function inferred238(int v) returns int => apply238(x => x + 1, v);

isolated function run238() returns int {
    Counter238 c = new;
    c.inc([1, 2]);
    add238(0);
    future<int> f = start apply238(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap238([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store239 = [];

isolated class Counter239 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add239(int v) {
    lock {
        store239.push(v);
    }
}

isolated function swap239(int[] values) returns int[] {
    lock {
        store239 = values.clone();
        return store239.clone();
    }
}

isolated function apply239(isolated function (int) returns int f, int v) returns int => f(v);

function inferred239(int v) returns int => apply239(x => x + 1, v);

isolated function run239() returns int {
    Counter239 c = new;
    c.inc([1, 2]);
    add239(0);
    future<int> f = start apply239(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap239([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store240 = [];

isolated class Counter240 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add240(int v) {
    lock {
        store240.push(v);
    }
}

isolated function swap240(int[] values) returns int[] {
    lock {
        store240 = values.clone();
        return store240.clone();
    }
}

isolated function apply240(isolated function (int) returns int f, int v) returns int => f(v);

function inferred240(int v) returns int => apply240(x => x + 1, v);

isolated function run240() returns int {
    Counter240 c = new;
    c.inc([1, 2]);
    add240(0);
    future<int> f = start apply240(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap240([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store241 = [];

isolated class Counter241 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add241(int v) {
    lock {
        store241.push(v);
    }
}

isolated function swap241(int[] values) returns int[] {
    lock {
        store241 = values.clone();
        return store241.clone();
    }
}

isolated function apply241(isolated function (int) returns int f, int v) returns int => f(v);

function inferred241(int v) returns int => apply241(x => x + 1, v);

isolated function run241() returns int {
    Counter241 c = new;
    c.inc([1, 2]);
    add241(0);
    future<int> f = start apply241(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap241([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store242 = [];

isolated class Counter242 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add242(int v) {
    lock {
        store242.push(v);
    }
}

isolated function swap242(int[] values) returns int[] {
    lock {
        store242 = values.clone();
        return store242.clone();
    }
}

isolated function apply242(isolated function (int) returns int f, int v) returns int => f(v);

function inferred242(int v) returns int => apply242(x => x + 1, v);

isolated function run242() returns int {
    Counter242 c = new;
    c.inc([1, 2]);
    add242(0);
    future<int> f = start apply242(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap242([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store243 = [];

isolated class Counter243 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add243(int v) {
    lock {
        store243.push(v);
    }
}

isolated function swap243(int[] values) returns int[] {
    lock {
        store243 = values.clone();
        return store243.clone();
    }
}

isolated function apply243(isolated function (int) returns int f, int v) returns int => f(v);

function inferred243(int v) returns int => apply243(x => x + 1, v);

isolated function run243() returns int {
    Counter243 c = new;
    c.inc([1, 2]);
    add243(0);
    future<int> f = start apply243(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap243([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store244 = [];

isolated class Counter244 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add244(int v) {
    lock {
        store244.push(v);
    }
}

isolated function swap244(int[] values) returns int[] {
    lock {
        store244 = values.clone();
        return store244.clone();
    }
}

isolated function apply244(isolated function (int) returns int f, int v) returns int => f(v);

function inferred244(int v) returns int => apply244(x => x + 1, v);

isolated function run244() returns int {
    Counter244 c = new;
    c.inc([1, 2]);
    add244(0);
    future<int> f = start apply244(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap244([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store245 = [];

isolated class Counter245 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add245(int v) {
    lock {
        store245.push(v);
    }
}

isolated function swap245(int[] values) returns int[] {
    lock {
        store245 = values.clone();
        return store245.clone();
    }
}

isolated function apply245(isolated function (int) returns int f, int v) returns int => f(v);

function inferred245(int v) returns int => apply245(x => x + 1, v);

isolated function run245() returns int {
    Counter245 c = new;
    c.inc([1, 2]);
    add245(0);
    future<int> f = start apply245(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap245([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store246 = [];

isolated class Counter246 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add246(int v) {
    lock {
        store246.push(v);
    }
}

isolated function swap246(int[] values) returns int[] {
    lock {
        store246 = values.clone();
        return store246.clone();
    }
}

isolated function apply246(isolated function (int) returns int f, int v) returns int => f(v);

function inferred246(int v) returns int => apply246(x => x + 1, v);

isolated function run246() returns int {
    Counter246 c = new;
    c.inc([1, 2]);
    add246(0);
    future<int> f = start apply246(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap246([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store247 = [];

isolated class Counter247 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add247(int v) {
    lock {
        store247.push(v);
    }
}

isolated function swap247(int[] values) returns int[] {
    lock {
        store247 = values.clone();
        return store247.clone();
    }
}

isolated function apply247(isolated function (int) returns int f, int v) returns int => f(v);

function inferred247(int v) returns int => apply247(x => x + 1, v);

isolated function run247() returns int {
    Counter247 c = new;
    c.inc([1, 2]);
    add247(0);
    future<int> f = start apply247(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap247([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store248 = [];

isolated class Counter248 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add248(int v) {
    lock {
        store248.push(v);
    }
}

isolated function swap248(int[] values) returns int[] {
    lock {
        store248 = values.clone();
        return store248.clone();
    }
}

isolated function apply248(isolated function (int) returns int f, int v) returns int => f(v);

function inferred248(int v) returns int => apply248(x => x + 1, v);

isolated function run248() returns int {
    Counter248 c = new;
    c.inc([1, 2]);
    add248(0);
    future<int> f = start apply248(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap248([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store249 = [];

isolated class Counter249 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add249(int v) {
    lock {
        store249.push(v);
    }
}

isolated function swap249(int[] values) returns int[] {
    lock {
        store249 = values.clone();
        return store249.clone();
    }
}

isolated function apply249(isolated function (int) returns int f, int v) returns int => f(v);

function inferred249(int v) returns int => apply249(x => x + 1, v);

isolated function run249() returns int {
    Counter249 c = new;
    c.inc([1, 2]);
    add249(0);
    future<int> f = start apply249(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap249([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store250 = [];

isolated class Counter250 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add250(int v) {
    lock {
        store250.push(v);
    }
}

isolated function swap250(int[] values) returns int[] {
    lock {
        store250 = values.clone();
        return store250.clone();
    }
}

isolated function apply250(isolated function (int) returns int f, int v) returns int => f(v);

function inferred250(int v) returns int => apply250(x => x + 1, v);

isolated function run250() returns int {
    Counter250 c = new;
    c.inc([1, 2]);
    add250(0);
    future<int> f = start apply250(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap250([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store251 = [];

isolated class Counter251 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add251(int v) {
    lock {
        store251.push(v);
    }
}

isolated function swap251(int[] values) returns int[] {
    lock {
        store251 = values.clone();
        return store251.clone();
    }
}

isolated function apply251(isolated function (int) returns int f, int v) returns int => f(v);

function inferred251(int v) returns int => apply251(x => x + 1, v);

isolated function run251() returns int {
    Counter251 c = new;
    c.inc([1, 2]);
    add251(0);
    future<int> f = start apply251(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap251([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store252 = [];

isolated class Counter252 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add252(int v) {
    lock {
        store252.push(v);
    }
}

isolated function swap252(int[] values) returns int[] {
    lock {
        store252 = values.clone();
        return store252.clone();
    }
}

isolated function apply252(isolated function (int) returns int f, int v) returns int => f(v);

function inferred252(int v) returns int => apply252(x => x + 1, v);

isolated function run252() returns int {
    Counter252 c = new;
    c.inc([1, 2]);
    add252(0);
    future<int> f = start apply252(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap252([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store253 = [];

isolated class Counter253 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add253(int v) {
    lock {
        store253.push(v);
    }
}

isolated function swap253(int[] values) returns int[] {
    lock {
        store253 = values.clone();
        return store253.clone();
    }
}

isolated function apply253(isolated function (int) returns int f, int v) returns int => f(v);

function inferred253(int v) returns int => apply253(x => x + 1, v);

isolated function run253() returns int {
    Counter253 c = new;
    c.inc([1, 2]);
    add253(0);
    future<int> f = start apply253(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap253([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store254 = [];

isolated class Counter254 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add254(int v) {
    lock {
        store254.push(v);
    }
}

isolated function swap254(int[] values) returns int[] {
    lock {
        store254 = values.clone();
        return store254.clone();
    }
}

isolated function apply254(isolated function (int) returns int f, int v) returns int => f(v);

function inferred254(int v) returns int => apply254(x => x + 1, v);

isolated function run254() returns int {
    Counter254 c = new;
    c.inc([1, 2]);
    add254(0);
    future<int> f = start apply254(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap254([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store255 = [];

isolated class Counter255 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add255(int v) {
    lock {
        store255.push(v);
    }
}

isolated function swap255(int[] values) returns int[] {
    lock {
        store255 = values.clone();
        return store255.clone();
    }
}

isolated function apply255(isolated function (int) returns int f, int v) returns int => f(v);

function inferred255(int v) returns int => apply255(x => x + 1, v);

isolated function run255() returns int {
    Counter255 c = new;
    c.inc([1, 2]);
    add255(0);
    future<int> f = start apply255(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap255([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store256 = [];

isolated class Counter256 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add256(int v) {
    lock {
        store256.push(v);
    }
}

isolated function swap256(int[] values) returns int[] {
    lock {
        store256 = values.clone();
        return store256.clone();
    }
}

isolated function apply256(isolated function (int) returns int f, int v) returns int => f(v);

function inferred256(int v) returns int => apply256(x => x + 1, v);

isolated function run256() returns int {
    Counter256 c = new;
    c.inc([1, 2]);
    add256(0);
    future<int> f = start apply256(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap256([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store257 = [];

isolated class Counter257 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add257(int v) {
    lock {
        store257.push(v);
    }
}

isolated function swap257(int[] values) returns int[] {
    lock {
        store257 = values.clone();
        return store257.clone();
    }
}

isolated function apply257(isolated function (int) returns int f, int v) returns int => f(v);

function inferred257(int v) returns int => apply257(x => x + 1, v);

isolated function run257() returns int {
    Counter257 c = new;
    c.inc([1, 2]);
    add257(0);
    future<int> f = start apply257(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap257([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store258 = [];

isolated class Counter258 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add258(int v) {
    lock {
        store258.push(v);
    }
}

isolated function swap258(int[] values) returns int[] {
    lock {
        store258 = values.clone();
        return store258.clone();
    }
}

isolated function apply258(isolated function (int) returns int f, int v) returns int => f(v);

function inferred258(int v) returns int => apply258(x => x + 1, v);

isolated function run258() returns int {
    Counter258 c = new;
    c.inc([1, 2]);
    add258(0);
    future<int> f = start apply258(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap258([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store259 = [];

isolated class Counter259 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add259(int v) {
    lock {
        store259.push(v);
    }
}

isolated function swap259(int[] values) returns int[] {
    lock {
        store259 = values.clone();
        return store259.clone();
    }
}

isolated function apply259(isolated function (int) returns int f, int v) returns int => f(v);

function inferred259(int v) returns int => apply259(x => x + 1, v);

isolated function run259() returns int {
    Counter259 c = new;
    c.inc([1, 2]);
    add259(0);
    future<int> f = start apply259(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap259([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store260 = [];

isolated class Counter260 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add260(int v) {
    lock {
        store260.push(v);
    }
}

isolated function swap260(int[] values) returns int[] {
    lock {
        store260 = values.clone();
        return store260.clone();
    }
}

isolated function apply260(isolated function (int) returns int f, int v) returns int => f(v);

function inferred260(int v) returns int => apply260(x => x + 1, v);

isolated function run260() returns int {
    Counter260 c = new;
    c.inc([1, 2]);
    add260(0);
    future<int> f = start apply260(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap260([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store261 = [];

isolated class Counter261 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add261(int v) {
    lock {
        store261.push(v);
    }
}

isolated function swap261(int[] values) returns int[] {
    lock {
        store261 = values.clone();
        return store261.clone();
    }
}

isolated function apply261(isolated function (int) returns int f, int v) returns int => f(v);

function inferred261(int v) returns int => apply261(x => x + 1, v);

isolated function run261() returns int {
    Counter261 c = new;
    c.inc([1, 2]);
    add261(0);
    future<int> f = start apply261(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap261([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store262 = [];

isolated class Counter262 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add262(int v) {
    lock {
        store262.push(v);
    }
}

isolated function swap262(int[] values) returns int[] {
    lock {
        store262 = values.clone();
        return store262.clone();
    }
}

isolated function apply262(isolated function (int) returns int f, int v) returns int => f(v);

function inferred262(int v) returns int => apply262(x => x + 1, v);

isolated function run262() returns int {
    Counter262 c = new;
    c.inc([1, 2]);
    add262(0);
    future<int> f = start apply262(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap262([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store263 = [];

isolated class Counter263 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add263(int v) {
    lock {
        store263.push(v);
    }
}

isolated function swap263(int[] values) returns int[] {
    lock {
        store263 = values.clone();
        return store263.clone();
    }
}

isolated function apply263(isolated function (int) returns int f, int v) returns int => f(v);

function inferred263(int v) returns int => apply263(x => x + 1, v);

isolated function run263() returns int {
    Counter263 c = new;
    c.inc([1, 2]);
    add263(0);
    future<int> f = start apply263(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap263([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store264 = [];

isolated class Counter264 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add264(int v) {
    lock {
        store264.push(v);
    }
}

isolated function swap264(int[] values) returns int[] {
    lock {
        store264 = values.clone();
        return store264.clone();
    }
}

isolated function apply264(isolated function (int) returns int f, int v) returns int => f(v);

function inferred264(int v) returns int => apply264(x => x + 1, v);

isolated function run264() returns int {
    Counter264 c = new;
    c.inc([1, 2]);
    add264(0);
    future<int> f = start apply264(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap264([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store265 = [];

isolated class Counter265 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add265(int v) {
    lock {
        store265.push(v);
    }
}

isolated function swap265(int[] values) returns int[] {
    lock {
        store265 = values.clone();
        return store265.clone();
    }
}

isolated function apply265(isolated function (int) returns int f, int v) returns int => f(v);

function inferred265(int v) returns int => apply265(x => x + 1, v);

isolated function run265() returns int {
    Counter265 c = new;
    c.inc([1, 2]);
    add265(0);
    future<int> f = start apply265(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap265([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store266 = [];

isolated class Counter266 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add266(int v) {
    lock {
        store266.push(v);
    }
}

isolated function swap266(int[] values) returns int[] {
    lock {
        store266 = values.clone();
        return store266.clone();
    }
}

isolated function apply266(isolated function (int) returns int f, int v) returns int => f(v);

function inferred266(int v) returns int => apply266(x => x + 1, v);

isolated function run266() returns int {
    Counter266 c = new;
    c.inc([1, 2]);
    add266(0);
    future<int> f = start apply266(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap266([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store267 = [];

isolated class Counter267 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add267(int v) {
    lock {
        store267.push(v);
    }
}

isolated function swap267(int[] values) returns int[] {
    lock {
        store267 = values.clone();
        return store267.clone();
    }
}

isolated function apply267(isolated function (int) returns int f, int v) returns int => f(v);

function inferred267(int v) returns int => apply267(x => x + 1, v);

isolated function run267() returns int {
    Counter267 c = new;
    c.inc([1, 2]);
    add267(0);
    future<int> f = start apply267(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap267([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store268 = [];

isolated class Counter268 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add268(int v) {
    lock {
        store268.push(v);
    }
}

isolated function swap268(int[] values) returns int[] {
    lock {
        store268 = values.clone();
        return store268.clone();
    }
}

isolated function apply268(isolated function (int) returns int f, int v) returns int => f(v);

function inferred268(int v) returns int => apply268(x => x + 1, v);

isolated function run268() returns int {
    Counter268 c = new;
    c.inc([1, 2]);
    add268(0);
    future<int> f = start apply268(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap268([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store269 = [];

isolated class Counter269 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add269(int v) {
    lock {
        store269.push(v);
    }
}

isolated function swap269(int[] values) returns int[] {
    lock {
        store269 = values.clone();
        return store269.clone();
    }
}

isolated function apply269(isolated function (int) returns int f, int v) returns int => f(v);

function inferred269(int v) returns int => apply269(x => x + 1, v);

isolated function run269() returns int {
    Counter269 c = new;
    c.inc([1, 2]);
    add269(0);
    future<int> f = start apply269(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap269([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store270 = [];

isolated class Counter270 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add270(int v) {
    lock {
        store270.push(v);
    }
}

isolated function swap270(int[] values) returns int[] {
    lock {
        store270 = values.clone();
        return store270.clone();
    }
}

isolated function apply270(isolated function (int) returns int f, int v) returns int => f(v);

function inferred270(int v) returns int => apply270(x => x + 1, v);

isolated function run270() returns int {
    Counter270 c = new;
    c.inc([1, 2]);
    add270(0);
    future<int> f = start apply270(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap270([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store271 = [];

isolated class Counter271 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add271(int v) {
    lock {
        store271.push(v);
    }
}

isolated function swap271(int[] values) returns int[] {
    lock {
        store271 = values.clone();
        return store271.clone();
    }
}

isolated function apply271(isolated function (int) returns int f, int v) returns int => f(v);

function inferred271(int v) returns int => apply271(x => x + 1, v);

isolated function run271() returns int {
    Counter271 c = new;
    c.inc([1, 2]);
    add271(0);
    future<int> f = start apply271(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap271([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store272 = [];

isolated class Counter272 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add272(int v) {
    lock {
        store272.push(v);
    }
}

isolated function swap272(int[] values) returns int[] {
    lock {
        store272 = values.clone();
        return store272.clone();
    }
}

isolated function apply272(isolated function (int) returns int f, int v) returns int => f(v);

function inferred272(int v) returns int => apply272(x => x + 1, v);

isolated function run272() returns int {
    Counter272 c = new;
    c.inc([1, 2]);
    add272(0);
    future<int> f = start apply272(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap272([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store273 = [];

isolated class Counter273 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add273(int v) {
    lock {
        store273.push(v);
    }
}

isolated function swap273(int[] values) returns int[] {
    lock {
        store273 = values.clone();
        return store273.clone();
    }
}

isolated function apply273(isolated function (int) returns int f, int v) returns int => f(v);

function inferred273(int v) returns int => apply273(x => x + 1, v);

isolated function run273() returns int {
    Counter273 c = new;
    c.inc([1, 2]);
    add273(0);
    future<int> f = start apply273(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap273([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store274 = [];

isolated class Counter274 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add274(int v) {
    lock {
        store274.push(v);
    }
}

isolated function swap274(int[] values) returns int[] {
    lock {
        store274 = values.clone();
        return store274.clone();
    }
}

isolated function apply274(isolated function (int) returns int f, int v) returns int => f(v);

function inferred274(int v) returns int => apply274(x => x + 1, v);

isolated function run274() returns int {
    Counter274 c = new;
    c.inc([1, 2]);
    add274(0);
    future<int> f = start apply274(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap274([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store275 = [];

isolated class Counter275 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add275(int v) {
    lock {
        store275.push(v);
    }
}

isolated function swap275(int[] values) returns int[] {
    lock {
        store275 = values.clone();
        return store275.clone();
    }
}

isolated function apply275(isolated function (int) returns int f, int v) returns int => f(v);

function inferred275(int v) returns int => apply275(x => x + 1, v);

isolated function run275() returns int {
    Counter275 c = new;
    c.inc([1, 2]);
    add275(0);
    future<int> f = start apply275(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap275([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store276 = [];

isolated class Counter276 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add276(int v) {
    lock {
        store276.push(v);
    }
}

isolated function swap276(int[] values) returns int[] {
    lock {
        store276 = values.clone();
        return store276.clone();
    }
}

isolated function apply276(isolated function (int) returns int f, int v) returns int => f(v);

function inferred276(int v) returns int => apply276(x => x + 1, v);

isolated function run276() returns int {
    Counter276 c = new;
    c.inc([1, 2]);
    add276(0);
    future<int> f = start apply276(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap276([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store277 = [];

isolated class Counter277 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add277(int v) {
    lock {
        store277.push(v);
    }
}

isolated function swap277(int[] values) returns int[] {
    lock {
        store277 = values.clone();
        return store277.clone();
    }
}

isolated function apply277(isolated function (int) returns int f, int v) returns int => f(v);

function inferred277(int v) returns int => apply277(x => x + 1, v);

isolated function run277() returns int {
    Counter277 c = new;
    c.inc([1, 2]);
    add277(0);
    future<int> f = start apply277(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap277([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store278 = [];

isolated class Counter278 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add278(int v) {
    lock {
        store278.push(v);
    }
}

isolated function swap278(int[] values) returns int[] {
    lock {
        store278 = values.clone();
        return store278.clone();
    }
}

isolated function apply278(isolated function (int) returns int f, int v) returns int => f(v);

function inferred278(int v) returns int => apply278(x => x + 1, v);

isolated function run278() returns int {
    Counter278 c = new;
    c.inc([1, 2]);
    add278(0);
    future<int> f = start apply278(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap278([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store279 = [];

isolated class Counter279 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add279(int v) {
    lock {
        store279.push(v);
    }
}

isolated function swap279(int[] values) returns int[] {
    lock {
        store279 = values.clone();
        return store279.clone();
    }
}

isolated function apply279(isolated function (int) returns int f, int v) returns int => f(v);

function inferred279(int v) returns int => apply279(x => x + 1, v);

isolated function run279() returns int {
    Counter279 c = new;
    c.inc([1, 2]);
    add279(0);
    future<int> f = start apply279(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap279([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store280 = [];

isolated class Counter280 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add280(int v) {
    lock {
        store280.push(v);
    }
}

isolated function swap280(int[] values) returns int[] {
    lock {
        store280 = values.clone();
        return store280.clone();
    }
}

isolated function apply280(isolated function (int) returns int f, int v) returns int => f(v);

function inferred280(int v) returns int => apply280(x => x + 1, v);

isolated function run280() returns int {
    Counter280 c = new;
    c.inc([1, 2]);
    add280(0);
    future<int> f = start apply280(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap280([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store281 = [];

isolated class Counter281 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add281(int v) {
    lock {
        store281.push(v);
    }
}

isolated function swap281(int[] values) returns int[] {
    lock {
        store281 = values.clone();
        return store281.clone();
    }
}

isolated function apply281(isolated function (int) returns int f, int v) returns int => f(v);

function inferred281(int v) returns int => apply281(x => x + 1, v);

isolated function run281() returns int {
    Counter281 c = new;
    c.inc([1, 2]);
    add281(0);
    future<int> f = start apply281(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap281([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store282 = [];

isolated class Counter282 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add282(int v) {
    lock {
        store282.push(v);
    }
}

isolated function swap282(int[] values) returns int[] {
    lock {
        store282 = values.clone();
        return store282.clone();
    }
}

isolated function apply282(isolated function (int) returns int f, int v) returns int => f(v);

function inferred282(int v) returns int => apply282(x => x + 1, v);

isolated function run282() returns int {
    Counter282 c = new;
    c.inc([1, 2]);
    add282(0);
    future<int> f = start apply282(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap282([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store283 = [];

isolated class Counter283 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add283(int v) {
    lock {
        store283.push(v);
    }
}

isolated function swap283(int[] values) returns int[] {
    lock {
        store283 = values.clone();
        return store283.clone();
    }
}

isolated function apply283(isolated function (int) returns int f, int v) returns int => f(v);

function inferred283(int v) returns int => apply283(x => x + 1, v);

isolated function run283() returns int {
    Counter283 c = new;
    c.inc([1, 2]);
    add283(0);
    future<int> f = start apply283(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap283([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store284 = [];

isolated class Counter284 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add284(int v) {
    lock {
        store284.push(v);
    }
}

isolated function swap284(int[] values) returns int[] {
    lock {
        store284 = values.clone();
        return store284.clone();
    }
}

isolated function apply284(isolated function (int) returns int f, int v) returns int => f(v);

function inferred284(int v) returns int => apply284(x => x + 1, v);

isolated function run284() returns int {
    Counter284 c = new;
    c.inc([1, 2]);
    add284(0);
    future<int> f = start apply284(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap284([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store285 = [];

isolated class Counter285 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add285(int v) {
    lock {
        store285.push(v);
    }
}

isolated function swap285(int[] values) returns int[] {
    lock {
        store285 = values.clone();
        return store285.clone();
    }
}

isolated function apply285(isolated function (int) returns int f, int v) returns int => f(v);

function inferred285(int v) returns int => apply285(x => x + 1, v);

isolated function run285() returns int {
    Counter285 c = new;
    c.inc([1, 2]);
    add285(0);
    future<int> f = start apply285(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap285([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store286 = [];

isolated class Counter286 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add286(int v) {
    lock {
        store286.push(v);
    }
}

isolated function swap286(int[] values) returns int[] {
    lock {
        store286 = values.clone();
        return store286.clone();
    }
}

isolated function apply286(isolated function (int) returns int f, int v) returns int => f(v);

function inferred286(int v) returns int => apply286(x => x + 1, v);

isolated function run286() returns int {
    Counter286 c = new;
    c.inc([1, 2]);
    add286(0);
    future<int> f = start apply286(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap286([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store287 = [];

isolated class Counter287 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add287(int v) {
    lock {
        store287.push(v);
    }
}

isolated function swap287(int[] values) returns int[] {
    lock {
        store287 = values.clone();
        return store287.clone();
    }
}

isolated function apply287(isolated function (int) returns int f, int v) returns int => f(v);

function inferred287(int v) returns int => apply287(x => x + 1, v);

isolated function run287() returns int {
    Counter287 c = new;
    c.inc([1, 2]);
    add287(0);
    future<int> f = start apply287(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap287([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store288 = [];

isolated class Counter288 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add288(int v) {
    lock {
        store288.push(v);
    }
}

isolated function swap288(int[] values) returns int[] {
    lock {
        store288 = values.clone();
        return store288.clone();
    }
}

isolated function apply288(isolated function (int) returns int f, int v) returns int => f(v);

function inferred288(int v) returns int => apply288(x => x + 1, v);

isolated function run288() returns int {
    Counter288 c = new;
    c.inc([1, 2]);
    add288(0);
    future<int> f = start apply288(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap288([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store289 = [];

isolated class Counter289 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add289(int v) {
    lock {
        store289.push(v);
    }
}

isolated function swap289(int[] values) returns int[] {
    lock {
        store289 = values.clone();
        return store289.clone();
    }
}

isolated function apply289(isolated function (int) returns int f, int v) returns int => f(v);

function inferred289(int v) returns int => apply289(x => x + 1, v);

isolated function run289() returns int {
    Counter289 c = new;
    c.inc([1, 2]);
    add289(0);
    future<int> f = start apply289(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap289([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store290 = [];

isolated class Counter290 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add290(int v) {
    lock {
        store290.push(v);
    }
}

isolated function swap290(int[] values) returns int[] {
    lock {
        store290 = values.clone();
        return store290.clone();
    }
}

isolated function apply290(isolated function (int) returns int f, int v) returns int => f(v);

function inferred290(int v) returns int => apply290(x => x + 1, v);

isolated function run290() returns int {
    Counter290 c = new;
    c.inc([1, 2]);
    add290(0);
    future<int> f = start apply290(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap290([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store291 = [];

isolated class Counter291 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add291(int v) {
    lock {
        store291.push(v);
    }
}

isolated function swap291(int[] values) returns int[] {
    lock {
        store291 = values.clone();
        return store291.clone();
    }
}

isolated function apply291(isolated function (int) returns int f, int v) returns int => f(v);

function inferred291(int v) returns int => apply291(x => x + 1, v);

isolated function run291() returns int {
    Counter291 c = new;
    c.inc([1, 2]);
    add291(0);
    future<int> f = start apply291(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap291([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store292 = [];

isolated class Counter292 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add292(int v) {
    lock {
        store292.push(v);
    }
}

isolated function swap292(int[] values) returns int[] {
    lock {
        store292 = values.clone();
        return store292.clone();
    }
}

isolated function apply292(isolated function (int) returns int f, int v) returns int => f(v);

function inferred292(int v) returns int => apply292(x => x + 1, v);

isolated function run292() returns int {
    Counter292 c = new;
    c.inc([1, 2]);
    add292(0);
    future<int> f = start apply292(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap292([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store293 = [];

isolated class Counter293 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add293(int v) {
    lock {
        store293.push(v);
    }
}

isolated function swap293(int[] values) returns int[] {
    lock {
        store293 = values.clone();
        return store293.clone();
    }
}

isolated function apply293(isolated function (int) returns int f, int v) returns int => f(v);

function inferred293(int v) returns int => apply293(x => x + 1, v);

isolated function run293() returns int {
    Counter293 c = new;
    c.inc([1, 2]);
    add293(0);
    future<int> f = start apply293(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap293([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store294 = [];

isolated class Counter294 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add294(int v) {
    lock {
        store294.push(v);
    }
}

isolated function swap294(int[] values) returns int[] {
    lock {
        store294 = values.clone();
        return store294.clone();
    }
}

isolated function apply294(isolated function (int) returns int f, int v) returns int => f(v);

function inferred294(int v) returns int => apply294(x => x + 1, v);

isolated function run294() returns int {
    Counter294 c = new;
    c.inc([1, 2]);
    add294(0);
    future<int> f = start apply294(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap294([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store295 = [];

isolated class Counter295 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add295(int v) {
    lock {
        store295.push(v);
    }
}

isolated function swap295(int[] values) returns int[] {
    lock {
        store295 = values.clone();
        return store295.clone();
    }
}

isolated function apply295(isolated function (int) returns int f, int v) returns int => f(v);

function inferred295(int v) returns int => apply295(x => x + 1, v);

isolated function run295() returns int {
    Counter295 c = new;
    c.inc([1, 2]);
    add295(0);
    future<int> f = start apply295(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap295([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store296 = [];

isolated class Counter296 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add296(int v) {
    lock {
        store296.push(v);
    }
}

isolated function swap296(int[] values) returns int[] {
    lock {
        store296 = values.clone();
        return store296.clone();
    }
}

isolated function apply296(isolated function (int) returns int f, int v) returns int => f(v);

function inferred296(int v) returns int => apply296(x => x + 1, v);

isolated function run296() returns int {
    Counter296 c = new;
    c.inc([1, 2]);
    add296(0);
    future<int> f = start apply296(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap296([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store297 = [];

isolated class Counter297 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add297(int v) {
    lock {
        store297.push(v);
    }
}

isolated function swap297(int[] values) returns int[] {
    lock {
        store297 = values.clone();
        return store297.clone();
    }
}

isolated function apply297(isolated function (int) returns int f, int v) returns int => f(v);

function inferred297(int v) returns int => apply297(x => x + 1, v);

isolated function run297() returns int {
    Counter297 c = new;
    c.inc([1, 2]);
    add297(0);
    future<int> f = start apply297(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap297([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store298 = [];

isolated class Counter298 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add298(int v) {
    lock {
        store298.push(v);
    }
}

isolated function swap298(int[] values) returns int[] {
    lock {
        store298 = values.clone();
        return store298.clone();
    }
}

isolated function apply298(isolated function (int) returns int f, int v) returns int => f(v);

function inferred298(int v) returns int => apply298(x => x + 1, v);

isolated function run298() returns int {
    Counter298 c = new;
    c.inc([1, 2]);
    add298(0);
    future<int> f = start apply298(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap298([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store299 = [];

isolated class Counter299 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add299(int v) {
    lock {
        store299.push(v);
    }
}

isolated function swap299(int[] values) returns int[] {
    lock {
        store299 = values.clone();
        return store299.clone();
    }
}

isolated function apply299(isolated function (int) returns int f, int v) returns int => f(v);

function inferred299(int v) returns int => apply299(x => x + 1, v);

isolated function run299() returns int {
    Counter299 c = new;
    c.inc([1, 2]);
    add299(0);
    future<int> f = start apply299(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap299([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store300 = [];

isolated class Counter300 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add300(int v) {
    lock {
        store300.push(v);
    }
}

isolated function swap300(int[] values) returns int[] {
    lock {
        store300 = values.clone();
        return store300.clone();
    }
}

isolated function apply300(isolated function (int) returns int f, int v) returns int => f(v);

function inferred300(int v) returns int => apply300(x => x + 1, v);

isolated function run300() returns int {
    Counter300 c = new;
    c.inc([1, 2]);
    add300(0);
    future<int> f = start apply300(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap300([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store301 = [];

isolated class Counter301 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add301(int v) {
    lock {
        store301.push(v);
    }
}

isolated function swap301(int[] values) returns int[] {
    lock {
        store301 = values.clone();
        return store301.clone();
    }
}

isolated function apply301(isolated function (int) returns int f, int v) returns int => f(v);

function inferred301(int v) returns int => apply301(x => x + 1, v);

isolated function run301() returns int {
    Counter301 c = new;
    c.inc([1, 2]);
    add301(0);
    future<int> f = start apply301(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap301([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store302 = [];

isolated class Counter302 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add302(int v) {
    lock {
        store302.push(v);
    }
}

isolated function swap302(int[] values) returns int[] {
    lock {
        store302 = values.clone();
        return store302.clone();
    }
}

isolated function apply302(isolated function (int) returns int f, int v) returns int => f(v);

function inferred302(int v) returns int => apply302(x => x + 1, v);

isolated function run302() returns int {
    Counter302 c = new;
    c.inc([1, 2]);
    add302(0);
    future<int> f = start apply302(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap302([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store303 = [];

isolated class Counter303 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add303(int v) {
    lock {
        store303.push(v);
    }
}

isolated function swap303(int[] values) returns int[] {
    lock {
        store303 = values.clone();
        return store303.clone();
    }
}

isolated function apply303(isolated function (int) returns int f, int v) returns int => f(v);

function inferred303(int v) returns int => apply303(x => x + 1, v);

isolated function run303() returns int {
    Counter303 c = new;
    c.inc([1, 2]);
    add303(0);
    future<int> f = start apply303(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap303([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store304 = [];

isolated class Counter304 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add304(int v) {
    lock {
        store304.push(v);
    }
}

isolated function swap304(int[] values) returns int[] {
    lock {
        store304 = values.clone();
        return store304.clone();
    }
}

isolated function apply304(isolated function (int) returns int f, int v) returns int => f(v);

function inferred304(int v) returns int => apply304(x => x + 1, v);

isolated function run304() returns int {
    Counter304 c = new;
    c.inc([1, 2]);
    add304(0);
    future<int> f = start apply304(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap304([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store305 = [];

isolated class Counter305 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add305(int v) {
    lock {
        store305.push(v);
    }
}

isolated function swap305(int[] values) returns int[] {
    lock {
        store305 = values.clone();
        return store305.clone();
    }
}

isolated function apply305(isolated function (int) returns int f, int v) returns int => f(v);

function inferred305(int v) returns int => apply305(x => x + 1, v);

isolated function run305() returns int {
    Counter305 c = new;
    c.inc([1, 2]);
    add305(0);
    future<int> f = start apply305(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap305([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store306 = [];

isolated class Counter306 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add306(int v) {
    lock {
        store306.push(v);
    }
}

isolated function swap306(int[] values) returns int[] {
    lock {
        store306 = values.clone();
        return store306.clone();
    }
}

isolated function apply306(isolated function (int) returns int f, int v) returns int => f(v);

function inferred306(int v) returns int => apply306(x => x + 1, v);

isolated function run306() returns int {
    Counter306 c = new;
    c.inc([1, 2]);
    add306(0);
    future<int> f = start apply306(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap306([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store307 = [];

isolated class Counter307 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add307(int v) {
    lock {
        store307.push(v);
    }
}

isolated function swap307(int[] values) returns int[] {
    lock {
        store307 = values.clone();
        return store307.clone();
    }
}

isolated function apply307(isolated function (int) returns int f, int v) returns int => f(v);

function inferred307(int v) returns int => apply307(x => x + 1, v);

isolated function run307() returns int {
    Counter307 c = new;
    c.inc([1, 2]);
    add307(0);
    future<int> f = start apply307(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap307([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store308 = [];

isolated class Counter308 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add308(int v) {
    lock {
        store308.push(v);
    }
}

isolated function swap308(int[] values) returns int[] {
    lock {
        store308 = values.clone();
        return store308.clone();
    }
}

isolated function apply308(isolated function (int) returns int f, int v) returns int => f(v);

function inferred308(int v) returns int => apply308(x => x + 1, v);

isolated function run308() returns int {
    Counter308 c = new;
    c.inc([1, 2]);
    add308(0);
    future<int> f = start apply308(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap308([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store309 = [];

isolated class Counter309 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add309(int v) {
    lock {
        store309.push(v);
    }
}

isolated function swap309(int[] values) returns int[] {
    lock {
        store309 = values.clone();
        return store309.clone();
    }
}

isolated function apply309(isolated function (int) returns int f, int v) returns int => f(v);

function inferred309(int v) returns int => apply309(x => x + 1, v);

isolated function run309() returns int {
    Counter309 c = new;
    c.inc([1, 2]);
    add309(0);
    future<int> f = start apply309(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap309([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store310 = [];

isolated class Counter310 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add310(int v) {
    lock {
        store310.push(v);
    }
}

isolated function swap310(int[] values) returns int[] {
    lock {
        store310 = values.clone();
        return store310.clone();
    }
}

isolated function apply310(isolated function (int) returns int f, int v) returns int => f(v);

function inferred310(int v) returns int => apply310(x => x + 1, v);

isolated function run310() returns int {
    Counter310 c = new;
    c.inc([1, 2]);
    add310(0);
    future<int> f = start apply310(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap310([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store311 = [];

isolated class Counter311 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add311(int v) {
    lock {
        store311.push(v);
    }
}

isolated function swap311(int[] values) returns int[] {
    lock {
        store311 = values.clone();
        return store311.clone();
    }
}

isolated function apply311(isolated function (int) returns int f, int v) returns int => f(v);

function inferred311(int v) returns int => apply311(x => x + 1, v);

isolated function run311() returns int {
    Counter311 c = new;
    c.inc([1, 2]);
    add311(0);
    future<int> f = start apply311(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap311([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store312 = [];

isolated class Counter312 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add312(int v) {
    lock {
        store312.push(v);
    }
}

isolated function swap312(int[] values) returns int[] {
    lock {
        store312 = values.clone();
        return store312.clone();
    }
}

isolated function apply312(isolated function (int) returns int f, int v) returns int => f(v);

function inferred312(int v) returns int => apply312(x => x + 1, v);

isolated function run312() returns int {
    Counter312 c = new;
    c.inc([1, 2]);
    add312(0);
    future<int> f = start apply312(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap312([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store313 = [];

isolated class Counter313 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add313(int v) {
    lock {
        store313.push(v);
    }
}

isolated function swap313(int[] values) returns int[] {
    lock {
        store313 = values.clone();
        return store313.clone();
    }
}

isolated function apply313(isolated function (int) returns int f, int v) returns int => f(v);

function inferred313(int v) returns int => apply313(x => x + 1, v);

isolated function run313() returns int {
    Counter313 c = new;
    c.inc([1, 2]);
    add313(0);
    future<int> f = start apply313(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap313([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store314 = [];

isolated class Counter314 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add314(int v) {
    lock {
        store314.push(v);
    }
}

isolated function swap314(int[] values) returns int[] {
    lock {
        store314 = values.clone();
        return store314.clone();
    }
}

isolated function apply314(isolated function (int) returns int f, int v) returns int => f(v);

function inferred314(int v) returns int => apply314(x => x + 1, v);

isolated function run314() returns int {
    Counter314 c = new;
    c.inc([1, 2]);
    add314(0);
    future<int> f = start apply314(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap314([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store315 = [];

isolated class Counter315 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add315(int v) {
    lock {
        store315.push(v);
    }
}

isolated function swap315(int[] values) returns int[] {
    lock {
        store315 = values.clone();
        return store315.clone();
    }
}

isolated function apply315(isolated function (int) returns int f, int v) returns int => f(v);

function inferred315(int v) returns int => apply315(x => x + 1, v);

isolated function run315() returns int {
    Counter315 c = new;
    c.inc([1, 2]);
    add315(0);
    future<int> f = start apply315(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap315([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store316 = [];

isolated class Counter316 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add316(int v) {
    lock {
        store316.push(v);
    }
}

isolated function swap316(int[] values) returns int[] {
    lock {
        store316 = values.clone();
        return store316.clone();
    }
}

isolated function apply316(isolated function (int) returns int f, int v) returns int => f(v);

function inferred316(int v) returns int => apply316(x => x + 1, v);

isolated function run316() returns int {
    Counter316 c = new;
    c.inc([1, 2]);
    add316(0);
    future<int> f = start apply316(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap316([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store317 = [];

isolated class Counter317 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add317(int v) {
    lock {
        store317.push(v);
    }
}

isolated function swap317(int[] values) returns int[] {
    lock {
        store317 = values.clone();
        return store317.clone();
    }
}

isolated function apply317(isolated function (int) returns int f, int v) returns int => f(v);

function inferred317(int v) returns int => apply317(x => x + 1, v);

isolated function run317() returns int {
    Counter317 c = new;
    c.inc([1, 2]);
    add317(0);
    future<int> f = start apply317(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap317([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store318 = [];

isolated class Counter318 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add318(int v) {
    lock {
        store318.push(v);
    }
}

isolated function swap318(int[] values) returns int[] {
    lock {
        store318 = values.clone();
        return store318.clone();
    }
}

isolated function apply318(isolated function (int) returns int f, int v) returns int => f(v);

function inferred318(int v) returns int => apply318(x => x + 1, v);

isolated function run318() returns int {
    Counter318 c = new;
    c.inc([1, 2]);
    add318(0);
    future<int> f = start apply318(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap318([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store319 = [];

isolated class Counter319 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add319(int v) {
    lock {
        store319.push(v);
    }
}

isolated function swap319(int[] values) returns int[] {
    lock {
        store319 = values.clone();
        return store319.clone();
    }
}

isolated function apply319(isolated function (int) returns int f, int v) returns int => f(v);

function inferred319(int v) returns int => apply319(x => x + 1, v);

isolated function run319() returns int {
    Counter319 c = new;
    c.inc([1, 2]);
    add319(0);
    future<int> f = start apply319(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap319([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store320 = [];

isolated class Counter320 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add320(int v) {
    lock {
        store320.push(v);
    }
}

isolated function swap320(int[] values) returns int[] {
    lock {
        store320 = values.clone();
        return store320.clone();
    }
}

isolated function apply320(isolated function (int) returns int f, int v) returns int => f(v);

function inferred320(int v) returns int => apply320(x => x + 1, v);

isolated function run320() returns int {
    Counter320 c = new;
    c.inc([1, 2]);
    add320(0);
    future<int> f = start apply320(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap320([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store321 = [];

isolated class Counter321 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add321(int v) {
    lock {
        store321.push(v);
    }
}

isolated function swap321(int[] values) returns int[] {
    lock {
        store321 = values.clone();
        return store321.clone();
    }
}

isolated function apply321(isolated function (int) returns int f, int v) returns int => f(v);

function inferred321(int v) returns int => apply321(x => x + 1, v);

isolated function run321() returns int {
    Counter321 c = new;
    c.inc([1, 2]);
    add321(0);
    future<int> f = start apply321(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap321([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store322 = [];

isolated class Counter322 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add322(int v) {
    lock {
        store322.push(v);
    }
}

isolated function swap322(int[] values) returns int[] {
    lock {
        store322 = values.clone();
        return store322.clone();
    }
}

isolated function apply322(isolated function (int) returns int f, int v) returns int => f(v);

function inferred322(int v) returns int => apply322(x => x + 1, v);

isolated function run322() returns int {
    Counter322 c = new;
    c.inc([1, 2]);
    add322(0);
    future<int> f = start apply322(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap322([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store323 = [];

isolated class Counter323 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add323(int v) {
    lock {
        store323.push(v);
    }
}

isolated function swap323(int[] values) returns int[] {
    lock {
        store323 = values.clone();
        return store323.clone();
    }
}

isolated function apply323(isolated function (int) returns int f, int v) returns int => f(v);

function inferred323(int v) returns int => apply323(x => x + 1, v);

isolated function run323() returns int {
    Counter323 c = new;
    c.inc([1, 2]);
    add323(0);
    future<int> f = start apply323(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap323([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store324 = [];

isolated class Counter324 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add324(int v) {
    lock {
        store324.push(v);
    }
}

isolated function swap324(int[] values) returns int[] {
    lock {
        store324 = values.clone();
        return store324.clone();
    }
}

isolated function apply324(isolated function (int) returns int f, int v) returns int => f(v);

function inferred324(int v) returns int => apply324(x => x + 1, v);

isolated function run324() returns int {
    Counter324 c = new;
    c.inc([1, 2]);
    add324(0);
    future<int> f = start apply324(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap324([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store325 = [];

isolated class Counter325 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add325(int v) {
    lock {
        store325.push(v);
    }
}

isolated function swap325(int[] values) returns int[] {
    lock {
        store325 = values.clone();
        return store325.clone();
    }
}

isolated function apply325(isolated function (int) returns int f, int v) returns int => f(v);

function inferred325(int v) returns int => apply325(x => x + 1, v);

isolated function run325() returns int {
    Counter325 c = new;
    c.inc([1, 2]);
    add325(0);
    future<int> f = start apply325(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap325([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store326 = [];

isolated class Counter326 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add326(int v) {
    lock {
        store326.push(v);
    }
}

isolated function swap326(int[] values) returns int[] {
    lock {
        store326 = values.clone();
        return store326.clone();
    }
}

isolated function apply326(isolated function (int) returns int f, int v) returns int => f(v);

function inferred326(int v) returns int => apply326(x => x + 1, v);

isolated function run326() returns int {
    Counter326 c = new;
    c.inc([1, 2]);
    add326(0);
    future<int> f = start apply326(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap326([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store327 = [];

isolated class Counter327 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add327(int v) {
    lock {
        store327.push(v);
    }
}

isolated function swap327(int[] values) returns int[] {
    lock {
        store327 = values.clone();
        return store327.clone();
    }
}

isolated function apply327(isolated function (int) returns int f, int v) returns int => f(v);

function inferred327(int v) returns int => apply327(x => x + 1, v);

isolated function run327() returns int {
    Counter327 c = new;
    c.inc([1, 2]);
    add327(0);
    future<int> f = start apply327(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap327([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store328 = [];

isolated class Counter328 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add328(int v) {
    lock {
        store328.push(v);
    }
}

isolated function swap328(int[] values) returns int[] {
    lock {
        store328 = values.clone();
        return store328.clone();
    }
}

isolated function apply328(isolated function (int) returns int f, int v) returns int => f(v);

function inferred328(int v) returns int => apply328(x => x + 1, v);

isolated function run328() returns int {
    Counter328 c = new;
    c.inc([1, 2]);
    add328(0);
    future<int> f = start apply328(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap328([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store329 = [];

isolated class Counter329 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add329(int v) {
    lock {
        store329.push(v);
    }
}

isolated function swap329(int[] values) returns int[] {
    lock {
        store329 = values.clone();
        return store329.clone();
    }
}

isolated function apply329(isolated function (int) returns int f, int v) returns int => f(v);

function inferred329(int v) returns int => apply329(x => x + 1, v);

isolated function run329() returns int {
    Counter329 c = new;
    c.inc([1, 2]);
    add329(0);
    future<int> f = start apply329(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap329([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store330 = [];

isolated class Counter330 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add330(int v) {
    lock {
        store330.push(v);
    }
}

isolated function swap330(int[] values) returns int[] {
    lock {
        store330 = values.clone();
        return store330.clone();
    }
}

isolated function apply330(isolated function (int) returns int f, int v) returns int => f(v);

function inferred330(int v) returns int => apply330(x => x + 1, v);

isolated function run330() returns int {
    Counter330 c = new;
    c.inc([1, 2]);
    add330(0);
    future<int> f = start apply330(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap330([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store331 = [];

isolated class Counter331 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add331(int v) {
    lock {
        store331.push(v);
    }
}

isolated function swap331(int[] values) returns int[] {
    lock {
        store331 = values.clone();
        return store331.clone();
    }
}

isolated function apply331(isolated function (int) returns int f, int v) returns int => f(v);

function inferred331(int v) returns int => apply331(x => x + 1, v);

isolated function run331() returns int {
    Counter331 c = new;
    c.inc([1, 2]);
    add331(0);
    future<int> f = start apply331(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap331([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store332 = [];

isolated class Counter332 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add332(int v) {
    lock {
        store332.push(v);
    }
}

isolated function swap332(int[] values) returns int[] {
    lock {
        store332 = values.clone();
        return store332.clone();
    }
}

isolated function apply332(isolated function (int) returns int f, int v) returns int => f(v);

function inferred332(int v) returns int => apply332(x => x + 1, v);

isolated function run332() returns int {
    Counter332 c = new;
    c.inc([1, 2]);
    add332(0);
    future<int> f = start apply332(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap332([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store333 = [];

isolated class Counter333 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add333(int v) {
    lock {
        store333.push(v);
    }
}

isolated function swap333(int[] values) returns int[] {
    lock {
        store333 = values.clone();
        return store333.clone();
    }
}

isolated function apply333(isolated function (int) returns int f, int v) returns int => f(v);

function inferred333(int v) returns int => apply333(x => x + 1, v);

isolated function run333() returns int {
    Counter333 c = new;
    c.inc([1, 2]);
    add333(0);
    future<int> f = start apply333(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap333([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store334 = [];

isolated class Counter334 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add334(int v) {
    lock {
        store334.push(v);
    }
}

isolated function swap334(int[] values) returns int[] {
    lock {
        store334 = values.clone();
        return store334.clone();
    }
}

isolated function apply334(isolated function (int) returns int f, int v) returns int => f(v);

function inferred334(int v) returns int => apply334(x => x + 1, v);

isolated function run334() returns int {
    Counter334 c = new;
    c.inc([1, 2]);
    add334(0);
    future<int> f = start apply334(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap334([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store335 = [];

isolated class Counter335 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add335(int v) {
    lock {
        store335.push(v);
    }
}

isolated function swap335(int[] values) returns int[] {
    lock {
        store335 = values.clone();
        return store335.clone();
    }
}

isolated function apply335(isolated function (int) returns int f, int v) returns int => f(v);

function inferred335(int v) returns int => apply335(x => x + 1, v);

isolated function run335() returns int {
    Counter335 c = new;
    c.inc([1, 2]);
    add335(0);
    future<int> f = start apply335(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap335([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store336 = [];

isolated class Counter336 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add336(int v) {
    lock {
        store336.push(v);
    }
}

isolated function swap336(int[] values) returns int[] {
    lock {
        store336 = values.clone();
        return store336.clone();
    }
}

isolated function apply336(isolated function (int) returns int f, int v) returns int => f(v);

function inferred336(int v) returns int => apply336(x => x + 1, v);

isolated function run336() returns int {
    Counter336 c = new;
    c.inc([1, 2]);
    add336(0);
    future<int> f = start apply336(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap336([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store337 = [];

isolated class Counter337 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add337(int v) {
    lock {
        store337.push(v);
    }
}

isolated function swap337(int[] values) returns int[] {
    lock {
        store337 = values.clone();
        return store337.clone();
    }
}

isolated function apply337(isolated function (int) returns int f, int v) returns int => f(v);

function inferred337(int v) returns int => apply337(x => x + 1, v);

isolated function run337() returns int {
    Counter337 c = new;
    c.inc([1, 2]);
    add337(0);
    future<int> f = start apply337(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap337([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store338 = [];

isolated class Counter338 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add338(int v) {
    lock {
        store338.push(v);
    }
}

isolated function swap338(int[] values) returns int[] {
    lock {
        store338 = values.clone();
        return store338.clone();
    }
}

isolated function apply338(isolated function (int) returns int f, int v) returns int => f(v);

function inferred338(int v) returns int => apply338(x => x + 1, v);

isolated function run338() returns int {
    Counter338 c = new;
    c.inc([1, 2]);
    add338(0);
    future<int> f = start apply338(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap338([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store339 = [];

isolated class Counter339 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add339(int v) {
    lock {
        store339.push(v);
    }
}

isolated function swap339(int[] values) returns int[] {
    lock {
        store339 = values.clone();
        return store339.clone();
    }
}

isolated function apply339(isolated function (int) returns int f, int v) returns int => f(v);

function inferred339(int v) returns int => apply339(x => x + 1, v);

isolated function run339() returns int {
    Counter339 c = new;
    c.inc([1, 2]);
    add339(0);
    future<int> f = start apply339(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap339([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store340 = [];

isolated class Counter340 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add340(int v) {
    lock {
        store340.push(v);
    }
}

isolated function swap340(int[] values) returns int[] {
    lock {
        store340 = values.clone();
        return store340.clone();
    }
}

isolated function apply340(isolated function (int) returns int f, int v) returns int => f(v);

function inferred340(int v) returns int => apply340(x => x + 1, v);

isolated function run340() returns int {
    Counter340 c = new;
    c.inc([1, 2]);
    add340(0);
    future<int> f = start apply340(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap340([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store341 = [];

isolated class Counter341 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add341(int v) {
    lock {
        store341.push(v);
    }
}

isolated function swap341(int[] values) returns int[] {
    lock {
        store341 = values.clone();
        return store341.clone();
    }
}

isolated function apply341(isolated function (int) returns int f, int v) returns int => f(v);

function inferred341(int v) returns int => apply341(x => x + 1, v);

isolated function run341() returns int {
    Counter341 c = new;
    c.inc([1, 2]);
    add341(0);
    future<int> f = start apply341(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap341([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store342 = [];

isolated class Counter342 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add342(int v) {
    lock {
        store342.push(v);
    }
}

isolated function swap342(int[] values) returns int[] {
    lock {
        store342 = values.clone();
        return store342.clone();
    }
}

isolated function apply342(isolated function (int) returns int f, int v) returns int => f(v);

function inferred342(int v) returns int => apply342(x => x + 1, v);

isolated function run342() returns int {
    Counter342 c = new;
    c.inc([1, 2]);
    add342(0);
    future<int> f = start apply342(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap342([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store343 = [];

isolated class Counter343 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add343(int v) {
    lock {
        store343.push(v);
    }
}

isolated function swap343(int[] values) returns int[] {
    lock {
        store343 = values.clone();
        return store343.clone();
    }
}

isolated function apply343(isolated function (int) returns int f, int v) returns int => f(v);

function inferred343(int v) returns int => apply343(x => x + 1, v);

isolated function run343() returns int {
    Counter343 c = new;
    c.inc([1, 2]);
    add343(0);
    future<int> f = start apply343(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap343([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store344 = [];

isolated class Counter344 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add344(int v) {
    lock {
        store344.push(v);
    }
}

isolated function swap344(int[] values) returns int[] {
    lock {
        store344 = values.clone();
        return store344.clone();
    }
}

isolated function apply344(isolated function (int) returns int f, int v) returns int => f(v);

function inferred344(int v) returns int => apply344(x => x + 1, v);

isolated function run344() returns int {
    Counter344 c = new;
    c.inc([1, 2]);
    add344(0);
    future<int> f = start apply344(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap344([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store345 = [];

isolated class Counter345 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add345(int v) {
    lock {
        store345.push(v);
    }
}

isolated function swap345(int[] values) returns int[] {
    lock {
        store345 = values.clone();
        return store345.clone();
    }
}

isolated function apply345(isolated function (int) returns int f, int v) returns int => f(v);

function inferred345(int v) returns int => apply345(x => x + 1, v);

isolated function run345() returns int {
    Counter345 c = new;
    c.inc([1, 2]);
    add345(0);
    future<int> f = start apply345(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap345([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store346 = [];

isolated class Counter346 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add346(int v) {
    lock {
        store346.push(v);
    }
}

isolated function swap346(int[] values) returns int[] {
    lock {
        store346 = values.clone();
        return store346.clone();
    }
}

isolated function apply346(isolated function (int) returns int f, int v) returns int => f(v);

function inferred346(int v) returns int => apply346(x => x + 1, v);

isolated function run346() returns int {
    Counter346 c = new;
    c.inc([1, 2]);
    add346(0);
    future<int> f = start apply346(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap346([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store347 = [];

isolated class Counter347 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add347(int v) {
    lock {
        store347.push(v);
    }
}

isolated function swap347(int[] values) returns int[] {
    lock {
        store347 = values.clone();
        return store347.clone();
    }
}

isolated function apply347(isolated function (int) returns int f, int v) returns int => f(v);

function inferred347(int v) returns int => apply347(x => x + 1, v);

isolated function run347() returns int {
    Counter347 c = new;
    c.inc([1, 2]);
    add347(0);
    future<int> f = start apply347(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap347([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store348 = [];

isolated class Counter348 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add348(int v) {
    lock {
        store348.push(v);
    }
}

isolated function swap348(int[] values) returns int[] {
    lock {
        store348 = values.clone();
        return store348.clone();
    }
}

isolated function apply348(isolated function (int) returns int f, int v) returns int => f(v);

function inferred348(int v) returns int => apply348(x => x + 1, v);

isolated function run348() returns int {
    Counter348 c = new;
    c.inc([1, 2]);
    add348(0);
    future<int> f = start apply348(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap348([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store349 = [];

isolated class Counter349 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add349(int v) {
    lock {
        store349.push(v);
    }
}

isolated function swap349(int[] values) returns int[] {
    lock {
        store349 = values.clone();
        return store349.clone();
    }
}

isolated function apply349(isolated function (int) returns int f, int v) returns int => f(v);

function inferred349(int v) returns int => apply349(x => x + 1, v);

isolated function run349() returns int {
    Counter349 c = new;
    c.inc([1, 2]);
    add349(0);
    future<int> f = start apply349(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap349([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store350 = [];

isolated class Counter350 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add350(int v) {
    lock {
        store350.push(v);
    }
}

isolated function swap350(int[] values) returns int[] {
    lock {
        store350 = values.clone();
        return store350.clone();
    }
}

isolated function apply350(isolated function (int) returns int f, int v) returns int => f(v);

function inferred350(int v) returns int => apply350(x => x + 1, v);

isolated function run350() returns int {
    Counter350 c = new;
    c.inc([1, 2]);
    add350(0);
    future<int> f = start apply350(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap350([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store351 = [];

isolated class Counter351 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add351(int v) {
    lock {
        store351.push(v);
    }
}

isolated function swap351(int[] values) returns int[] {
    lock {
        store351 = values.clone();
        return store351.clone();
    }
}

isolated function apply351(isolated function (int) returns int f, int v) returns int => f(v);

function inferred351(int v) returns int => apply351(x => x + 1, v);

isolated function run351() returns int {
    Counter351 c = new;
    c.inc([1, 2]);
    add351(0);
    future<int> f = start apply351(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap351([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store352 = [];

isolated class Counter352 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add352(int v) {
    lock {
        store352.push(v);
    }
}

isolated function swap352(int[] values) returns int[] {
    lock {
        store352 = values.clone();
        return store352.clone();
    }
}

isolated function apply352(isolated function (int) returns int f, int v) returns int => f(v);

function inferred352(int v) returns int => apply352(x => x + 1, v);

isolated function run352() returns int {
    Counter352 c = new;
    c.inc([1, 2]);
    add352(0);
    future<int> f = start apply352(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap352([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store353 = [];

isolated class Counter353 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add353(int v) {
    lock {
        store353.push(v);
    }
}

isolated function swap353(int[] values) returns int[] {
    lock {
        store353 = values.clone();
        return store353.clone();
    }
}

isolated function apply353(isolated function (int) returns int f, int v) returns int => f(v);

function inferred353(int v) returns int => apply353(x => x + 1, v);

isolated function run353() returns int {
    Counter353 c = new;
    c.inc([1, 2]);
    add353(0);
    future<int> f = start apply353(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap353([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store354 = [];

isolated class Counter354 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add354(int v) {
    lock {
        store354.push(v);
    }
}

isolated function swap354(int[] values) returns int[] {
    lock {
        store354 = values.clone();
        return store354.clone();
    }
}

isolated function apply354(isolated function (int) returns int f, int v) returns int => f(v);

function inferred354(int v) returns int => apply354(x => x + 1, v);

isolated function run354() returns int {
    Counter354 c = new;
    c.inc([1, 2]);
    add354(0);
    future<int> f = start apply354(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap354([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store355 = [];

isolated class Counter355 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add355(int v) {
    lock {
        store355.push(v);
    }
}

isolated function swap355(int[] values) returns int[] {
    lock {
        store355 = values.clone();
        return store355.clone();
    }
}

isolated function apply355(isolated function (int) returns int f, int v) returns int => f(v);

function inferred355(int v) returns int => apply355(x => x + 1, v);

isolated function run355() returns int {
    Counter355 c = new;
    c.inc([1, 2]);
    add355(0);
    future<int> f = start apply355(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap355([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store356 = [];

isolated class Counter356 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add356(int v) {
    lock {
        store356.push(v);
    }
}

isolated function swap356(int[] values) returns int[] {
    lock {
        store356 = values.clone();
        return store356.clone();
    }
}

isolated function apply356(isolated function (int) returns int f, int v) returns int => f(v);

function inferred356(int v) returns int => apply356(x => x + 1, v);

isolated function run356() returns int {
    Counter356 c = new;
    c.inc([1, 2]);
    add356(0);
    future<int> f = start apply356(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap356([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store357 = [];

isolated class Counter357 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add357(int v) {
    lock {
        store357.push(v);
    }
}

isolated function swap357(int[] values) returns int[] {
    lock {
        store357 = values.clone();
        return store357.clone();
    }
}

isolated function apply357(isolated function (int) returns int f, int v) returns int => f(v);

function inferred357(int v) returns int => apply357(x => x + 1, v);

isolated function run357() returns int {
    Counter357 c = new;
    c.inc([1, 2]);
    add357(0);
    future<int> f = start apply357(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap357([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store358 = [];

isolated class Counter358 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add358(int v) {
    lock {
        store358.push(v);
    }
}

isolated function swap358(int[] values) returns int[] {
    lock {
        store358 = values.clone();
        return store358.clone();
    }
}

isolated function apply358(isolated function (int) returns int f, int v) returns int => f(v);

function inferred358(int v) returns int => apply358(x => x + 1, v);

isolated function run358() returns int {
    Counter358 c = new;
    c.inc([1, 2]);
    add358(0);
    future<int> f = start apply358(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap358([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store359 = [];

isolated class Counter359 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add359(int v) {
    lock {
        store359.push(v);
    }
}

isolated function swap359(int[] values) returns int[] {
    lock {
        store359 = values.clone();
        return store359.clone();
    }
}

isolated function apply359(isolated function (int) returns int f, int v) returns int => f(v);

function inferred359(int v) returns int => apply359(x => x + 1, v);

isolated function run359() returns int {
    Counter359 c = new;
    c.inc([1, 2]);
    add359(0);
    future<int> f = start apply359(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap359([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store360 = [];

isolated class Counter360 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add360(int v) {
    lock {
        store360.push(v);
    }
}

isolated function swap360(int[] values) returns int[] {
    lock {
        store360 = values.clone();
        return store360.clone();
    }
}

isolated function apply360(isolated function (int) returns int f, int v) returns int => f(v);

function inferred360(int v) returns int => apply360(x => x + 1, v);

isolated function run360() returns int {
    Counter360 c = new;
    c.inc([1, 2]);
    add360(0);
    future<int> f = start apply360(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap360([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store361 = [];

isolated class Counter361 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add361(int v) {
    lock {
        store361.push(v);
    }
}

isolated function swap361(int[] values) returns int[] {
    lock {
        store361 = values.clone();
        return store361.clone();
    }
}

isolated function apply361(isolated function (int) returns int f, int v) returns int => f(v);

function inferred361(int v) returns int => apply361(x => x + 1, v);

isolated function run361() returns int {
    Counter361 c = new;
    c.inc([1, 2]);
    add361(0);
    future<int> f = start apply361(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap361([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store362 = [];

isolated class Counter362 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add362(int v) {
    lock {
        store362.push(v);
    }
}

isolated function swap362(int[] values) returns int[] {
    lock {
        store362 = values.clone();
        return store362.clone();
    }
}

isolated function apply362(isolated function (int) returns int f, int v) returns int => f(v);

function inferred362(int v) returns int => apply362(x => x + 1, v);

isolated function run362() returns int {
    Counter362 c = new;
    c.inc([1, 2]);
    add362(0);
    future<int> f = start apply362(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap362([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store363 = [];

isolated class Counter363 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add363(int v) {
    lock {
        store363.push(v);
    }
}

isolated function swap363(int[] values) returns int[] {
    lock {
        store363 = values.clone();
        return store363.clone();
    }
}

isolated function apply363(isolated function (int) returns int f, int v) returns int => f(v);

function inferred363(int v) returns int => apply363(x => x + 1, v);

isolated function run363() returns int {
    Counter363 c = new;
    c.inc([1, 2]);
    add363(0);
    future<int> f = start apply363(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap363([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store364 = [];

isolated class Counter364 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add364(int v) {
    lock {
        store364.push(v);
    }
}

isolated function swap364(int[] values) returns int[] {
    lock {
        store364 = values.clone();
        return store364.clone();
    }
}

isolated function apply364(isolated function (int) returns int f, int v) returns int => f(v);

function inferred364(int v) returns int => apply364(x => x + 1, v);

isolated function run364() returns int {
    Counter364 c = new;
    c.inc([1, 2]);
    add364(0);
    future<int> f = start apply364(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap364([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store365 = [];

isolated class Counter365 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add365(int v) {
    lock {
        store365.push(v);
    }
}

isolated function swap365(int[] values) returns int[] {
    lock {
        store365 = values.clone();
        return store365.clone();
    }
}

isolated function apply365(isolated function (int) returns int f, int v) returns int => f(v);

function inferred365(int v) returns int => apply365(x => x + 1, v);

isolated function run365() returns int {
    Counter365 c = new;
    c.inc([1, 2]);
    add365(0);
    future<int> f = start apply365(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap365([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store366 = [];

isolated class Counter366 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add366(int v) {
    lock {
        store366.push(v);
    }
}

isolated function swap366(int[] values) returns int[] {
    lock {
        store366 = values.clone();
        return store366.clone();
    }
}

isolated function apply366(isolated function (int) returns int f, int v) returns int => f(v);

function inferred366(int v) returns int => apply366(x => x + 1, v);

isolated function run366() returns int {
    Counter366 c = new;
    c.inc([1, 2]);
    add366(0);
    future<int> f = start apply366(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap366([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store367 = [];

isolated class Counter367 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add367(int v) {
    lock {
        store367.push(v);
    }
}

isolated function swap367(int[] values) returns int[] {
    lock {
        store367 = values.clone();
        return store367.clone();
    }
}

isolated function apply367(isolated function (int) returns int f, int v) returns int => f(v);

function inferred367(int v) returns int => apply367(x => x + 1, v);

isolated function run367() returns int {
    Counter367 c = new;
    c.inc([1, 2]);
    add367(0);
    future<int> f = start apply367(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap367([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store368 = [];

isolated class Counter368 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add368(int v) {
    lock {
        store368.push(v);
    }
}

isolated function swap368(int[] values) returns int[] {
    lock {
        store368 = values.clone();
        return store368.clone();
    }
}

isolated function apply368(isolated function (int) returns int f, int v) returns int => f(v);

function inferred368(int v) returns int => apply368(x => x + 1, v);

isolated function run368() returns int {
    Counter368 c = new;
    c.inc([1, 2]);
    add368(0);
    future<int> f = start apply368(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap368([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store369 = [];

isolated class Counter369 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add369(int v) {
    lock {
        store369.push(v);
    }
}

isolated function swap369(int[] values) returns int[] {
    lock {
        store369 = values.clone();
        return store369.clone();
    }
}

isolated function apply369(isolated function (int) returns int f, int v) returns int => f(v);

function inferred369(int v) returns int => apply369(x => x + 1, v);

isolated function run369() returns int {
    Counter369 c = new;
    c.inc([1, 2]);
    add369(0);
    future<int> f = start apply369(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap369([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store370 = [];

isolated class Counter370 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add370(int v) {
    lock {
        store370.push(v);
    }
}

isolated function swap370(int[] values) returns int[] {
    lock {
        store370 = values.clone();
        return store370.clone();
    }
}

isolated function apply370(isolated function (int) returns int f, int v) returns int => f(v);

function inferred370(int v) returns int => apply370(x => x + 1, v);

isolated function run370() returns int {
    Counter370 c = new;
    c.inc([1, 2]);
    add370(0);
    future<int> f = start apply370(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap370([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store371 = [];

isolated class Counter371 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add371(int v) {
    lock {
        store371.push(v);
    }
}

isolated function swap371(int[] values) returns int[] {
    lock {
        store371 = values.clone();
        return store371.clone();
    }
}

isolated function apply371(isolated function (int) returns int f, int v) returns int => f(v);

function inferred371(int v) returns int => apply371(x => x + 1, v);

isolated function run371() returns int {
    Counter371 c = new;
    c.inc([1, 2]);
    add371(0);
    future<int> f = start apply371(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap371([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store372 = [];

isolated class Counter372 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add372(int v) {
    lock {
        store372.push(v);
    }
}

isolated function swap372(int[] values) returns int[] {
    lock {
        store372 = values.clone();
        return store372.clone();
    }
}

isolated function apply372(isolated function (int) returns int f, int v) returns int => f(v);

function inferred372(int v) returns int => apply372(x => x + 1, v);

isolated function run372() returns int {
    Counter372 c = new;
    c.inc([1, 2]);
    add372(0);
    future<int> f = start apply372(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap372([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store373 = [];

isolated class Counter373 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add373(int v) {
    lock {
        store373.push(v);
    }
}

isolated function swap373(int[] values) returns int[] {
    lock {
        store373 = values.clone();
        return store373.clone();
    }
}

isolated function apply373(isolated function (int) returns int f, int v) returns int => f(v);

function inferred373(int v) returns int => apply373(x => x + 1, v);

isolated function run373() returns int {
    Counter373 c = new;
    c.inc([1, 2]);
    add373(0);
    future<int> f = start apply373(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap373([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store374 = [];

isolated class Counter374 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add374(int v) {
    lock {
        store374.push(v);
    }
}

isolated function swap374(int[] values) returns int[] {
    lock {
        store374 = values.clone();
        return store374.clone();
    }
}

isolated function apply374(isolated function (int) returns int f, int v) returns int => f(v);

function inferred374(int v) returns int => apply374(x => x + 1, v);

isolated function run374() returns int {
    Counter374 c = new;
    c.inc([1, 2]);
    add374(0);
    future<int> f = start apply374(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap374([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store375 = [];

isolated class Counter375 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add375(int v) {
    lock {
        store375.push(v);
    }
}

isolated function swap375(int[] values) returns int[] {
    lock {
        store375 = values.clone();
        return store375.clone();
    }
}

isolated function apply375(isolated function (int) returns int f, int v) returns int => f(v);

function inferred375(int v) returns int => apply375(x => x + 1, v);

isolated function run375() returns int {
    Counter375 c = new;
    c.inc([1, 2]);
    add375(0);
    future<int> f = start apply375(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap375([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store376 = [];

isolated class Counter376 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add376(int v) {
    lock {
        store376.push(v);
    }
}

isolated function swap376(int[] values) returns int[] {
    lock {
        store376 = values.clone();
        return store376.clone();
    }
}

isolated function apply376(isolated function (int) returns int f, int v) returns int => f(v);

function inferred376(int v) returns int => apply376(x => x + 1, v);

isolated function run376() returns int {
    Counter376 c = new;
    c.inc([1, 2]);
    add376(0);
    future<int> f = start apply376(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap376([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store377 = [];

isolated class Counter377 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add377(int v) {
    lock {
        store377.push(v);
    }
}

isolated function swap377(int[] values) returns int[] {
    lock {
        store377 = values.clone();
        return store377.clone();
    }
}

isolated function apply377(isolated function (int) returns int f, int v) returns int => f(v);

function inferred377(int v) returns int => apply377(x => x + 1, v);

isolated function run377() returns int {
    Counter377 c = new;
    c.inc([1, 2]);
    add377(0);
    future<int> f = start apply377(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap377([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store378 = [];

isolated class Counter378 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add378(int v) {
    lock {
        store378.push(v);
    }
}

isolated function swap378(int[] values) returns int[] {
    lock {
        store378 = values.clone();
        return store378.clone();
    }
}

isolated function apply378(isolated function (int) returns int f, int v) returns int => f(v);

function inferred378(int v) returns int => apply378(x => x + 1, v);

isolated function run378() returns int {
    Counter378 c = new;
    c.inc([1, 2]);
    add378(0);
    future<int> f = start apply378(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap378([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store379 = [];

isolated class Counter379 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add379(int v) {
    lock {
        store379.push(v);
    }
}

isolated function swap379(int[] values) returns int[] {
    lock {
        store379 = values.clone();
        return store379.clone();
    }
}

isolated function apply379(isolated function (int) returns int f, int v) returns int => f(v);

function inferred379(int v) returns int => apply379(x => x + 1, v);

isolated function run379() returns int {
    Counter379 c = new;
    c.inc([1, 2]);
    add379(0);
    future<int> f = start apply379(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap379([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store380 = [];

isolated class Counter380 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add380(int v) {
    lock {
        store380.push(v);
    }
}

isolated function swap380(int[] values) returns int[] {
    lock {
        store380 = values.clone();
        return store380.clone();
    }
}

isolated function apply380(isolated function (int) returns int f, int v) returns int => f(v);

function inferred380(int v) returns int => apply380(x => x + 1, v);

isolated function run380() returns int {
    Counter380 c = new;
    c.inc([1, 2]);
    add380(0);
    future<int> f = start apply380(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap380([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store381 = [];

isolated class Counter381 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add381(int v) {
    lock {
        store381.push(v);
    }
}

isolated function swap381(int[] values) returns int[] {
    lock {
        store381 = values.clone();
        return store381.clone();
    }
}

isolated function apply381(isolated function (int) returns int f, int v) returns int => f(v);

function inferred381(int v) returns int => apply381(x => x + 1, v);

isolated function run381() returns int {
    Counter381 c = new;
    c.inc([1, 2]);
    add381(0);
    future<int> f = start apply381(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap381([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store382 = [];

isolated class Counter382 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add382(int v) {
    lock {
        store382.push(v);
    }
}

isolated function swap382(int[] values) returns int[] {
    lock {
        store382 = values.clone();
        return store382.clone();
    }
}

isolated function apply382(isolated function (int) returns int f, int v) returns int => f(v);

function inferred382(int v) returns int => apply382(x => x + 1, v);

isolated function run382() returns int {
    Counter382 c = new;
    c.inc([1, 2]);
    add382(0);
    future<int> f = start apply382(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap382([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store383 = [];

isolated class Counter383 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add383(int v) {
    lock {
        store383.push(v);
    }
}

isolated function swap383(int[] values) returns int[] {
    lock {
        store383 = values.clone();
        return store383.clone();
    }
}

isolated function apply383(isolated function (int) returns int f, int v) returns int => f(v);

function inferred383(int v) returns int => apply383(x => x + 1, v);

isolated function run383() returns int {
    Counter383 c = new;
    c.inc([1, 2]);
    add383(0);
    future<int> f = start apply383(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap383([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store384 = [];

isolated class Counter384 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add384(int v) {
    lock {
        store384.push(v);
    }
}

isolated function swap384(int[] values) returns int[] {
    lock {
        store384 = values.clone();
        return store384.clone();
    }
}

isolated function apply384(isolated function (int) returns int f, int v) returns int => f(v);

function inferred384(int v) returns int => apply384(x => x + 1, v);

isolated function run384() returns int {
    Counter384 c = new;
    c.inc([1, 2]);
    add384(0);
    future<int> f = start apply384(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap384([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store385 = [];

isolated class Counter385 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add385(int v) {
    lock {
        store385.push(v);
    }
}

isolated function swap385(int[] values) returns int[] {
    lock {
        store385 = values.clone();
        return store385.clone();
    }
}

isolated function apply385(isolated function (int) returns int f, int v) returns int => f(v);

function inferred385(int v) returns int => apply385(x => x + 1, v);

isolated function run385() returns int {
    Counter385 c = new;
    c.inc([1, 2]);
    add385(0);
    future<int> f = start apply385(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap385([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store386 = [];

isolated class Counter386 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add386(int v) {
    lock {
        store386.push(v);
    }
}

isolated function swap386(int[] values) returns int[] {
    lock {
        store386 = values.clone();
        return store386.clone();
    }
}

isolated function apply386(isolated function (int) returns int f, int v) returns int => f(v);

function inferred386(int v) returns int => apply386(x => x + 1, v);

isolated function run386() returns int {
    Counter386 c = new;
    c.inc([1, 2]);
    add386(0);
    future<int> f = start apply386(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap386([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store387 = [];

isolated class Counter387 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add387(int v) {
    lock {
        store387.push(v);
    }
}

isolated function swap387(int[] values) returns int[] {
    lock {
        store387 = values.clone();
        return store387.clone();
    }
}

isolated function apply387(isolated function (int) returns int f, int v) returns int => f(v);

function inferred387(int v) returns int => apply387(x => x + 1, v);

isolated function run387() returns int {
    Counter387 c = new;
    c.inc([1, 2]);
    add387(0);
    future<int> f = start apply387(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap387([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store388 = [];

isolated class Counter388 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add388(int v) {
    lock {
        store388.push(v);
    }
}

isolated function swap388(int[] values) returns int[] {
    lock {
        store388 = values.clone();
        return store388.clone();
    }
}

isolated function apply388(isolated function (int) returns int f, int v) returns int => f(v);

function inferred388(int v) returns int => apply388(x => x + 1, v);

isolated function run388() returns int {
    Counter388 c = new;
    c.inc([1, 2]);
    add388(0);
    future<int> f = start apply388(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap388([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store389 = [];

isolated class Counter389 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add389(int v) {
    lock {
        store389.push(v);
    }
}

isolated function swap389(int[] values) returns int[] {
    lock {
        store389 = values.clone();
        return store389.clone();
    }
}

isolated function apply389(isolated function (int) returns int f, int v) returns int => f(v);

function inferred389(int v) returns int => apply389(x => x + 1, v);

isolated function run389() returns int {
    Counter389 c = new;
    c.inc([1, 2]);
    add389(0);
    future<int> f = start apply389(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap389([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store390 = [];

isolated class Counter390 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add390(int v) {
    lock {
        store390.push(v);
    }
}

isolated function swap390(int[] values) returns int[] {
    lock {
        store390 = values.clone();
        return store390.clone();
    }
}

isolated function apply390(isolated function (int) returns int f, int v) returns int => f(v);

function inferred390(int v) returns int => apply390(x => x + 1, v);

isolated function run390() returns int {
    Counter390 c = new;
    c.inc([1, 2]);
    add390(0);
    future<int> f = start apply390(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap390([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store391 = [];

isolated class Counter391 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add391(int v) {
    lock {
        store391.push(v);
    }
}

isolated function swap391(int[] values) returns int[] {
    lock {
        store391 = values.clone();
        return store391.clone();
    }
}

isolated function apply391(isolated function (int) returns int f, int v) returns int => f(v);

function inferred391(int v) returns int => apply391(x => x + 1, v);

isolated function run391() returns int {
    Counter391 c = new;
    c.inc([1, 2]);
    add391(0);
    future<int> f = start apply391(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap391([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store392 = [];

isolated class Counter392 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add392(int v) {
    lock {
        store392.push(v);
    }
}

isolated function swap392(int[] values) returns int[] {
    lock {
        store392 = values.clone();
        return store392.clone();
    }
}

isolated function apply392(isolated function (int) returns int f, int v) returns int => f(v);

function inferred392(int v) returns int => apply392(x => x + 1, v);

isolated function run392() returns int {
    Counter392 c = new;
    c.inc([1, 2]);
    add392(0);
    future<int> f = start apply392(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap392([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store393 = [];

isolated class Counter393 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add393(int v) {
    lock {
        store393.push(v);
    }
}

isolated function swap393(int[] values) returns int[] {
    lock {
        store393 = values.clone();
        return store393.clone();
    }
}

isolated function apply393(isolated function (int) returns int f, int v) returns int => f(v);

function inferred393(int v) returns int => apply393(x => x + 1, v);

isolated function run393() returns int {
    Counter393 c = new;
    c.inc([1, 2]);
    add393(0);
    future<int> f = start apply393(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap393([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store394 = [];

isolated class Counter394 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add394(int v) {
    lock {
        store394.push(v);
    }
}

isolated function swap394(int[] values) returns int[] {
    lock {
        store394 = values.clone();
        return store394.clone();
    }
}

isolated function apply394(isolated function (int) returns int f, int v) returns int => f(v);

function inferred394(int v) returns int => apply394(x => x + 1, v);

isolated function run394() returns int {
    Counter394 c = new;
    c.inc([1, 2]);
    add394(0);
    future<int> f = start apply394(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap394([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store395 = [];

isolated class Counter395 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add395(int v) {
    lock {
        store395.push(v);
    }
}

isolated function swap395(int[] values) returns int[] {
    lock {
        store395 = values.clone();
        return store395.clone();
    }
}

isolated function apply395(isolated function (int) returns int f, int v) returns int => f(v);

function inferred395(int v) returns int => apply395(x => x + 1, v);

isolated function run395() returns int {
    Counter395 c = new;
    c.inc([1, 2]);
    add395(0);
    future<int> f = start apply395(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap395([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store396 = [];

isolated class Counter396 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add396(int v) {
    lock {
        store396.push(v);
    }
}

isolated function swap396(int[] values) returns int[] {
    lock {
        store396 = values.clone();
        return store396.clone();
    }
}

isolated function apply396(isolated function (int) returns int f, int v) returns int => f(v);

function inferred396(int v) returns int => apply396(x => x + 1, v);

isolated function run396() returns int {
    Counter396 c = new;
    c.inc([1, 2]);
    add396(0);
    future<int> f = start apply396(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap396([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store397 = [];

isolated class Counter397 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add397(int v) {
    lock {
        store397.push(v);
    }
}

isolated function swap397(int[] values) returns int[] {
    lock {
        store397 = values.clone();
        return store397.clone();
    }
}

isolated function apply397(isolated function (int) returns int f, int v) returns int => f(v);

function inferred397(int v) returns int => apply397(x => x + 1, v);

isolated function run397() returns int {
    Counter397 c = new;
    c.inc([1, 2]);
    add397(0);
    future<int> f = start apply397(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap397([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store398 = [];

isolated class Counter398 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add398(int v) {
    lock {
        store398.push(v);
    }
}

isolated function swap398(int[] values) returns int[] {
    lock {
        store398 = values.clone();
        return store398.clone();
    }
}

isolated function apply398(isolated function (int) returns int f, int v) returns int => f(v);

function inferred398(int v) returns int => apply398(x => x + 1, v);

isolated function run398() returns int {
    Counter398 c = new;
    c.inc([1, 2]);
    add398(0);
    future<int> f = start apply398(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap398([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
}

isolated int[] store399 = [];

isolated class Counter399 {
    private int count = 0;
    private final readonly & int[] seed = [1, 2];

    isolated function init() {
    }

    isolated function inc(int[] values) {
        lock {
            self.count += values.length();
        }
    }

    isolated function snapshot() returns int {
        lock {
            return self.count + self.seed[0];
        }
    }
}

isolated function add399(int v) {
    lock {
        store399.push(v);
    }
}

isolated function swap399(int[] values) returns int[] {
    lock {
        store399 = values.clone();
        return store399.clone();
    }
}

isolated function apply399(isolated function (int) returns int f, int v) returns int => f(v);

function inferred399(int v) returns int => apply399(x => x + 1, v);

isolated function run399() returns int {
    Counter399 c = new;
    c.inc([1, 2]);
    add399(0);
    future<int> f = start apply399(isolated function(int x) returns int {
        return x;
    }, 1);
    int|error waited = wait f;
    return swap399([1, 2]).length() + c.snapshot() + (waited is int ? waited : 0);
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

public function main() {
    int total = 0;
    total += chunk0();
    total += chunk1();
    total += chunk2();
    total += chunk3();
    io:println(total);
}
